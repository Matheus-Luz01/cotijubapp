// Telas de Saberes Naturais: lista com busca e detalhe de cada item.
import 'package:flutter/material.dart';

import '../cores.dart';
import '../dados/saberes_dados.dart';
import '../utils.dart';

// -----------------------------------------------------------------------------
// SABERES NATURAIS - PAGINA PRINCIPAL
// -----------------------------------------------------------------------------
class SaberesNaturaisPage extends StatefulWidget {
  const SaberesNaturaisPage({super.key});
  @override
  State<SaberesNaturaisPage> createState() => _SaberesNaturaisPageState();
}

class _SaberesNaturaisPageState extends State<SaberesNaturaisPage> {
  final _ctrl = TextEditingController();
  String _query = '';
  int _catIndex = 0;

  static const _categorias = ['Todos', 'Plantas Tradicionais', 'Receitas Tradicionais'];

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  List<SaberItem> get _filtrados {
    final cat = _categorias[_catIndex];
    return saberesItems.where((i) {
      final matchCat = cat == 'Todos' || i.categoria == cat;
      final matchQuery = _query.isEmpty ||
          semAcento(i.nomePopular).contains(semAcento(_query)) ||
          semAcento(i.nomeCientifico).contains(semAcento(_query));
      return matchCat && matchQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saberes Naturais', style: TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.bold)),
      ),
      body: Column(children: [
        // Busca
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(
            controller: _ctrl,
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(
              hintText: 'Buscar planta ou receita...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),

        // Filtros de categoria
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(children: List.generate(_categorias.length, (i) => Padding(
            padding: EdgeInsets.only(right: i < _categorias.length - 1 ? 8 : 0),
            child: GestureDetector(
              onTap: () => setState(() => _catIndex = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: _catIndex == i ? AppColors.primaryPurple : Colors.transparent,
                  border: Border.all(color: _catIndex == i ? AppColors.primaryPurple : Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(_categorias[i], style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.bold,
                  color: _catIndex == i ? Colors.white : Colors.grey,
                )),
              ),
            ),
          ))),
        ),

        // Legenda de icones
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            _IconeLegenda(icon: Icons.people_alt_rounded, color: AppColors.primaryPurple, label: 'Tradicional'),
            _IconeLegenda(icon: Icons.science_rounded, color: Colors.green, label: 'Ciência'),
            _IconeLegenda(icon: Icons.warning_amber_rounded, color: Colors.orange, label: 'Atenção'),
            _IconeLegenda(icon: Icons.local_hospital_rounded, color: Colors.red, label: 'Procure med.'),
          ]),
        ),

        const Divider(height: 1),

        // Lista
        Expanded(
          child: _filtrados.isEmpty
              ? const Center(child: Text('Nenhum resultado encontrado.', style: TextStyle(color: Colors.grey)))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filtrados.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final item = _filtrados[i];
                    return GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(
                        builder: (_) => SaberDetailPage(item: item),
                      )),
                      child: Card(
                        elevation: 2,
                        child: Row(children: [
                          // Imagem ou icone
                          item.image.isNotEmpty
                              ? ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    bottomLeft: Radius.circular(12),
                                  ),
                                  child: Image.asset(item.image, width: 90, height: 90, fit: BoxFit.cover),
                                )
                              : Container(
                                  width: 90, height: 90,
                                  decoration: BoxDecoration(
                                    color: item.color.withValues(alpha: 0.15),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      bottomLeft: Radius.circular(12),
                                    ),
                                  ),
                                  child: Icon(item.icon, size: 40, color: item.color),
                                ),
                          // Texto
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                // Badge categoria
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryPurple.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(item.categoria,
                                    style: const TextStyle(fontSize: 10, color: AppColors.primaryPurple, fontWeight: FontWeight.bold)),
                                ),
                                const SizedBox(height: 4),
                                Text(item.nomePopular,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark)),
                                if (item.nomeCientifico.isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(item.nomeCientifico,
                                    style: const TextStyle(fontSize: 11, color: Colors.grey, fontStyle: FontStyle.italic),
                                    maxLines: 1, overflow: TextOverflow.ellipsis),
                                ],
                              ]),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(right: 10),
                            child: Icon(Icons.chevron_right_rounded, color: Colors.grey),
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

// Widget auxiliar para legenda
class _IconeLegenda extends StatelessWidget {
  const _IconeLegenda({required this.icon, required this.color, required this.label});
  final IconData icon; final Color color; final String label;
  @override
  Widget build(BuildContext context) => Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, color: color, size: 18),
    const SizedBox(height: 2),
    Text(label, style: TextStyle(fontSize: 9, color: color, fontWeight: FontWeight.bold)),
  ]);
}

