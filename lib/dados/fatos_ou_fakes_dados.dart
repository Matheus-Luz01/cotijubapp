// Conteudo de Fatos ou Fakes: cada FatoFakeItem vira um card.

class FatoFakeItem {
  const FatoFakeItem({
    required this.tema,
    required this.pergunta,
    required this.isTrue,
    required this.explicacao,
    required this.fonte,
  });
  final String tema;
  final String pergunta;
  final bool isTrue;
  final String explicacao;
  final String fonte;
}

const fatoFakeItems = <FatoFakeItem>[
  // VACINAS
  FatoFakeItem(
    tema: 'Vacinas',
    pergunta: 'A vacina da gripe causa a doença.',
    isTrue: false,
    explicacao: 'A vacina contém vírus inativado ou fragmentos virais, portanto não é capaz de causar a doença. Após a vacinação é normal sentir leve dor no local ou mal-estar, que são sinais de que o organismo está respondendo e se protegendo.',
    fonte: 'Ministério da Saúde - Biblioteca Virtual em Saúde',
  ),
  FatoFakeItem(
    tema: 'Vacinas',
    pergunta: 'A vacinação é importante para a saúde de toda a comunidade.',
    isTrue: true,
    explicacao: 'A vacinação protege não apenas o indivíduo, mas toda a comunidade, especialmente pessoas que não podem se vacinar por razões médicas. É a principal forma de prevenção de doenças infecciosas graves.',
    fonte: 'Ministério da Saúde - Oito mitos e verdades sobre a vacinação',
  ),
  FatoFakeItem(
    tema: 'Vacinas',
    pergunta: 'Vacinas podem causar autismo em crianças.',
    isTrue: false,
    explicacao: 'Vários estudos científicos de grande escala já comprovaram que não existe qualquer relação entre vacinas e autismo. O estudo original que levantou essa hipótese foi refutado e retirado de circulação por fraude científica.',
    fonte: 'Ministério da Saúde / OMS',
  ),
  // PLANTAS MEDICINAIS
  FatoFakeItem(
    tema: 'Plantas Medicinais',
    pergunta: 'Plantas medicinais são totalmente inofensivas por serem naturais.',
    isTrue: false,
    explicacao: 'Plantas medicinais possuem compostos farmacológicos potentes. O preparo incorreto ou o consumo exagerado podem provocar efeitos colaterais indesejados, como toxicidade hepática, reações alérgicas e interações com medicamentos.',
    fonte: 'ANVISA - Orientações sobre o uso de fitoterápicos e plantas medicinais, 2022',
  ),
  FatoFakeItem(
    tema: 'Plantas Medicinais',
    pergunta: 'O óleo de andiroba pode ser ingerido para tratar inflamações internas.',
    isTrue: false,
    explicacao: 'O consumo oral do óleo de andiroba não é recomendado por especialistas. A ingestão pode causar dores estomacais, ardência e problemas no fígado. O uso correto é apenas externo (na pele), para inflamações e cicatrização.',
    fonte: 'Cartilha AfirmaSUS - UEPA/Ministério da Saúde',
  ),
  FatoFakeItem(
    tema: 'Plantas Medicinais',
    pergunta: 'A pata-de-vaca pode auxiliar no controle do diabetes.',
    isTrue: true,
    explicacao: 'Estudos comprovam que a pata-de-vaca possui atividade hipoglicêmica (reduz o açúcar no sangue) e pode ser usada como coadjuvante no tratamento do diabetes. Porém, não substitui medicamentos prescritos e deve ser usada com acompanhamento médico.',
    fonte: 'Cartilha AfirmaSUS - UEPA/Ministério da Saúde',
  ),
  FatoFakeItem(
    tema: 'Plantas Medicinais',
    pergunta: 'O SUS oferece práticas integrativas como chás e fitoterapia.',
    isTrue: true,
    explicacao: 'O Sistema Único de Saúde (SUS) oferece Práticas Integrativas e Complementares (PICs), incluindo fitoterapia, plantas medicinais, acupuntura e outras. Essas práticas são reconhecidas pelo Ministério da Saúde desde 2006.',
    fonte: 'Ministério da Saúde - Práticas integrativas e complementares, 2012',
  ),
  // MEDICAMENTOS
  FatoFakeItem(
    tema: 'Medicamentos',
    pergunta: 'Antibióticos curam gripe e resfriado.',
    isTrue: false,
    explicacao: 'Gripe e resfriado são causados por vírus, e antibióticos só combatem bactérias. O uso desnecessário de antibióticos causa resistência bacteriana, que é um grave problema de saúde pública. Nunca use antibióticos sem prescrição médica.',
    fonte: 'NAU - Antibióticos: mito ou verdade? / Ministério da Saúde',
  ),
  FatoFakeItem(
    tema: 'Medicamentos',
    pergunta: 'Remédios naturais nunca interagem com medicamentos químicos.',
    isTrue: false,
    explicacao: 'Muitas plantas medicinais podem interagir com medicamentos convencionais. Por exemplo, a pata-de-vaca pode potencializar o efeito de remédios para diabetes, causando hipoglicemia. Sempre informe seu médico sobre o uso de plantas medicinais.',
    fonte: 'ANVISA - Orientações sobre o uso de fitoterápicos, 2022',
  ),
  // GRIPE
  FatoFakeItem(
    tema: 'Gripe',
    pergunta: 'Beber água gelada após a refeição causa gripe.',
    isTrue: false,
    explicacao: 'Gripe é causada pelo vírus Influenza, e não pela temperatura da água. Esse é um dos mitos mais comuns sobre saúde. A temperatura dos alimentos e bebidas não tem relação com a transmissão de vírus respiratórios.',
    fonte: 'SPDM - Mitos e verdades sobre a gripe e o resfriado comum',
  ),
  FatoFakeItem(
    tema: 'Gripe',
    pergunta: 'Tomar vitamina C em dose alta previne a gripe.',
    isTrue: false,
    explicacao: 'Não há evidências científicas suficientes que comprovem que megadoses de vitamina C previnam a gripe. A melhor prevenção continua sendo a vacina anual, além de higiene das mãos e evitar contato com pessoas doentes.',
    fonte: 'Ministério da Saúde / SES-MG',
  ),
  FatoFakeItem(
    tema: 'Gripe',
    pergunta: 'A gripe pode ser mais perigosa do que o resfriado comum.',
    isTrue: true,
    explicacao: 'A gripe (causada pelo vírus Influenza) é geralmente mais intensa que o resfriado. Pode causar febre alta, dores musculares e complicações graves como pneumonia, especialmente em idosos, crianças e pessoas com doenças crônicas.',
    fonte: 'Ministério da Saúde',
  ),
];
