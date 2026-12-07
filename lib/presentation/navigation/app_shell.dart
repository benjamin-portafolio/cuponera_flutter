import '../redemption/redemption_home_page.dart';
import 'package:flutter/material.dart';
import '../../app_services.dart';
import '../business/business_profile_page.dart';
import '../coupon_configuration/coupon_configuration_page.dart';
import '../distributors/distributors_page.dart';
import '../promotions/promotions_page.dart';
import '../coupons/coupons_page.dart';

enum _Destination {
  home,
  configuration,
  distributors,
  promotions,
  business,
  coupons,
}

class AppShell extends StatefulWidget {
  const AppShell({required this.openServices, super.key});
  final Future<AppServices> Function() openServices;
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  _Destination _destination = _Destination.home;
  late Future<AppServices> _services = widget.openServices();
  void _select(_Destination destination) {
    setState(() => _destination = destination);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(switch (_destination) {
        _Destination.home => 'Cuponera',
        _Destination.configuration => 'Configuración de cupones',
        _Destination.distributors => 'Distribuidores',
        _Destination.promotions => 'Promociones',
        _Destination.business => 'Datos del negocio',
        _Destination.coupons => 'Cupones',
      }),
    ),
    drawer: Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text('Cuponera', style: TextStyle(fontSize: 24)),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Inicio'),
              key: const Key('nav_home'),
              selected: _destination == _Destination.home,
              onTap: () => _select(_Destination.home),
            ),
            ListTile(
              leading: const Icon(Icons.business_outlined),
              title: const Text('Datos del negocio'),
              key: const Key('nav_business'),
              selected: _destination == _Destination.business,
              onTap: () => _select(_Destination.business),
            ),
            ListTile(
              leading: const Icon(Icons.confirmation_number_outlined),
              title: const Text('Cupones'),
              key: const Key('nav_coupons'),
              selected: _destination == _Destination.coupons,
              onTap: () => _select(_Destination.coupons),
            ),
            ListTile(
              leading: const Icon(Icons.storefront_outlined),
              title: const Text('Distribuidores'),
              key: const Key('nav_distributors'),
              selected: _destination == _Destination.distributors,
              onTap: () => _select(_Destination.distributors),
            ),
            ListTile(
              leading: const Icon(Icons.local_offer_outlined),
              title: const Text('Promociones'),
              key: const Key('nav_promotions'),
              selected: _destination == _Destination.promotions,
              onTap: () => _select(_Destination.promotions),
            ),
            ListTile(
              leading: const Icon(Icons.confirmation_number_outlined),
              title: const Text('Configuración de cupones'),
              key: const Key('nav_configuration'),
              selected: _destination == _Destination.configuration,
              onTap: () => _select(_Destination.configuration),
            ),
          ],
        ),
      ),
    ),
    body: IndexedStack(
      index: _destination.index,
      children: [
        FutureBuilder<AppServices>(
          future: _services,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: TextButton(
                  onPressed: () =>
                      setState(() => _services = widget.openServices()),
                  child: const Text(
                    'No se pudo abrir el almacenamiento. Reintentar',
                  ),
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            return RedemptionHomePage(services: snapshot.data!);
          },
        ),
        FutureBuilder<AppServices>(
          future: _services,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: TextButton(
                  onPressed: () =>
                      setState(() => _services = widget.openServices()),
                  child: const Text(
                    'No se pudo abrir el almacenamiento. Reintentar',
                  ),
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            return CouponConfigurationPage(services: snapshot.data!);
          },
        ),
        FutureBuilder<AppServices>(
          future: _services,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'No se pudo abrir el almacenamiento local. Los datos se conservan.',
                    ),
                    TextButton(
                      onPressed: () =>
                          setState(() => _services = widget.openServices()),
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            return DistributorsPage(services: snapshot.data!);
          },
        ),
        FutureBuilder<AppServices>(
          future: _services,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'No se pudo abrir el almacenamiento local. Los datos se conservan.',
                    ),
                    TextButton(
                      onPressed: () =>
                          setState(() => _services = widget.openServices()),
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            return PromotionsPage(services: snapshot.data!);
          },
        ),
        FutureBuilder<AppServices>(
          future: _services,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'No se pudo abrir el almacenamiento local. Los datos se conservan.',
                    ),
                    TextButton(
                      onPressed: () =>
                          setState(() => _services = widget.openServices()),
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            return BusinessProfilePage(services: snapshot.data!);
          },
        ),
        FutureBuilder<AppServices>(
          future: _services,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: TextButton(
                  onPressed: () =>
                      setState(() => _services = widget.openServices()),
                  child: const Text(
                    'No se pudo abrir el almacenamiento. Reintentar',
                  ),
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final repository = snapshot.data!.couponBrowser;
            if (repository == null) {
              return const Center(
                child: Text('Consulta de cupones no disponible.'),
              );
            }
            return CouponsPage(
              repository: repository,
              active: _destination == _Destination.coupons,
            );
          },
        ),
      ],
    ),
  );
}
