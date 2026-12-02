// Telas da Ilha de Cotijuba: lista de locais e detalhe de cada local.
import 'package:flutter/material.dart';

import '../cores.dart';
import '../dados/ilha_dados.dart';
import '../utils.dart';

class IlhaPage extends StatefulWidget {
  const IlhaPage({super.key});
  @override
  State<IlhaPage> createState() => _IlhaPageState();
}

class _IlhaPageState extends State<IlhaPage> {
  final _ctrl = TextEditingController();
  String _query = '';
  String _filtro = 'Todos';

  static const _filtros = ['Todos', 'Pontos Históricos', 'Trilhas de Saúde', 'Histórias da Comunidade'];

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  List<IlhaLocal> get _filtrados => ilhaLocais.where((l) =>
    (_filtro == 'Todos' || l.filtro == _filtro) &&
    (_query.isEmpty ||
        semAcento(l.title).contains(semAcento(_query)) ||
        semAcento(l.subtitle).contains(semAcento(_query)))
  ).toList();

  @override
  Widget build(BuildContext context) {
    final locais = _filtrados;
    return Scaffold(
      appBar: AppBar(title: const Text('Ilha de Cotijuba', style: TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.bold))),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(controller: _ctrl, onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(hintText: 'Pesquisar locais...', prefixIcon: Icon(Icons.search))),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(children: [
            for (final f in _filtros)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _filtro = f),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: _filtro == f ? AppColors.primaryPurple : Colors.transparent,
                      border: Border.all(color: AppColors.primaryPurple),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(f, style: TextStyle(
                      color: _filtro == f ? Colors.white : AppColors.primaryPurple,
                      fontWeight: _filtro == f ? FontWeight.bold : FontWeight.normal,
                    )),
                  ),
                ),
              ),
          ]),
        ),
        Expanded(
          child: locais.isEmpty
              ? const Center(child: Text('Nenhum local encontrado.', style: TextStyle(color: Colors.grey)))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: locais.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final local = locais[i];
                    return Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => Navigator.push(context,
                            MaterialPageRoute(builder: (_) => IlhaDetailPage(local: local))),
                        child: Row(children: [
                          Container(
                            width: 90, height: 90, margin: const EdgeInsets.all(4),
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              color: local.color.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: local.image.isNotEmpty
                                ? Image.asset(local.image, fit: BoxFit.cover)
                                : Icon(local.icon, size: 40, color: local.color),
                          ),
                          Expanded(child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(local.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 4),
                              Text(local.subtitle, style: const TextStyle(color: Colors.black87, fontSize: 13)),
                              const SizedBox(height: 6),
                              Text(local.filtro, style: const TextStyle(color: AppColors.primaryPurple, fontSize: 12, fontWeight: FontWeight.w600)),
                            ]),
                          )),
                          const Padding(
                            padding: EdgeInsets.only(right: 8),
                            child: Icon(Icons.chevron_right, color: Colors.grey),
                          ),
                        ]),
                      ),
                    );
                  },
                ),
        ),
      ]),
    );
  }
}

class IlhaDetailPage extends StatelessWidget {
  const IlhaDetailPage({super.key, required this.local});
  final IlhaLocal local;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(local.title, style: const TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (local.image.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(local.image, width: double.infinity, height: 200, fit: BoxFit.cover),
              )
            else
              Container(
                width: double.infinity,
                height: 160,
                decoration: BoxDecoration(
                  color: local.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(local.icon, size: 80, color: local.color),
              ),
            if (local.creditoFoto.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(local.creditoFoto, style: const TextStyle(fontSize: 10, color: Colors.grey)),
              ),
            const SizedBox(height: 12),
            Text(local.filtro, style: const TextStyle(color: AppColors.primaryPurple, fontSize: 13, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            _SecaoDetalhe(
              icon: Icons.menu_book_rounded,
              iconColor: AppColors.primaryPurple,
              bgColor: AppColors.headerLavender,
              title: 'Sobre o Local',
              content: local.sobre,
            ),
            if (local.comoVisitar.isNotEmpty) ...[
              const SizedBox(height: 12),
              _SecaoDetalhe(
                icon: Icons.directions_walk_rounded,
                iconColor: Colors.green.shade700,
                bgColor: const Color(0xFFE8F5E9),
                title: 'Como Visitar',
                content: local.comoVisitar,
              ),
            ],
            if (local.cuidados.isNotEmpty) ...[
              const SizedBox(height: 12),
              _SecaoDetalhe(
                icon: Icons.health_and_safety_rounded,
                iconColor: AppColors.secondaryOrange,
                bgColor: const Color(0xFFFFF3E0),
                title: 'Cuidados',
                content: local.cuidados,
              ),
            ],
            if (local.emergencia.isNotEmpty) ...[
              const SizedBox(height: 12),
              _SecaoDetalhe(
                icon: Icons.local_hospital_rounded,
                iconColor: Colors.red.shade700,
                bgColor: const Color(0xFFFFEBEE),
                title: 'Em Caso de Emergência',
                content: local.emergencia,
              ),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SecaoDetalhe extends StatelessWidget {
  const _SecaoDetalhe({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.title,
    required this.content,
  });

  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: iconColor))),
          ]),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.5)),
        ],
      ),
    );
  }
}
