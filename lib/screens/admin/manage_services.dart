import 'package:flutter/material.dart';
import '../../models/service_model.dart';
import '../../services/service_service.dart';
import '../../utils/service_icons.dart';

class ManageServices extends StatefulWidget {
  const ManageServices({super.key});
  @override
  State<ManageServices> createState() => _ManageServicesState();
}

class _ManageServicesState extends State<ManageServices> {
  List<ServiceModel> _list = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await ServiceService.getServices();
    if (!mounted) return;
    setState(() => _list = s);
  }

  Future<void> _addDialog() async {
    final nameEn = TextEditingController();
    final nameTa = TextEditingController();
    String icon = 'extra';

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Service'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameEn,
              decoration: const InputDecoration(labelText: 'Name (English)'),
            ),
            TextField(
              controller: nameTa,
              decoration: const InputDecoration(labelText: 'Name (Tamil)'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: icon,
              items: ['fan', 'ac', 'fridge', 'induction', 'ro', 'extra']
                  .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                  .toList(),
              onChanged: (v) => icon = v!,
              decoration: const InputDecoration(labelText: 'Icon'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (nameEn.text.isEmpty) return;
              await ServiceService.addService(ServiceModel(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                nameEn: nameEn.text.trim(),
                nameTa: nameTa.text.trim().isEmpty
                    ? nameEn.text.trim()
                    : nameTa.text.trim(),
                icon: icon,
                isCustom: true,
              ));
              if (!mounted) return;
              Navigator.pop(context);
              _load();
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Services')),
      floatingActionButton: FloatingActionButton(
        onPressed: _addDialog,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: _list.length,
        itemBuilder: (_, i) {
          final s = _list[i];
          return Card(
            child: ListTile(
              leading: Icon(ServiceIcons.get(s.icon)),
              title: Text(s.nameEn),
              subtitle: Text(s.nameTa),
              trailing: s.isCustom
                  ? IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await ServiceService.deleteService(s.id);
                        _load();
                      },
                    )
                  : const Text('default',
                      style: TextStyle(fontSize: 10, color: Colors.grey)),
            ),
          );
        },
      ),
    );
  }
}
