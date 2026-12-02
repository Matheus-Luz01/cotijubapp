// Telas de Fatos ou Fakes: lista, detalhe do card e Sinais de Alerta.
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../cores.dart';
import '../dados/fatos_ou_fakes_dados.dart';
import '../utils.dart';

// -----------------------------------------------------------------------------
// FATOS OU FAKES - PAGINA PRINCIPAL
// -----------------------------------------------------------------------------
class FatosOuFakesPage extends StatefulWidget {
  const FatosOuFakesPage({super.key});
  @override
  State<FatosOuFakesPage> createState() => _FatosOuFakesPageState();
}

class _FatosOuFakesPageState extends State<FatosOuFakesPage> {
  final _ctrl = TextEditingController();
  String _query = '';
  int _temaIndex = 0;

  static const _temas = ['Todos', 'Vacinas', 'Plantas Medicinais', 'Medicamentos', 'Gripe'];

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  List<FatoFakeItem> get _filtrados {
    final tema = _temas[_temaIndex];
    return fatoFakeItems.where((i) {
      final matchTema = tema == 'Todos' || i.tema == tema;
      final matchQuery = _query.isEmpty || semAcento(i.pergunta).contains(semAcento(_query));
      return matchTema && matchQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fatos ou Fakes', style: TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.bold)),
      ),
      body: Column(children: [
        // Busca
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(
            controller: _ctrl,
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(hintText: 'Pesquisar mitos e verdades...', prefixIcon: Icon(Icons.search)),
          ),
        ),

        // Filtros de tema
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(children: List.generate(_temas.length, (i) => Padding(
            padding: EdgeInsets.only(right: i < _temas.length - 1 ? 8 : 0),
            child: GestureDetector(
              onTap: () => setState(() => _temaIndex = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: _temaIndex == i ? AppColors.primaryPurple : Colors.transparent,
                  border: Border.all(color: _temaIndex == i ? AppColors.primaryPurple : Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(_temas[i], style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.bold,
                  color: _temaIndex == i ? Colors.white : Colors.grey,
                )),
              ),
            ),
          ))),
        ),

        const Divider(height: 1),

        // Lista de cards
        Expanded(
          child: _filtrados.isEmpty
              ? const Center(child: Text('Nenhum resultado.', style: TextStyle(color: Colors.grey)))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    // Banner "Aprenda a identificar Fake News"
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SinaisAlertaPage())),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(children: [
                          const Icon(Icons.shield_rounded, color: Colors.white, size: 32),
                          const SizedBox(width: 12),
                          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Aprenda a identificar Fake News', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                            SizedBox(height: 2),
                            Text('5 sinais de alerta para informações falsas', style: TextStyle(color: Colors.white70, fontSize: 12)),
                          ])),
                          const Icon(Icons.chevron_right_rounded, color: Colors.white),
                        ]),
                      ),
                    ),

                    // Cards de Fato/Fake
                    ...List.generate(_filtrados.length, (i) {
                      final item = _filtrados[i];
                      final color = item.isTrue ? Colors.green.shade700 : const Color(0xFFC62828);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GestureDetector(
                          onTap: () => Navigator.push(context, MaterialPageRoute(
                            builder: (_) => FatoFakeDetailPage(item: item),
                          )),
                          child: Card(
                            elevation: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(children: [
                                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
                                    child: Text(
                                      item.isTrue ? 'FATO' : 'FAKE',
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 1),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(child: Text(item.pergunta,
                                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark, height: 1.4))),
                                ]),
                                const SizedBox(height: 10),
                                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.secondaryOrange.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(item.tema, style: const TextStyle(fontSize: 11, color: AppColors.secondaryOrange, fontWeight: FontWeight.bold)),
                                  ),
                                  const Text('Toque para saber mais', style: TextStyle(fontSize: 11, color: Colors.grey)),
                                ]),
                              ]),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
        ),
      ]),
    );
  }
}

// -----------------------------------------------------------------------------
// DETALHE DO FATO/FAKE
// -----------------------------------------------------------------------------
class FatoFakeDetailPage extends StatelessWidget {
  const FatoFakeDetailPage({super.key, required this.item});
  final FatoFakeItem item;

  @override
  Widget build(BuildContext context) {
    final color = item.isTrue ? Colors.green.shade700 : const Color(0xFFC62828);
    final bgColor = item.isTrue ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fatos ou Fakes', style: TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Tema
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.secondaryOrange.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(item.tema, style: const TextStyle(fontSize: 12, color: AppColors.secondaryOrange, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),

          // Pergunta
          Text(item.pergunta, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark, height: 1.4)),
          const SizedBox(height: 16),

          // Veredicto
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                child: Icon(item.isTrue ? Icons.check_rounded : Icons.close_rounded, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 12),
              Text(
                item.isTrue ? 'FATO' : 'FAKE',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: color, letterSpacing: 2),
              ),
            ]),
          ),
          const SizedBox(height: 16),

          // Explicacao
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.headerLavender,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [
                Icon(Icons.info_outline_rounded, color: AppColors.primaryPurple, size: 18),
                SizedBox(width: 6),
                Text('Explicação', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primaryPurple)),
              ]),
              const SizedBox(height: 8),
              Text(item.explicacao, style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.6)),
            ]),
          ),
          const SizedBox(height: 12),

          // Fonte
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(children: [
              const Icon(Icons.library_books_rounded, color: Colors.grey, size: 16),
              const SizedBox(width: 8),
              Expanded(child: Text('Fonte: ${item.fonte}',
                style: const TextStyle(fontSize: 12, color: Colors.grey, fontStyle: FontStyle.italic))),
            ]),
          ),
          const SizedBox(height: 24),
        ]),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// SINAIS DE ALERTA PARA FAKE NEWS
