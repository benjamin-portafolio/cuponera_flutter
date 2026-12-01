import 'package:flutter/material.dart';

import '../coupon_configuration/coupon_configuration_page.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  bool _showCouponConfiguration = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _showCouponConfiguration ? 'Configuración de cupones' : 'Cuponera',
        ),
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
                leading: const Icon(Icons.confirmation_number_outlined),
                title: const Text('Configuración de cupones'),
                selected: _showCouponConfiguration,
                onTap: () {
                  setState(() => _showCouponConfiguration = true);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
      body: _showCouponConfiguration
          ? const CouponConfigurationPage()
          : const SizedBox.expand(),
    );
  }
}
