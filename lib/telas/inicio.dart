// Tela inicial (destaque + grade 2x2 + noticias).
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../cores.dart';
import '../links_privados.dart';
import 'fatos_ou_fakes.dart';
import 'glossario.dart';
import 'ilha.dart';
import 'inicio_antiga.dart';
import 'saberes.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

// TESTE DA TELA INICIAL: true = tela nova (destaque + grade), false = tela antiga.
const bool usarTelaInicialNova = true;

class _MainShellState extends State<MainShell> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: usarTelaInicialNova ? DashboardPageB() : DashboardPage());
  }
}

class DashboardPageB extends StatelessWidget {
  const DashboardPageB({super.key});

  static const _whatsGreen = Color(0xFF1FA855);
  static const _lilasClaro = Color(0xFFF3E8FA);
  static const _laranjaClaro = Color(0xFFFEF1DF);
  static const _laranjaEscuro = Color(0xFFB86A0C);

  Future<void> _abrir(String link) async {
    await launchUrl(Uri.parse(link), mode: LaunchMode.platformDefault);
  }

  void _push(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cabecalho compacto
            Container(
              width: double.infinity,
              color: AppColors.headerLavender,
              padding: EdgeInsets.fromLTRB(16, topPadding + 12, 16, 12),
              child: Row(children: [
                Image.asset('assets/images/logo.png', width: 48, height: 48, fit: BoxFit.contain),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 1.2),
                        children: [
                          TextSpan(text: 'COTIJUB', style: TextStyle(color: AppColors.primaryPurple)),
                          TextSpan(text: 'APP', style: TextStyle(color: AppColors.secondaryOrange)),
                        ],
                      ),
                    ),
                    const Text('Saúde & Comunidade', style: TextStyle(fontSize: 13, color: AppColors.textDark)),
                  ]),
                ),
              ]),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                // Destaque
                InkWell(
                  onTap: () => _abrir('https://www.instagram.com/p/DYxBELvEe6U/'),
                  borderRadius: BorderRadius.circular(16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      height: 150,
                      width: double.infinity,
                      child: Stack(fit: StackFit.expand, children: [
                        Image.asset('assets/images/coticast.png', fit: BoxFit.cover),
                        Container(color: AppColors.primaryPurple.withValues(alpha: 0.65)),
                        const Padding(
                          padding: EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text('DESTAQUE', style: TextStyle(color: AppColors.headerLavender, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                              SizedBox(height: 4),
                              Text('Coticast, um podcast para a Ilha de Cotijuba', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold, height: 1.25)),
                              SizedBox(height: 2),
                              Text('Toque para ouvir', style: TextStyle(color: Colors.white, fontSize: 12)),
                            ],
                          ),
                        ),
                      ]),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Grade 2x2
                Row(children: [
                  Expanded(child: _HomeTile(
                    label: 'Glossário', sub: 'Termos de saúde da ilha',
                    icon: FontAwesomeIcons.bookMedical,
                    bg: _lilasClaro, fg: AppColors.primaryPurple,
                    onTap: () => _push(context, const GlossarioPage()),
                  )),
                  const SizedBox(width: 10),
                  Expanded(child: _HomeTile(
                    label: 'Ilha de Cotijuba', sub: 'História e saúde',
                    icon: FontAwesomeIcons.umbrellaBeach,
                    bg: _laranjaClaro, fg: _laranjaEscuro,
                    onTap: () => _push(context, const IlhaPage()),
                  )),
                ]),
                const SizedBox(height: 10),
                Row(children: [
                  Expanded(child: _HomeTile(
                    label: 'Fatos ou Fakes', sub: 'Verifique antes de repassar',
                    icon: FontAwesomeIcons.magnifyingGlass,
                    bg: _laranjaClaro, fg: _laranjaEscuro,
                    onTap: () => _push(context, const FatosOuFakesPage()),
                  )),
                  const SizedBox(width: 10),
                  Expanded(child: _HomeTile(
                    label: 'Saberes Naturais', sub: 'Plantas e receitas',
                    icon: FontAwesomeIcons.leaf,
                    bg: _lilasClaro, fg: AppColors.primaryPurple,
                    onTap: () => _push(context, const SaberesNaturaisPage()),
                  )),
                ]),
                const SizedBox(height: 12),

                // Comunidade (WhatsApp)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _abrir(linkGrupoWhatsapp),
                    icon: const FaIcon(FontAwesomeIcons.whatsapp, size: 22),
                    label: const Text('Entrar na comunidade (WhatsApp)', style: TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _whatsGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 22),

                // Noticias
                const Text('Notícias Recentes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                const SizedBox(height: 12),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(child: _HomeNewsCard(
                    title: 'Workshop na fazendinha sobre atividade física na ilha',
                    imagePath: 'assets/images/sus.png',
                    onTap: () => _abrir('https://www.instagram.com/afirmasusbelem/'),
                  )),
                  const SizedBox(width: 10),
                  Expanded(child: _HomeNewsCard(
                    title: 'Canal AfirmaSUS Belém no YouTube',
                    imagePath: '',
                    // %C3%A9 = letra e com acento do endereco do canal
                    onTap: () => _abrir('https://www.youtube.com/@AfirmasusBel%C3%A9m'),
                  )),
                ]),
                const SizedBox(height: 24),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeTile extends StatelessWidget {
  const _HomeTile({required this.label, required this.sub, required this.icon, required this.bg, required this.fg, required this.onTap});
  final String label; final String sub; final FaIconData icon; final Color bg; final Color fg; final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 124,
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 46, height: 46,
              alignment: Alignment.center,
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: FaIcon(icon, color: fg, size: 22),
            ),
            const Spacer(),
            Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text(sub, style: const TextStyle(fontSize: 11, color: Colors.black54), maxLines: 1, overflow: TextOverflow.ellipsis),
          ]),
        ),
      ),
    );
  }
}

class _HomeNewsCard extends StatelessWidget {
  const _HomeNewsCard({required this.title, required this.imagePath, required this.onTap});
  final String title; final String imagePath; final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: imagePath.isNotEmpty
              ? Image.asset(imagePath, width: double.infinity, height: 90, fit: BoxFit.cover)
              : Container(
                  width: double.infinity, height: 90,
                  color: const Color(0xFFFF0000),
                  child: const Center(child: FaIcon(FontAwesomeIcons.youtube, color: Colors.white, size: 40)),
                ),
        ),
        const SizedBox(height: 6),
        Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textDark, height: 1.3), maxLines: 2, overflow: TextOverflow.ellipsis),
      ]),
    );
  }
}
