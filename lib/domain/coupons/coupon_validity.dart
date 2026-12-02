import 'package:timezone/data/latest.dart' as data;
import 'package:timezone/timezone.dart' as tz;

/// Calendar dates are independent of the device's time zone.
class CouponDate implements Comparable<CouponDate> {
  CouponDate(this.year, this.month, this.day) {
    final d = DateTime.utc(year, month, day);
    if (d.year != year ||
        d.month != month ||
        d.day != day ||
        year < 1900 ||
        year > 2100) {
      throw ArgumentError('Fecha inválida (1900–2100).');
    }
  }
  final int year, month, day;
  factory CouponDate.parse(String text) {
    final m = RegExp(r'^(\d{2})/(\d{2})/(\d{4})$').firstMatch(text.trim());
    if (m == null) throw ArgumentError('Usa dd/mm/aaaa.');
    return CouponDate(int.parse(m[3]!), int.parse(m[2]!), int.parse(m[1]!));
  }
  DateTime get calendar => DateTime.utc(year, month, day);
  @override
  int compareTo(CouponDate other) => calendar.compareTo(other.calendar);
  @override
  String toString() =>
      '${day.toString().padLeft(2, '0')}/${month.toString().padLeft(2, '0')}/$year';
}

class CouponValidity {
  CouponValidity(this.start, this.end)
    : _validFrom = null,
      _expiresAt = null,
      _label = null {
    if (end.compareTo(start) < 0) {
      throw ArgumentError('La caducidad debe ser igual o posterior al inicio.');
    }
  }

  /// Reading history retains its original UTC boundaries, even after tzdb updates.
  CouponValidity.snapshot(
    this.start,
    this.end, {
    required DateTime validFrom,
    required DateTime expiresAt,
    required String label,
  }) : _validFrom = validFrom.toUtc(),
       _expiresAt = expiresAt.toUtc(),
       _label = label {
    if (end.compareTo(start) < 0 ||
        !expiresAt.isAfter(validFrom) ||
        label.isEmpty) {
      throw ArgumentError('Vigencia histórica inválida.');
    }
  }
  final DateTime? _validFrom, _expiresAt;
  final String? _label;
  static const zone = 'America/Mexico_City';
  static bool _initialized = false;
  static tz.Location get location {
    if (!_initialized) {
      data.initializeTimeZones();
      _initialized = true;
    }
    return tz.getLocation(zone);
  }

  static CouponDate today(DateTime now) {
    final d = tz.TZDateTime.from(now, location);
    return CouponDate(d.year, d.month, d.day);
  }

  final CouponDate start, end;
  DateTime get validFrom =>
      _validFrom ??
      tz.TZDateTime(location, start.year, start.month, start.day).toUtc();
  // Construct the next LOCAL midnight, never add 24 hours to a UTC instant.
  DateTime get expiresAt =>
      _expiresAt ??
      tz.TZDateTime(location, end.year, end.month, end.day + 1).toUtc();
  String get label => _label ?? 'Del $start al $end (inclusive) · $zone';
}
