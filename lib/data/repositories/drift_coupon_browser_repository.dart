import 'dart:async';
import 'package:drift/drift.dart';
import '../../domain/coupons/coupon_browser.dart';
import '../../domain/coupons/coupon_validity.dart';
import '../local/drift/app_database.dart';

/// A read model over installed v7 tables. No writes or mutable catalog joins.
class DriftCouponBrowserRepository implements CouponBrowserRepository {
  DriftCouponBrowserRepository(this.db, {DateTime Function()? clock})
    : clock = clock ?? DateTime.now;
  final AppDatabase db;
  final DateTime Function() clock;

  static const _join = '''
    FROM coupons c
    JOIN coupon_batch_promotions p ON p.batch_promotion_id = c.batch_promotion_id
    JOIN coupon_batches b ON b.batch_id = p.batch_id
    LEFT JOIN redemptions r ON r.coupon_id = c.coupon_id
  ''';
  static const _columns = '''
    c.coupon_id, c.folio, c.status, r.redeemed_at,
    b.batch_id, b.name AS issuance_name, b.distributor_name_snapshot,
    b.issued_at, b.valid_from, b.expires_at, b.start_date, b.end_date,
    b.validity_label_snapshot, p.campaign_name_snapshot,
    p.benefit_name_snapshot, p.benefit_description_snapshot, p.terms_snapshot
  ''';
  static const _state = '''CASE
    WHEN r.coupon_id IS NOT NULL THEN 'redeemed'
    WHEN b.valid_from > ? THEN 'upcoming'
    WHEN b.expires_at <= ? THEN 'expired'
    ELSE 'available' END''';

  // SQLite's built-in lower() only folds ASCII; explicitly fold Spanish accents.
  static String _foldSql(String expression) {
    const accents = {
      'a': 'áÁ',
      'e': 'éÉ',
      'i': 'íÍ',
      'o': 'óÓ',
      'u': 'úÚüÜ',
      'n': 'ñÑ',
    };
    for (final entry in accents.entries) {
      for (final char in entry.value.split('')) {
        expression = "replace($expression, '$char', '${entry.key}')";
      }
    }
    return 'lower($expression)';
  }

  static String _fold(String value) {
    var s = value.toLowerCase();
    const accents = {
      'a': 'á',
      'e': 'é',
      'i': 'í',
      'o': 'ó',
      'u': 'úü',
      'n': 'ñ',
    };
    for (final entry in accents.entries) {
      for (final char in entry.value.split('')) {
        s = s.replaceAll(char, entry.key);
      }
    }
    return s;
  }

