import 'package:flutter/material.dart';
import '../../app_services.dart';
import '../../domain/distributors/distributor.dart';
import 'distributor_form_page.dart';
import 'deactivate_distributor_dialog.dart';

class DistributorsPage extends StatefulWidget {
  const DistributorsPage({required this.services, super.key});
  final AppServices services;
  @override
  State<DistributorsPage> createState() => _DistributorsPageState();
}

class _DistributorsPageState extends State<DistributorsPage> {
  late Stream<List<Distributor>> _stream = widget.services.distributors
      .watchActive();
  Future<void> _open([Distributor? distributor]) async {
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => DistributorFormPage(
          services: widget.services,
          distributor: distributor,
        ),
      ),
    );
    if (!mounted || result == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 96),
      ),
    );
  }

  Future<void> _delete(Distributor distributor) async {
    final deleted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => DeactivateDistributorDialog(
        distributor: distributor,
        commands: widget.services.commands,
      ),
    );
    if (!mounted || deleted != true) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Distribuidor retirado de la lista.'),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.fromLTRB(16, 0, 16, 96),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<List<Distributor>>(
    stream: _stream,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'No se pudieron cargar los distribuidores.',
                key: Key('list_error'),
              ),
              TextButton(
                onPressed: () => setState(
                  () => _stream = widget.services.distributors.watchActive(),
                ),
                child: const Text('Reintentar'),
              ),
            ],
          ),
        );
      }
      if (!snapshot.hasData) {
        return const Center(
          child: CircularProgressIndicator(key: Key('list_loading')),
        );
      }
      final items = snapshot.data!;
      return Column(
        children: [
          Expanded(
            child: items.isEmpty
                ? const Center(
                    child: Text(
                      'Aún no hay distribuidores.',
                      key: Key('list_empty'),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    itemBuilder: (_, index) {
                      final d = items[index];
                      return Card(
                        child: ListTile(
                          key: ValueKey('distributor_${d.id}'),
                          leading: const Icon(Icons.storefront_outlined),
                          title: Text(d.fields.name),
                          subtitle:
                              [
                                d.fields.contactName,
                                d.fields.phone,
                                d.fields.address,
                              ].whereType<String>().isEmpty
                              ? null
                              : Text(
                                  [
                                    d.fields.contactName,
                                    d.fields.phone,
                                    d.fields.address,
                                  ].whereType<String>().join(' · '),
                                ),
                          onTap: () => _open(d),
                          trailing: IconButton(
                            key: ValueKey('delete_${d.id}'),
                            tooltip: 'Eliminar ${d.fields.name}',
                            onPressed: () => _delete(d),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FilledButton.icon(
                  key: const Key('add_distributor'),
                  onPressed: () => _open(),
                  icon: const Icon(Icons.add),
                  label: const Text('Añadir distribuidor'),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}
