import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../models/item.dart';
import '../../../models/enums.dart';
import '../providers/inventory_providers.dart';

class ItemFormScreen extends ConsumerStatefulWidget {
  final int? itemKey;

  const ItemFormScreen({super.key, this.itemKey});

  @override
  ConsumerState<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends ConsumerState<ItemFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late ItemType _type;
  late final TextEditingController _nameController;
  late Location _location;
  late AssetStatus _status;
  late AssetCondition _condition;
  late final TextEditingController _quantityController;
  late final TextEditingController _minThresholdController;
  late final TextEditingController _notesController;

  bool get isEditing => widget.itemKey != null;
  Item? _existingItem;

  @override
  void initState() {
    super.initState();
    final repo = ref.read(itemRepositoryProvider);
    _existingItem = widget.itemKey != null
        ? repo.getByKey(widget.itemKey!)
        : null;

    _type = _existingItem?.type ?? ItemType.asset;
    _nameController = TextEditingController(text: _existingItem?.name ?? '');
    _location = _existingItem?.location ?? Location.casaMaua;
    _status = _existingItem?.status ?? AssetStatus.available;
    _condition = _existingItem?.condition ?? AssetCondition.good;
    _quantityController = TextEditingController(
      text: _existingItem?.quantity?.toString() ?? '0',
    );
    _minThresholdController = TextEditingController(
      text: _existingItem?.minThreshold?.toString() ?? '0',
    );
    _notesController = TextEditingController(text: _existingItem?.notes ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _minThresholdController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Editar Item' : 'Nuevo Item')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<ItemType>(
              initialValue: _type,
              decoration: const InputDecoration(
                labelText: 'Tipo',
                border: OutlineInputBorder(),
              ),
              items: ItemType.values
                  .map((t) => DropdownMenuItem(value: t, child: Text(t.label)))
                  .toList(),
              onChanged: isEditing
                  ? null
                  : (value) {
                      if (value != null) setState(() => _type = value);
                    },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Nombre requerido'
                  : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<Location>(
              initialValue: _location,
              decoration: const InputDecoration(
                labelText: 'Ubicación',
                border: OutlineInputBorder(),
              ),
              items: Location.values
                  .map((l) => DropdownMenuItem(value: l, child: Text(l.label)))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _location = value);
              },
            ),
            const SizedBox(height: 16),
            if (_type == ItemType.asset) ...[
              DropdownButtonFormField<AssetStatus>(
                initialValue: _status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                ),
                items: AssetStatus.values
                    .map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Row(
                          children: [
                            CircleAvatar(radius: 6, backgroundColor: s.color),
                            const SizedBox(width: 8),
                            Text(s.label),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _status = value);
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<AssetCondition>(
                initialValue: _condition,
                decoration: const InputDecoration(
                  labelText: 'Condición',
                  border: OutlineInputBorder(),
                ),
                items: AssetCondition.values
                    .map(
                      (c) => DropdownMenuItem(
                        value: c,
                        child: Row(
                          children: [
                            CircleAvatar(radius: 6, backgroundColor: c.color),
                            const SizedBox(width: 8),
                            Text(c.label),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _condition = value);
                },
              ),
            ],
            if (_type == ItemType.consumable) ...[
              TextFormField(
                controller: _quantityController,
                decoration: const InputDecoration(
                  labelText: 'Cantidad',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return null;
                  if (int.tryParse(value) == null) return 'Número inválido';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _minThresholdController,
                decoration: const InputDecoration(
                  labelText: 'Mínimo (threshold)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return null;
                  if (int.tryParse(value) == null) return 'Número inválido';
                  return null;
                },
              ),
            ],
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notas',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('Guardar')),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final repo = ref.read(itemRepositoryProvider);
    final item = Item(
      id: _existingItem?.id ?? 0,
      type: _type,
      name: _nameController.text.trim(),
      location: _location,
      status: _type == ItemType.asset ? _status : null,
      condition: _type == ItemType.asset ? _condition : null,
      quantity: _type == ItemType.consumable
          ? int.tryParse(_quantityController.text)
          : null,
      minThreshold: _type == ItemType.consumable
          ? int.tryParse(_minThresholdController.text)
          : null,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
      createdAt: _existingItem?.createdAt,
    );

    await repo.save(item);
    if (mounted) context.pop();
  }
}
