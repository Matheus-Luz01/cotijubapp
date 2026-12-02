# COTIJUBAPP — Saúde & Comunidade

Aplicativo multiplataforma em **Flutter/Dart** voltado à saúde e à comunidade da **Ilha de Cotijuba** (Belém-PA), desenvolvido no âmbito do projeto **AfirmaSUS** (UEPA).

> O conteúdo de saúde do app está em revisão pela equipe do projeto e não substitui orientação de profissionais de saúde.

## Telas

- **Início** — destaques, notícias do projeto e o Coticast (podcast da ilha).
- **Ilha** — pontos e lugares de Cotijuba.
- **Saberes** — saberes tradicionais e plantas medicinais.
- **Fatos ou Fakes** — mitos e verdades sobre saúde.
- **Glossário** — termos de saúde explicados de forma simples.

## Organização do código

```
lib/
├── main.dart        # ponto de entrada e navegação
├── telas/           # uma tela por arquivo (interface)
├── dados/           # textos e conteúdo de cada tela
├── cores.dart       # paleta de cores do app
└── utils.dart       # funções auxiliares (ex.: abrir links)
```

O conteúdo fica separado das telas (`lib/dados`) para que a equipe de saúde possa revisar os textos sem mexer na interface.

## Tecnologias

- Flutter / Dart
- [url_launcher](https://pub.dev/packages/url_launcher) — abrir links externos
- [font_awesome_flutter](https://pub.dev/packages/font_awesome_flutter) — ícones

## Como rodar

Pré-requisito: [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado.

1. Crie o arquivo de links privados (ele não fica no repositório):

   ```bash
   cp lib/links_privados.exemplo.dart lib/links_privados.dart
   ```

   e troque o link de exemplo pelo convite real do grupo.

2. Instale as dependências e rode:

   ```bash
   flutter pub get
   flutter run            # escolha o dispositivo (Android, Windows, web...)
   ```

## Imagens

As fotos usadas no app têm licença livre (Wikimedia Commons) e os créditos aparecem no próprio aplicativo, junto de cada imagem.

## Autor

Matheus Luz — estudante de Engenharia de Software (UEPA).
