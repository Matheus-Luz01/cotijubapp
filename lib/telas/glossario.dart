// Tela do Glossario: busca, filtro por letra e lista de termos.
import 'package:flutter/material.dart';

import '../cores.dart';
import '../dados/glossario_dados.dart';
import '../utils.dart';

class GlossarioPage extends StatefulWidget {
  const GlossarioPage({super.key});
  @override
  State<GlossarioPage> createState() => _GlossarioPageState();
}

class _GlossarioPageState extends State<GlossarioPage> {
  final _ctrl = TextEditingController();
  String _query = '';
  String? _letra;

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  List<Map<String, String>> get _filtrados => glossarioTermos.where((t) {
    final termo = semAcento(t['termo']!);
    return termo.contains(semAcento(_query)) &&
        (_letra == null || termo.startsWith(semAcento(_letra!)));
  }).toList();

  List<String> get _letras => glossarioTermos.map((t) => semAcento(t['termo']![0]).toUpperCase()).toSet().toList()..sort();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Glossário de Saúde', style: TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.bold))),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(
            controller: _ctrl,
            onChanged: (v) => setState(() { _query = v; _letra = null; }),
            decoration: const InputDecoration(hintText: 'Buscar termo...', prefixIcon: Icon(Icons.search)),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(children: [
            _Chip(label: 'Todos', sel: _letra == null, onTap: () => setState(() => _letra = null)),
            ..._letras.map((l) => Padding(padding: const EdgeInsets.only(left: 8),
              child: _Chip(label: l, sel: _letra == l, onTap: () => setState(() => _letra = l)))),
          ]),
        ),
        const Divider(height: 1),
        Expanded(
          child: _filtrados.isEmpty
              ? const Center(child: Text('Nenhum termo encontrado.', style: TextStyle(color: Colors.grey)))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filtrados.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) {
                    final item = _filtrados[i];
                    return Card(elevation: 2, child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          const Icon(Icons.record_voice_over_rounded, size: 16, color: AppColors.primaryPurple),
                          const SizedBox(width: 6),
                          Expanded(child: Text(item['termo']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primaryPurple))),
                        ]),
                        const SizedBox(height: 6),
                        Text(item['definicao']!, style: const TextStyle(color: Colors.black87, fontSize: 14)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.secondaryOrange.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(children: [
                            const Icon(Icons.local_hospital_rounded, size: 14, color: AppColors.secondaryOrange),
                            const SizedBox(width: 6),
                            Expanded(child: Text('Termo médico: ${item['tecnico']!}',
                                style: const TextStyle(fontSize: 13, color: AppColors.secondaryOrange, fontWeight: FontWeight.w600))),
                          ]),
                        ),
                      ]),
                    ));
                  },
                ),
        ),
      ]),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.sel, required this.onTap});
  final String label; final bool sel; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: sel ? AppColors.primaryPurple : Colors.transparent,
        border: Border.all(color: sel ? AppColors.primaryPurple : Colors.grey.shade300),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: sel ? Colors.white : Colors.grey)),
    ),
  );
}
