import 'application/commands/redemption/redemption_command_service.dart';
import 'application/events/handlers/redemption_event_handler.dart';
import 'data/local/drift/drift_redemption_projection_store.dart';
import 'domain/redemption/coupon_redemption.dart';
import 'package:flutter/services.dart';
import 'application/commands/business/business_profile_command_service.dart';
import 'application/events/handlers/business_profile_event_handler.dart';
import 'data/local/drift/drift_business_profile_projection_store.dart';
import 'data/repositories/drift_business_profile_repository.dart';
import 'domain/business/business_profile_repository.dart';
import 'application/commands/coupons/coupon_command_service.dart';
import 'application/events/handlers/coupon_event_handler.dart';
import 'application/ports/coupon_identity_generator.dart';
import 'application/ports/coupon_pdf_exporter.dart';
import 'data/adapters/secure_coupon_identity_generator.dart';
import 'data/adapters/coupon_pdf_exporter.dart';
import 'data/local/drift/drift_coupon_projection_store.dart';
import 'data/repositories/drift_coupon_repository.dart';
import 'domain/coupons/coupon_repository.dart';
import 'domain/coupons/coupon_browser.dart';
import 'data/repositories/drift_coupon_browser_repository.dart';
import 'application/commands/promotions/promotion_command_service.dart';
import 'application/events/handlers/promotion_event_handler.dart';
import 'data/local/drift/drift_promotion_projection_store.dart';
import 'data/repositories/drift_promotion_repository.dart';
import 'domain/promotions/promotion_repository.dart';
import 'package:uuid/uuid.dart';
import 'application/commands/distributors/distributor_command_service.dart';
import 'application/commands/local_command_context.dart';
import 'application/events/event_processor.dart';
import 'application/events/handlers/distributor_event_handler.dart';
import 'data/local/drift/app_database.dart';
import 'data/local/drift/drift_distributor_projection_store.dart';
import 'data/local/drift/drift_local_event_store.dart';
import 'data/repositories/drift_distributor_repository.dart';
import 'domain/distributors/distributor_repository.dart';

class AppServices {
  AppServices({
    required this.distributors,
    required this.commands,
    required this.promotions,
    required this.promotionCommands,
    required this.businessProfile,
    required this.businessCommands,
    this.coupons,
    this.couponCommands,
    this.couponPdf,
    this.couponIdentities,
    this.redemptions,
    this.redemptionCommands,
    this.couponBrowser,
  });
  final RedemptionRepository? redemptions;
  final RedemptionCommandService? redemptionCommands;
  final CouponRepository? coupons;
  final CouponBrowserRepository? couponBrowser;
  final CouponCommandService? couponCommands;
  final CouponPdfExporter? couponPdf;
  final CouponIdentityGenerator? couponIdentities;
  final PromotionRepository promotions;
  final PromotionCommandService promotionCommands;
  final DistributorRepository distributors;
  final DistributorCommandService commands;
  final BusinessProfileRepository businessProfile;
  final BusinessProfileCommandService businessCommands;

  static Future<AppServices> open(AppDatabase db) async {
    final context = await db.transaction(() async {
      var installation = await db
          .select(db.localInstallations)
          .getSingleOrNull();
      if (installation == null) {
        final deviceId = const Uuid().v4();
        await db
            .into(db.localInstallations)
            .insert(
              LocalInstallationsCompanion.insert(
                id: 'local',
                deviceId: deviceId,
                operatorId: 'local:$deviceId',
                createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
              ),
            );
        installation = await db.select(db.localInstallations).getSingle();
      }
      return LocalCommandContext(
        deviceId: installation.deviceId,
        operatorId: installation.operatorId,
      );
    });
    final projection = DriftDistributorProjectionStore(db);
    final promotionProjection = DriftPromotionProjectionStore(db);
    final businessProjection = DriftBusinessProfileProjectionStore(db);
    final redemptionProjection = DriftRedemptionProjectionStore(db);
    final events = DriftLocalEventStore(
      db,
      EventProcessor(
        DistributorEventHandler(projection),
        promotions: PromotionEventHandler(promotionProjection),
        coupons: CouponEventHandler(DriftCouponProjectionStore(db)),
        business: BusinessProfileEventHandler(businessProjection),
        redemption: RedemptionEventHandler(redemptionProjection),
      ),
    );
    return AppServices(
      redemptions: redemptionProjection,
      redemptionCommands: RedemptionCommandService(
        events: events,
        projection: redemptionProjection,
        context: context,
      ),
      businessProfile: DriftBusinessProfileRepository(db),
      businessCommands: BusinessProfileCommandService(
        events: events,
        projection: businessProjection,
        context: context,
      ),
      coupons: DriftCouponRepository(db),
      couponBrowser: DriftCouponBrowserRepository(db),
      couponCommands: CouponCommandService(events: events, context: context),
      couponPdf: DefaultCouponPdfExporter(readFont: rootBundle.load),
      couponIdentities: SecureCouponIdentityGenerator(),
      distributors: DriftDistributorRepository(db),
      promotions: DriftPromotionRepository(db),
      promotionCommands: PromotionCommandService(
        events: events,
        projection: promotionProjection,
        context: context,
      ),
      commands: DistributorCommandService(
        events: events,
        projection: projection,
        context: context,
      ),
    );
  }
}