  Future<CouponBrowsePage> read(CouponBrowseQuery query, DateTime cutoff) {
    query.validate();
    cutoff = cutoff.toUtc();
    return db.transaction(() async {
      final conditions = <String>[];
      final variables = <Variable>[];
      if (query.search.trim().isNotEmpty) {
        final text = _foldSql(
          "c.folio || ' ' || c.token || ' ' || p.campaign_name_snapshot || ' ' || p.benefit_name_snapshot || ' ' || b.distributor_name_snapshot || ' ' || b.batch_id || ' ' || b.name",
        );
        conditions.add('instr($text, ?) > 0');
        variables.add(Variable<String>(_fold(query.search.trim())));
      }
      if (query.distributorId != null) {
        conditions.add('b.distributor_id = ?');
        variables.add(Variable<String>(query.distributorId!));
      }
      if (query.promotionId != null) {
        conditions.add('p.campaign_id = ?');
        variables.add(Variable<String>(query.promotionId!));
      }
      if (query.issuedFrom != null) {
        final d = query.issuedFrom!;
        final from = CouponValidity(d, d).validFrom;
        conditions.add('b.issued_at >= ?');
        variables.add(Variable<int>(from.millisecondsSinceEpoch));
      }
      if (query.issuedThrough != null) {
        final d = query.issuedThrough!;
        final through = CouponValidity(d, d).expiresAt;
        conditions.add('b.issued_at < ?');
        variables.add(Variable<int>(through.millisecondsSinceEpoch));
      }
      final where = conditions.isEmpty
          ? ''
          : 'WHERE ${conditions.join(' AND ')}';
      final time = cutoff.millisecondsSinceEpoch;
      final cte =
          '''WITH cohort AS (
        SELECT $_columns, $_state AS view_status,
          CASE WHEN (c.status = 'redeemed') != (r.coupon_id IS NOT NULL)
            THEN 1 ELSE 0 END AS inconsistent
        $_join $where
      )''';
      final args = [Variable<int>(time), Variable<int>(time), ...variables];
      final totals = await db.customSelect('''$cte SELECT
        COALESCE(SUM(view_status = 'available'), 0) AS available,
        COALESCE(SUM(view_status = 'redeemed'), 0) AS redeemed,
        COALESCE(SUM(view_status = 'expired'), 0) AS expired,
        COALESCE(SUM(view_status = 'upcoming'), 0) AS upcoming,
        COALESCE(SUM(inconsistent), 0) AS inconsistent,
        MIN(CASE WHEN view_status = 'upcoming' THEN valid_from
                 WHEN view_status = 'available' THEN expires_at END) AS next_change
        FROM cohort''', variables: args).getSingle();
      if (totals.read<int>('inconsistent') != 0) {
        throw StateError('El estado del canje es inconsistente.');
      }
      final summary = CouponBrowseSummary(
        available: totals.read<int>('available'),
        redeemed: totals.read<int>('redeemed'),
        expired: totals.read<int>('expired'),
        upcoming: totals.read<int>('upcoming'),
      );
      final matching = summary.count(query.status);
      final lastPage = matching == 0 ? 0 : (matching - 1) ~/ query.pageSize;
      final page = query.page > lastPage ? lastPage : query.page;
      final rows = await db
          .customSelect(
            '''$cte SELECT * FROM cohort
        ${query.status == null ? '' : 'WHERE view_status = ?'}
        ORDER BY folio COLLATE BINARY, coupon_id LIMIT ? OFFSET ?''',
            variables: [
              ...args,
              if (query.status != null) Variable<String>(query.status!.name),
              Variable<int>(query.pageSize),
              Variable<int>(page * query.pageSize),
            ],
          )
          .get();
      final distributors = await _options('''SELECT b.distributor_id AS id,
        b.distributor_name_snapshot AS name, b.issued_at, b.batch_id AS tie
        FROM coupon_batches b''');
      final promotions = await _options(
        '''SELECT p.campaign_id AS id,
        p.campaign_name_snapshot AS name, b.issued_at, p.batch_promotion_id AS tie
        FROM coupon_batch_promotions p JOIN coupon_batches b ON b.batch_id = p.batch_id''',
      );
      final next = totals.readNullable<int>('next_change');
      return CouponBrowsePage(
        summary: summary,
        items: rows.map(_read).toList(),
        distributors: distributors,
        promotions: promotions,
        page: page,
        pageSize: query.pageSize,
        matching: matching,
        cutoff: cutoff,
        nextChangeAt: next == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(next, isUtc: true),
      );
    });
  }

  Future<List<CouponFilterOption>> _options(String source) async {
    final rows = await db.customSelect('''WITH names AS (
      SELECT id, name, ROW_NUMBER() OVER (PARTITION BY id ORDER BY issued_at DESC, tie) AS rn
      FROM ($source)
    ) SELECT id, name FROM names WHERE rn = 1 ORDER BY name, id''').get();
    return rows
        .map(
          (r) =>
              CouponFilterOption(r.read<String>('id'), r.read<String>('name')),
        )
        .toList();
  }

