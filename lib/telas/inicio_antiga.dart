// Tela inicial antiga (grade de botoes coloridos). Fica guardada para comparacao.
// Para usar, mude usarTelaInicialNova para false em inicio.dart.
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../cores.dart';
import '../links_privados.dart';
import 'fatos_ou_fakes.dart';
import 'glossario.dart';
import 'ilha.dart';
import 'saberes.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CotijubHeader(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(text: 'COTIJUBAPP', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                        TextSpan(text: ' - Saúde & Comunidade', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: AppColors.textDark)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text('Dashboard', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  const SizedBox(height: 10),
                  _buildRow1(context),
                  const SizedBox(height: 8),
                  _buildRow2(context),
                  const SizedBox(height: 22),
                  const Text('Notícias Recentes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  const SizedBox(height: 12),
                  _NewsRowImage(
                    title: 'Workshop na fazendinha sobre atividade Física na ilha.',
                    subtitle: 'Evento especial na Ilha de Cotijuba',
                    imagePath: 'assets/images/sus.png',
                    onTap: () async {
                      final url = Uri.parse('https://www.instagram.com/afirmasusbelem/');
                      await launchUrl(url, mode: LaunchMode.platformDefault);
                    },
                  ),
                  const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
                  _NewsRowImage(
                    title: 'Coticast, um podcast para a Ilha de Cotijuba.',
                    subtitle: 'Ouça agora o nosso podcast',
                    imagePath: 'assets/images/coticast.png',
                    onTap: () async {
                      final url = Uri.parse('https://www.instagram.com/p/DYxBELvEe6U/');
                      await launchUrl(url, mode: LaunchMode.platformDefault);
                    },
                  ),
                  const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
                  _NewsRowImage(
                    title: 'Canal AfirmaSUS Belém no YouTube.',
                    subtitle: 'Assista aos nossos vídeos',
                    imagePath: '', // sem imagem: mostra o icone de video
                    onTap: () async {
                      // %C3%A9 = "e" com acento do endereco @AfirmasusBelem
                      final url = Uri.parse('https://www.youtube.com/@AfirmasusBel%C3%A9m');
                      await launchUrl(url, mode: LaunchMode.platformDefault);
                    },
                  ),
                  const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow1(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _DashBtn(
            label: 'Comunidade\n(WhatsApp)',
            icon: Icons.chat_bubble_outline_rounded,
            bgColor: AppColors.primaryPurple,
            onTap: () async {
              final url = Uri.parse(linkGrupoWhatsapp);
              await launchUrl(url, mode: LaunchMode.platformDefault);
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _DashBtn(
            label: 'Glossário Local\nde Saúde',
            icon: Icons.bookmark_border_rounded,
            bgColor: AppColors.secondaryOrange,
            onTap: () => _push(context, const GlossarioPage()),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _DashBtn(
            label: 'Ilha de Cotijuba\n(História & Saúde)',
            icon: Icons.map_outlined,
            bgColor: AppColors.secondaryOrange,
            onTap: () => _push(context, const IlhaPage()),
          ),
        ),
      ],
    );
  }

  Widget _buildRow2(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _DashBtn(
            label: 'Fatos ou Fakes\n(Verificação)',
            icon: Icons.gpp_maybe_outlined,
            bgColor: AppColors.secondaryOrange,
            onTap: () => _push(context, const FatosOuFakesPage()),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _DashBtn(
            label: 'Saberes\nNaturais',
            icon: Icons.local_florist_rounded,
            bgColor: AppColors.primaryPurple,
            onTap: () => _push(context, const SaberesNaturaisPage()),
          ),
        ),
      ],
    );
  }

  void _push(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }
}

// -----------------------------------------------------------------------------
// HEADER
// -----------------------------------------------------------------------------
class _CotijubHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      width: double.infinity,
      color: AppColors.headerLavender,
      padding: EdgeInsets.only(top: topPadding + 12, bottom: 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/logo.png', width: 90, height: 90, fit: BoxFit.contain),
          const SizedBox(height: 6),
          RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: 1.5),
              children: [
                TextSpan(text: 'COTIJUB', style: TextStyle(color: AppColors.primaryPurple)),
                TextSpan(text: 'APP', style: TextStyle(color: AppColors.secondaryOrange)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashBtn extends StatelessWidget {
  const _DashBtn({required this.label, required this.icon, required this.bgColor, required this.onTap});
  final String label; final IconData icon; final Color bgColor; final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 6),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: Colors.white, size: 38),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600, height: 1.35)),
        ]),
      ),
    );
  }
}

class _NewsRowImage extends StatelessWidget {
  const _NewsRowImage({required this.title, required this.subtitle, required this.imagePath, required this.onTap});
  final String title; final String subtitle; final String imagePath; final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: imagePath.isNotEmpty
                ? Image.asset(imagePath, width: 72, height: 54, fit: BoxFit.cover)
                : Container(
                    width: 72, height: 54,
                    color: const Color(0xFFFF0000),
                    child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 36),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark, height: 1.3), maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ])),
        ]),
      ),
    );
  }
}