// -----------------------------------------------------------------------------
class SinaisAlertaPage extends StatelessWidget {
  const SinaisAlertaPage({super.key});

  static const _sinais = <Map<String, String>>[
    {
      'numero': '1',
      'titulo': 'Tom de Alarmismo ou Urgência Extrema',
      'descricao': 'Mensagens falsas costumam usar palavras como CUIDADO, PERIGO ou REPASSE URGENTE. Elas tentam apelar para o medo ou emoção para que você compartilhe sem pensar. Se o texto parece querer te assustar para uma ação imediata, desconfie.',
    },
    {
      'numero': '2',
      'titulo': 'Ausência de Fontes Oficiais ou Científicas',
      'descricao': 'Informações confiáveis sobre saúde geralmente citam órgãos como a Anvisa, o Ministério da Saúde, universidades ou instituições de pesquisa reconhecidas. Se o texto diz apenas "um grupo de pesquisadores" sem dar nomes verificáveis, a chance de ser falso é alta.',
    },
    {
      'numero': '3',
      'titulo': 'Erros de Escrita e Formatação Estranha',
      'descricao': 'Muitas notícias falsas apresentam erros gramaticais, excesso de letras maiúsculas e muitos pontos de exclamação. Textos oficiais e científicos passam por revisões e mantém um padrão profissional.',
    },
    {
      'numero': '4',
      'titulo': 'Promessas de Curas Milagrosas ou Fórmulas Mágicas',
      'descricao': 'Qualquer texto que prometa a cura de doenças graves de forma rápida e sem efeitos colaterais é suspeito. Toda substância, mesmo natural, possui dosagens específicas e contraindicações. Desconfie de soluções boas demais para serem verdade.',
    },
    {
      'numero': '5',
      'titulo': 'Pedido de Compartilhamento em Massa',
      'descricao': 'Se a mensagem termina pedindo para você enviar para todos os seus contatos ou grupos, isso é um sinal clássico de correntes. Informações de utilidade pública reais são divulgadas por canais oficiais e não dependem de correntes de WhatsApp.',
    },
  ];

  static final _sites = <Map<String, String>>[
    {'nome': 'Ministério da Saúde', 'url': 'https://www.gov.br/saude/pt-br/'},
    {'nome': 'G1 - Fato ou Fake', 'url': 'https://g1.globo.com/fato-ou-fake/'},
    {'nome': 'Portal Gov - Acesso a Informação', 'url': 'https://www.gov.br/acessoainformacao/pt-br'},
    {'nome': 'Justiça Eleitoral - Fato ou Boato', 'url': 'https://www.justicaeleitoral.jus.br/fato-ou-boato/'},
    {'nome': 'IBGE', 'url': 'https://www.ibge.gov.br/'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sinais de Alerta', style: TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Cabecalho
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.shield_rounded, color: Colors.white, size: 36),
              SizedBox(height: 8),
              Text('Como identificar informações falsas?',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text('Afinal, como verificar se uma informação é falsa ou verdadeira?',
                style: TextStyle(color: Colors.white70, fontSize: 12)),
            ]),
          ),
          const SizedBox(height: 20),

          // Sinais de alerta
          const Text('5 Sinais de Alerta', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
          const SizedBox(height: 12),

          ..._sinais.map((s) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2))],
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: 32, height: 32,
                decoration: const BoxDecoration(color: Color(0xFFC62828), shape: BoxShape.circle),
                child: Center(child: Text(s['numero']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14))),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s['titulo']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textDark)),
                const SizedBox(height: 4),
                Text(s['descricao']!, style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.5)),
              ])),
            ]),
          )),

          // Dica de ouro
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(top: 4, bottom: 20),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.secondaryOrange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.secondaryOrange.withValues(alpha: 0.3)),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(Icons.star_rounded, color: AppColors.secondaryOrange, size: 20),
                SizedBox(width: 6),
                Text('Dica de Ouro', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.secondaryOrange, fontSize: 14)),
              ]),
              SizedBox(height: 6),
              Text('Antes de repassar, faça uma busca rápida no Google com os termos principais da mensagem seguidos da palavra "falso" ou "boato". Sites de checagem costumam desmentir esses conteúdos em poucas horas.',
                style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.5)),
            ]),
          ),

          // Sites confiaveis
          const Text('Sites Confiáveis para Consultar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
          const SizedBox(height: 12),

          ..._sites.map((s) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GestureDetector(
              onTap: () async {
                final url = Uri.parse(s['url']!);
                await launchUrl(url, mode: LaunchMode.platformDefault);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primaryPurple.withValues(alpha: 0.2)),
                ),
                child: Row(children: [
                  const Icon(Icons.link_rounded, color: AppColors.primaryPurple, size: 20),
                  const SizedBox(width: 10),
                  Expanded(child: Text(s['nome']!, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primaryPurple, fontSize: 14))),
                  const Icon(Icons.open_in_new_rounded, color: Colors.grey, size: 16),
                ]),
              ),
            ),
          )),

          const SizedBox(height: 24),
        ]),
      ),
    );
  }
}
