import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../providers/journal_provider.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final TextEditingController controller = TextEditingController();
  Timer? _saveTimer;
  String _statusMessage = '';
  String _lastSavedText = '';

  @override
  void initState() {
    super.initState();
    controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    _saveTimer?.cancel();
    if (controller.text.trim().isEmpty) {
      setState(() {
        _statusMessage = '';
      });
      return;
    }

    setState(() {
      _statusMessage = 'Escribe tu entrada para guardar automáticamente...';
    });

    _saveTimer = Timer(const Duration(seconds: 2), _saveDraft);
  }

  void _saveDraft() {
    final text = controller.text.trim();
    if (text.isEmpty || text == _lastSavedText) return;

    context.read<JournalProvider>().addEntry(text);
    _lastSavedText = text;

    setState(() {
      _statusMessage = 'Entrada guardada automáticamente ✅';
    });
  }

  void _saveNow() {
    _saveTimer?.cancel();
    _saveDraft();
  }

  @override
  void dispose() {
    _saveTimer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JournalProvider>(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(title: const Text('Mi diario personal')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: controller,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Escribe aquí cómo te sientes...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _statusMessage,
                    style: TextStyle(
                      color: _statusMessage.contains('guardada')
                          ? Colors.green.shade700
                          : Colors.grey.shade700,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _saveNow,
                          child: const Text('Guardar'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            controller.clear();
                            setState(() {
                              _statusMessage = '';
                            });
                          },
                          child: const Text('Limpiar'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Mis entradas',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
            Expanded(
              child: provider.entries.isEmpty
                  ? const Center(
                      child: Text('Aquí verás tus entradas guardadas.', style: TextStyle(fontSize: 14)),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: provider.entries.length,
                      itemBuilder: (_, index) {
                        final entry = provider.entries[index];
                        return Dismissible(
                          key: Key(entry.date.toIso8601String()),
                          background: Container(
                            color: Colors.red.shade300,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(Icons.delete, color: Colors.white),
                          ),
                          direction: DismissDirection.endToStart,
                          onDismissed: (_) => provider.deleteEntry(index),
                          child: Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              title: Text(entry.text, maxLines: 1, overflow: TextOverflow.ellipsis),
                              subtitle: Text(
                                DateFormat.yMMMMd('es').add_Hm().format(entry.date),
                                style: const TextStyle(fontSize: 12),
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline, size: 20),
                                onPressed: () => provider.deleteEntry(index),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
