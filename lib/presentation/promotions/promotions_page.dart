import 'package:flutter/material.dart';
import '../../app_services.dart';
import '../../domain/promotions/promotion.dart';
import 'promotion_form_page.dart';
import 'deactivate_promotion_dialog.dart';

class PromotionsPage extends StatefulWidget {
  const PromotionsPage({required this.services, super.key});
  final AppServices services;
  @override
  State<PromotionsPage> createState() => _PromotionsPageState();
}

class _PromotionsPageState extends State<PromotionsPage> {
  late Stream<List<Promotion>> _stream = widget.services.promotions
      .watchActive();
  Future<void> _open([Promotion? promotion]) async {
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) =>
            PromotionFormPage(services: widget.services, promotion: promotion),
      ),
    );
    if (!mounted || result == null) return;
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(result),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 96),
        ),
      );
  }

  Future<void> _delete(Promotion promotion) async {
    final deleted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => DeactivatePromotionDialog(
        promotion: promotion,
        commands: widget.services.promotionCommands,
      ),
    );
    if (!mounted || deleted != true) return;
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Promoción retirada de la lista.'),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.fromLTRB(16, 0, 16, 96),
        ),
      );
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<List<Promotion>>(
    stream: _stream,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'No se pudieron cargar las promociones.',
                key: Key('list_error'),
              ),
              TextButton(
                onPressed: () => setState(
                  () => _stream = widget.services.promotions.watchActive(),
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
                      'Aún no hay promociones.',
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
                          key: ValueKey('promotion_${d.id}'),
                          leading: const Icon(Icons.local_offer_outlined),
                          title: Text(d.fields.name),
                          subtitle: Text(d.fields.benefitName),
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
                  key: const Key('add_promotion'),
                  onPressed: () => _open(),
                  icon: const Icon(Icons.add),
                  label: const Text('Añadir promoción'),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}