// -----------------------------------------------------------------------------
// SABERES NATURAIS - TELA DE DETALHE
// -----------------------------------------------------------------------------
class SaberDetailPage extends StatelessWidget {
  const SaberDetailPage({super.key, required this.item});
  final SaberItem item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item.nomePopular,
          style: const TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          // Imagem ou icone no topo
          item.image.isNotEmpty
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(item.image, width: double.infinity, height: 200, fit: BoxFit.cover),
                )
              : Container(
                  width: double.infinity, height: 160,
                  decoration: BoxDecoration(
                    color: item.color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(item.icon, size: 80, color: item.color),
                ),
          const SizedBox(height: 16),

          // Credito da foto
          if (item.creditoFoto.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(item.creditoFoto, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ),
          // Nome e categoria
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.primaryPurple.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(item.categoria,
              style: const TextStyle(fontSize: 11, color: AppColors.primaryPurple, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 8),
          Text(item.nomePopular,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark)),
          if (item.nomeCientifico.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(item.nomeCientifico,
              style: const TextStyle(fontSize: 13, color: Colors.grey, fontStyle: FontStyle.italic)),
          ],
          const SizedBox(height: 16),

          // Uso Tradicional
          _SaberSecao(
            icon: Icons.people_alt_rounded,
            iconColor: AppColors.primaryPurple,
            bgColor: AppColors.headerLavender,
            titulo: 'Uso Tradicional pela Comunidade',
            conteudo: item.usoTradicional,
          ),

          // Evidencia Cientifica
          _SaberSecao(
            icon: Icons.science_rounded,
            iconColor: Colors.green.shade700,
            bgColor: const Color(0xFFE8F5E9),
            titulo: 'Evidência Científica',
            conteudo: item.evidenciaCientifica,
          ),

          // Modo de Preparo
          _SaberSecao(
            icon: Icons.local_cafe_rounded,
            iconColor: AppColors.secondaryOrange,
            bgColor: const Color(0xFFFFF8E1),
            titulo: 'Modo de Preparo',
            conteudo: item.modoPreparo,
          ),

          // Cuidados
          _SaberSecao(
            icon: Icons.warning_amber_rounded,
            iconColor: Colors.orange.shade700,
            bgColor: const Color(0xFFFFF3E0),
            titulo: 'Cuidados',
            conteudo: item.cuidados,
          ),

          // Contraindicacoes
          _SaberSecao(
            icon: Icons.block_rounded,
            iconColor: const Color(0xFFC62828),
            bgColor: const Color(0xFFFFEBEE),
            titulo: 'Contraindicações',
            conteudo: item.contraindicacoes,
          ),

          // Quando procurar atendimento
          _SaberSecao(
            icon: Icons.local_hospital_rounded,
            iconColor: Colors.red.shade800,
            bgColor: const Color(0xFFFFCDD2),
            titulo: 'Quando Procurar Atendimento Médico',
            conteudo: item.quandoProcurar,
          ),

          // Referencias
          _SaberSecao(
            icon: Icons.library_books_rounded,
            iconColor: Colors.grey,
            bgColor: const Color(0xFFF5F5F5),
            titulo: 'Referências',
            conteudo: item.referencias,
          ),

          // Aviso educativo
          Container(
            margin: const EdgeInsets.only(top: 6),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.secondaryOrange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.secondaryOrange.withValues(alpha: 0.3)),
            ),
            child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.info_outline_rounded, color: AppColors.secondaryOrange, size: 20),
              SizedBox(width: 8),
              Expanded(child: Text(
                'Este conteúdo tem caráter exclusivamente educativo. Nenhum remédio natural substitui o acompanhamento médico profissional. Em caso de dúvidas, procure a UBS de Cotijuba ou um profissional de saúde.',
                style: TextStyle(fontSize: 12, color: Colors.black87, height: 1.5),
              )),
            ]),
          ),

          const SizedBox(height: 24),
        ]),
      ),
    );
  }
}

class _SaberSecao extends StatelessWidget {
  const _SaberSecao({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.titulo,
    required this.conteudo,
  });
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String titulo;
  final String conteudo;

  @override
  Widget build(BuildContext context) {
    if (conteudo.isEmpty) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(icon, color: iconColor, size: 18),
          const SizedBox(width: 6),
          Expanded(child: Text(titulo,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: iconColor))),
        ]),
        const SizedBox(height: 8),
        Text(conteudo, style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.6)),
      ]),
    );
  }
}
