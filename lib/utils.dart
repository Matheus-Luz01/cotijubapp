// Funcoes de apoio usadas por mais de uma tela.

// Deixa o texto em minusculas e sem acentos, para a busca achar "cha" em "Chá".
String semAcento(String texto) {
  const comAcento = 'áàâãäéèêëíìîïóòôõöúùûüç';
  const semAcentos = 'aaaaaeeeeiiiiooooouuuuc';
  final buffer = StringBuffer();
  for (final letra in texto.toLowerCase().split('')) {
    final i = comAcento.indexOf(letra);
    buffer.write(i >= 0 ? semAcentos[i] : letra);
  }
  return buffer.toString();
}