  CouponInfo _read(QueryRow row) {
    final redeemed = row.readNullable<int>('redeemed_at');
    if ((row.read<String>('status') == 'redeemed') != (redeemed != null)) {
      throw StateError('El estado del canje es inconsistente.');
    }
    return CouponInfo(
      id: row.read<String>('coupon_id'),
      folio: row.read<String>('folio'),
      batchId: row.read<String>('batch_id'),
      issuanceName: row.read<String>('issuance_name'),
      distributor: row.read<String>('distributor_name_snapshot'),
      promotion: row.read<String>('campaign_name_snapshot'),
      benefit: row.read<String>('benefit_name_snapshot'),
      description: row.read<String>('benefit_description_snapshot'),
      terms: row.read<String>('terms_snapshot'),
      issuedAt: DateTime.fromMillisecondsSinceEpoch(
        row.read<int>('issued_at'),
        isUtc: true,
      ),
      redeemedAt: redeemed == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(redeemed, isUtc: true),
      validity: CouponValidity.snapshot(
        CouponDate.parse(row.read<String>('start_date')),
        CouponDate.parse(row.read<String>('end_date')),
        validFrom: DateTime.fromMillisecondsSinceEpoch(
          row.read<int>('valid_from'),
          isUtc: true,
        ),
        expiresAt: DateTime.fromMillisecondsSinceEpoch(
          row.read<int>('expires_at'),
          isUtc: true,
        ),
        label: row.read<String>('validity_label_snapshot'),
      ),
    );
  }

  Future<CouponDetailResult> readCoupon(String id, DateTime cutoff) async {
    final row = await db
        .customSelect(
          'SELECT $_columns $_join WHERE c.coupon_id = ?',
          variables: [Variable<String>(id)],
        )
        .getSingleOrNull();
    final c = row == null ? null : _read(row);
    final status = c?.statusAt(cutoff);
    return CouponDetailResult(
      coupon: c,
      cutoff: cutoff.toUtc(),
      nextChangeAt: switch (status) {
        CouponViewStatus.available => c!.validity.expiresAt,
        CouponViewStatus.upcoming => c!.validity.validFrom,
        _ => null,
      },
    );
  }

  @override
  Stream<CouponBrowsePage> watch(CouponBrowseQuery query) =>
      _observe((time) => read(query, time));
  @override
  Stream<CouponDetailResult> watchCoupon(String couponId) =>
      _observe((time) => readCoupon(couponId, time));

  Stream<T> _observe<T extends CouponReadSnapshot>(
    Future<T> Function(DateTime) load,
  ) {
    late StreamController<T> controller;
    StreamSubscription? changes;
    Timer? timer;
    var stopped = false, running = false, dirty = false;
    Future<void> refresh() async {
      dirty = true;
      if (running || stopped) return;
      running = true;
      timer?.cancel();
      while (dirty && !stopped) {
        dirty = false;
        var delay = const Duration(seconds: 30);
        try {
          final value = await load(clock().toUtc());
          if (stopped) break;
          controller.add(value);
          if (value.nextChangeAt != null) {
            final until = value.nextChangeAt!.difference(clock().toUtc());
            if (until < delay) {
              delay = until.isNegative || until == Duration.zero
                  ? const Duration(milliseconds: 1)
                  : until;
            }
          }
        } catch (error, stack) {
          if (!stopped) controller.addError(error, stack);
        }
        if (!stopped && !dirty) timer = Timer(delay, refresh);
      }
      running = false;
    }

    controller = StreamController<T>(
      onListen: () {
        changes = db
            .customSelect(
              'SELECT 1',
              readsFrom: {
                db.coupons,
                db.couponBatches,
                db.couponBatchPromotions,
                db.redemptions,
              },
            )
            .watch()
            .listen(
              (_) => refresh(),
              onError: (Object e, StackTrace s) => controller.addError(e, s),
            );
      },
      onCancel: () async {
        stopped = true;
        timer?.cancel();
        await changes?.cancel();
      },
    );
    return controller.stream;
  }
}
