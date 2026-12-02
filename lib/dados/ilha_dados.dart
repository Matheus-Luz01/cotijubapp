// Conteudo da pagina Ilha de Cotijuba: cada IlhaLocal vira um card.
import 'package:flutter/material.dart';

class IlhaLocal {
  const IlhaLocal({
    required this.title,
    required this.subtitle,
    required this.filtro,
    required this.icon,
    required this.color,
    required this.sobre,
    this.comoVisitar = '',
    this.cuidados = '',
    this.emergencia = '',
    this.image = '',
    this.creditoFoto = '',
  });

  final String title;
  final String subtitle;
  final String filtro;
  final IconData icon;
  final Color color;
  final String sobre;
  final String comoVisitar;
  final String cuidados;
  final String emergencia;
  final String image; // caminho da foto em assets/images; vazio = usa o icone
  final String creditoFoto; // autor e licenca da foto
}

const ilhaLocais = <IlhaLocal>[
  IlhaLocal(
    title: 'Ruínas do Educandário',
    image: 'assets/images/educandario.jpg',
    creditoFoto: 'Foto: Lisa Cyr, CC BY 2.0, via Wikimedia Commons.',
    subtitle: 'Antiga prisão e reformatório. Caminhada histórica.',
    filtro: 'Pontos Históricos',
    icon: Icons.castle_rounded,
    color: Colors.blueGrey,
    sobre: 'Antiga prisão e reformatório que marcou a história da ilha. Ponto de referência para caminhadas históricas e reflexão sobre a memória coletiva da comunidade de Cotijuba.',
    comoVisitar: 'Acesso a pé ou de bicicleta pelas trilhas internas da ilha. Recomenda-se visita com guia local para aprender sobre a história do local.',
    cuidados: 'Usar calçado adequado para trilha. Levar água. Evitar visita em dias de chuva intensa. Respeitar o patrimônio histórico e não remover ou danificar as estruturas existentes.',
    emergencia: 'Em caso de acidente durante a trilha, os moradores locais podem auxiliar no acesso ao trapiche para saída da ilha.',
  ),
  IlhaLocal(
    title: 'Praia do Vai-Quem-Quer',
    image: 'assets/images/vai_quem_quer.jpg',
    creditoFoto: 'Foto: Jesushapinessedson, CC BY-SA 4.0, via Wikimedia Commons.',
    subtitle: 'Banho terapêutico. Acesso por trilha.',
    filtro: 'Trilhas de Saúde',
    icon: Icons.beach_access_rounded,
    color: Colors.blue,
    sobre: 'Local tradicional de banho e relaxamento da comunidade. O contato com a natureza e com as águas doces é visto pela comunidade como forma de aliviar o estresse e o cansaço do cotidiano.',
    comoVisitar: 'Acesso por trilha a partir do interior da ilha. Recomenda-se ir nas primeiras horas da manhã para aproveitar a tranquilidade. Leve água e protetor solar.',
    cuidados: 'Respeitar as correntes e as condições da maré. Não nadar sozinho. Crianças devem ser supervisionadas o tempo todo. Levar água potável e alimentos leves. Não deixar lixo no local.',
    emergencia: 'Em caso de afogamento ou emergência, acionar moradores locais imediatamente. O acesso à saúde se dá pelo trapiche e travessia até Icoaraci.',
  ),
  // Item vindo da antiga tela Cultura Regional
  IlhaLocal(
    title: 'Memórias da Ilha',
    image: 'assets/images/memorias.jpg',
    creditoFoto: 'Foto (praia em Cotijuba): Renato Cosentino, domínio público, via Wikimedia Commons.',
    subtitle: 'Histórias e saberes passados de geração em geração.',
    filtro: 'Histórias da Comunidade',
    icon: Icons.people,
    color: Colors.teal,
    sobre: 'Histórias e saberes passados de geração em geração pelos moradores da ilha. A memória cultural e o patrimônio imaterial de uma comunidade são fundamentais para sua identidade. Preserve e compartilhe os saberes ancestrais da Ilha de Cotijuba.',
  ),
];
