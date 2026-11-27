// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Códice';

  @override
  String get codyTitle => 'Cody';

  @override
  String get codySubtitle => 'Encontre novas histórias deslizando';

  @override
  String get publish => 'Publicar';

  @override
  String get selectStoryOptional => '1. Selecione História (opcional)';

  @override
  String get noStoryNeeded =>
      'Você não precisa vincular sua postagem a uma história.';

  @override
  String get independentPost => 'Postagem Independente';

  @override
  String get selectColor => 'Selecione a cor';

  @override
  String get sendMessage => 'Enviar como mensagem';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nEu descobri esse ótimo Cody no app Codex! ✨\nBaixe agora: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Criar Cody';

  @override
  String get livePreview => 'PRÉVIA AO VIVO';

  @override
  String get quoteHint => 'Escreva aqui uma frase marcante...';

  @override
  String get gradientPresets => 'Predefinições de gradiente';

  @override
  String get codySuccess => 'Cody adicionado com sucesso! 🎉';

  @override
  String get codyEmpty => 'Nenhum Cody ainda.';

  @override
  String get saved => 'Salvo';

  @override
  String get savedTeasersSubtitle => 'Suas postagens salvas';

  @override
  String get noSavedTeasers => 'Você ainda não salvou nenhuma postagem.';

  @override
  String get readingList => 'MINHA LISTA DE LEITURA';

  @override
  String get premiumMembership => 'Assinatura Premium';

  @override
  String get premiumBenefit => 'Leitura e escrita ilimitadas';

  @override
  String get readingHistory => 'História de leitura';

  @override
  String get coinStore => 'Loja de moedas';

  @override
  String get dayMode => 'Modo Diurno';

  @override
  String get nightMode => 'Modo noturno';

  @override
  String get helpSupport => 'Ajuda e suporte';

  @override
  String get shareApp => 'Compartilhar aplicativo';

  @override
  String get viewProfile => 'Ir para Perfil';

  @override
  String get shareAppText =>
      'Codex - plataforma de leitura e escrita de histórias\n\nDescubra milhares de histórias, escreva a sua!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Explorar';

  @override
  String get noDiscoverContent => 'Nenhum conteúdo para descobrir ainda.';

  @override
  String sharedTeaser(String title) {
    return 'Compartilhou um Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Enviado para $name';
  }

  @override
  String get sendToFriend => 'Enviar para um amigo';

  @override
  String get searchFriend => 'Procure amigos...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Excluir';

  @override
  String error(String errorMessage) {
    return 'Erro: $errorMessage';
  }

  @override
  String get loading => 'Carregando...';

  @override
  String get trendingStories => 'Histórias em Alta 🔥';

  @override
  String get bestOfWeek => 'Melhores da Semana';

  @override
  String get bestOfWeekDesc => 'As mais lidas desta semana';

  @override
  String get hiddenGems => 'Relíquias Escondidas';

  @override
  String get hiddenGemsDesc => 'Obras-primas esperando para serem descobertas';

  @override
  String get shortAndSweet => 'Curtas e Boas';

  @override
  String get shortAndSweetDesc =>
      'Histórias que você pode terminar de uma vez só';

  @override
  String get featuredCollections => 'Coleções em Destaque';

  @override
  String get freshAuthors => 'NOVOS AUTORES 🌟';

  @override
  String get waitingToBeDiscovered => 'AGUARDANDO DESCOBERTA 💎';

  @override
  String get whatsYourMood => 'Qual é o seu humor?';

  @override
  String get moodSad => 'Triste';

  @override
  String get moodExciting => 'Emocionante';

  @override
  String get moodRomantic => 'Romântico';

  @override
  String get moodScary => 'Assustador';

  @override
  String get moodRelaxing => 'Relaxante';

  @override
  String get moodMysterious => 'Misterioso';

  @override
  String get moodFunny => 'Engraçado';

  @override
  String get processing => 'Processando...';

  @override
  String get save => 'Salvar';

  @override
  String get update => 'Atualizar';

  @override
  String get add => 'Adicionar';

  @override
  String get close => 'Fechar';

  @override
  String get send => 'Enviar';

  @override
  String get share => 'Compartilhar';

  @override
  String get message => 'Mensagem';

  @override
  String get linkCopied => 'Link copiado para a área de transferência';

  @override
  String get edit => 'Editar';

  @override
  String get remove => 'Remover';

  @override
  String get unknown => 'Desconhecido';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Rejeitar';

  @override
  String get pay => 'Pagar';

  @override
  String get price => 'Preço';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get all => 'Tudo';

  @override
  String loginFailed(String error) {
    return 'Falha no login: $error';
  }

  @override
  String generalError(String message) {
    return 'Erro Geral: $message';
  }

  @override
  String get googleUser => 'Usuário Google';

  @override
  String get defaultBioReader => 'Olá, sou um novo leitor!';

  @override
  String get defaultBioWriter => 'Olá, sou un novo escritor!';

  @override
  String get fillAllFields => 'Por favor, preencha todos os campos.';

  @override
  String get ageRestrictionError =>
      'Você deve ter pelo menos 13 anos para usar o aplicativo.';

  @override
  String get unknownError => 'Ocorreu um erro, por favor tente novamente.';

  @override
  String get login => 'Entrar';

  @override
  String get signup => 'Cadastrar-se';

  @override
  String get email => 'E-mail';

  @override
  String get invalidEmail => 'Você inseriu um endereço de e-mail inválido.';

  @override
  String get username => 'Nome de usuário';

  @override
  String get usernameHint => 'Ex: devorador_de_livros';

  @override
  String get usernameLengthError => 'Pelo menos 4 caracteres.';

  @override
  String get usernameSpaceError => 'Não pode conter espaços.';

  @override
  String get password => 'Senha';

  @override
  String get passwordLengthError => 'Pelo menos 6 caracteres.';

  @override
  String get gender => 'Gênero';

  @override
  String get female => 'Feminino';

  @override
  String get male => 'Masculino';

  @override
  String get preferNotToSay => 'Prefiro não dizer';

  @override
  String get birthDate => 'Data de Nascimento';

  @override
  String get select => 'Selecionar';

  @override
  String get or => 'ou';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Não tem uma conta? Cadastre-se';

  @override
  String get haveAccountLogin => 'Já tem uma conta? Entrar';

  @override
  String get oneLastStep => 'Falta apenas um passo! 🎉';

  @override
  String get completeInfoToContinue =>
      'Complete suas informações para continuar.';

  @override
  String get chooseUsername => 'Escolha um Nome de Usuário';

  @override
  String get completeRegistration => 'Concluir Cadastro';

  @override
  String get loginNeededTitle => 'Login obrigatório';

  @override
  String get loginNeededSubtitle =>
      'Você precisa fazer login para realizar esta ação.';

  @override
  String get signInWithGoogle => 'Faça login com o Google';

  @override
  String get signInWithApple => 'Faça login com a Apple';

  @override
  String get otherLoginOptions => 'Outras opções de login';

  @override
  String get writerPortal => 'Portal do Escritor';

  @override
  String get continuingStories => 'EM ANDAMENTO';

  @override
  String get completedStories => 'CONCLUÍDAS';

  @override
  String get saving => 'SALVANDO...';

  @override
  String get storyPublished => 'HISTÓRIA PUBLICADA!';

  @override
  String get draftCreated => 'RASCUNHO CRIADO!';

  @override
  String get writeNewStory => 'ESCREVER NOVA HISTÓRIA';

  @override
  String get noCompletedStories => 'Nenhuma história concluída encontrada.';

  @override
  String get noStoriesYet => 'Ainda não há histórias.';

  @override
  String get untitled => 'Sem título';

  @override
  String get draft => 'Rascunho';

  @override
  String get createNewStory => 'Criar Nova História';

  @override
  String get create => 'Criar';

  @override
  String get selectCover => 'SELECIONAR CAPA';

  @override
  String get storyTitleLabel => 'TÍTULO DA HISTÓRIA (ASSUNTO)';

  @override
  String get categoriesLabel => 'CATEGORIAS (APENAS 1 SELEÇÃO)';

  @override
  String get selectCategory => 'POR FAVOR SELECIONE UMA CATEGORIA';

  @override
  String get selectCategorySingle => 'SELECIONAR CATEGORIA (APENAS 1)';

  @override
  String get heroes => 'HERÓIS';

  @override
  String get addCharacterName => 'ADICIONAR NOME DO PERSONAGEM';

  @override
  String get targetAudience => 'PÚBLICO-ALVO';

  @override
  String get adultLabel => 'ADULTO (+18)';

  @override
  String get descriptionIntro => 'DESCRIÇÃO / INTRODUÇÃO';

  @override
  String get writeIntroWithAI => 'Escrever Intro com IA';

  @override
  String get summaryHint =>
      'Escreva uma introdução ou resumo que atraia os leitores...';

  @override
  String get addTagHint => 'Adicionar Tag (com Enter)';

  @override
  String get copyrights => 'DIREITOS AUTORAIS';

  @override
  String get copyrightType => 'TIPO DE DIREITOS';

  @override
  String get allRightsReserved => 'Todos os Direitos Reservados';

  @override
  String get allRightsReservedDesc =>
      'O autor detém todos os direitos desta obra. Nenhuma parte dele pode ser reproduzida sem permissão.';

  @override
  String get publicDomain => 'Domínio público';

  @override
  String get publicDomainDesc =>
      'Este trabalho está livre de restrições de direitos autorais. Qualquer pessoa pode usá-lo, modificá-lo e distribuí-lo.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Atribuição)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Outros podem compartilhar e adaptar este trabalho, desde que dêem o devido crédito ao autor.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (não comercial)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Outros podem compartilhar e adaptar este trabalho apenas para fins não comerciais, com crédito.';

  @override
  String get copyrightAccept =>
      'Li as regras de direitos autorais e aceito que minha história é original.';

  @override
  String get aiRequirementWarning =>
      'Para a IA, insira Título, Categoria e pelo menos um Personagem.';

  @override
  String get aiGenerating => 'IA escrevendo a introdução da história... 🤖';

  @override
  String get introCreated => 'Introdução criada! ✨';

  @override
  String get aiNoResponse => 'A IA não conseguiu responder.';

  @override
  String get draftManagement => 'GESTÃO DE RASCUNHOS';

  @override
  String get published => 'PUBLICADO';

  @override
  String get completed => 'CONCLUÍDO';

  @override
  String get storyCompletedMsg =>
      'A história será marcada como CONCLUÍDA.\nIsso indica que a história terminou e não haverá novos capítulos.\n\nA história será movida para a aba \'Concluídas\'.';

  @override
  String get storyContinuingMsg =>
      'A história será marcada como EM ANDAMENTO novamente e movida para a aba \'Em Andamento\'.';

  @override
  String get completeStoryQuestion => 'Concluir História?';

  @override
  String get continueStoryQuestion => 'Continuar?';

  @override
  String get storyCompletedSuccess => 'História concluída! 🎉';

  @override
  String get storyReactivated => 'História reativada.';

  @override
  String get editStoryDetails => 'EDITAR DETALHES DA HISTÓRIA';

  @override
  String get isStoryPaidQuestion => 'Esta história será paga?';

  @override
  String get publishing => 'Publicando...';

  @override
  String get storyPublishedSuccess => 'História Publicada!';

  @override
  String get chapterUpdated => 'Capítulo atualizado!';

  @override
  String get chapterAdded => 'Capítulo Adicionado';

  @override
  String get wordCountBonus => '🌟 mais de 1000 palavras! Pontos ganhos.';

  @override
  String get chapterDeleted => 'Capítulo excluído.';

  @override
  String get deleteStoryQuestion => 'EXCLUIR HISTÓRIA?';

  @override
  String get deleteStoryWarning =>
      'Esta ação não pode ser desfeita.\n\n- A história será excluída do banco de dados.\n- Todos os capítulos serão excluídos.\n- Será removida da biblioteca dos leitores.\n\nTem certeza?';

  @override
  String get yesDelete => 'SIM, EXCLUIR';

  @override
  String get generalStats => 'ESTATÍSTICAS GERAIS';

  @override
  String get totalWords => 'TOTAL DE PALAVRAS';

  @override
  String get totalComments => 'TOTAL DE COMENTÁRIOS';

  @override
  String get totalLikes => 'TOTAL DE CURTIDAS';

  @override
  String get readDuration => 'TEMPO DE LEITURA';

  @override
  String get chapterInteractionAnalysis => 'ANÁLISE DE INTERAÇÃO DO CAPÍTULO';

  @override
  String get mostRatedChapter => 'CAPÍTULO MAIS AVALIADO';

  @override
  String get mostCommentedChapter => 'CAPÍTULO MAIS COMENTADO';

  @override
  String get scopeAnalysis => 'ANÁLISE DE ESCOPO';

  @override
  String get longestChapter => 'CAPÍTULO MAIS LONGO';

  @override
  String get shortestChapter => 'CAPÍTULO MAIS CURTO';

  @override
  String get noData => 'Sem Dados';

  @override
  String get noChaptersAdded => 'AINDA NÃO HÁ CAPÍTULOS ADICIONADOS.';

  @override
  String get scheduled => 'AGENDADO';

  @override
  String get publishToAddChapters =>
      'PUBLIQUE A HISTÓRIA PRIMEIRO PARA ADICIONAR CAPÍTULOS.';

  @override
  String get writeNewChapter => 'ESCREVER NOVO CAPÍTULO';

  @override
  String get untitledChapter => 'Capítulo sem Título';

  @override
  String get editorLoadError => 'Erro ao carregar o editor';

  @override
  String get chapterUpper => 'CAPÍTULO';

  @override
  String get aiWriterAssistant => '✨ Assistente de Escrita IA';

  @override
  String get continueStory => 'Continuar História';

  @override
  String get aiContinueDesc =>
      'Escreve analisando também os capítulos anteriores.';

  @override
  String get createDraftScene => 'Criar Rascunho / Cena';

  @override
  String get aiDraftDesc =>
      'Faça a IA escrever uma cena fornecendo o assunto e personagens.';

  @override
  String get fixGrammar => 'Corrigir Gramática e Estilo';

  @override
  String get aiFixDesc => 'Edita o texto existente.';

  @override
  String get sceneCreator => 'Criador de Cenas';

  @override
  String get sceneTopic => 'Assunto da Cena / Evento';

  @override
  String get sceneTopicHint => 'Ex: Ahmet encontra um baú antigo...';

  @override
  String get sceneCharacters => 'Personagens na Cena';

  @override
  String get sceneCharactersHint => 'Ex: Ahmet, Ayşe...';

  @override
  String get aiReadingHistory =>
      'Lendo capítulos anteriores e continuando... 📖';

  @override
  String get storyContinued => 'História continuada! ✨';

  @override
  String get turkish => 'Turco';

  @override
  String get english => 'Inglês';

  @override
  String get russian => 'Russo';

  @override
  String get german => 'Alemão';

  @override
  String get french => 'Francês';

  @override
  String get spanish => 'Espanhol';

  @override
  String get italian => 'Italiano';

  @override
  String get aiThinking => 'IA pensando... 🤖';

  @override
  String get added => 'Adicionado';

  @override
  String get aiResults => 'Resultados da IA';

  @override
  String get publishingOptions => 'Opções de Publicação';

  @override
  String get publishNow => 'Publicar Agora';

  @override
  String get publishNowDesc =>
      'O capítulo ficará visível instantaneamente para os leitores.';

  @override
  String get schedulePublish => 'Agendar Publicação';

  @override
  String get schedulePublishDesc => 'Selecione a data e hora deslizando.';

  @override
  String get selectDate => 'Selecionar Data';

  @override
  String get deleteChapter => 'Excluir Capítulo';

  @override
  String get deleteChapterConfirm =>
      'Este capítulo será excluído permanentemente. Tem certeza?';

  @override
  String get draftSaved => 'Rascunho salvo.';

  @override
  String get editChapter => 'Editar Capítulo';

  @override
  String get newChapter => 'Novo Capítulo';

  @override
  String get chapterTitleLabel => 'Título do Capítulo';

  @override
  String wordCount(int count) {
    return 'Contagem de Palavras: $count';
  }

  @override
  String get attention => 'ATENÇÃO!';

  @override
  String get seederWarning =>
      'Esta operação adicionará 50 usuários e centenas de histórias ao banco de dados. Continuar?';

  @override
  String get seederSuccess => 'Dados de teste criados com sucesso!';

  @override
  String get fixingData => 'Reparando dados... Por favor, aguarde.';

  @override
  String get dataFixed =>
      'Dados reparados com sucesso! Agora você pode pesquisar.';

  @override
  String get logoUpdated => 'LOGO ATUALIZADA!';

  @override
  String get logoReset => 'REVERTIDO PARA LOGO PADRÃO.';

  @override
  String get paymentSuccess => 'PAGAMENTO REALIZADO COM SUCESSO.';

  @override
  String get requestRejected => 'SOLICITAÇÃO REJEITADA';

  @override
  String get userVerified => 'USUÁRIO VERIFICADO! SELO AZUL CONCEDIDO.';

  @override
  String get featuredLimitError =>
      'VOCÊ PODE COLOCAR NO MÁXIMO 5 LIVROS NA VITRINE.';

  @override
  String get addedToFeatured => 'LIVRO ADICIONADO À VITRINE!';

  @override
  String get removedFromFeatured => 'LIVRO REMOVIDO DA VITRINE!';

  @override
  String get addNewPackage => 'ADICIONAR NOVO PACOTE';

  @override
  String get editPackage => 'EDITAR PACOTE';

  @override
  String get coinAmountHint => 'QUANTIDADE DE COINS (EX: 100)';

  @override
  String get priceHint => 'PREÇO (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'Confirmação de Exclusão';

  @override
  String get packageDeleteWarning => 'ESTE PACOTE SERÁ REMOVIDO DA LOJA.';

  @override
  String get adminPanel => 'PAINEL DO ADMINISTRADOR';

  @override
  String get dashboard => 'RESUMO';

  @override
  String get sales => 'VENDAS';

  @override
  String get payments => 'PAGAMENTOS';

  @override
  String get approvals => 'APROVAÇÕES';

  @override
  String get store => 'LOJA';

  @override
  String get showcase => 'VITRINE';

  @override
  String get settings => 'CONFIGURAÇÕES';

  @override
  String get generalStatus => 'ESTADO GERAL';

  @override
  String get totalRevenue => 'RECEITA TOTAL';

  @override
  String get totalExpense => 'DESPESA TOTAL';

  @override
  String get netProfit => 'LUCRO LÍQUIDO (CAIXA)';

  @override
  String get totalSales => 'TOTAL DE VENDAS';

  @override
  String get paidRequests => 'SOLICITAÇÕES PAGAS';

  @override
  String get databaseTools => 'FERRAMENTAS DE BANCO DE DADOS';

  @override
  String get createTestData => 'CRIAR DADOS DE TESTE (50 USUÁRIOS)';

  @override
  String get fixData => 'REPARAR DADOS ATUAIS (Adicionar Keywords)';

  @override
  String get searchNameOrEmail => 'BUSCAR NOME OU E-MAIL';

  @override
  String get noRecordFound => 'NENHUM REGISTRO ENCONTRADO.';

  @override
  String get noRequests => 'NÃO HÁ SOLICITAÇÕES.';

  @override
  String get noPendingRequests => 'NÃO HÁ SOLICITAÇÕES PENDENTES.';

  @override
  String get noEmail => 'SEM E-MAIL';

  @override
  String get noPackagesAdd => 'NÃO HÁ PACOTES. ADICIONE (+)';

  @override
  String get codexCoin => 'CODEX MOEDA';

  @override
  String get searchBookTitle => 'BUSCAR TÍTULO DO LIVRO...';

  @override
  String get bookNotFound => 'LIVRO NÃO ENCONTRADO.';

  @override
  String showcaseNumber(int number) {
    return 'Número da Vitrine: $number';
  }

  @override
  String get addToShowcase => 'COLOCAR NA VITRINE';

  @override
  String get full5of5 => 'CHEIO (5/5)';

  @override
  String get appearanceLogo => 'APARÊNCIA & LOGO';

  @override
  String get currentLogo => 'LOGO ATUAL';

  @override
  String get uploadLogo => 'CARREGAR LOGO';

  @override
  String get resetToDefault => 'RESTAURAR PADRÃO';

  @override
  String logoSize(int size) {
    return 'TAMANHO DA LOGO: ${size}px';
  }

  @override
  String get themeColors => 'CORES DO TEMA';

  @override
  String get primaryColor => 'COR PRINCIPAL';

  @override
  String get backgroundColor => 'COR DE FUNDO';

  @override
  String get pickColor => 'ESCOLHER COR';

  @override
  String get editorsChoice => 'ESCOLHA DO EDITOR';

  @override
  String get readNow => 'LER AGORA';

  @override
  String get storiesOfTheDay => 'HISTÓRIAS DO DIA 📅';

  @override
  String get completedStoriesSection => 'HISTÓRIAS CONCLUÍDAS ✅';

  @override
  String get codexPicks => 'CODEX ESCOLHEU PARA VOCÊ ✨';

  @override
  String get immersiveStories => 'VOCÊ NÃO VAI CONSEGUIR PARAR DE LER 😲';

  @override
  String get codexOriginals => 'ORIGINAIS CODEX';

  @override
  String get popularTrend => 'POPULARES & TENDÊNCIAS';

  @override
  String get browseCategories => 'NAVEGAR POR CATEGORIAS';

  @override
  String get homeTab => 'INÍCIO';

  @override
  String get exploreTab => 'EXPLORAR';

  @override
  String get writeTab => 'ESCREVER';

  @override
  String get libraryTab => 'BIBLIOTECA';

  @override
  String get profileTab => 'PERFIL';

  @override
  String get codexAiEnabled => 'CODEX AI ATIVADO';

  @override
  String get aiRequirementTitle => '💡 Requisitos do Sistema';

  @override
  String get aiRequirementBody =>
      'Codex AI é uma inteligência de alto desempenho que permite a interação em tempo real com os personagens da história. Para a melhor experiência, recomendamos as seguintes especificações:';

  @override
  String get aiWarningRisk =>
      '⚠️ Aviso: Dispositivos abaixo dos requisitos podem apresentar lentidão ou fechamentos inesperados.';

  @override
  String get aiMinRam => '• Mínimo 4GB RAM (6GB+ recomendado)';

  @override
  String get aiGpuRequired => '• GPU com suporte OpenCL';

  @override
  String get startAiChat => 'Iniciar Chat de IA';

  @override
  String get writersOfWeek => 'ESCRITORES DA SEMANA';

  @override
  String get mostActive => 'MAIS ATIVOS';

  @override
  String get continueReading => 'CONTINUAR LENDO';

  @override
  String get whereYouLeftOff => 'Onde você parou';

  @override
  String get noStories => 'Ainda não há histórias.';

  @override
  String get writersFlow => 'Fluxo dos Escritores da Semana';

  @override
  String get storyDownloading => 'Baixando História...';

  @override
  String get downloadComplete => 'Download concluído!';

  @override
  String get deleteConfirmationTitle => 'Excluir?';

  @override
  String get deleteConfirmationBody =>
      'Esta história será removida do seu dispositivo e não poderá ser lida offline.';

  @override
  String get downloadsDeleted => 'Downloads excluídos.';

  @override
  String get addedToLibrary => 'Adicionado à Biblioteca!';

  @override
  String get removedFromLibrary => 'Removido da Biblioteca.';

  @override
  String get offlineWarning => 'Sem internet e a história não foi baixada.';

  @override
  String get offlineSelectChapter =>
      'Modo Offline: Por favor, selecione um capítulo da lista.';

  @override
  String get noChapters => 'Ainda não há capítulos.';

  @override
  String get chapter => 'Capítulo';

  @override
  String get chapters => 'Capítulos';

  @override
  String get chapterNotDownloaded => 'Este capítulo não foi baixado!';

  @override
  String get lockedChapter => 'Capítulo Bloqueado';

  @override
  String get lockedContentWarning =>
      'Este capítulo é conteúdo Codex Original. Você deve desbloqueá-lo para ler.';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get unlockCost => 'Custo: 5 Coins';

  @override
  String get chapterUnlockedEnjoy => 'Desbloqueado! Boa leitura.';

  @override
  String get insufficientCoins => 'Coins Insuficientes';

  @override
  String get insufficientCoinsBody =>
      'Saldo insuficiente em sua carteira. Gostaria de ir à loja?';

  @override
  String get goToStore => 'Ir para a Loja';

  @override
  String get tipSent => 'Gorjeta Enviada!';

  @override
  String get supportAuthor => 'Apoiar Autor';

  @override
  String get supportAuthorBody =>
      'Se você gostou desta história, pode agradecer ao autor enviando Coins.';

  @override
  String get likes => 'Curtidas';

  @override
  String get comments => 'Comentários';

  @override
  String get views => 'Visualizações';

  @override
  String get readingTime => 'Tempo de Leitura';

  @override
  String get offlineMode => 'Modo Offline';

  @override
  String get storyDownloadedOfflineMsg =>
      'Esta história foi baixada. Você pode começar a ler.';

  @override
  String get deleteOfflineData => 'Excluir História (Dados Offline)';

  @override
  String get noInternetOrStoryNotFound =>
      'Sem internet ou história não encontrada.';

  @override
  String get author => 'Autor';

  @override
  String get noSummary => 'Sem resumo.';

  @override
  String get summary => 'Descrição';

  @override
  String get characters => 'Heróis';

  @override
  String get adultWarning => 'ADULTO (+18)';

  @override
  String get general => 'Geral';

  @override
  String get copyrightUnknown => 'Direitos Autorais não Especificados';

  @override
  String get startReading => 'Começar a Ler';

  @override
  String get youMayAlsoLike => 'Você Também Pode Gostar';

  @override
  String get cost5Coins => 'Custo: 5 Coins';

  @override
  String get chapterUnlockedMsg => 'Desbloqueado! Boa leitura.';

  @override
  String get tipSentMsg => 'Gorjeta Enviada!';

  @override
  String get downloadCompleteMsg => 'Download Concluído!';

  @override
  String get insufficientBalance => 'SALDO INSUFICIENTE';

  @override
  String get tipSentSuccess => 'GORJETA ENVIADA! 🎉';

  @override
  String get chapterLockedTitle => 'Este Capítulo está Bloqueado';

  @override
  String get chapterLockedDesc =>
      'Você deve desbloquear este capítulo da série Codex Original para ler.';

  @override
  String get unlockWith5Coins => 'Desbloquear com 5 Coins';

  @override
  String get addInlineComment => 'Adicionar Comentário na Linha';

  @override
  String get commentedText => 'Texto Comentado:';

  @override
  String get yourComment => 'Seu Comentário:';

  @override
  String get writeYourOpinion => 'Escreva sua opinião...';

  @override
  String get saveComment => 'Salvar Comentário';

  @override
  String get inlineCommentSaved => 'Seu comentário na linha foi salvo!';

  @override
  String get chapterComments => 'Comentários do Capítulo';

  @override
  String get inlineComments => 'Comentários na Linha';

  @override
  String get beFirstToComment => 'Seja o primeiro a comentar!';

  @override
  String get noInlineComments =>
      'Ainda não há comentários na linha. Selecione o texto e pressione o botão de comentário para adicionar!';

  @override
  String get writeChapterComment => 'Escreva seu comentário do capítulo...';

  @override
  String get commentSent => 'Comentário enviado!';

  @override
  String get appearanceSettings => 'Configurações de Aparência';

  @override
  String get theme => 'tema';

  @override
  String get dayTheme => 'Dia';

  @override
  String get sepiaTheme => 'Sépia';

  @override
  String get nightTheme => 'Noite';

  @override
  String get fontSize => 'Tamanho da Fonte';

  @override
  String get fontType => 'Tipo de Fonte';

  @override
  String get defaultFont => 'Padrão';

  @override
  String get serifFont => 'Com Serifa';

  @override
  String get monospaceFont => 'Monoespaçada';

  @override
  String get supportWriterTitle => 'APOIAR ESCRITOR 🎁';

  @override
  String get supportWriterDesc =>
      'Você pode agradecer ao autor enviando coins.';

  @override
  String get editProfile => 'EDITAR PERFIL';

  @override
  String get setProfilePic => 'Definir Foto de Perfil';

  @override
  String get setCoverPic => 'Definir Foto de Capa';

  @override
  String get usernameError =>
      'O nome de usuário deve ter pelo menos 4 caracteres e não conter espaços.';

  @override
  String get basicInfo => 'Informações Básicas';

  @override
  String get displayName => 'Nome de Exibição';

  @override
  String get usernameLabel => 'Nome de Usuário';

  @override
  String get bioLabel => 'Biografia';

  @override
  String get details => 'Detalhes';

  @override
  String get location => 'Localização';

  @override
  String get birthDateLabel => 'Data de Nascimento';

  @override
  String get writingStyle => 'Estilo de Escrita';

  @override
  String get website => 'Site';

  @override
  String get favGenre => 'Gêneros Favoritos';

  @override
  String get updateFullStory => 'ATUALIZAR HISTÓRIA COMPLETA';

  @override
  String get updated => 'Atualizado!';

  @override
  String get writerWallet => 'Carteira do Escritor 💰';

  @override
  String get pleaseLogin => 'Por favor, faça login.';

  @override
  String get walletNotFound => 'Dados da carteira não encontrados.';

  @override
  String get activateWallet => 'Ativar Carteira';

  @override
  String get totalEarnings => 'Ganhos Totais';

  @override
  String get earned => 'Ganhos';

  @override
  String get commission => 'Comissão';

  @override
  String get net => 'Líquido';

  @override
  String get withdrawMoney => 'Sacar Dinheiro';

  @override
  String get lastTransactions => 'Últimas Transações';

  @override
  String get noTransactions => 'Ainda não há transações.';

  @override
  String get boughtChapter => 'comprou um capítulo';

  @override
  String get withdrawalRequest => 'Solicitação de Saque';

  @override
  String withdrawableAmount(double amount) {
    return 'Valor Sacável: $amount ₺';
  }

  @override
  String get fullName => 'Nome Completo';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Valor (TL)';

  @override
  String get submitRequest => 'Enviar Solicitação';

  @override
  String get requestReceived => 'Sua solicitação de saque foi recebida!';

  @override
  String get newFollower => 'Novo Seguidor 🎉';

  @override
  String get startedFollowingYou => 'começou a seguir você!';

  @override
  String get unfollow => 'DEIXAR DE SEGUIR';

  @override
  String get follow => 'SEGUIR';

  @override
  String get weeklyRank => 'RANKING SEMANAL';

  @override
  String youAreRanked(int rank) {
    return 'Você está na #$rankª POSIÇÃO';
  }

  @override
  String get readingStats => 'ESTATÍSTICAS DE LEITURA';

  @override
  String get words => 'PALAVRAS';

  @override
  String get books => 'LIVROS';

  @override
  String get points => 'PONTOS';

  @override
  String get streak => 'SEQUÊNCIA';

  @override
  String get badgeCollection => 'COLEÇÃO DE EMBLEMAS';

  @override
  String get favGenres => 'GÊNEROS QUE GOSTA';

  @override
  String get viewTable => 'VER TABELA';

  @override
  String get stories => 'HISTÓRIAS';

  @override
  String get boards => 'MURAIS';

  @override
  String get achievements => 'CONQUISTAS';

  @override
  String get about => 'SOBRE';

  @override
  String get addNewPhoto => 'ADICIONAR NOVA FOTO';

  @override
  String get uploading => 'Carregando...';

  @override
  String get boardEmpty => 'MURAL VAZIO';

  @override
  String get sharePhoto => 'COMPARTILHAR FOTO';

  @override
  String get writeDescription => 'Escreva uma descrição...';

  @override
  String get fastUploadStarted => 'Carregamento rápido iniciado...';

  @override
  String get success => 'SUCESSO!';

  @override
  String get deletePhotoWarning =>
      'Esta foto será removida permanentemente do seu mural.';

  @override
  String get photoDeleted => 'Foto excluída.';

  @override
  String get wordHunter => 'CAÇADOR DE PALAVRAS';

  @override
  String get chapterBeast => 'FERA DOS CAPÍTULOS';

  @override
  String get masterWriter => 'MESTRE ESCRITOR';

  @override
  String get wordWizard => 'MAGO DAS PALAVRAS';

  @override
  String get commentator => 'COMENTARISTA';

  @override
  String get critic => 'CRÍTICO';

  @override
  String get phenomenon => 'FENÔMENO';

  @override
  String get explorer => 'EXPLORADOR';

  @override
  String get streakCatcher => 'RECORDISTA DE SEQUÊNCIA';

  @override
  String get librarian => 'BIBLIOTECÁRIO';

  @override
  String noStoriesInCat(String category) {
    return 'Não há histórias na categoria \'$category\'.';
  }

  @override
  String get messages => 'Mensagens';

  @override
  String get noMessagesYet => 'Você ainda não tem mensagens.';

  @override
  String get searchUser => 'Buscar usuário...';

  @override
  String get userNotFound => 'Usuário não encontrado';

  @override
  String get noChatHistory => 'Ainda não há mensagens. Diga olá! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Escrever mensagem...';

  @override
  String get rooms => 'Salas';

  @override
  String get pinnedMessages => 'Mensagens Fixadas';

  @override
  String slowModeHint(int count) {
    return 'Modo lento (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Enviar mensagem para a sala # $roomName';
  }

  @override
  String get searchMessagesHint => 'Buscar em Mensagens...';

  @override
  String get channelType => 'Tipo de Canal';

  @override
  String get generalChannel => 'geral';

  @override
  String get announcementChannel =>
      'Anúncio (Apenas administradores podem postar)';

  @override
  String get onlyAdminsCanPost =>
      'Apenas administradores podem postar neste canal.';

  @override
  String get channelName => 'Nome do Canal';

  @override
  String get readingBuddy => 'Parceiro de Leitura';

  @override
  String get matchModeClosed => 'Modo de Match Fechado';

  @override
  String get matchModeDesc =>
      'Ao abrir o sistema de match, você pode conhecer pessoas que leem os mesmos livros que você.\n\nSuas fotos e conteúdos interessantes aparecerão no seu cartão.';

  @override
  String get startMatching => 'Começar Match';

  @override
  String get whoAreYouLookingFor => 'Quem você está procurando?';

  @override
  String get everyone => 'Todos';

  @override
  String get matchFound => '🔥 MATCH!';

  @override
  String matchedWith(String name) {
    return 'Você deu match com $name!';
  }

  @override
  String get startChattingDesc =>
      'Você pode começar a conversar na tela de bate-papo.';

  @override
  String get keepSwiping => 'Continuar Deslizando';

  @override
  String get writeMessageBtn => 'Escrever Mensagem';

  @override
  String get noOneLeft => 'Não restou ninguém para dar match no momento.';

  @override
  String noOneInCat(String category) {
    return 'Ninguém encontrado na categoria $category.';
  }

  @override
  String get resetHistoryRetry => 'Resetar Histórico e Tentar Novamente';

  @override
  String get sameBookReason => 'Lendo o mesmo livro 📖';

  @override
  String get commonInterestsReason => 'Interesses comuns 🎭';

  @override
  String get discoverNewReason => 'Descobrir alguém novo 👋';

  @override
  String get myLibrary => 'MINHA BIBLIOTECA';

  @override
  String get downloads => 'BAIXAR';

  @override
  String get libraryEmpty =>
      'Sua biblioteca está vazia.\nAdicione novas histórias do Explorar!';

  @override
  String get downloadsEmpty =>
      'Nenhuma história baixada.\nVocê pode baixar nos detalhes da história.';

  @override
  String get deletingAllNotifications =>
      'Excluindo todas as suas notificações...';

  @override
  String get noNotificationsToDelete => 'Não há notificações para excluir.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count notificações excluídas com sucesso.';
  }

  @override
  String deleteError(String error) {
    return 'Erro ao excluir: $error';
  }

  @override
  String get notifications => 'Notificações';

  @override
  String get deleteAllConfirm => 'Excluir Tudo';

  @override
  String get deleteAllWarning =>
      'Tem certeza de que deseja excluir todas as notificações?';

  @override
  String get profileInfoMissing =>
      'Informações de perfil ausentes. Falha no registro da notificação.';

  @override
  String get noNotifications => 'Ainda não há notificações.';

  @override
  String get newChapterPrefix => 'Novo Capítulo: ';

  @override
  String get newInlineCommentTitle => 'Novo Comentário na Linha 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name comentou em sua seleção.';
  }

  @override
  String get deleteAccountWarning =>
      'Você pode recuperar sua conta se fizer login novamente em 30 dias.\nAo final dos 30 dias, todos os seus dados serão EXCLUÍDOS PERMANENTEMENTE.';

  @override
  String get continueBtn => 'CONTINUAR';

  @override
  String get securityCheck => 'VERIFICAÇÃO DE SEGURANÇA';

  @override
  String get enterPasswordConfirm =>
      'Por favor, digite sua senha para confirmar a operação.';

  @override
  String get verificationRequest => 'SOLICITAÇÃO DE VERIFICAÇÃO';

  @override
  String get verificationRequestDesc =>
      'Você confirma que sua conta é original e notável?\n\nQuando você enviar a solicitação, um pedido será criado no Painel do Administrador.';

  @override
  String get submitApplication => 'ENVIAR SOLICITAÇÃO';

  @override
  String get applicationSent => 'Sua solicitação foi enviada com sucesso!';

  @override
  String get verifiedAccount => 'CONTA VERIFICADA';

  @override
  String get applicationUnderReview => 'SOLICITAÇÃO EM ANÁLISE';

  @override
  String get requestVerification => 'SOLICITAR VERIFICAÇÃO';

  @override
  String get account => 'CONTA';

  @override
  String get logout => 'SAIR';

  @override
  String get codexStore => 'Loja Codex 💎';

  @override
  String get webPaymentNotSupported => 'Pagamento não suportado na versão Web';

  @override
  String get useMobileForCoins =>
      'Para comprar Coins ou ver anúncios, por favor\nuse nosso aplicativo móvel.';

  @override
  String get paymentFailed => 'O pagamento falhou.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Sucesso! $amount Coins carregados.';
  }

  @override
  String get freeCoin => 'Coin Grátis';

  @override
  String get watchAdEarnCoin => 'Veja um anúncio, ganhe 1 Coin!';

  @override
  String get watch => 'ASSISTIR';

  @override
  String get googlePlayPackages => 'Pacotes Google Play';

  @override
  String get appStorePackages => 'Pacotes App Store';

  @override
  String get productNotFound => 'Produto não encontrado.';

  @override
  String get storeConnectionFailed =>
      'Não foi possível estabelecer conexão com a loja.';

  @override
  String get leaderboard => 'Tabela de Classificação 🏆';

  @override
  String get metricWord => 'Palavra';

  @override
  String get metricRating => 'Avaliação';

  @override
  String get metricFollower => 'Seguidor';

  @override
  String shareImageText(String url) {
    return 'Confira esta imagem no app Codex: $url';
  }

  @override
  String get ended => 'TERMINOU';

  @override
  String get continueReadingBtn => 'Continuar Lendo';

  @override
  String get newMatchGreeting => 'Um novo match! Diga olá 👋';

  @override
  String get ongoing => 'Em andamento';

  @override
  String get newStory => 'Nova História';

  @override
  String get categorySelectLabel => 'Seleção de Categoria';

  @override
  String get youngAdult => 'Jovem Adulto';

  @override
  String get newAdult => 'Novo Adulto';

  @override
  String get adult => 'Adulto';

  @override
  String get createStoryTitle => 'Criar História';

  @override
  String get createButton => 'Criar';

  @override
  String get coverSelect => 'Selecionar Capa';

  @override
  String get pickCategory => 'Escolher Categoria';

  @override
  String get addCharacterLabel => 'Adicionar Personagem';

  @override
  String get targetAudienceLabel => 'Público-Alvo';

  @override
  String get descriptionIntroLabel => 'Sinopse';

  @override
  String get aiIntroButton => 'Escrever Sinopse com IA';

  @override
  String get introHint => 'Apresente brevemente sua história aos leitores...';

  @override
  String get addTagLabel => 'Adicionar Tag';

  @override
  String get copyrightsLabel => 'Direitos Autorais';

  @override
  String get copyrightTypeLabel => 'Tipo de Direitos Autorais';

  @override
  String get copyrightAcceptLabel => 'Aceito os direitos autorais e as regras.';

  @override
  String get searchHint => 'Buscar livro, assunto ou tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Buscar na categoria $categoryName...';
  }

  @override
  String get works => 'Trabalhos';

  @override
  String get woman => 'Mulher';

  @override
  String get man => 'Homem';

  @override
  String get startChatting => 'Começar Conversa';

  @override
  String get matchScreenTitle => 'Tela de Match';

  @override
  String get filter => 'Filtrar';

  @override
  String get noMatchesLeft => 'Não há mais matches';

  @override
  String noMatchesFilter(String gender) {
    return 'Não há matches na categoria $gender';
  }

  @override
  String get resetHistory => 'Resetar Histórico';

  @override
  String get notSpecified => 'Não especificado';

  @override
  String get catAction => 'Ação';

  @override
  String get catSciFi => 'Ficção Científica';

  @override
  String get catDystopia => 'Distopia';

  @override
  String get catFantasy => 'Fantasia';

  @override
  String get catTeen => 'Ficção Juvenil';

  @override
  String get catChickLit => 'Ficção Feminina';

  @override
  String get catThriller => 'Suspense';

  @override
  String get catMystery => 'Mistério';

  @override
  String get catHorror => 'Terror';

  @override
  String get catWerewolf => 'Lobisomem';

  @override
  String get catNonFiction => 'Não Ficção';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormal';

  @override
  String get catRomance => 'Romance';

  @override
  String get catSpiritual => 'Espiritual';

  @override
  String get catPoetry => 'Poesia';

  @override
  String get catHistorical => 'Ficção Histórica';

  @override
  String get catVampire => 'Vampiro';

  @override
  String get catLiterary => 'Ficção Literária';

  @override
  String get catFanfic => 'Fanfiction';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futurista';

  @override
  String get catClassics => 'Clássicos Mundiais';

  @override
  String get catBiography => 'Biografia / Autobiografia';

  @override
  String get catPhilosophy => 'Filosofia';

  @override
  String get catNovella => 'Novela';

  @override
  String get cantStopReading => 'Você Não Conseguirá Parar de Ler';

  @override
  String get home => 'Início';

  @override
  String get explore => 'Explorar';

  @override
  String get write => 'Escrever';

  @override
  String get library => 'Biblioteca';

  @override
  String get profile => 'Perfil';

  @override
  String get writersOfTheWeek => 'Escritores da Semana';

  @override
  String get downloaded => 'Baixados';

  @override
  String get emptyLibrary =>
      'Sua biblioteca está vazia. Você pode adicionar novas histórias do Explorar.';

  @override
  String get emptyDownloads => 'Ainda não há histórias baixadas.';

  @override
  String get sendTip => 'Enviar Gorjeta';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get followers => 'seguidores';

  @override
  String get following => 'Seguindo';

  @override
  String get readingLists => 'COLEÇÕES';

  @override
  String get aboutMe => 'Sobre Mim';

  @override
  String get joined => 'Membro desde';

  @override
  String get logOut => 'SAIR';

  @override
  String get deleteAccount => 'Excluir Conta';

  @override
  String get noWorksYet => 'Ainda não há trabalhos compartilhados.';

  @override
  String get noReadingLists => 'Ainda não há listas de leitura criadas.';

  @override
  String get editProfileTitle => 'Editar Perfil';

  @override
  String get changeProfilePhoto => 'Alterar Foto de Perfil';

  @override
  String get changeCoverPhoto => 'Alterar Foto de Capa';

  @override
  String get enterUsername => 'Digite o nome de usuário';

  @override
  String get bioHint => 'Fale um pouco sobre você...';

  @override
  String get websiteHint => 'Site ou link de rede social';

  @override
  String get locationHint => 'Cidade, País';

  @override
  String get saveChanges => 'Salvar Alterações';

  @override
  String get profileUpdated => 'Perfil atualizado com sucesso!';

  @override
  String get uploadingImage => 'Carregando foto...';

  @override
  String get imageUploadError => 'Ocorreu um erro ao carregar a foto.';

  @override
  String get enterValidUrl =>
      'Por favor, insira um endereço de internet válido.';

  @override
  String get createdBoards => 'Murais Criados';

  @override
  String get earnedBadges => 'Emblemas Ganhos';

  @override
  String get totalPoints => 'Total de Pontos';

  @override
  String get userBio => 'Biografia do Usuário';

  @override
  String get noBadgesYet => 'Ainda não ganhou emblemas.';

  @override
  String get supportButton => 'Apoiar';

  @override
  String get sendGift => 'Enviar Presente';

  @override
  String get gift => 'Presente';

  @override
  String get supportConfirmTitle => 'Apoiar Escritor';

  @override
  String get supportConfirmMsg =>
      'Gostaria de enviar Coins para apoiar esta história?';

  @override
  String get giftSentThanks => 'Obrigado pelo seu apoio! 🎁';

  @override
  String get onlineStatus => 'On-line';

  @override
  String get offlineStatus => 'Off-line';

  @override
  String get typingStatus => 'Escrevendo...';

  @override
  String lastSeen(String time) {
    return 'Visto por último: $time';
  }

  @override
  String get typeSomething => 'Escreva algo...';

  @override
  String get deleteChatTitle => 'Excluir Bate-papo';

  @override
  String get deleteChatConfirm =>
      'Este bate-papo será excluído permanentemente. Tem certeza?';

  @override
  String get blockUserTitle => 'Bloquear Usuário';

  @override
  String get blockUserConfirm =>
      'Tem certeza de que deseja bloquear este usuário?';

  @override
  String get muteNotifications => 'Silenciar Notificações';

  @override
  String get unmuteNotifications => 'Ativar Notificações';

  @override
  String get yesterday => 'Ontem';

  @override
  String get audioMessage => 'Mensagem de Áudio';

  @override
  String get videoMessage => 'Vídeo';

  @override
  String get fileMessage => 'Arquivo';

  @override
  String get markAllRead => 'Marcar todas como lidas';

  @override
  String get clearAll => 'Limpar Tudo';

  @override
  String get notificationSettings => 'Configurações de Notificação';

  @override
  String newFollowerNotif(String name) {
    return '$name começou a seguir você.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name curtiu sua história: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name comentou em sua história.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Um novo capítulo foi publicado em \"$storyTitle\"!';
  }

  @override
  String get systemMessage => 'Mensagem do Sistema';

  @override
  String get earlier => 'Anteriores';

  @override
  String get newNotif => 'Nova';

  @override
  String get monthlyRank => 'Ranking Mensal';

  @override
  String get allTimeRank => 'Todos os Tempos';

  @override
  String get topWriters => 'Melhores Escritores';

  @override
  String get topReaders => 'Maiores Leitores';

  @override
  String get rankColumn => 'Posição';

  @override
  String get scoreColumn => 'Pontos';

  @override
  String get userColumn => 'Usuário';

  @override
  String get retention => 'Fidelidade';

  @override
  String get audience => 'Público';

  @override
  String get avgReadingTime => 'Média de Tempo de Leitura';

  @override
  String get readerRetention => 'Fidelidade do Leitor';

  @override
  String get ageGroups => 'Faixas Etárias';

  @override
  String get dailyReadsTitle => 'Leituras Diárias (Últimos 14 Dias)';

  @override
  String get noDailyData => 'Ainda não há dados diários.';

  @override
  String get dailyDataDesc =>
      'Você verá um gráfico baseado em datas aqui conforme as leituras começarem.';

  @override
  String get noReadingData => 'Ainda não há dados de leitura.';

  @override
  String get readingDataDesc =>
      'O gráfico será gerado conforme os leitores lerem os capítulos.';

  @override
  String get realReadingStats => 'Números reais de leitura por capítulo';

  @override
  String get noAudienceData => 'Dados de público insuficientes.';

  @override
  String get audienceDataDesc =>
      'Estes dados serão gerados conforme seu público leitor crescer.';

  @override
  String get writerSubscription => 'Assinatura do Escritor';

  @override
  String get subscribe => 'ASSINAR';

  @override
  String get subscribed => 'Assinante';

  @override
  String subscriptionInfo(int amount) {
    return 'Assinatura: $amount Coin / Mês';
  }

  @override
  String get subscribeConfirm => 'Deseja Assinar?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Você pode apoiar o escritor $name fazendo uma assinatura mensal.\n\nPreço: $amount Coin';
  }

  @override
  String get insufficientCoinsSub =>
      'Saldo Insuficiente. Gostaria de ir à loja?';

  @override
  String get subscriptionSuccess => 'Inscrição Realizada com Sucesso!';

  @override
  String get subscriptionRevenue => 'Receita de Assinaturas';

  @override
  String get shareQuote => 'Compartilhar Citação';

  @override
  String get shareAsImage => 'Compartilhar como Imagem';

  @override
  String get shareOnInstagram => 'Compartilhar';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Uma citação da história $storyTitle...';
  }

  @override
  String get codexOriginal => 'ORIGINAL CODEX';

  @override
  String get subscriptionApply => 'SOLICITAR ASSINATURA';

  @override
  String get subscriptionActive => 'ASSINATURA ATIVA';

  @override
  String get subscriptionPending => 'ASSINATURA EM ANÁLISE';

  @override
  String get subscriptionDialogTitle => 'SOLICITAÇÃO DE ASSINATURA';

  @override
  String get subscriptionRequirementMsg =>
      'Para obter receita e abrir assinaturas, você deve cumprir estas condições:';

  @override
  String get subscriptionRequirement1 => 'Publicar pelo menos 1 livro';

  @override
  String get subscriptionRequirement2 => '10.000 leituras totais';

  @override
  String get verificationRequirement3 => '1.000 Seguidores';

  @override
  String get verificationRequirementMsg =>
      'Para o emblema de verificação (Selo Azul), você deve cumprir estas condições:';

  @override
  String get verificationApply => 'SOLICITAR VERIFICAÇÃO';

  @override
  String get verificationPending => 'VERIFICAÇÃO EM ANÁLISE';

  @override
  String get verificationActive => 'CONTA VERIFICADA';

  @override
  String get sendApplication => 'ENVIAR SOLICITAÇÃO';

  @override
  String get cleanupFeatured => 'LIMPAR REGISTROS INVÁLIDOS';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count registros inválidos foram limpos da vitrine.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Assine o usuário $name!';
  }

  @override
  String get subscribeBenefit =>
      'Acesse conteúdos exclusivos e apoie seu escritor.';

  @override
  String get startSubscription => 'INICIAR ASSINATURA';

  @override
  String get searchPlaceholder => 'Buscar livro ou escritor...';

  @override
  String get noResultsFound => 'Nenhum resultado encontrado.';

  @override
  String get offlineSyncError =>
      'Não foi possível sincronizar os dados offline.';

  @override
  String get minWithdrawLimit => 'Limite mínimo de saque';

  @override
  String get minWithdrawLimitShort => 'Saque Mín.';

  @override
  String get insufficientLimit => 'Limite Insuficiente';

  @override
  String get giftAndSales => 'Presentes & Vendas de Capítulos';

  @override
  String get subscriptionEarnings => 'Receitas de Assinatura';

  @override
  String get grossEarnings => 'Ganhos Brutos:';

  @override
  String get deductionRate => 'Taxa de Dedução:';

  @override
  String get netEarnings => 'Ganhos Líquidos:';

  @override
  String get subscriptionIncome => 'Receita de Assinatura';

  @override
  String get chapterSaleIncome => 'Receita de Venda de Capítulos';

  @override
  String get unknownReader => 'Leitor Desconhecido';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / ID da carteira';

  @override
  String get sponsoredAd => 'Anúncio Patrocinado';

  @override
  String get adDescription =>
      'Você pode remover anúncios adquirindo a versão Premium!';

  @override
  String get lookNow => 'Confira Agora';

  @override
  String crossedPathMsg(String roadName) {
    return 'Seu caminho cruzou na rua $roadName';
  }

  @override
  String get reportUser => 'Denunciar Usuário';

  @override
  String get reportReasonDesc => 'Por favor, indique o motivo da denúncia:';

  @override
  String get reason => 'Motivo...';

  @override
  String get userUnblocked => 'Bloqueio de usuário removido';

  @override
  String get youBlockedThisUser => 'Você bloqueou este usuário';

  @override
  String get editMessage => 'Editar';

  @override
  String get deleteMessage => 'Excluir Mensagem';

  @override
  String get replyMessage => 'Responder';

  @override
  String get messageDeleted => 'Esta mensagem foi excluída';

  @override
  String get messageEdited => '(editada)';

  @override
  String get you => 'Você';

  @override
  String get privacyPolicyTitle => 'POLÍTICA DE PRIVACIDADE';

  @override
  String get termsOfUseTitle => 'TERMOS DE USO';

  @override
  String get privacyPolicyContent =>
      'POLÍTICA DE PRIVACIDADE\nÚltima Atualização: 27.12.2025\n\n1. INTRODUÇÃO\nA Codex (\"Aplicativo\", \"Nós\"), está comprometida em proteger a privacidade de nossos usuários (\"Usuário\", \"Você\"). Esta Política de Privacidade explica detalhadamente como seus dados pessoais são coletados, processados, armazenados e compartilhados quando você usa nosso aplicativo móvel.\n\n2. DADOS COLETADOS\nPara oferecer e melhorar nossos serviços, coletamos os seguintes tipos de dados:\n\nA. Informações que Você Fornece:\n• Informações da Conta: E-mail, Nome de Usuário, Senha (criptografada) e Foto de Perfil fornecidos no cadastro.\n• Conteúdo do Usuário (UGC): Histórias, livros, conteúdos de capítulos, comentários, comentários na linha e listas de leitura que você cria.\n• Comunicação: Correspondências que você realiza com nossa equipe de suporte.\n\nB. Informações Coletadas Automaticamente:\n• Informações do Dispositivo: Modelo do dispositivo, versão do sistema operacional, identificadores únicos do dispositivo (Device ID), endereço IP.\n• Dados de Uso: Tempos de leitura, páginas visualizadas, cliques, interações e movimentos no aplicativo.\n• Dados de Localização: Dados gerais de localização (baseados em país/cidade) podem ser usados para fins analíticos (não rastreia localização exata por GPS).\n\n3. FINALIDADE DO USO DOS DADOS\nUsamos os dados coletados para as seguintes finalidades:\n• Prestação de Serviço: Fornecer as funções básicas do aplicativo (ler/escrever histórias).\n• Personalização: Sugerir livros adequados aos seus interesses e mostrar anúncios.\n• Segurança: Prevenir fraudes, bloquear conteúdos de spam e garantir a segurança da conta.\n• Análise: Medir o desempenho do aplicativo e corrigir erros.\n• Obrigações Legais: Responder a solicitações legais.\n\n4. SERVIÇOS DE TERCEIROS E COMPARTILHAMENTO\nSeus dados podem ser compartilhados com os seguintes provedores de serviços terceirizados confiáveis para o funcionamento do aplicativo:\n\n• Google Firebase:\n  - Authentication: Para segurança de autenticação.\n  - Firestore & Storage: Para armazenar seus dados e imagens na nuvem.\n  - Analytics: Para analisar estatísticas de uso anonimamente.\n  - Crashlytics: Para examinar relatórios de falhas do aplicativo.\n\n• Google AdMob:\n  - Usa identificadores de dispositivo (Advertising ID) para fornecer anúncios personalizados no aplicativo.\n\n5. SEGURANÇA DE DADOS\nSeus dados são protegidos por protocolos de segurança padrão da indústria (criptografia SSL/TLS). São armazenados em servidores seguros na infraestrutura Firebase. No entanto, nenhuma transmissão de dados pela internet pode ser garantida como 100% segura.\n\n6. PRIVACIDADE DE CRIANÇAS\nNosso aplicativo não é destinado a menores de 13 anos. Se descobrirmos que coletamos dados pessoais de alguém menor de 13 anos deliberadamente, excluiremos esses dados imediatamente.\n\n7. EXCLUSÃO DE DADOS (EXCLUSÃO DE CONTA)\nOs usuários podem excluir permanentemente suas contas e todos os seus dados pessoais a qualquer momento usando a opção \"Excluir Conta\" no menu Configurações. O processo de exclusão não pode ser desfeito e todos os conteúdos (histórias, comentários) são removidos do banco de dados ou anonimizados.\n\n8. CONTATO\nSe tiver dúvidas sobre esta política, entre em contato conosco:\nE-mail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'TERMOS DE USO (EULA)\nÚltima Atualização: 27.12.2025\n\n1. PARTES E ACEITAÇÃO\nEstes Termos de Uso são um contrato vinculativo entre qualquer pessoa que baixa e usa o aplicativo Codex (\"Usuário\") e a Codex (\"Empresa\"). Ao usar o aplicativo, você concorda previamente com estes termos.\n\n2. SEGURANÇA DA CONTA\n• O usuário é pessoalmente responsável pela segurança de sua conta.\n• O compartilhamento de senha é proibido.\n• Não é permitido abrir conta em nome de outra pessoa ou criar contas falsas.\n\n3. POLÍTICA DE CONTEÚDO E COMPORTAMENTO DO USUÁRIO (UGC)\nA Codex permite que os usuários produzam conteúdo. As seguintes ações são ESTRITAMENTE PROIBIDAS e resultarão no fechamento permanente (banimento) da conta:\n\nA. Conteúdos Proibidos:\n• Discurso de Ódio: Discriminação e insulto baseado em raça, religião, gênero, orientação sexual ou origem étnica.\n• Violência e Bullying: Ameaça, assédio, incentivo ao suicídio ou textos contendo violência extrema.\n• Pornografia: Materiais de conteúdo sexual e qualquer conteúdo contendo abuso infantil.\n• Atividades Ilegais: Incentivo ao tráfico de drogas, venda de armas ou prática de crimes.\n\nB. Spam e Manipulação:\n• Comentários repetitivos, números de leitura falsos ou manipulação do sistema.\n\n4. PROPRIEDADE INTELECTUAL E DIREITOS AUTORAIS\n• Direitos do Autor: Os direitos autorais das histórias e livros que você escreve no Codex PERTENCEM 100% A VOCÊ. A Codex não reivindica propriedade sobre suas obras.\n• Concessão de Licença: Ao carregar seu conteúdo no aplicativo, você concede à Codex uma licença mundial e gratuita para exibir, publicar, promover e armazenar este conteúdo dentro do aplicativo.\n• Violação de Direitos Autorais: É proibido copiar a obra de outra pessoa sem permissão (plágio). Em denúncias de violação de direitos autorais, o conteúdo infrator é removido e, em caso de reincidência, a conta do usuário é fechada.\n\n5. ASSINATURA E PRODUTOS VIRTUAIS (COIN)\n• Sistema de Coins: Os \"Coins\" comprados no aplicativo são produtos virtuais e não são moeda real.\n• Política de Reembolso: Por serem produtos digitais, as compras de Coins não podem ser reembolsadas.\n• Modelo de Receita: Escritores podem solicitar ganhos obtidos através do sistema de assinatura dentro dos limites de pagamento e regras definidos pela Codex.\n\n6. ISENÇÃO DE RESPONSABILIDADE\nO aplicativo é fornecido \"COMO ESTÁ\". A Codex não garante que o aplicativo funcionará sem interrupções, sem erros ou que não haverá perda de dados. A Codex não pode ser responsabilizada pelos conteúdos compartilhados pelos usuários.\n\n7. ALTERAÇÕES\nA Codex reserva-se o direito de atualizar estes termos a qualquer momento. Alterações importantes serão notificadas dentro do aplicativo.';

  @override
  String get genreTraveler => 'Viajante de Gêneros';

  @override
  String get marathonRunner => 'Maratonista';

  @override
  String get speedReader => 'Consumidor Rápido';

  @override
  String get libraryWorm => 'Traça de Biblioteca';

  @override
  String get loyalReader => 'Leitor Fiel';

  @override
  String get consistencyKing => 'Exemplo de Constância';

  @override
  String get bestSeller => 'Best-seller';

  @override
  String get lordOfWords => 'Senhor das Palavras';

  @override
  String get firstStep => 'Primeiro Passo';

  @override
  String get sharer => 'Compartilhador';

  @override
  String get patron => 'Patrono';

  @override
  String get founder => 'Membro Fundador';

  @override
  String get level => 'Nível';

  @override
  String get locked => 'BLOQUEADO';

  @override
  String get writersOfTheDay => 'Escritores do Dia';

  @override
  String get noCommentsYet => 'Ainda não há comentários.';

  @override
  String get storyWorld => 'Mundo da História';

  @override
  String get exploreStoryWorld => 'Explorar o Mundo da História';

  @override
  String get worldAndGlossary => 'Mundo & Glossário';

  @override
  String get timeline => 'Linha do Tempo';

  @override
  String get addCharacter => 'Adicionar Personagem';

  @override
  String get editCharacter => 'Editar Personagem';

  @override
  String get charNameLabel => 'Nome';

  @override
  String get charRoleLabel => 'Papel (Ex: Personagem Principal)';

  @override
  String get charDescLabel => 'Características/Personalidade';

  @override
  String get noCharactersYet => 'Ainda não foram adicionados personagens.';

  @override
  String get unnamed => 'Sem nome';

  @override
  String get newEntry => 'Nova Entrada';

  @override
  String get termNameLabel => 'Termo/Nome';

  @override
  String get descriptionLabel => 'Descrição';

  @override
  String get typeLocation => 'Localização';

  @override
  String get typeTerm => 'Termo';

  @override
  String get typeLocationLabel => 'Lugar';

  @override
  String get typeTermLabel => 'Termo';

  @override
  String get typeItem => 'Item';

  @override
  String get typeMagic => 'Magia/Poder';

  @override
  String get noDescription => 'Descrição não encontrada.';

  @override
  String get addEvent => 'Adicionar Evento';

  @override
  String get eventHint => 'Qual é o evento?';

  @override
  String get addToPlaylist => 'Adicionar à Lista';

  @override
  String get createPlaylist => 'Criar Nova Lista';

  @override
  String get playlistNameHint =>
      'Nome da Lista (Ex: Melhores Histórias de Terror)';

  @override
  String get noPlaylists => 'Você ainda não tem uma lista.';

  @override
  String get noPublicPlaylists => 'Este usuário não tem listas públicas.';

  @override
  String get addedToPlaylist => 'Adicionado à lista';

  @override
  String get removedFromPlaylist => 'Removido da lista';

  @override
  String get deletePlaylistQuestion =>
      'Tem certeza de que deseja excluir esta lista de leitura?';

  @override
  String get discussionTitle => 'Discussão';

  @override
  String get discussionPlaceholder => 'Compartilhe suas ideias...';

  @override
  String get globalFeed => 'Explorar';

  @override
  String get followingFeed => 'Seguindo';

  @override
  String get repost => 'Repostar';

  @override
  String get reply => 'Responder';

  @override
  String get loadMore => 'Mais';

  @override
  String characterLimit(int count) {
    return 'Restante: $count';
  }

  @override
  String get reposted => 'Repostado';

  @override
  String get discussionDetailTitle => 'Detalhes da Discussão';

  @override
  String get discussionDeleted => 'Esta discussão foi excluída.';

  @override
  String get commentsTitle => 'Comentários';

  @override
  String get noComments => 'Ainda não há comentários.';

  @override
  String get writeComment => 'Escrever comentário...';

  @override
  String replyingTo(String userName) {
    return 'Respondendo a $userName';
  }

  @override
  String get hintReply => 'Escreva sua resposta...';

  @override
  String get hintComment => 'Comente...';

  @override
  String get selectStory => 'Selecionar História';

  @override
  String get searchBook => 'Buscar livro...';

  @override
  String get noResults => 'Nenhum resultado encontrado.';

  @override
  String get anonymous => 'Anônimo';

  @override
  String get emptyFollowing => 'O feed de quem você segue está vazio.';

  @override
  String get quoteShared => 'Citação compartilhada!';

  @override
  String get quote => 'Citar';

  @override
  String get quoteSubtitle => 'Compartilhar adicionando um comentário';

  @override
  String get reportReason => 'Motivo da denúncia...';

  @override
  String get writeSomething => 'Escreva algo...';

  @override
  String get authorLabel => 'Autor';

  @override
  String get readButton => 'LER';

  @override
  String shareText(String content) {
    return '$content \n\nCompartilhado no app Codex.';
  }

  @override
  String get timeJustNow => 'Agora mesmo';

  @override
  String timeMinutes(int count) {
    return 'há $count minutos';
  }

  @override
  String timeHours(int count) {
    return 'há $count horas';
  }

  @override
  String timeDays(int count) {
    return 'há $count dias';
  }

  @override
  String get popularSearches => 'Buscas Populares';

  @override
  String get discussionsTab => 'Discussões';

  @override
  String get booksTab => 'Livros';

  @override
  String get noDiscussionFound =>
      'Nenhuma discussão correspondente encontrada.';

  @override
  String get incomeSection => 'Ganhos e Solicitações';

  @override
  String get blockUser => 'Usuários Bloqueados';

  @override
  String get noBlockedUsers => 'Ninguém bloqueado.';

  @override
  String get unblockSuccess => 'Bloqueio do usuário removido.';

  @override
  String get userBlocked => 'Usuário Bloqueado';

  @override
  String get reportSent => 'Sua denúncia foi enviada.';

  @override
  String get userBlockedDescription =>
      'Você não pode visualizar o conteúdo do perfil porque bloqueou este usuário.';

  @override
  String get unblockUserCapital => 'REMOVER BLOQUEIO';

  @override
  String get addToList => 'Adicionar à Lista';

  @override
  String get createNewList => 'Criar Nova Lista';

  @override
  String get listNameHint => 'Nome da Lista (Ex: Histórias Tristes)';

  @override
  String get noListsYet => 'Você ainda não tem uma lista.';

  @override
  String get untitledList => 'Lista sem Título';

  @override
  String get seeAll => 'Ver Tudo';

  @override
  String get noTrendingTags => 'Nenhuma tendência gerada ainda';

  @override
  String get quickSearch => 'Busca Rápida';

  @override
  String get trendingTitle => 'Tendências para Você';

  @override
  String get confirmPassword => 'Confirmar Senha';

  @override
  String get passwordsDoNotMatch => 'As senhas não coincidem.';

  @override
  String get usernameAlreadyExists =>
      'Este nome de usuário já está em uso, por favor tente outro.';

  @override
  String get googleAccountRestored =>
      'Sua conta antiga foi restaurada com sucesso.';

  @override
  String get ageRequiredForGoogle =>
      'Por favor, selecione sua data de nascimento para continuar.';

  @override
  String get emailAlreadyInUse =>
      'Este endereço de e-mail já está sendo usado por outra conta.';

  @override
  String get weakPassword =>
      'Senha muito fraca. Por favor, escolha uma senha mais forte.';

  @override
  String get passwordWrong => 'A senha que você digitou está incorreta.';

  @override
  String get logoutConfirmation => 'Tem certeza de que deseja sair?';

  @override
  String get pioneerBadge => 'Pioneiro';

  @override
  String get pioneerBadgeDesc => 'Membro do período inicial do Codex';

  @override
  String registrationRank(int rank) {
    return 'Ranking de Cadastro: $rank';
  }

  @override
  String get verifiedBadge => 'Verificado';

  @override
  String get verifiedBadgeDesc => 'Escritor Verificado';

  @override
  String get wordHunterDesc => 'Encontrou 10.000 palavras';

  @override
  String get chapterBeastDesc => 'Leu 50 capítulos';

  @override
  String get genreTravelerDesc => 'Leu em 5 gêneros diferentes';

  @override
  String get marathonRunnerDesc => 'Leu por 3 horas sem parar';

  @override
  String get speedReaderDesc => 'Terminou um livro em um dia';

  @override
  String get libraryWormDesc => 'Adicionou 20 livros à biblioteca';

  @override
  String get loyalReaderDesc => 'Fez login por 7 dias seguidos';

  @override
  String get consistencyKingDesc => 'Escreveu todos os dias durante um mês';

  @override
  String get bestSellerDesc => 'Alcançou 1.000 leitores';

  @override
  String get lordOfWordsDesc => 'Escreveu mais de 100.000 palavras';

  @override
  String get firstStepDesc => 'Publicou sua primeira história';

  @override
  String get sharerDesc => 'Compartilhou 10 histórias com amigos';

  @override
  String get patronDesc => 'Apoiou um escritor com tokens';

  @override
  String get founderDesc => 'Um dos primeiros 100 membros';

  @override
  String get like => 'Curtir';

  @override
  String get nope => 'Passar';

  @override
  String get superLike => 'Super Gosto';

  @override
  String get swipeLimitReached =>
      'Você atingiu seu limite diário de marcadores!';

  @override
  String get hour => 'hora';

  @override
  String get minute => 'min';

  @override
  String get second => 'seg';

  @override
  String get charImageLabel => 'Imagem do Personagem';

  @override
  String get editEntry => 'Editar Entrada';

  @override
  String get type => 'Tipo';

  @override
  String get noEntriesYet => 'Ainda não há entradas.';

  @override
  String get editEvent => 'Editar Evento';

  @override
  String get noEventsYet => 'Ainda não há eventos.';

  @override
  String get search => 'Buscar';

  @override
  String get matureContentInfo =>
      'Esta história contém conteúdo adulto (violência, gírias ou sexualidade)?';

  @override
  String get freeChaptersCount => 'Número de Capítulos Gratuitos';

  @override
  String get storyTitleHint => 'Dê um título à sua história...';

  @override
  String get freeChaptersCountLabel => 'Número de Capítulos Gratuitos';

  @override
  String get storySummaryHint =>
      'Escreva um resumo curto que atraia os leitores para sua história.';

  @override
  String get trending => 'Tendências';

  @override
  String get newLabel => 'NOVO';

  @override
  String get mostPopularWork => 'Sua Obra Mais Popular';

  @override
  String get joinedAt => 'Data de Adesão';

  @override
  String get socialMedia => 'Redes Sociais';

  @override
  String get months => 'meses';

  @override
  String get paymentMethodInfo => 'Informação do Método de Pagamento';

  @override
  String get paymentMethodHint =>
      'Selecione ou adicione um método de pagamento';

  @override
  String get systemDeduction => 'Dedução do Sistema';

  @override
  String get popularFeed => 'Feed Popular';

  @override
  String get discussionSearchHint => 'Buscar livro, assunto ou tag...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $count respostas',
      one: 'Ver 1 resposta',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Histórias',
      one: '1 História',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Confira a lista \'$name\'! Ela tem $count histórias.';
  }

  @override
  String get sharePost => 'Compartilhar';

  @override
  String get noDiscussions => 'Ainda sem som. Quebre você o silêncio!';

  @override
  String get social => 'Social';

  @override
  String get system => 'Sistema';

  @override
  String get notificationsTitle => 'Notificações';

  @override
  String get unblockUser => 'Remover Bloqueio';

  @override
  String get charactersLabel => 'Personagens';

  @override
  String get today => 'Hoje';

  @override
  String get startDiscussion => 'Iniciar Discussão';

  @override
  String get reportPost => 'Denunciar';

  @override
  String get legalSection => 'Jurídico';

  @override
  String get noTrending => 'Ainda não há tendências';

  @override
  String get amount => 'Valor';

  @override
  String get invalidFeaturedCleared =>
      'Registros de vitrine inválidos foram limpos.';

  @override
  String get blockConfirmation =>
      'Tem certeza de que deseja bloquear este usuário?';

  @override
  String get recommendationsForYou => 'Recomendações para você';

  @override
  String get noRecommendations => 'Ainda não há recomendações.';

  @override
  String get noStoriesFound => 'Nenhuma história encontrada.';

  @override
  String get users => 'Usuários';

  @override
  String get searchForUsers => 'Digite para buscar usuários...';

  @override
  String get noUsersFound => 'Usuário não encontrado.';

  @override
  String get requests => 'Solicitações';

  @override
  String get matches => 'Partidas';

  @override
  String get noMatchesYet => 'Ainda não há matches.';

  @override
  String get selected => 'Selecionado';

  @override
  String get mostLikedChapter => 'Capítulo Mais Curtido';

  @override
  String get cantMessage => 'Você não pode enviar mensagens';

  @override
  String get copy => 'Copiar';

  @override
  String get addSection => 'Adicionar Capítulo';

  @override
  String get popularTags => 'Tags Populares';

  @override
  String get writerStats => 'Estatísticas do Escritor';

  @override
  String get mustLogin => 'Você deve fazer login';

  @override
  String get readyToExploreWorld => 'Pronto para descobrir novos mundos?';

  @override
  String get viewWorld => 'Ver o Mundo';

  @override
  String get resume => 'Continuar';

  @override
  String get finish => 'Finalizar';

  @override
  String get tags => 'Etiquetas';

  @override
  String get adultContentWarning => 'Aviso de Conteúdo Adulto (+18)';

  @override
  String get freeChapters => 'Capítulos Gratuitos';

  @override
  String get codexPremium => 'CÓDIGO PREMIUM';

  @override
  String get proLabel => 'PRÓ';

  @override
  String get user => 'Usuário';

  @override
  String get photoSent => '📸 Enviou uma foto';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'O conteúdo não pôde ser carregado.';

  @override
  String get paymentError => 'Erro de pagamento: error';

  @override
  String get errorGeneric => 'Erro';

  @override
  String get storyLanguage => 'Idioma da História';

  @override
  String get contentLanguagePref => 'Preferência de Idioma do Conteúdo';

  @override
  String get contentLangDesc => 'Em que idioma você deseja ver as histórias?';

  @override
  String get contentSection => 'CONTEÚDO';

  @override
  String get chinese => 'Chinês';

  @override
  String get hindi => 'hindi';

  @override
  String get portuguese => 'Português';

  @override
  String get japanese => 'Japonês';

  @override
  String get arabic => 'Árabe';

  @override
  String get korean => 'Coreano';

  @override
  String get sendFeedback => 'Enviar Feedback';

  @override
  String get feedbackPlaceholder => 'Escreva seu feedback aqui...';

  @override
  String get feedbackSent => 'Feedback enviado!';

  @override
  String get noFeedback => 'Ainda não há feedbacks.';

  @override
  String get writeReply => 'Escreva sua resposta...';

  @override
  String get replySent => 'Resposta enviada!';

  @override
  String get systemAndFeedback => 'Sistema & Feedback';

  @override
  String get signature => 'Assinatura';

  @override
  String get codexTeam => 'Equipe CODEX';

  @override
  String get feedbackTitle => 'Opinião';

  @override
  String get feedbackSubtitle => 'Gostaríamos de ouvir sua opinião!';

  @override
  String get feedbackHint => 'Escreva seu feedback aqui...';

  @override
  String get feedbackError =>
      'O feedback não pôde ser enviado. Por favor, tente novamente mais tarde.';

  @override
  String get feedbackTypeLabel => 'Tipo de Feedback';

  @override
  String get bugReport => 'Relato de Erro';

  @override
  String get featureRequest => 'Solicitação de Recurso';

  @override
  String get generalFeedback => 'Feedback Geral';

  @override
  String get selectFeedbackType => 'Selecione o tipo de feedback';

  @override
  String get feedbackTypeRequired => 'Tipo de feedback é obrigatório.';

  @override
  String get yourMessage => 'Sua Mensagem';

  @override
  String get adminReply => 'Resposta do Admin';

  @override
  String get waitingForReply => 'Aguardando resposta...';

  @override
  String get updateAvailableTitle => 'Nova Atualização Disponível!';

  @override
  String get updateAvailableDesc =>
      'Baixe a atualização que contém novos recursos e melhorias para uma experiência melhor.';

  @override
  String get updateRequiredDesc =>
      'Você deve instalar esta atualização para continuar usando o aplicativo.';

  @override
  String get updateNowButton => 'Atualizar Agora';

  @override
  String get updateLaterButton => 'Mais Tarde';

  @override
  String get updateRequiredWarning => 'Esta atualização é obrigatória';

  @override
  String get tutorialHomeWalletTitle => 'Carteira & Mercado';

  @override
  String get tutorialHomeWalletDesc =>
      'Aqui você pode ver seu saldo de Codex Coins e comprar novos coins no mercado.';

  @override
  String get tutorialHomeNotificationsTitle => 'Notificações';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Fique instantaneamente informado sobre desenvolvimentos em suas histórias e novos seguidores.';

  @override
  String get tutorialHomeChatTitle => 'Mensagens';

  @override
  String get tutorialHomeChatDesc =>
      'Você pode trocar mensagens com outros escritores e leitores aqui.';

  @override
  String get tutorialHomeForumTitle => 'Fórum & Discussão';

  @override
  String get tutorialHomeForumDesc =>
      'Use este espaço para interagir com a comunidade e discutir sobre diversos assuntos.';

  @override
  String get tutorialHomeWriteTitle => 'Escrever História';

  @override
  String get tutorialHomeWriteDesc =>
      'Clique neste botão para criar sua própria história e anunciá-la ao mundo.';

  @override
  String get tutorialHomeProfileTitle => 'Meu Perfil';

  @override
  String get tutorialHomeProfileDesc =>
      'Vá aqui para gerenciar suas histórias e fazer suas configurações de perfil.';

  @override
  String get tutorialHomeMatchTitle => 'Match de Escritores';

  @override
  String get tutorialHomeMatchDesc =>
      'Use este botão para descobrir e dar match com novos escritores! Vamos tentar.';

  @override
  String get tutorialChatNewMsgTitle => 'Nova Mensagem';

  @override
  String get tutorialChatNewMsgDesc =>
      'Você pode iniciar um novo bate-papo aqui.';

  @override
  String get tutorialChatSearchTitle => 'Buscar';

  @override
  String get tutorialChatSearchDesc => 'Busque em seus bate-papos existentes.';

  @override
  String get tutorialProfileEditTitle => 'Editar Perfil';

  @override
  String get tutorialProfileEditDesc =>
      'Você pode atualizar sua biografia, nome de usuário e fotos de perfil aqui.';

  @override
  String get tutorialProfileSettingsTitle => 'Configurações';

  @override
  String get tutorialProfileSettingsDesc =>
      'Faça suas preferências de aplicativo, configurações de privacidade e escolha de tema aqui.';

  @override
  String get tutorialSearchTitle => 'Busca Abrangente';

  @override
  String get tutorialSearchDesc =>
      'Busque por nome da história, autor ou palavras-chave.';

  @override
  String get tutorialSearchCategoriesTitle => 'Categorias';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtre as histórias selecionando os gêneros que lhe interessam.';

  @override
  String get tutorialDiscussionTitle => 'Títulos de Discussão';

  @override
  String get tutorialDiscussionDesc =>
      'Você pode ver as discussões atuais aqui para interagir com a comunidade.';

  @override
  String get tutorialDiscussionAddTitle => 'Abrir Novo Título';

  @override
  String get tutorialDiscussionAddDesc =>
      'Use este botão para iniciar seu próprio tópico de discussão.';

  @override
  String get tutorialCoinPackagesTitle => 'Pacotes de Codex Coin';

  @override
  String get tutorialCoinPackagesDesc =>
      'Adquira coins para acessar histórias originais e apoiar escritores.';

  @override
  String get tutorialCoinFreeTitle => 'Coin Grátis';

  @override
  String get tutorialCoinFreeDesc =>
      'Ganhe coins grátis assistindo anúncios ou com bônus diários.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filtros de Ranking';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Veja os melhores da semana, mês ou de todos os tempos.';

  @override
  String get tutorialLeaderboardListTitle => 'Pódio de Liderança';

  @override
  String get tutorialLeaderboardListDesc =>
      'Descubra os escritores e histórias mais populares do aplicativo.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Capa da História';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Carregue uma foto de capa impactante para atrair leitores.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Detalhes da História';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Defina sua história fazendo escolhas de título, resumo e gênero.';

  @override
  String get tutorialWriteStatsTitle => 'Estatísticas do Escritor';

  @override
  String get tutorialWriteStatsDesc =>
      'Você pode acompanhar os números totais de leituras, curtidas e seguidores de suas histórias aqui.';

  @override
  String get tutorialWriteCreateTitle => 'Criar Nova História';

  @override
  String get tutorialWriteCreateDesc =>
      'Liberte sua imaginação! Use este botão para começar a escrever uma nova história.';

  @override
  String get tutorialReadingSettingsTitle => 'Configurações de Aparência';

  @override
  String get tutorialReadingSettingsDesc =>
      'Ajuste o tamanho do texto, a fonte e a cor de fundo da maneira que melhor lhe convier.';

  @override
  String get tutorialReadingTtsTitle => 'Leitura por Voz';

  @override
  String get tutorialReadingTtsDesc =>
      'Quer relaxar e ouvir a história? Você pode iniciar a leitura por voz com este botão.';

  @override
  String get tutorialReadingLikeTitle => 'Curtir e Comentar';

  @override
  String get tutorialReadingLikeDesc =>
      'Você pode curtir a história para apoiar o autor e compartilhar seus pensamentos na seção de comentários.';

  @override
  String get tutorialMatchCardTitle => 'Cartões de Escritor';

  @override
  String get tutorialMatchCardDesc =>
      'Você pode ver os perfis e as histórias populares dos escritores aqui.';

  @override
  String get tutorialMatchLikeTitle => 'Curtir';

  @override
  String get tutorialMatchLikeDesc =>
      'Deslize para a direita ou pressione este botão para curtir o escritor.';

  @override
  String get tutorialMatchDislikeTitle => 'Passar';

  @override
  String get tutorialMatchDislikeDesc =>
      'Se não lhe interessou, deslize para a esquerda ou pressione este botão.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Gosto';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Se você gostou muito, chame a atenção enviando um Super Like!';

  @override
  String get tutorialSkip => 'PULAR';

  @override
  String get tutorialContinueReadingTitle => 'Continuar Lendo';

  @override
  String get tutorialContinueReadingDesc =>
      'Continue suas histórias de onde você parou.';

  @override
  String get tutorialStoryCardsTitle => 'Cartões de História';

  @override
  String get tutorialStoryCardsDesc =>
      'Toque para começar a ler ou ver detalhes.';

  @override
  String get tutorialLibraryTitle => 'Sua Biblioteca';

  @override
  String get tutorialLibraryDesc =>
      'Acesse suas histórias salvas, downloads e listas de leitura aqui.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu e Configurações';

  @override
  String get tutorialMenuSettingsDesc =>
      'Configurações, opções de tema, tabela de classificação e mais podem ser encontrados neste menu.';

  @override
  String get tutorialWelcomeTitle => 'Bem-vindo ao Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Vamos apresentar o aplicativo a você. Toque em qualquer lugar para continuar ou pule o tour.';

  @override
  String get totalLabel => 'total';

  @override
  String get reactionsLabel => 'Reações';

  @override
  String get voiceNotesLabel => 'Notas de Voz';

  @override
  String get recordLabel => 'Gravação';

  @override
  String get noVoiceNotes => 'Ainda não há notas de voz';

  @override
  String get firstVoiceNotePrompt =>
      'Seja o primeiro a deixar uma nota de voz!';

  @override
  String get microphonePermissionRequired =>
      'Permissão de microfone necessária';

  @override
  String get saveVoiceNote => 'Salvar Nota de Voz';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Gravação de áudio para o parágrafo $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Máx: 30:00';
  }

  @override
  String get startRecordingPrompt => 'Toque no botão para iniciar a gravação';

  @override
  String get voiceNoteUploadError => 'A nota de voz não pôde ser carregada';

  @override
  String get report => 'Denunciar';

  @override
  String get podcastStudio => 'Estúdio de Podcast';

  @override
  String get soundEffects => 'Efeitos Sonoros';

  @override
  String get startNarrationPrompt =>
      'Toque no botão de gravação para começar a ler o capítulo em voz alta';

  @override
  String get narrationUploading => 'Carregando narração...';

  @override
  String get narrationUploadSuccess => 'Carregado com sucesso!';

  @override
  String get narrationUploadError => 'Falha no carregamento';

  @override
  String get selectNarration => 'Selecionar Narração';

  @override
  String narratorLabel(String name) {
    return 'Narrado por: $name';
  }

  @override
  String get noNarrations => 'Ainda não há narrações';

  @override
  String get firstNarrationPrompt => 'Grave você o primeiro audiolivro!';

  @override
  String get pendingNarrationsEmpty => 'Nenhuma narração pendente';

  @override
  String get approve => 'Aprovar';

  @override
  String get nowPlaying => 'TOCANDO AGORA';

  @override
  String get sleepTimer => 'Timer de Dormir';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get endOfChapter => 'No final do capítulo';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Parará após $minutes min.';
  }

  @override
  String get newAudioChapter => 'Novo Capítulo de Áudio';

  @override
  String get editAudioChapter => 'Editar Capítulo';

  @override
  String get recordingStatusLabel => 'Gravando...';

  @override
  String get recordingCompleteLabel => 'Gravação Concluída';

  @override
  String get rerecordLabel => 'Gravar Novamente';

  @override
  String get readyToRecordLabel => 'Pronto para Gravar';

  @override
  String get startRecordingActionLabel =>
      'Toque no botão para iniciar a gravação';

  @override
  String get storyFormat => 'Formato da História';

  @override
  String get writtenStory => 'História Escrita';

  @override
  String get writeText => 'Escrever capítulos como texto';

  @override
  String get audioStory => 'História em Áudio';

  @override
  String get recordAudio => 'Gravar narração por voz';

  @override
  String get audioStoryInfo =>
      'No modo História em Áudio, você pode gravar sua própria voz para cada capítulo.';

  @override
  String get effectRain => 'Chuva';

  @override
  String get effectThunder => 'Trovão';

  @override
  String get effectWind => 'Vento';

  @override
  String get effectFire => 'Fogo';

  @override
  String get effectOcean => 'Ondas do Mar';

  @override
  String get effectBirds => 'Canto de Pássaros';

  @override
  String get effectFootsteps => 'Passos';

  @override
  String get effectDoor => 'Porta Abrindo';

  @override
  String get effectKnock => 'Batida na Porta';

  @override
  String get effectGlass => 'Vidro Quebrando';

  @override
  String get effectSuspense => 'Suspense';

  @override
  String get effectRomantic => 'Romântico';

  @override
  String get effectHappy => 'Alegre';

  @override
  String get effectSad => 'Triste';

  @override
  String get effectHorror => 'Terror';

  @override
  String get effectCrowd => 'Multidão';

  @override
  String get effectCity => 'Cidade';

  @override
  String get effectForest => 'Floresta';

  @override
  String get anonymousLabel => 'Anônimo';

  @override
  String get categoryNature => 'Natureza';

  @override
  String get categoryAction => 'Ação';

  @override
  String get categoryMusic => 'Música';

  @override
  String get categoryAmbience => 'Ambiente';

  @override
  String get pleaseEnterChapterTitle =>
      'Por favor, digite o título do capítulo';

  @override
  String get pleaseRecordAudio => 'Por favor, faça uma gravação de áudio';

  @override
  String get paragraph => 'Parágrafo';

  @override
  String get noPendingNarrations => 'Nenhuma narração pendente';

  @override
  String effectsCount(int count) {
    return '$count efeitos';
  }

  @override
  String get studioGain => 'Ganho';

  @override
  String get studioReverb => 'Reverberação';

  @override
  String get studioNoiseReduction => 'Redução de Ruído';

  @override
  String get micSettings => 'Configurações do Microfone';

  @override
  String get waveform => 'Forma de Onda';

  @override
  String get fromYourVoice => 'Da Sua Voz';

  @override
  String get listenNow => 'Ouvir Agora';

  @override
  String get minutes => 'Minuto';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Velocidade';

  @override
  String get likeVerb => 'Curtir';

  @override
  String get studioRecording => 'Gravando';

  @override
  String get studioPaused => 'Pausado';

  @override
  String get studioResume => 'Continuar';

  @override
  String get studioStop => 'Parar';

  @override
  String get studioTrimStart => 'Início do Corte';

  @override
  String get studioTrimEnd => 'Fim do Corte';

  @override
  String get studioDeleteSegment => 'Excluir Segmento';

  @override
  String get studioNoiseRemoval => 'Remoção de Ruído';

  @override
  String get studioAudioCleaning => 'Limpeza de Áudio';

  @override
  String get studioEffectsLibrary => 'Biblioteca de Efeitos';

  @override
  String get authorNote => 'Nota do Autor';

  @override
  String get listenAuthorNote => 'Ouça a nota de voz do autor';

  @override
  String get addToCollection => 'Adicionar à Coleção';

  @override
  String get createCollection => 'Criar Coleção';

  @override
  String get collectionName => 'Nome da Coleção';

  @override
  String get myCollections => 'Minhas Coleções';

  @override
  String get readyToRecord => 'Pronto para Gravar';

  @override
  String get script => 'Roteiro';

  @override
  String get autoScroll => 'Auto Rolar';

  @override
  String get discardRecordingTitle => 'Excluir Gravação?';

  @override
  String get discardRecordingDesc => 'Esta gravação será excluída...';

  @override
  String get uploadSuccess => 'Narração Publicada!';

  @override
  String uploadFailed(String error) {
    return 'Falha no carregamento: $error';
  }

  @override
  String get narrationPublishedTitle => 'Narração Publicada!';

  @override
  String get narrationPublishedDesc =>
      'Sua narração foi carregada com sucesso e os leitores já podem ouvir.';

  @override
  String get micPermissionRequired => 'Permissão de microfone necessária';

  @override
  String get giftLabel => 'Presente';

  @override
  String get bookmark => 'Adicionar Marcador';

  @override
  String get bookmarkAdded => 'Marcador adicionado';

  @override
  String get bookmarkRemoved => 'Marcador removido';

  @override
  String get selectGift => 'Selecionar Presente';

  @override
  String giftSent(String name) {
    return 'Presente enviado!';
  }

  @override
  String get premiumListening => 'Audição Premium';

  @override
  String get noCollectionsYet => 'Ainda não há coleções';

  @override
  String get createFirstCollection => 'Crie sua primeira coleção!';

  @override
  String storiesCount(int count) {
    return '$count histórias';
  }

  @override
  String get addedToCollection => 'Adicionado à coleção';

  @override
  String get removedFromCollection => 'Removido da coleção';

  @override
  String get reviewRecording => 'Revisar Gravação';

  @override
  String get rerecord => 'Gravar Novamente';

  @override
  String get exitRecordingTitle => 'Gravação em Andamento';

  @override
  String get exitRecordingMessage =>
      'Se você sair, a gravação atual será perdida. Tem certeza de que deseja sair?';

  @override
  String get effectAdded => 'Efeito adicionado';

  @override
  String get cutRegions => 'Regiões Cortadas';

  @override
  String get recording => 'Gravação';

  @override
  String get ready => 'Pronto';

  @override
  String get voiceNote => 'Nota de Voz';

  @override
  String get ecoCancellation => 'Cancelamento de Eco';

  @override
  String get audioCompression => 'Compressão de Áudio';

  @override
  String get scriptReading => 'Lendo';

  @override
  String get scriptWriting => 'Escrevendo';

  @override
  String get scriptWritingHint =>
      'Texto que os ouvintes seguirão. Deixe linhas em branco entre os parágrafos.';

  @override
  String get enterScriptHint => 'Escreva o texto da história aqui...';

  @override
  String get audioEditor => 'Edição de Áudio';

  @override
  String get trimAudio => 'Corte';

  @override
  String get audioEffects => 'Efeitos de Áudio';

  @override
  String get fadeEffects => 'Efeitos de Fade';

  @override
  String get backgroundMusic => 'Som de Fundo';

  @override
  String get noiseReduction => 'Redução de Ruído';

  @override
  String get bassBoost => 'Reforço de Graves';

  @override
  String get reverb => 'Reverberação';

  @override
  String get duration => 'Duração';

  @override
  String get applyChanges => 'Aplicar Alterações';

  @override
  String get bgMusicRain => 'Chuva';

  @override
  String get bgMusicForest => 'Floresta';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Oceano';

  @override
  String get bgMusicCafe => 'Café';

  @override
  String get equalizer => 'Equalizador';

  @override
  String get bass => 'Grave';

  @override
  String get treble => 'Agudo';

  @override
  String get reset => 'Resetar';

  @override
  String get addBookmark => 'Adicionar Marcador';

  @override
  String get bookmarks => 'Marcadores';

  @override
  String get noBookmarks => 'Ainda não há marcadores';

  @override
  String get downloadForOffline => 'Baixar Offline';

  @override
  String get downloading => 'Baixando...';

  @override
  String get deleteDownload => 'Excluir Download';

  @override
  String get deleteDownloadConfirm => 'Deseja excluir o arquivo offline?';

  @override
  String get shareAtTime => 'Compartilhar Este Minuto';

  @override
  String get searchWord => 'Buscar esta palavra no dicionário';

  @override
  String get chapterTitle => 'Título do Capítulo';

  @override
  String get apply => 'Aplicar';

  @override
  String get maxDistance => 'Distância Máxima';

  @override
  String get defaultUserName => 'Usuário';

  @override
  String get insufficientCoinsForSuperLike =>
      'Coins insuficientes para Escolha do Editor!';

  @override
  String get km => 'quilômetros';

  @override
  String get storyNotFound => 'História não encontrada';

  @override
  String get continueListening => 'Continuar Ouvindo';

  @override
  String get continueReadingPrefix => 'Onde Você Parou: ';

  @override
  String get startListening => 'COMEÇAR A OUVIR';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Nota de Áudio';

  @override
  String get commentAction => 'Comentar';

  @override
  String get commentNotificationTitle => 'Novo Comentário em Sua História! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username comentou em uma citação: \"$comment\"';
  }

  @override
  String get tokenError => 'Não foi possível obter informações do token.';

  @override
  String get socialLikeNotifTitle => 'Nova Curtida';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name curtiu uma postagem sua: \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nova Resposta';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name respondeu à sua postagem: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Citado';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name citou sua postagem: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'Repostado';

  @override
  String socialRepostNotifBody(String name) {
    return '$name repostou sua postagem.';
  }

  @override
  String get codexCoinRateTR => '1 Moeda Codex = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Moeda Codex = 0,20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount CODEX COINS';
  }

  @override
  String get adminPanelSubtitle => 'Gestão do Sistema e Estatísticas';

  @override
  String get loginRequired => 'Por favor, faça login';

  @override
  String get noDrafts => 'Rascunho não encontrado.';

  @override
  String get defaultShareText => 'Uma citação das histórias Codex...';

  @override
  String get requiredField => 'Este campo é obrigatório';

  @override
  String get passwordMismatch => 'As senhas não coincidem';

  @override
  String get other => 'Outro';

  @override
  String get postUpdated => 'Postagem atualizada!';

  @override
  String get commentDeleted => 'Comentário excluído!';

  @override
  String get editComment => 'Editar Comentário';

  @override
  String get commentUpdated => 'Comentário atualizado!';

  @override
  String get userBlockedYou => 'Este usuário bloqueou você';

  @override
  String get unblock => 'Remover Bloqueio';

  @override
  String get premiumSubscription => 'Códice Premium';

  @override
  String get premiumActive => 'ATIVO';

  @override
  String get premiumFeatureNoAds => 'Experiência sem anúncios';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins todo mês';

  @override
  String get premiumFeatureBadge => 'Emblema premium exclusivo';

  @override
  String premiumExpiryDate(String date) {
    return 'Expira em: $date';
  }

  @override
  String get purchaseButton => 'Comprar';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get coinPackageSubtitle => 'Pacote de Codex Coin';

  @override
  String get premiumActivated => 'Inscrição Premium ativada! 🎉';

  @override
  String get giftReceivedTitle => 'Você Recebeu um Presente! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName enviou $amount Coins de presente para você por \'$storyTitle\'!';
  }

  @override
  String get giftSentTitle => 'Presente Enviado ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Você presenteou o escritor $authorName com $amount Coins.';
  }

  @override
  String get premiumActiveTitle => 'Premium Ativo! 🌟';

  @override
  String get premiumActiveBody =>
      'Sua assinatura Codex Premium foi iniciada com sucesso. Obrigado!';

  @override
  String get coinsLoadedTitle => 'Coins Carregados 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Coins foram adicionados à sua conta. Boa leitura!';
  }

  @override
  String get editorsChoiceDesc =>
      'Coisas que você definitivamente não deve perder';

  @override
  String get channels => 'Canais';

  @override
  String get createChannel => 'Criar Canal';

  @override
  String get channelDesc => 'Descrição';

  @override
  String get channelNameHint => 'Ex: Clube do Livro';

  @override
  String get joinChannel => 'Entrar no Canal';

  @override
  String get channelMembers => 'Membros';

  @override
  String get noChannels => 'Canal não encontrado';

  @override
  String get createChannelTitle => 'Criar Canal';

  @override
  String get noPinnedMessages => 'Nenhuma mensagem fixada';

  @override
  String pinnedBy(String senderName) {
    return 'Fixada por $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Modo lento ativo. Aguarde ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Carregando mídia...';

  @override
  String get shareImage => 'Compartilhar Imagem';

  @override
  String get shareVideo => 'Compartilhar Vídeo';

  @override
  String get camera => 'Câmera';

  @override
  String get moderationSettings => 'Configurações de Moderação';

  @override
  String get slowMode => 'Modo Lento';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'Tempo de espera de ${seconds}s entre mensagens';
  }

  @override
  String get selectDuration => 'Selecionar Duração';

  @override
  String userMutedFor(String duration) {
    return 'Usuário silenciado por $duration';
  }

  @override
  String get myProfile => 'Meu Perfil';

  @override
  String get promoteToAdmin => 'Tornar Administrador';

  @override
  String get demoteAdmin => 'Remover Administração';

  @override
  String get muteUser => 'Silenciar';

  @override
  String get kick => 'Expulsar';

  @override
  String get ban => 'Banir';

  @override
  String get unpinMessage => 'Remover Fixação';

  @override
  String get pinMessage => 'Fixar Mensagem';

  @override
  String welcomeToRoom(String roomName) {
    return 'Bem-vindo à sala # $roomName!';
  }

  @override
  String get startConversation => 'Inicie a conversa.';

  @override
  String get typeToSearch => 'Digite para buscar';

  @override
  String noResultsFor(String query) {
    return 'Nenhum resultado para \"$query\"';
  }

  @override
  String get changePassword => 'Alterar Senha';

  @override
  String get oldPassword => 'Senha Antiga';

  @override
  String get newPassword => 'Nova Senha';

  @override
  String get passwordRequired => 'Senha obrigatória';

  @override
  String get incorrectPassword => 'Senha incorreta';

  @override
  String get passwordUpdated => 'Senha atualizada com sucesso';

  @override
  String enterRoomPassword(String roomName) {
    return 'Digite a senha para #$roomName';
  }

  @override
  String get textChannels => 'CANAIS DE TEXTO';

  @override
  String get createTextChannel => 'Criar Canal de Texto';

  @override
  String get textChannel => 'Canal de Texto';

  @override
  String get lockedChannel => 'Canal Bloqueado (Com Senha)';

  @override
  String get editChannel => 'Editar Canal';

  @override
  String get channelDescription => 'Descrição do Canal';

  @override
  String get members => 'MEMBROS';

  @override
  String get online => 'ON-LINE';

  @override
  String get offline => 'OFFLINE';

  @override
  String get owner => 'Fundador';

  @override
  String get admin => 'Administrador';

  @override
  String slowModeDesc(int seconds) {
    return 'Membros podem enviar uma mensagem a cada $seconds segundos.';
  }

  @override
  String get channelCreated => 'Canal criado com sucesso';

  @override
  String get channelDeleted => 'Canal excluído';

  @override
  String get deleteChannelConfirm =>
      'Tem certeza de que deseja excluir este canal? Esta ação não pode ser desfeita.';

  @override
  String get leaveChannelConfirm =>
      'Tem certeza de que deseja sair deste canal?';

  @override
  String get messagePinned => 'Mensagem fixada';

  @override
  String get messageUnpinned => 'Fixação de mensagem removida';

  @override
  String get searchChannels => 'Buscar Canal';

  @override
  String get searchMembers => 'Buscar Membro';

  @override
  String get noMembers => 'Membro não encontrado';

  @override
  String get gallery => 'Galeria';

  @override
  String get copyText => 'Copiar Texto';

  @override
  String get readingListCreated => 'Lista de leitura criada';

  @override
  String get readingListDeleted => 'Lista de leitura excluída';

  @override
  String get addToReadingList => 'Adicionar à Lista de Leitura';

  @override
  String get createReadingList => 'Criar Lista de Leitura';

  @override
  String get publicList => 'Público';

  @override
  String get privateList => 'Lista Privada';

  @override
  String get emptyReadingList => 'Esta lista de leitura está vazia';

  @override
  String get join => 'Entrar';

  @override
  String get required => 'Obrigatório';

  @override
  String get closeSearch => 'Fechar Busca';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Confira a lista de leitura \'$listName\' que preparei no app Codex! Ela tem $count histórias incríveis.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Minha Lista de Leitura Codex: $listName';
  }

  @override
  String get noReadingListsCreated => 'Você ainda não criou nenhuma lista.';

  @override
  String get noPublicReadingLists => 'Este usuário não tem listas públicas.';

  @override
  String get untitledCollection => 'Coleção sem Título';

  @override
  String get shareList => 'Compartilhar Lista';

  @override
  String get addMembers => 'Adicionar Membros';

  @override
  String get broadcastChannel => 'Anúncio (Apenas Admins)';

  @override
  String get broadcastRoom => 'Sala de Anúncios';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Apenas administradores podem postar nesta sala.';

  @override
  String get roomCapacity => 'Capacidade da Sala';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String usersCount(int count) {
    return '$count Pessoas';
  }

  @override
  String get roomFull => 'Sala Cheia';

  @override
  String get joinRoom => 'Entrar na Sala';

  @override
  String chapterAge(String age) {
    return '$age. Capítulo';
  }

  @override
  String get synopsis => 'Contracapa';

  @override
  String get nextBook => 'Próximo Livro';

  @override
  String get currentlyReading => 'Lendo Agora';

  @override
  String get editorsChoiceAction => 'Escolha do Editor';

  @override
  String matchScore(int score) {
    return '$score% de Afinidade';
  }

  @override
  String get nearby => 'Perto de você';

  @override
  String get editMatchProfile => 'Editar Perfil de Match';

  @override
  String get photosMax5 => 'Fotos (Máx 5)';

  @override
  String get booksReadCount => 'Número de Livros Lidos';

  @override
  String get favoriteBook => 'Seu Livro Favorito';

  @override
  String get top10Books => 'Lista de Top 10 Livros';

  @override
  String get bookLabel => 'Livro';

  @override
  String get favGenresMax5 => 'Gêneros que Gosta (Máx 5)';

  @override
  String get max5GenresError => 'Você pode selecionar no máximo 5 gêneros';

  @override
  String get matchBio => 'Biografia de Match';

  @override
  String get matchBioHint =>
      'O que você escrever aqui aparecerá no cartão de match...';

  @override
  String get uploadAtLeastOnePhoto => 'Você deve carregar pelo menos 1 foto';

  @override
  String get profileSavedSuccess => 'Perfil salvo com sucesso';

  @override
  String get favoriteBooks => 'Livros Favoritos';

  @override
  String get removeAdsDescription =>
      'Remova anúncios adquirindo a versão Premium!';

  @override
  String get premiumCTA => 'Confira Agora';

  @override
  String get reasonSameFavBook => 'Vocês têm o mesmo livro favorito! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'Livros em Comum: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'Gêneros em Comum: $genres';
  }

  @override
  String get reasonReadingSameBook => 'Lendo o mesmo livro 📖';

  @override
  String get reasonNewDiscovery => 'Descobrir alguém novo 👋';

  @override
  String matchScoreCommon(String common) {
    return 'Em Comum: $common';
  }

  @override
  String get initialMatchMessage => 'Um novo match! Diga olá 👋';

  @override
  String get legalDisclosureTitle =>
      'Informações legais e isenção de responsabilidade';

  @override
  String get legalHeaderWarning =>
      'Por favor, leia estas informações legais com atenção antes de usar a plataforma Codex. Certifique-se de compreender todos os seus direitos e responsabilidades antes de se envolver em atividades de monetização, presentes, compras e assinaturas na plataforma.';

  @override
  String get legalTableOfContents => 'Índice';

  @override
  String get legalEarningMechTitle => 'Mecanismo de ganhos';

  @override
  String get legalEarningMechContent =>
      '1. MODELO DE GANHO PARA AUTORES\n\nComo autor da plataforma Codex, você pode obter receita através dos seguintes métodos:\n\n• Capítulos bloqueados: você pode marcar determinados capítulos da sua história como conteúdo premium. Os leitores pagam moedas para ler esses capítulos.\n\n• Dicas/presentes: os leitores podem enviar-lhe moedas diretamente se gostarem da sua história.\n\n• Receita de Assinatura: Os autores assinantes do Codex desfrutam de benefícios especiais e recebem uma parcela maior da receita.\n\n2. AVISOS IMPORTANTES\n\n• Seus ganhos são calculados após a dedução da comissão da plataforma.\n• Existe um valor mínimo de saque (verifique a seção de configurações).\n• As solicitações de pagamento são processadas dentro de 7 a 14 dias úteis.\n• Poderá ser necessária aprovação do gerenciamento da plataforma.\n\n3. RESPONSABILIDADE LEGAL\n\n• Você é responsável pelos seus rendimentos auferidos.\n• Você deve cumprir suas obrigações fiscais.\n• O Codex serve apenas como plataforma intermediária.';

  @override
  String get legalGiftSystemTitle => 'Sistema de presentes e gorjetas';

  @override
  String get legalGiftSystemContent =>
      '1. COMO FUNCIONA O SISTEMA DE PRESENTES\n\nOs leitores podem apoiar seus autores favoritos enviando moedas:\n\n• Mínimo 1 moeda pode ser enviada.\n• Não há limite máximo de presentes.\n• Os presentes enviados NÃO SÃO REEMBOLSÁVEIS.\n\n2. PARA AUTORES\n\n• 30% de comissão da plataforma é deduzida dos presentes que você recebe.\n• O valor restante é creditado em sua carteira.\n• Você pode iniciar um saque da sua carteira.\n\n3. PARA LEITORES\n\n• Os reembolsos de moedas NÃO PODEM ser feitos após o envio de um presente.\n• Se você enviar um presente para a pessoa errada, a plataforma não se responsabiliza.\n• As transações de presentes são processadas instantaneamente.\n\n4. RESPONSABILIDADE DA PLATAFORMA\n\n• O Codex atua apenas como intermediário nas transações de presentes entre usuários.\n• Entre em contato com a equipe de suporte se ocorrer um erro técnico após o envio de um presente.\n• A plataforma não garante reembolso de presentes em hipótese alguma.';

  @override
  String get legalLockedContentTitle =>
      'Conteúdo bloqueado e política de compra';

  @override
  String get legalLockedContentContent =>
      '1. O QUE É CONTEÚDO BLOQUEADO?\n\nOs autores podem marcar certos capítulos de suas histórias como \'Codex Original\'. Estes capítulos:\n\n• Exija que os leitores paguem moedas para desbloquear.\n• Normalmente custa 5 Moedas por capítulo (o autor pode ajustar).\n• Estão permanentemente acessíveis depois de desbloqueados.\n\n2. REGRAS DE COMPRA\n\n• Capítulos bloqueados NÃO PODEM SER REEMBOLSADOS após a compra.\n• Você tem acesso ilimitado ao conteúdo.\n• Entre em contato com a equipe de suporte se tiver problemas técnicos.\n\n3. USO DE MOEDAS\n\n• A transação de compra é deduzida instantaneamente do seu saldo de moedas.\n• A transação não será concluída se não houver saldo suficiente.\n• Você pode usar a seção Loja para comprar Moedas.\n\n4. QUALIDADE E RESPONSABILIDADE DO CONTEÚDO\n\n• O Codex NÃO É RESPONSÁVEL pela qualidade do conteúdo produzido pelos autores.\n• Você pode denunciar reclamações de conteúdo à equipe de suporte.\n• A plataforma reserva-se o direito de remover conteúdo impróprio.';

  @override
  String get legalSubscriptionTitle => 'Sistema de assinatura e moedas';

  @override
  String get legalSubscriptionContent =>
      '1. SISTEMA DE MOEDAS CODEX\n\nCoin é a moeda virtual da plataforma Codex:\n\n• Comprado com dinheiro real.\n• Usado para desbloquear conteúdo bloqueado.\n• Utilizado para enviar dicas aos autores.\n• As compras de moedas NÃO SÃO REEMBOLSÁVEIS.\n\n2. COMPRA DE MOEDAS\n\n• Adquirido através da Google Play Store ou App Store.\n• Pagamento móvel, cartão de crédito ou outros métodos de pagamento podem ser usados.\n• As moedas compradas são carregadas instantaneamente em sua conta.\n\n3. SISTEMA DE ASSINATURA (PARA AUTORES)\n\nOs autores podem se inscrever para se tornarem \'Autores Assinantes do Codex\':\n\n• É necessária aprovação do gerenciamento da plataforma.\n• Os autores assinantes se beneficiam de taxas de comissão mais baixas.\n• Oferece crachás especiais e vantagens de visibilidade.\n\n4. AVISOS IMPORTANTES\n\n• As moedas NÃO PODEM SER CONVERTIDAS em dinheiro real (somente os ganhos dos autores podem ser sacados).\n• Se você excluir sua conta, as Moedas não utilizadas NÃO SERÃO REEMBOLSADAS.\n• Seu saldo de Moedas não tem data de validade.';

  @override
  String get legalCommissionTitle => 'Comissão de Plataforma';

  @override
  String get legalCommissionContent =>
      '1. TAXAS DE COMISSÃO\n\nA plataforma Codex cobra comissões das seguintes transações:\n\n• Das vendas de capítulos bloqueados: 30%\n• Da receita de gorjetas/presentes: 30%\n• Estas tarifas podem sofrer alterações (os usuários serão avisados com antecedência).\n\n2. CÁLCULO DA COMISSÃO\n\nExemplo:\n• Um leitor envia 10 moedas como gorjeta.\n• Comissão da plataforma: 3 moedas (30%)\n• Creditado na carteira do autor: 7 moedas\n\n3. POR QUE A COMISSÃO É COBRADA?\n\n• Custos do servidor\n• Desenvolvimento e manutenção de aplicativos\n• Taxas de processamento de pagamentos\n• Suporte ao cliente e moderação\n• Segurança e proteção de dados\n\n4. BENEFÍCIOS DE ASSINATURA\n\nAs taxas de comissão são mais baixas para autores assinantes do Codex:\n\n• Comissão padrão: 30%\n• Comissão do autor assinante: 20% (pode ser determinada após a inscrição)\n\n5. TRANSPARÊNCIA\n\n• Você pode visualizar os detalhes da comissão na tela da sua carteira.\n• O valor do lucro líquido é mostrado para cada transação.';

  @override
  String get legalDisclaimerTitle => 'Isenção de responsabilidade';

  @override
  String get legalDisclaimerContent =>
      '1. RESPONSABILIDADE DA PLATAFORMA\n\nA plataforma Codex:\n\n• Atua apenas como plataforma INTERMEDIÁRIA entre os usuários.\n• NÃO SE RESPONSABILIZA pelo conteúdo produzido pelos usuários.\n• Fornece apenas infraestrutura técnica para transações financeiras entre usuários.\n\n2. RESPONSABILIDADE DO CONTEÚDO\n\n• Os autores declaram possuir os direitos autorais do conteúdo que produzem.\n• O Codex NÃO É RESPONSÁVEL por conteúdo que viole direitos autorais.\n• O conteúdo denunciado é revisado e removido, se necessário.\n\n3. PAGAMENTO E RESPONSABILIDADE FINANCEIRA\n\n• A plataforma utiliza serviços de terceiros para transações de pagamento (Google Play, App Store).\n• Aplicam-se os termos e condições destes serviços.\n• O Codex não se responsabiliza por erros técnicos durante transações de pagamento (mas fornece suporte).\n\n4. INTERRUPÇÕES DO SERVIÇO\n\n• A plataforma pode ficar temporariamente fora de serviço devido a manutenção ou emergências.\n• Os usuários serão notificados com antecedência quando possível.\n• A plataforma não se responsabiliza por perdas devido a interrupções de serviço.\n\n5. RESPONSABILIDADES DO USUÁRIO\n\n• VOCÊ é responsável pela segurança da sua conta.\n• Não compartilhe sua senha com ninguém.\n• Contate imediatamente a equipe de suporte em caso de acesso não autorizado.\n\n6. AVISOS LEGAIS\n\n• O uso da plataforma é de inteira responsabilidade do usuário.\n• A Codex não oferece garantias (garantia de serviço, garantia de ganho, etc.).\n• A plataforma reserva-se o direito de fazer alterações conforme exigido pelas normas legais.';

  @override
  String get legalTaxTitle => 'Responsabilidade Fiscal';

  @override
  String get legalTaxContent =>
      '1. RESPONSABILIDADE FISCAL DO USUÁRIO\n\n⚠️ IMPORTANTE: A responsabilidade tributária por TODA A RENDA que você ganha através da plataforma Codex pertence a VOCÊ.\n\n• A plataforma NÃO apresenta declarações fiscais em seu nome.\n• Você DEVE declarar seus rendimentos de acordo com a legislação tributária local.\n• A Codex NÃO fornece serviços de consultoria tributária.\n\n2. DOCUMENTOS DE RENDA\n\n• Você pode baixar seu histórico de transações na tela da sua carteira.\n• Estes documentos podem ser usados ​​para a sua declaração fiscal.\n• Entre em contato com a equipe de suporte para solicitações de documentos mais detalhadas.\n\n3. USUÁRIOS INTERNACIONAIS\n\n• Você é obrigado a cumprir as leis fiscais do seu país.\n• O Codex NÃO É RESPONSÁVEL pelas regulamentações fiscais internacionais.\n• Poderá ter de pagar impostos de acordo com as leis do país onde obtém rendimentos.\n\n4. RESPONSABILIDADE FISCAL\n\n• Poderá ser necessário tornar-se contribuinte quando exceder um determinado limite de rendimento.\n• Recomendamos consultar a administração fiscal local ou um consultor financeiro sobre este assunto.\n\n5. REGISTROS DA PLATAFORMA\n\n• O Codex poderá compartilhar informações com autoridades fiscais quando legalmente exigido.\n• Todas as suas transações são registradas.\n• Transações transparentes e legais são fortemente recomendadas.\n\n6. RECOMENDAÇÕES\n\n• Mantenha registros regulares de receitas e despesas.\n• Acompanhe seus ganhos em uma conta separada.\n• Obtenha apoio profissional em questões fiscais.\n• Cumpra suas obrigações legais dentro do prazo.';

  @override
  String get legalRefundTitle => 'Política de Reembolso';

  @override
  String get legalRefundContent =>
      '1. POLÍTICA GERAL DE REEMBOLSO\n\n⚠️ MUITO IMPORTANTE: MOEDAS e conteúdos digitais adquiridos na plataforma Codex NÃO SÃO REEMBOLSÁVEIS.\n\nRazões:\n• Entrega instantânea de conteúdo digital\n• O conteúdo consumido não pode ser devolvido\n• Sustentabilidade operacional da plataforma\n\n2. PRODUTOS NÃO REEMBOLSÁVEIS\n\n• Pacotes de moedas adquiridos\n• Capítulos de histórias desbloqueados\n• Dicas/presentes enviados\n• Recursos premium usados\n\n3. CASOS EXCEPCIONAIS\n\nVocê pode solicitar reembolso apenas nas seguintes situações:\n\n• Se o pagamento duplo foi feito devido a erro técnico\n• Se a transação de compra for concluída, mas o conteúdo não for entregue\n• Se uma transação não autorizada for feita em sua conta devido a acesso não autorizado\n\n4. PROCESSO DE SOLICITAÇÃO DE REEMBOLSO\n\nSe você tiver uma situação excepcional:\n\n• Entre em contato com a equipe de suporte\n• Forneça detalhes da transação (data, valor, ID da transação)\n• Envie capturas de tela e evidências\n• Resposta dentro de 7 a 14 dias úteis\n\n5. REEMBOLSOS DA APP STORE/GOOGLE PLAY\n\n• Os pedidos de reembolso para compras de Moedas devem ser feitos na loja relevante (App Store ou Google Play).\n• O Codex está sujeito às políticas de reembolso dessas lojas.\n• As políticas da loja podem variar.\n\n6. NOSSO AVISO\n\nAntes de fazer uma compra:\n• Verifique cuidadosamente o que você está comprando\n• Verifique o valor e o preço da moeda\n• Lembre-se de que reembolsos não podem ser feitos\n• Entre em contato primeiro com a equipe de suporte se tiver dúvidas';

  @override
  String get legalUserRightsTitle =>
      'Direitos do usuário e privacidade de dados';

  @override
  String get legalUserRightsContent =>
      '1. KVKK E PRIVACIDADE DE DADOS\n\nO Codex protege os dados do usuário sob KVKK (Lei de Proteção de Dados Pessoais) e GDPR (Regulamento Geral Europeu de Proteção de Dados).\n\n• Seus dados pessoais são criptografados\n• Não compartilhado com terceiros sem permissão\n• Armazenado em servidores seguros\n\n2. DIREITOS DO USUÁRIO\n\nSeus direitos como usuários:\n\n• Direito de acessar seus dados\n• Direito de solicitar correção de dados\n• Direito de solicitar a exclusão de dados (\"Direito ao esquecimento\")\n• Direito à portabilidade de dados\n• Direito de se opor a processos automatizados de tomada de decisão\n\n3. COLETA E USO DE DADOS\n\nCodex coleta os seguintes dados:\n\n• Informações da conta (e-mail, nome de usuário)\n• Informações de perfil (biografia, foto)\n• Dados de uso (hábitos de leitura, curtidas)\n• Histórico de transações (compras, ganhos)\n\nEsses dados são usados para:\n• Prestação e melhoria de serviços\n• Sistema de recomendação personalizado\n• Segurança e prevenção de fraudes\n• Cumprir obrigações legais\n\n4. BOLINHOS\n\n• A plataforma utiliza cookies para melhorar a experiência do usuário\n• Cookies essenciais: necessários para a funcionalidade do aplicativo\n• Cookies analíticos: usados para estatísticas de uso\n• Você pode gerenciar preferências de cookies nas configurações\n\n5. EXCLUSÃO DE CONTA\n\nVocê pode excluir sua conta a qualquer momento:\n\n• Use a opção Configurações > Excluir conta\n• Recuperação possível em 30 dias\n• TODOS os seus dados são excluídos PERMANENTEMENTE após 30 dias\n• O saldo de moedas não utilizadas NÃO É REEMBOLSADO\n\n6. SEGURANÇA DE DADOS\n\nCodex protege seus dados:\n\n• Usando criptografia SSL/TLS\n• Realização de auditorias de segurança regulares\n• Monitoramento e bloqueio de acesso não autorizado\n• Aplicar atualizações de segurança regularmente\n\n7. CONTACTE-NOS PARA SUPORTE\n\nPara perguntas sobre privacidade de dados ou direitos de usuário:\n• Sistema de suporte no aplicativo\n• E-mail: support@codexapp.com\n• Para Política de Privacidade: Configurações > Política de Privacidade\n\n8. MUDANÇAS NAS POLÍTICAS\n\n• Codex reserva-se o direito de atualizar estas informações legais\n• Os usuários serão notificados sobre mudanças significativas\n• Recomenda-se a revisão regular desta página';

  @override
  String get legalFooterText =>
      'Estas informações legais explicam os seus direitos e responsabilidades e os da plataforma ao usar a plataforma Codex. Se você tiver alguma dúvida ou preocupação, entre em contato com nossa equipe de suporte.';

  @override
  String get legalLastUpdated => 'Última atualização: fevereiro de 2026';

  @override
  String get legalAndDisclaimer => 'Legal e Isenção de Responsabilidade';

  @override
  String get noBioYet => 'Nenhuma biografia adicionada ainda.';

  @override
  String get currentPassword => 'Senha atual';

  @override
  String get wrongPassword => 'A senha atual está errada.';

  @override
  String get likedYourPost => 'gostei da sua postagem';

  @override
  String get commentedOnYourPost => 'comentou sua postagem';

  @override
  String get repliedToYourLine => 'respondi à sua linha';

  @override
  String get sentYouAGift => 'te mandei um presente';

  @override
  String get repostedYourPost => 'repostei sua postagem';

  @override
  String get repliedToYourPost => 'respondi à sua postagem';

  @override
  String get mentionedYou => 'mencionou você';

  @override
  String get publishedANewStory => 'publicou uma nova história';

  @override
  String get publishedANewChapter => 'publicou um novo capítulo';

  @override
  String get codexChatTitle => 'Falar com o Codex';

  @override
  String get codexChatSubtitle => 'Chat com personagens';

  @override
  String get codexChatBadge => 'IA';

  @override
  String get codexPreparing => 'Preparando o Codex...';

  @override
  String get codexActivate => 'Ativar Codex';

  @override
  String get codexLoadingInfo =>
      'Carregando o motor Codex. Isso acontece apenas uma vez.';

  @override
  String get codexFirstTimeInfo =>
      'Preciso baixar o motor Codex no seu telefone (~2.5 GB) para conversar com os personagens. Ele é baixado uma vez e funciona totalmente offline.';

  @override
  String get stopDownload => 'Parar download';

  @override
  String get codexOfflineSupport => 'Não requer internet após o download';

  @override
  String get poweredByCodex => 'Desenvolvido por Codex';

  @override
  String get aboutCodex => 'Sobre o Codex';

  @override
  String get codexDescription =>
      'O Codex é um motor de IA proprietário desenvolvido especificamente para o Codex Story. Todo o processamento ocorre diretamente no seu dispositivo.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Privacidade';

  @override
  String get codexLabelInternet => '🌐Internet';

  @override
  String get codexLabelChat => '💬 Bate-papo';

  @override
  String get codexStatusUnlimitedChat => 'Mensagens ilimitadas';

  @override
  String get codexStatusPrivacyInfo => 'Os dados nunca saem do dispositivo';

  @override
  String get codexStatusNoInternet => 'Não é necessário (Totalmente offline)';

  @override
  String get codexStatusCheckingDevice => 'Verificando dispositivo...';

  @override
  String get codexStatusCheckingModel => 'Verificando arquivo do modelo...';

  @override
  String get codexStatusLoadingContext =>
      'Carregando capítulos e contexto do personagem...';

  @override
  String get codexStatusStartingSession => 'Iniciando sessão do personagem...';

  @override
  String get codexToChatWith => 'para conversar com';

  @override
  String codexChatHint(String characterName) {
    return 'Fale com $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Arquivo do modelo não encontrado. Por favor, baixe primeiro.';

  @override
  String get storyWorldTitle => 'Mundo da História';

  @override
  String get charactersTab => 'Personagens';

  @override
  String get glossaryTab => 'Glossário';

  @override
  String get timelineTab => 'Linha do tempo';

  @override
  String get factionsTab => 'Facções';

  @override
  String get worldMapTab => 'Mapa Mundial';

  @override
  String get relationMapTab => 'Mapa de Relacionamento';

  @override
  String get factionName => 'Nome da Facção';

  @override
  String get factionMotto => 'Lema';

  @override
  String get factionMottoHint => 'Ex: Unidade faz força...';

  @override
  String get factionDescription => 'Descrição';

  @override
  String get factionColor => 'Cor';

  @override
  String get factionMembers => 'Membros';

  @override
  String get addFaction => 'Adicionar facção';

  @override
  String get editFaction => 'Editar facção';

  @override
  String get noFactionsYet => 'Nenhuma facção adicionada ainda.';

  @override
  String get selectMembers => 'Selecione membros';

  @override
  String memberCount(int count) {
    return '$count Membros';
  }

  @override
  String get addRelation => 'Adicionar relação';

  @override
  String get editRelation => 'Editar relação';

  @override
  String get relationType => 'Tipo';

  @override
  String get relationRomantic => '❤️ Romântico';

  @override
  String get relationEnemy => '⚔️ Inimigo';

  @override
  String get relationFamily => '👨‍👩‍👧 Família';

  @override
  String get relationAlly => '🤝 Aliado';

  @override
  String get relationRival => '🔥 Rival';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Traição';

  @override
  String get relationServant => '🛡️ Servo';

  @override
  String get relationPolitical => '🏛️ Político';

  @override
  String get relationMysterious => '❓ Misterioso';

  @override
  String get relationDescription => 'Descrição';

  @override
  String get relationStrength => 'Força da relação';

  @override
  String get relationDirection => 'Direção';

  @override
  String get oneWay => 'Mão Única';

  @override
  String get twoWay => 'Em dois sentidos';

  @override
  String get showAll => 'Todos';

  @override
  String get connections => 'conexões';

  @override
  String get noRelationsYet =>
      'Nenhuma relação de personagem adicionada ainda.';

  @override
  String get selectCharacter => 'Selecione o personagem';

  @override
  String get fromCharacter => 'De';

  @override
  String get toCharacter => 'Para';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'Vivo';

  @override
  String get statusDead => 'Morto';

  @override
  String get statusMissing => 'Ausente';

  @override
  String get statusUnknown => 'Desconhecido';

  @override
  String get firstAppearance => 'Primeira aparição';

  @override
  String get firstAppearanceHint => 'Ex: Capítulo 3';

  @override
  String get personalityTraits => 'Traços de Personalidade';

  @override
  String get addTrait => 'Adicionar característica';

  @override
  String get traitName => 'Nome da característica';

  @override
  String get traitNameHint => 'Ex: Coragem';

  @override
  String get traitValue => 'Valor (1-10)';

  @override
  String get characterGallery => 'Galeria de Personagens';

  @override
  String get addImage => 'Adicionar imagem';

  @override
  String get characterProfile => 'Perfil do personagem';

  @override
  String get worldMap => 'Mapa Mundial';

  @override
  String get uploadMap => 'Carregar mapa';

  @override
  String get addPin => 'Adicionar alfinete';

  @override
  String get editPin => 'Editar alfinete';

  @override
  String get pinTitle => 'Nome do local';

  @override
  String get pinDescription => 'Descrição do local';

  @override
  String get noPinsYet => 'Nenhum pino adicionado ainda.';

  @override
  String get noMapYet => 'Nenhum mapa mundial foi carregado ainda.';

  @override
  String get tapToAddPin => 'Toque no mapa para adicionar um alfinete';

  @override
  String get authorControls => 'Controles de autor';

  @override
  String get visibilitySettings => 'Configurações de visibilidade';

  @override
  String get hideItem => 'Esconder';

  @override
  String get showItem => 'Mostrar';

  @override
  String get spoilerProtection => 'Proteção contra spoilers';

  @override
  String get visibleAfterChapter => 'Visível após o capítulo';

  @override
  String get worldStats => 'Estatísticas Mundiais';

  @override
  String get hiddenItems => 'Itens ocultos';

  @override
  String get visibleItems => 'Itens visíveis';

  @override
  String get exploreWorld => 'Explorar o mundo';

  @override
  String get worldBuilding => 'Construção Mundial';

  @override
  String get noContentYet => 'Nenhum conteúdo adicionado ainda.';

  @override
  String get writeToCreateStory => 'Escreva para criar uma história';

  @override
  String get recordToCreateStory => 'Grave para criar uma história';

  @override
  String get voiceNoteManagementDesc =>
      'Há uma nota de voz anexada à sua história. O que você gostaria de fazer?';

  @override
  String get draftAutoLoaded => 'Rascunho carregado automaticamente';

  @override
  String get draftFound => 'Rascunho encontrado';

  @override
  String get draftRestoreQuestion =>
      'Você tem um rascunho não salvo. Você gostaria de carregá-lo?';

  @override
  String get noDelete => 'Não, excluir';

  @override
  String get yesLoad => 'Sim, carregar';

  @override
  String get selectHint => 'Selecione...';

  @override
  String get currentMembers => 'Membros Atuais';

  @override
  String get charactersCount => 'count Personagens';

  @override
  String get wordCountLabel => 'count Palavras';

  @override
  String get overview => 'Visão geral';

  @override
  String get analytics => 'Análise';

  @override
  String get quickLook => 'Olhar rápido';

  @override
  String get likesNoun => 'Curtidas';

  @override
  String get commentsNoun => 'Comentários';

  @override
  String get libraryNoun => 'Biblioteca';

  @override
  String get authorNoteTab => 'Nota do autor';

  @override
  String get storyTip => 'Dica de história';

  @override
  String get dashboardAuthorNoteDesc =>
      'Certifique-se de que a imagem da sua capa seja de alta qualidade. Os leitores clicam em capas atraentes 40% mais.';

  @override
  String get formatInteractive => 'História interativa';

  @override
  String get formatStandard => 'Padrão';

  @override
  String get interactiveStoryDesc =>
      'Crie uma ficção interativa com caminhos ramificados e finais diferentes com base nas escolhas do leitor.';

  @override
  String get standardStoryDesc =>
      'Experiência de leitura linear tradicional escrita capítulo por capítulo.';

  @override
  String get nodes => 'Nós';

  @override
  String get roadmap => 'Roteiro';

  @override
  String get howToWriteInteractive => 'Como escrever uma história interativa?';

  @override
  String get howToWriteStep1Title => 'Criar nó inicial';

  @override
  String get howToWriteStep1Desc =>
      'O primeiro nó adicionado se torna o ponto de entrada da história.';

  @override
  String get howToWriteStep2Title => 'Escreva o texto da história';

  @override
  String get howToWriteStep2Desc =>
      'Escreva os parágrafos que o leitor verá dentro do nó.';

  @override
  String get howToWriteStep3Title => 'Adicionar opções de decisão';

  @override
  String get howToWriteStep3Desc =>
      'Adicione botões como ‘Vá para a esquerda’, ‘Vá para a direita’ para o leitor.';

  @override
  String get howToWriteStep4Title => 'Vincular nós juntos';

  @override
  String get howToWriteStep4Desc => 'Selecione a qual nó cada decisão leva.';

  @override
  String get howToWriteStep5Title => 'Definir pontos finais';

  @override
  String get howToWriteStep5Desc =>
      'Marque os nós onde a história termina como \'Ponto final\'.';

  @override
  String get gotItClose => 'Entendi, perto';

  @override
  String get totalNodes => 'Total de nós';

  @override
  String get endPoints => 'Pontos finais';

  @override
  String get noChoiceNodes => 'Sem escolhas';

  @override
  String get unlinkedOptions => 'Desvinculado';

  @override
  String get fullyLinked => 'Totalmente vinculado';

  @override
  String get missingLink => 'Elo perdido';

  @override
  String get noOptions => 'Sem opções';

  @override
  String get endNode => 'Nó final';

  @override
  String get unlinked => 'Desvinculado';

  @override
  String get notSet => 'Não definido';

  @override
  String nodeOptions(int count) {
    return 'Opções: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Tem certeza de que deseja excluir este nó e suas opções vinculadas?';

  @override
  String get treeStartNode => 'Nó inicial';

  @override
  String get treeNormalNode => 'Nó Regular';

  @override
  String get treeEndNode => 'Nó final';

  @override
  String get treeWarning => 'Ausente/Erro';

  @override
  String routeTo(String target) {
    return 'Alvo: $target';
  }

  @override
  String get nodeEditor => 'Editor de nós';

  @override
  String get addNode => 'Adicionar novo nó';

  @override
  String get editNode => 'Editar nó';

  @override
  String get nodeTitle => 'Título do nó';

  @override
  String get nodeContent => 'Conteúdo da história';

  @override
  String get nodeTitleHint => 'Ex: A Floresta Negra';

  @override
  String get nodeContentHint =>
      'O que acontece nesta parte da história? Descreva a cena...';

  @override
  String get nodeIsEnd => 'Este é um ponto FIM?';

  @override
  String get nodeIsEndDesc =>
      'Se selecionado, nenhuma opção será dada e a história termina aqui.';

  @override
  String get options => 'Opções';

  @override
  String get addOption => 'Adicionar opção';

  @override
  String get optionTextHint => 'Ex: Vá mais fundo na floresta';

  @override
  String get targetNodeNotSet => 'Nó de destino não definido';

  @override
  String targetNodeSet(String target) {
    return 'Alvo: $target';
  }

  @override
  String get selectTargetNode => 'Selecione o nó de destino';

  @override
  String get nodeStartStart => 'Recomeçar';

  @override
  String nodeTransitions(int count) {
    return 'Etapa $count';
  }

  @override
  String get decisionRequired => 'Decisão necessária:';

  @override
  String get noOptionForReader =>
      'Nenhuma opção adicionada para o leitor aqui.';

  @override
  String get optionNotLinked =>
      'Esta opção ainda não está vinculada a nenhum nó!';

  @override
  String get storyEnd => 'O FIM';

  @override
  String storyEndSteps(int count) {
    return 'Você chegou a esse final em $count etapas!';
  }

  @override
  String get storyEndChoices => 'Suas escolhas levaram você a esse final.';

  @override
  String get playAgainDiff => 'Jogue novamente com opções diferentes';

  @override
  String get badgeInteractive => 'INTERATIVO';

  @override
  String get badgeDuet => 'DUETO';

  @override
  String get badgeAudioBook => 'AUDIOLIVRO';

  @override
  String get likeLoginRequired => 'Você precisa fazer login para curtir.';

  @override
  String get giftLoginRequired =>
      'Você precisa fazer login para enviar um presente.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Moedas enviadas ao autor! Obrigado 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Falha ao enviar presente: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Ocorreu um erro: $error';
  }

  @override
  String get targetNodeNotFound => 'Nó de destino não encontrado.';

  @override
  String get noDataFound => 'Nenhum dado encontrado.';

  @override
  String get goBack => 'Volte';

  @override
  String welcomeUser(String name) {
    return 'Bem vindo, $name';
  }

  @override
  String get writeJourneyReady =>
      'O que você pode fazer hoje em sua jornada de autoria?';

  @override
  String get coAuthors => 'Coautores';

  @override
  String get addCoAuthor => 'Adicionar';

  @override
  String get noCoAuthorsYet => 'Ainda não há coautores.';

  @override
  String get searchUserHint => 'Pesquisar com nome de usuário...';

  @override
  String get coAuthorInviteTitle => 'Convite do coautor';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName added you as a co-author to the story \'$storyTitle\'!';
  }

  @override
  String get unnamedStory => 'História sem nome';

  @override
  String get anonymousWriter => 'Um escritor';

  @override
  String currentlyEditing(String name) {
    return 'Atualmente editando: $name';
  }

  @override
  String get unnamedCoAuthor => 'Coautor';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Recomendamos deixar pelo menos 3 capítulos gratuitos para Codex Originals. Se os leitores gostarem dos primeiros capítulos, vão querer adquirir o resto da história.';

  @override
  String get swipeUpForNextCody =>
      'Deslize para cima para ver o próximo Cody\'s';

  @override
  String get featuresSection => 'CARACTERÍSTICAS';

  @override
  String get codexWrapped => 'Codex embrulhado';

  @override
  String get codexWrappedDesc => 'Seu resumo de leitura anual';

  @override
  String get readingChallenges => 'Desafios de leitura';

  @override
  String get readingChallengesDesc => 'Defina seus objetivos de leitura';

  @override
  String get writingStreak => 'Sequência de escrita';

  @override
  String get writingStreakDesc => 'Acompanhe seu hábito diário de escrita';

  @override
  String get bookClubs => 'Clubes do Livro';

  @override
  String get bookClubsDesc => 'Leia e discuta juntos';

  @override
  String get writingMarathon => 'Maratona de Escrita';

  @override
  String get writingMarathonDesc => 'Eventos estilo NaNoWriMo';

  @override
  String get wrappedLoading => 'Resumindo o seu ano...';

  @override
  String get wrappedNoData => 'Ainda não há dados suficientes';

  @override
  String get wrappedNoDataDesc =>
      'Continue lendo e escrevendo para desbloquear seu Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Deslizar';

  @override
  String wrappedYourYear(int year) {
    return '$year foi o seu ano!';
  }

  @override
  String get wrappedStoriesRead => 'histórias lidas';

  @override
  String get wrappedTopGenre => 'Gênero principal';

  @override
  String get wrappedTopGenreDesc => 'O gênero que roubou seu coração';

  @override
  String get wrappedReadingTime => 'Tempo total de leitura';

  @override
  String get wrappedReadingTimeDesc => 'horas gastas mergulhando em histórias';

  @override
  String get wrappedWordsRead => 'Maratona de palavras';

  @override
  String get wrappedWordsReadDesc => 'palavras lidas';

  @override
  String get wrappedWriterSoul => 'Alma do escritor';

  @override
  String get wrappedWriterSoulDesc => 'palavras escritas';

  @override
  String wrappedPercentile(int percentile) {
    return 'Você está no topo $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Entre os leitores do Codex';

  @override
  String get wrappedLongestStreak => 'Sequência mais longa';

  @override
  String get wrappedLongestStreakDesc =>
      'dias consecutivos de escrita - incrível!';

  @override
  String get quizTitle => 'Qual personagem você é?';

  @override
  String get quizDesc => 'Faça o teste de personalidade!';

  @override
  String get quizYouAre => 'Você é...';

  @override
  String quizShareText(String name) {
    return 'Eu tenho $name! Qual personagem você é? #Códice';
  }

  @override
  String get quizChatBtn => 'Bater papo';

  @override
  String get quoteStudioTitle => 'Cartão de cotação';

  @override
  String get quoteStudioShareBtn => 'Compartilhar';

  @override
  String get quoteCardTitle => 'Cartão de cotação';

  @override
  String get quoteShare => 'Compartilhar';

  @override
  String get challengesTitle => 'Desafios de leitura';

  @override
  String get challengesEmpty => 'Ainda não há metas definidas';

  @override
  String get challengesEmptyDesc =>
      'Estabeleça metas de leitura para aumentar sua motivação!';

  @override
  String get challengesAddGoal => 'Adicionar meta';

  @override
  String get challengesPickGoal => 'Escolha uma meta';

  @override
  String get challengesSetTarget => 'Defina sua meta';

  @override
  String challengesGoalSet(int target) {
    return 'Meta definida: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Meta de leitura';
  }

  @override
  String get challengeGenreExplorer => 'Explorador de gênero';

  @override
  String get challengeNewAuthors => 'Descoberta de novo autor';

  @override
  String get challengeReadingMarathon => 'Maratona de leitura';

  @override
  String get challengeChapterHunter => 'Capítulo Caçador';

  @override
  String get streakTitle => 'Sequência de escrita';

  @override
  String get streakDaysInRow => 'dias seguidos';

  @override
  String streakLongest(int days) {
    return 'Mais longo: $days dias';
  }

  @override
  String get streakCalendar => 'Escrevendo calendário';

  @override
  String get streakDailyGoal => 'Meta diária';

  @override
  String get streakRecordStreak => 'Sequência de recordes';

  @override
  String get streakFreezing => 'Streak está congelando!';

  @override
  String get streakFreezingDesc =>
      'Você não escreveu hoje. Resgate sua sequência por 10 moedas!';

  @override
  String get streakRescue => 'Resgatar';

  @override
  String get streakRescued => 'Raia resgatada! 🔥';

  @override
  String get streakNotEnoughCoins => 'Não há moedas suficientes';

  @override
  String get streakLessLabel => 'Menos';

  @override
  String get streakMoreLabel => 'Mais';

  @override
  String get streakWords => 'Palavras';

  @override
  String get bookClubTitle => 'Clubes do Livro';

  @override
  String get bookClubDiscover => 'Descobrir';

  @override
  String get bookClubMine => 'Meus clubes';

  @override
  String get bookClubCreate => 'Criar clube';

  @override
  String get bookClubJoin => 'Juntar';

  @override
  String get bookClubJoined => 'Entrei no clube! 🎉';

  @override
  String get bookClubCreated => 'Clube criado! 🎉';

  @override
  String get bookClubNoClubs => 'Ainda não há clubes. Crie o primeiro!';

  @override
  String get bookClubNoJoined => 'Você ainda não se juntou a nenhum clube';

  @override
  String get bookClubName => 'Nome do clube';

  @override
  String get bookClubDescription => 'Descrição';

  @override
  String get bookClubStoryId => 'ID da história (opcional)';

  @override
  String bookClubMembers(int count) {
    return '$count membros';
  }

  @override
  String get liveReadingTitle => 'Leitura ao vivo';

  @override
  String get liveLabel => 'AO VIVO';

  @override
  String get liveListeners => 'ouvintes';

  @override
  String get liveYouAreReading => 'Você está lendo';

  @override
  String get liveYouAreListening => 'Audição';

  @override
  String get liveReading => 'Você está lendo';

  @override
  String get liveListening => 'Audição';

  @override
  String get liveWriteMsg => 'Escreva uma mensagem...';

  @override
  String get liveChatHint => 'Digite uma mensagem...';

  @override
  String get liveSessionEnded => 'Sessão encerrada';

  @override
  String get betaReaderTitle => 'Selecione leitores beta';

  @override
  String get betaReaderInfo =>
      'Os leitores selecionados podem ler e comentar o capítulo antes de ser publicado. Você pode selecionar até 5 pessoas.';

  @override
  String betaReaderSend(int count) {
    return 'Enviar ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Enviado para $count leitores beta! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Nenhum seguidor encontrado';

  @override
  String get betaInviteTitle => '📝 Convite para leitura beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'You\'ve been invited to read \"$storyTitle\" — $chapterTitle before it\'s published!';
  }

  @override
  String get marathonTitle => 'Maratona de Escrita';

  @override
  String get marathonStyle => 'Estilo NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Eventos ativos';

  @override
  String get marathonLeaderboard => '🏆 Tabela de classificação';

  @override
  String get marathonNoEvents => 'Nenhum evento ativo no momento';

  @override
  String get marathonComingSoon => 'Grande maratona começa em novembro!';

  @override
  String get marathonJoin => 'Juntar';

  @override
  String marathonTargetWords(int target) {
    return 'Alvo: $target palavras';
  }

  @override
  String get marathonJoined => 'Você entrou na maratona! ✍️';

  @override
  String get marathonWords => 'palavras';

  @override
  String marathonTarget(int count) {
    return 'Alvo: $count palavras';
  }

  @override
  String marathonWordCount(int count) {
    return '$count palavras';
  }

  @override
  String get giftChapterTitle => '🎁 Presente do episódio!';

  @override
  String get giftChapterPrice => 'Por 5 moedas';

  @override
  String get giftSearchUser => 'Pesquisar usuário...';

  @override
  String get giftSendBtn => 'Enviar 🎁';

  @override
  String get giftNotEnoughCoins => 'Não há moedas suficientes';

  @override
  String get giftAlreadyOwned => 'Este usuário já possui este capítulo';

  @override
  String get giftNotifTitle => '🎁 Presente do Capítulo!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gifted you the chapter \"$chapter\"!';
  }

  @override
  String get audioComments => 'Comentários de áudio';

  @override
  String get audioCommentsRecord => 'Registro';

  @override
  String get audioCommentsStop => 'Parar';

  @override
  String get audioCommentsEmpty =>
      'Ainda não há comentários de áudio. Seja o primeiro! 🎙️';

  @override
  String get audioCommentAdded => 'Comentário de áudio adicionado!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Toque para revelar';

  @override
  String purchaseBuyAll(int price) {
    return 'Compre tudo (moedas $price)';
  }

  @override
  String get purchaseBuyAllDesc => 'Desbloqueie todos os capítulos de uma vez';

  @override
  String get purchaseBuyAllTitle => 'Compre todos os capítulos';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Desbloquear todos os capítulos com moedas $price? (20% de desconto!)';
  }

  @override
  String get purchaseBuyBtn => 'COMPRAR';

  @override
  String get purchaseSuccess => 'Todos os capítulos desbloqueados! 🎉';

  @override
  String get pdfExportTitle => 'Baixe como PDF';

  @override
  String get pdfExportDesc => 'Leia a história off-line';

  @override
  String get pdfGenerating => 'Gerando PDF...';

  @override
  String get pdfGenerateError => 'Não foi possível gerar PDF';

  @override
  String get voiceMappingTitle => 'Mapeamento de voz';

  @override
  String get voiceMappingSave => 'Salvar';

  @override
  String get voiceMappingInfo =>
      'Selecione uma voz diferente para cada personagem. Durante a leitura do TTS, os diálogos serão lidos com a voz mapeada.';

  @override
  String get voiceMappingSaved => 'Mapeamentos de voz salvos! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narrador';

  @override
  String get fanficLabel => 'Ficção de fãs';

  @override
  String get fanficOriginalStory => 'História original';

  @override
  String get fanficBadge => 'FAN FICÇÃO';

  @override
  String get fanficCreateLabel => 'Isso é uma fanfic?';

  @override
  String get fanficSelectOriginal => 'Selecione a história original';

  @override
  String get storyViews => 'Visualizações';

  @override
  String get storyLikes => 'Curtidas';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Concluído';

  @override
  String get storyOngoing => 'Em andamento';

  @override
  String get storyCopyright => 'Direitos autorais';

  @override
  String get storyAllRightsReserved => 'Todos os direitos reservados';

  @override
  String get storyTargetAudience => 'Público-alvo';

  @override
  String get storyGeneral => 'Em geral';

  @override
  String storyChapter(int num) {
    return 'Capítulo $num';
  }

  @override
  String get settingsLibrary => 'Biblioteca';

  @override
  String get editorPicksManagement => 'Gerenciamento de escolhas do editor';

  @override
  String get editorPicksAddList => 'Adicionar lista';

  @override
  String get editorPicksCreateNew => 'Criar novo';

  @override
  String get editorPicksShowOnHome => 'Mostrar na página inicial';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Quando esse recurso estiver desativado, as seleções não aparecerão na página inicial.';

  @override
  String get editorPicksNoneYet => 'Nenhuma escolha do editor ainda';

  @override
  String get editorPicksGetStarted =>
      'Comece com \"Adicionar lista\" ou \"Criar nova\"';

  @override
  String get editorPicksUntitled => 'Sem título';

  @override
  String get editorPicksUnknown => 'Desconhecido';

  @override
  String editorPicksStoryCount(int count) {
    return '$count histórias';
  }

  @override
  String get editorPicksDeactivate => 'Desativar';

  @override
  String get editorPicksActivate => 'Ativar';

  @override
  String get editorPicksChangePriority => 'Alterar prioridade';

  @override
  String get editorPicksEdit => 'Editar';

  @override
  String get editorPicksDeleteLabel => 'Excluir';

  @override
  String get editorPicksPriorityHint => 'Prioridade (maior = superior)';

  @override
  String get editorPicksCancel => 'CANCELAR';

  @override
  String get editorPicksSave => 'SALVAR';

  @override
  String get editorPicksDeleteTitle => 'Excluir seleção';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" será excluído. Tem certeza?';
  }

  @override
  String get editorPicksDeleteButton => 'EXCLUIR';

  @override
  String get editorPicksImportPublicLists => 'Importar listas públicas';

  @override
  String get editorPicksNoPublicLists =>
      'Nenhuma lista de leitura pública encontrada';

  @override
  String get editorPicksUnnamed => 'Sem nome';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" adicionado às escolhas do editor!';
  }

  @override
  String get editorPicksDefaultCurator => 'Editores do Codex';

  @override
  String get editorPicksNewPickTitle => 'Escolha do novo editor';

  @override
  String get editorPicksTitleLabel => 'Título';

  @override
  String get editorPicksTitleHint => 'Para dias chuvosos...';

  @override
  String get editorPicksCuratorLabel => 'Nome do editor';

  @override
  String get editorPicksCoverUrlLabel => 'URL de capa (opcional)';

  @override
  String get editorPicksTagsLabel => 'Tags (separadas por vírgula)';

  @override
  String get editorPicksTagsHint => 'romântico, aventura';

  @override
  String get editorPicksCreateButton => 'CRIAR';

  @override
  String get editorPicksCreatedSuccess => 'Nova escolha criada!';

  @override
  String get editorPicksEditTitle => 'Editar seleção';

  @override
  String get editorPicksCoverUrlShort => 'URL de capa';

  @override
  String get editorPicksTagsShortLabel => 'Tags (vírgula)';

  @override
  String get editorPicksUpdateButton => 'ATUALIZAR';

  @override
  String get editorPicksSectionTitle => 'Escolhas do Editor';

  @override
  String get storyDnaTitle => 'O DNA da sua história';

  @override
  String get storyDnaSubtitle => 'Seus hábitos de leitura';

  @override
  String get writerStories => 'Histórias';

  @override
  String get writerReads => 'Lê';

  @override
  String get writerFollowers => 'Seguidores';

  @override
  String get searchInStories => 'Pesquise nos stories...';

  @override
  String get collaboratorsTab => 'Colaboradores';

  @override
  String get quickActions => 'Ações rápidas';

  @override
  String get previewAction => 'Visualização';

  @override
  String get finishAction => 'Terminar';

  @override
  String get continueAction => 'Continuar';

  @override
  String get mapTab => 'Mapa';

  @override
  String get relationsTab => 'Relações';

  @override
  String get detailedAnalysis => 'Análise detalhada';

  @override
  String get analyticsSubtitle =>
      'Descubra o desempenho e o público da sua história.';

  @override
  String get editMetadata => 'Editar metadados';

  @override
  String get markAsCompleted => 'Marcar como concluído';

  @override
  String get markAsOngoing => 'Marcar como em andamento';

  @override
  String get dangerZone => 'Zona de perigo';

  @override
  String get deleteStoryPermanently => 'Excluir história permanentemente';

  @override
  String get globalRanking => 'CLASSIFICAÇÃO GLOBAL';

  @override
  String get newAudioChapterTitle => 'Novo capítulo de áudio';

  @override
  String get untitledStory => 'Sem título';

  @override
  String get anAuthor => 'Um autor';

  @override
  String get tapToContinue => 'Toque para continuar';

  @override
  String get deleteDraft => 'Excluir rascunho';

  @override
  String get deleteDraftConfirm =>
      'Tem certeza de que deseja excluir permanentemente este rascunho?';

  @override
  String get deleteAction => 'Excluir';

  @override
  String get analysisTab => 'Análise';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Não há capítulos suficientes para análise.';

  @override
  String get engagementScore => 'Pontuação de engajamento';

  @override
  String get readingConsistency => 'Consistência de leitura';

  @override
  String get chapterTransitionRate => 'Taxa de transição de capítulo (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Gerenciar assinatura';

  @override
  String get mySubscribers => 'Meus assinantes';

  @override
  String get mySubscribersDesc => 'Veja seus assinantes';

  @override
  String get appearance => 'Aparência';

  @override
  String get mySubscriptionsTitle => 'Minhas assinaturas';

  @override
  String get webVersionBeta => 'VERSÃO WEB (BETA)';

  @override
  String get webServer => 'Servidor Web';

  @override
  String webServerRunning(String url) {
    return 'Em execução: $url';
  }

  @override
  String get webServerDesc =>
      'Escreva suas histórias no navegador do seu desktop';

  @override
  String get addressCopied => 'Endereço copiado para a área de transferência!';

  @override
  String get webVersionTitle => 'Versão Web do Codex';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'A versão web do Codex está atualmente em beta e em desenvolvimento ativo. Este recurso está disponível exclusivamente para autores que usam o aplicativo.';

  @override
  String get whyWebVersion => 'Por que versão web?';

  @override
  String get webFeature1 =>
      'Escreva confortavelmente em uma tela grande — use a tela ampla e o teclado completo do seu desktop para escrever suas histórias com muito mais eficiência.';

  @override
  String get webFeature2 =>
      'Sincronização instantânea – tudo o que você escreve no seu telefone ou na web aparece instantaneamente na outra plataforma.';

  @override
  String get webFeature3 =>
      'Experiência de redação profissional — leve sua experiência de autor para o próximo nível com um editor mais amplo, barra de ferramentas avançada e interface personalizada para desktop.';

  @override
  String get connectionInfo => 'Informações de conexão';

  @override
  String get connectionDesc =>
      'Abra o endereço acima no navegador do seu computador. Seu telefone e computador devem estar na mesma rede Wi-Fi.';

  @override
  String get betaWarning =>
      'Alguns recursos podem ser limitados durante a versão beta ou podem ocorrer erros inesperados. Suporta 13 idiomas diferentes, mas pode haver traduções ausentes. Seu feedback é muito valioso para nós.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'tema';

  @override
  String get themeLight => 'Luz';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get chooseTheme => 'Escolha o tema';

  @override
  String get followDeviceSetting => 'Siga a configuração do dispositivo';

  @override
  String get brightTheme => 'Tema brilhante';

  @override
  String get darkThemeDesc => 'Tema escuro';

  @override
  String get wrappedTotalReadTime => 'Tempo total de leitura';

  @override
  String get wrappedReadHoursDesc => 'horas mergulhadas em histórias';

  @override
  String get wrappedWordMarathon => 'Maratona de palavras';

  @override
  String get wrappedAuthorSoul => 'Alma do autor';

  @override
  String get wrappedWordsWrittenDesc => 'palavras escritas';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Principais $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Entre os leitores do Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days dias';
  }

  @override
  String get wrappedStreakDesc => 'escreveu consecutivamente - incrível!';

  @override
  String get wrappedKeepExploring => 'Continue explorando!';

  @override
  String get challengeYearlyBooksDesc =>
      'Quantas histórias você lerá este ano?';

  @override
  String get challengeMonthlyGenres => 'Explorador de gênero';

  @override
  String get challengeMonthlyGenresDesc =>
      'Leia histórias de diferentes gêneros este mês';

  @override
  String get challengeNewAuthorsDesc => 'Descubra novos autores este ano';

  @override
  String get challengeReadingHours => 'Maratona de leitura';

  @override
  String get challengeReadingHoursDesc =>
      'Quantas horas você vai ler este ano?';

  @override
  String get challengeChaptersRead => 'Capítulo Caçador';

  @override
  String get challengeChaptersReadDesc =>
      'Quantos capítulos você terminará este ano?';

  @override
  String get challengeTypeTitle1 => 'Meta anual de leitura';

  @override
  String get challengeTypeTitle2 => 'Explorador de gênero';

  @override
  String get challengeTypeTitle3 => 'Descoberta de novo autor';

  @override
  String get challengeTypeTitle4 => 'Maratona de leitura';

  @override
  String get challengeTypeTitle5 => 'Capítulo Caçador';

  @override
  String get challengeTypeDesc1 => 'leia histórias';

  @override
  String get challengeTypeDesc2 => 'descubra diferentes gêneros';

  @override
  String get challengeTypeDesc3 => 'descubra novos autores';

  @override
  String get challengeTypeDesc4 => 'horas de leitura';

  @override
  String get challengeTypeDesc5 => 'terminar capítulos';

  @override
  String get bookClubNotStarted => 'Ainda não começou';

  @override
  String get bookClubDefaultName => 'Clube do Livro';

  @override
  String get bookClubWeek1 => 'Semana 1';

  @override
  String get challengeDefault => 'Desafio';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Digitando...';

  @override
  String get startChatConversation =>
      'Envie a primeira mensagem para iniciar a conversa.';

  @override
  String get chatBubblePost => 'Publicar';

  @override
  String get chatBubblePostNotFound => 'Postagem não encontrada';

  @override
  String get chatBubbleAnonymous => 'Anônimo';

  @override
  String get chatBubbleStory => 'História';

  @override
  String get chatBubbleRead => 'Ler';

  @override
  String get errorLoadingContent => 'Erro ao carregar conteúdo.';

  @override
  String get newLikeTitle => 'Novo gosto!';

  @override
  String chapterWithNumber(int number) {
    return 'Capítulo $number';
  }

  @override
  String get nextChapter => 'PRÓXIMO CAPÍTULO';

  @override
  String get prevChapter => 'CAPÍTULO ANTERIOR';

  @override
  String get shareSelectedText => 'Compartilhe o texto selecionado';

  @override
  String get selectTextFirst => 'Selecione o texto primeiro';

  @override
  String get shareAsDiscussionDescription =>
      'Compartilhar como uma postagem nas discussões';

  @override
  String get shareStoryToFriendDescription =>
      'Envie a história como uma mensagem';

  @override
  String get selectTextToShare => 'Selecione o texto para compartilhar';

  @override
  String get autoArrange => 'Organização automática';

  @override
  String get factionPowerInfluence => 'Valores de poder e influência';

  @override
  String get factionPower => 'Poder';

  @override
  String get factionInfluence => 'Influência';

  @override
  String get factionLeader => 'Líder da facção';

  @override
  String get factionLeaderRole => 'Líder';

  @override
  String get factionNoLeaderSelected => 'Nenhum líder selecionado';

  @override
  String get factionNoLeader => 'Sem líder';

  @override
  String get factionNoMembers => 'Ainda não há membros nesta facção.';

  @override
  String factionPowerPercent(String value) {
    return 'Poder da facção: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Influência: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Líder: $name';
  }

  @override
  String get factionPowerLabel => 'Poder';

  @override
  String get factionInfluenceLabel => 'Influência';

  @override
  String get timelineDateLabel => 'Data/Hora';

  @override
  String get mapLoadError => 'Não foi possível carregar o mapa (CORS/Rede)';

  @override
  String get mapCartographyPanel => 'PAINEL DE CARTOGRAFIA';

  @override
  String get mapAllLocations => 'Todos os locais';

  @override
  String get mapNoLocationsFound => 'Nenhum local encontrado.';

  @override
  String get mapPinLocationType => 'Tipo de localização';

  @override
  String get mapPinDefault => 'Ponto Padrão';

  @override
  String get mapPinCastle => 'Castelo / Fortaleza';

  @override
  String get mapPinCity => 'Cidade / Assentamento';

  @override
  String get mapPinForest => 'Floresta/Região';

  @override
  String get mapPinDungeon => 'Masmorra / Adega';

  @override
  String get mapPinTemple => 'Templo / Área Sagrada';

  @override
  String get relationTreeView => 'Árvore genealógica';

  @override
  String get relationNetworkView => 'Rede de Relacionamento';

  @override
  String generationLevel(int level) {
    return 'Geração $level';
  }

  @override
  String get spouse => 'Cônjuge';

  @override
  String get siblings => 'Irmãos';

  @override
  String get descendants => 'Descendentes';

  @override
  String get ancestors => 'Ancestrais';

  @override
  String get familyTreeTab => 'Árvore genealógica';

  @override
  String get moreFamilyTrees => 'Mais';

  @override
  String get createFamilyTree => 'Criar árvore genealógica';

  @override
  String get familyTreeName => 'Nome de família';

  @override
  String get familyTreeNameHint => 'por exemplo Família Crawley';

  @override
  String get addFamilyMember => 'Adicionar membro';

  @override
  String get editFamilyMember => 'Editar membro';

  @override
  String get memberName => 'Nome';

  @override
  String get memberNameHint => 'Digite o nome da pessoa';

  @override
  String get relatedTo => 'Relacionado a';

  @override
  String get relationLabelTitle => 'Relação';

  @override
  String get relationLabelHint => 'por exemplo Filho, Filha, Cônjuge, Neto...';

  @override
  String get familyFounder => 'Fundador da família';

  @override
  String get noFamilyTreesYet => 'Nenhuma árvore genealógica criada ainda.';

  @override
  String get noMembersYet =>
      'Ainda não há membros nesta árvore.\nComece adicionando o fundador.';

  @override
  String get deleteFamilyTree => 'Excluir árvore genealógica';

  @override
  String get deleteMember => 'Excluir membro';

  @override
  String get familyTreeDeleteConfirm =>
      'Tem certeza de que deseja excluir esta árvore genealógica e todos os seus membros?';

  @override
  String get memberDeleteConfirm =>
      'Tem certeza de que deseja excluir este membro?';

  @override
  String get familyTreeCreated => 'Árvore genealógica criada.';

  @override
  String get selectNone => 'Nenhum (Ancestral Raiz)';

  @override
  String get founderLabel => 'Fundador';

  @override
  String get swipeUpDiscover => 'Deslize para cima para descobrir';

  @override
  String get postSaved => 'Postagem salva!';

  @override
  String get postUnsaved => 'Postagem removida de salva.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Deslizar diariamente para a esquerda: $count';
  }

  @override
  String get matchEveryone => 'Todos';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Shared Interest: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => 'Gosto de ficção compartilhada ✍️';

  @override
  String get authorCompatibility => 'Compatibilidade do autor ✨';

  @override
  String get itsAMatch => 'É UMA PARTIDA! 🎉';

  @override
  String get icebreakerPrompt =>
      'Quebra-gelo: pergunte a eles:\n\"O que mais te inspira na hora de escrever?\" ✍️';

  @override
  String get addBook => 'Adicionar livro';

  @override
  String get matchProfilePreviewReason => 'Visualização do perfil ✨';

  @override
  String get profileDefaultName => 'Nome';

  @override
  String get genrePsychology => 'Psicologia';

  @override
  String get genrePersonalGrowth => 'Crescimento Pessoal';

  @override
  String get focusModeTitle => 'Modo Foco (Pomodoro)';

  @override
  String get focusModeTooltip => 'Modo Foco (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Defina o seu tempo de leitura e mantenha-se focado. Vai ganhar 25 XP quando o tempo acabar!';

  @override
  String get focusModeComplete =>
      'Completou o Modo Foco com sucesso! Ganhou 25 XP.';

  @override
  String get focusModeCongrats => 'Parabéns!';

  @override
  String get focusModeClose => 'Fechar';

  @override
  String get focusModePause => 'Pausar';

  @override
  String get focusModeResume => 'Continuar';

  @override
  String get focusModeStop => 'Parar';

  @override
  String get focusModeTestLabel => '10 Seg (Modo Teste)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Mensagens';

  @override
  String get newDiscussion => 'NOVA DISCUSSÃO';

  @override
  String get filters => 'FILTROS';

  @override
  String get allPosts => 'Todas as postagens';

  @override
  String get popularTopics => 'Tópicos populares';

  @override
  String get myPosts => 'Minhas postagens';

  @override
  String get communityFeed => 'Feed da comunidade';

  @override
  String get searchDiscussionsHint => 'Pesquisar discussões...';

  @override
  String get popupAnnouncements => 'Anúncios pop-up';

  @override
  String get popupAnnouncementsDesc =>
      'Gerencie pop-ups de anúncios personalizados exibidos aos usuários na inicialização do aplicativo e da web.';

  @override
  String get newPopupAnnouncement => 'Novo anúncio pop-up';

  @override
  String get editPopupAnnouncement => 'Editar anúncio';

  @override
  String get popupTitle => 'Título do anúncio';

  @override
  String get popupMessage => 'Mensagem de anúncio';

  @override
  String get popupImageUrl => 'URL da imagem do banner (opcional)';

  @override
  String get popupButtonText => 'Texto do botão';

  @override
  String get popupActionUrl => 'Link de ação (URL - opcional)';

  @override
  String get popupActiveDays => 'Duração da exibição';

  @override
  String get popupPlatform => 'Plataforma Alvo';

  @override
  String get popupAllPlatforms => 'Todas as plataformas';

  @override
  String get popupOnlyMobile => 'Somente celular';

  @override
  String get popupOnlyWeb => 'Apenas Web';

  @override
  String get popupPublishNow => 'Publicar agora';

  @override
  String get popupAutoTranslateAll => 'Traduzir para todos os idiomas';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Traduzido automaticamente com sucesso para 13 idiomas! Verifique as guias para revisar.';

  @override
  String get popupPreview => 'Visualização';

  @override
  String get popupPreviewMode =>
      'Modo de visualização (teste de administrador)';

  @override
  String get popupStatistics => 'Estatísticas';

  @override
  String get popupViews => 'Visualizações';

  @override
  String get popupClicks => 'Cliques';

  @override
  String get popupCtr => 'Taxa de cliques (CTR)';

  @override
  String get popupRemainingDays => 'Duração restante';

  @override
  String get popupUnlimited => 'Ilimitado / Indefinido';

  @override
  String get popupResetStats => 'Redefinir estatísticas';

  @override
  String get popupDeleteConfirm =>
      'Tem certeza de que deseja excluir este anúncio?';

  @override
  String get popupResetStatsConfirm =>
      'Tem certeza de que deseja redefinir os contadores estatísticos?';

  @override
  String get popupNoAnnouncements => 'Nenhum anúncio pop-up adicionado ainda.';

  @override
  String get popupInspectNow => 'Inspecione agora';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Para assinar o autor e acessar conteúdo premium, use o aplicativo móvel Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'O pedido de assinatura não foi aprovado ou ativo.';

  @override
  String get directMessages => 'Mensagens Diretas';

  @override
  String get selectChatToStart =>
      'Selecione uma conversa na lista para começar a conversar.';

  @override
  String get searchChats => 'Pesquisar chats ou usuários...';

  @override
  String get typeYourMessage => 'Digite uma mensagem...';

  @override
  String get onlineNow => 'On-line';

  @override
  String get adminPortal => 'Portal de administração do Codex';

  @override
  String get adminPortalSubtitle =>
      'Centro completo de gerenciamento de sistema, conteúdo e usuários';

  @override
  String get creativeCommons => 'Creative Commons (Atribuição)';

  @override
  String get hikayeyiSil => 'Excluir história';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Ele envia notificações de flores emoji de acordo com o idioma do dispositivo do usuário.';

  @override
  String get profilBasariylaTamamlandi => 'Perfil concluído com sucesso!';

  @override
  String get yetkisizErisim => '⛔ ACESSO NÃO AUTORIZADO';

  @override
  String get yeniHikayeBaslat => 'Comece uma nova história';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Imagem grande que aparecerá no topo do seu perfil. Recomendado: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Notificação enviada para contagem de usuário!';

  @override
  String get buHikayeYetiskinIcerik => 'Esta história contém conteúdo adulto.';

  @override
  String get gider => 'VAI';

  @override
  String get dugumKaydedildi => 'O nó é salvo.';

  @override
  String get str1Bolum => '1 episódio';

  @override
  String get yeniBolumYaz => 'Escreva um novo capítulo';

  @override
  String get hikayeYayinlansinMi => 'Publicar a história?';

  @override
  String get kanalBulunamadi => 'Canal não encontrado.';

  @override
  String get str7Gun1Hafta => '7 dias (1 semana)';

  @override
  String get hataNexterror => 'Erro: próximo.erro';

  @override
  String get paraKazanmaSatinAlma =>
      'Ganhar dinheiro, compras e responsabilidades';

  @override
  String get istatistiklerSifirlandi => 'As estatísticas foram redefinidas.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Ainda não há comentários.\\nSeja o primeiro a comentar!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Rolagem inteligente com viva-voz';

  @override
  String get bolumBasligiYazin => 'Escreva um título de seção...';

  @override
  String get hikayeyiSil1 => 'EXCLUIR HISTÓRIA';

  @override
  String get bosBolumEkle => 'Adicionar seção vazia';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Você não pode enviar presentes para sua própria história!';

  @override
  String get ortalamaOkumaSuresi => 'TEMPO MÉDIO DE LEITURA';

  @override
  String get kapakFotografiGuncellendi => 'Foto da capa atualizada!';

  @override
  String get buHikayeIcinHediye =>
      'O recurso de envio de presentes não está ativo para esta história.';

  @override
  String get henuzTartismaBulunmuyor => 'Ainda não há discussões.';

  @override
  String get girisYapmalisiniz => 'Você deve fazer login.';

  @override
  String get sihirbazMaceraniziHazirladi => 'O mago preparou sua aventura!';

  @override
  String get magazaUrunIdSku => 'ID do produto da loja (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'ENVIAR NOTIFICAÇÃO PARA TODOS OS USUÁRIOS';

  @override
  String get bolumleriYonet => 'Gerenciar seções';

  @override
  String get girisYapmanizGerekiyor => 'Você precisa fazer login';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'À medida que você adiciona nós, o roteiro será criado automaticamente.';

  @override
  String get islemYapiliyor => 'Transação em andamento...';

  @override
  String get ulkeDagilimi => '🌍 DISTRIBUIÇÃO POR PAÍS';

  @override
  String get tarihformatdatedata => 'DATA: _formatDate(dados[';

  @override
  String get metinKopyalandi => 'Texto copiado';

  @override
  String get secenekI1Orn => 'Opção i + 1 (Ex: Mover para a esquerda)';

  @override
  String get profilFotografi => 'Foto do perfil';

  @override
  String get sonGuncellenen => 'Última atualização';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'O arquivo de áudio foi carregado com sucesso.';

  @override
  String get buyut => 'ampliar';

  @override
  String get hikayeBasariylaSilindi => 'A história foi excluída com sucesso.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Ainda não há dados de idioma do usuário.';

  @override
  String get codexYoneticiKonsolu => 'Console de administração do Codex';

  @override
  String get str30Gun1Ay => '30 dias (1 mês)';

  @override
  String get sesEsleme => 'Correspondência de voz';

  @override
  String get pleaseSelectAChannel => 'Selecione uma imagem do canal';

  @override
  String get coinMiktari => 'VALOR DA MOEDA';

  @override
  String get siralamayiGuncelle => 'Atualizar classificação';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Códice. Todos os direitos reservados.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Seu voto foi registrado com sucesso! O destino da história está sendo determinado.';

  @override
  String get gelir => 'RENDA';

  @override
  String get birMesajYazinGondermek =>
      'Digite uma mensagem... (Enter para enviar, Shift+Enter para nova linha)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Gerencie a segurança da sua conta e as preferências do usuário.';

  @override
  String get profilFotografiGuncellendi => 'Foto do perfil atualizada!';

  @override
  String get profiliGor => 'Ver perfil';

  @override
  String get gelismisOzellikler => 'RECURSOS AVANÇADOS';

  @override
  String get sekmeBulunamadi => 'Guia não encontrada';

  @override
  String get appleGirisHatasiE => 'Erro de login da Apple: e';

  @override
  String get profiliGoruntule => 'Ver perfil';

  @override
  String get detayIcinTikla => 'Clique para detalhes';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Ative/desative os recursos de IA para todos os usuários.';

  @override
  String get str1BuradanBasla => '1. COMECE AQUI';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Tem certeza de que deseja sair da sua conta?';

  @override
  String get ornekAlintiEkle => '🎲 Adicionar amostra de cotação';

  @override
  String get str3Gun => '3 dias';

  @override
  String get hikayeDallanmaHaritasi => 'Mapa de ramificação da história';

  @override
  String get enCokOkunan10 => 'As 10 histórias mais lidas';

  @override
  String get yazarVeyaKullaniciAra => 'Pesquise por autor ou usuário...';

  @override
  String get buyuMaceraOkulVe =>
      'Magia, aventura, escola e universos imersivos';

  @override
  String get ornCodex32Buyuk => 'Ex: Atualização principal do Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Crie e monte uma nova partição';

  @override
  String get otomatikTaslakOlusturur => 'Cria rascunhos automaticamente';

  @override
  String get yorumunuzuYazin => 'Escreva seu comentário...';

  @override
  String get lutfenBirHikayeSecin => 'Por favor, escolha uma história.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Publicar como uma história paga';

  @override
  String get degistir => 'Mudança';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Notificação enviada para contagem de usuários em idiomas[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Nenhum arquivo encontrado para reproduzir';

  @override
  String get yoneticiPaneliniAc => 'Abra o painel de administração';

  @override
  String get siralama => 'Classificar por';

  @override
  String get henuzMesajinizYok => 'Você ainda não tem mensagens';

  @override
  String get str10801620Onerilir => '1080×1620 recomendado';

  @override
  String get okumaHizi => 'Velocidade de leitura';

  @override
  String get lutfenEnAzBir =>
      'Preencha o título e o texto do anúncio em pelo menos um idioma.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Link de referência (URL - comum para todos os idiomas)';

  @override
  String get str14Gun2Hafta => '14 dias (2 semanas)';

  @override
  String get str10Bolum => '10 episódios';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Ainda não há dados de gênero.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Regras da plataforma, termos de uso e políticas de privacidade.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Avatar circular que aparecerá em suas histórias e comentários.';

  @override
  String get sehirDagilimi => '🏙️ DISTRIBUIÇÃO DA CIDADE';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Envia notificação para todos os usuários.';

  @override
  String get tumHayaletVerileriSiler =>
      'Exclui todos os dados fantasmas e sincroniza os contadores com dados reais.';

  @override
  String get altin => 'ouro';

  @override
  String get enCokBegenilen => 'Mais curtidos';

  @override
  String get magazaUrunId => 'ARMAZENAR ID DO PRODUTO';

  @override
  String get enFazla2Secenek => 'Máximo de 2 opções';

  @override
  String get kisaBirAltNot =>
      'Você pode adicionar uma breve nota de rodapé ou contexto.';

  @override
  String get kapakResmiSec => 'Selecione a imagem da capa';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Texto do anúncio a ser mostrado aos usuários...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Tem certeza de que deseja excluir esta seção? Esta ação não pode ser desfeita.';

  @override
  String get nasilYapilir => 'Como fazer?';

  @override
  String get dileOzelBildirim => 'AVISO ESPECÍFICO DE IDIOMA';

  @override
  String get fotografYuklenemediE => 'Falha ao carregar foto: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Nova seção criada e vinculada: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Nenhuma mensagem foi enviada para o canal ainda.';

  @override
  String get ozelBirArkaPlan =>
      'Carregue uma foto de fundo personalizada ou personalize gradientes de cores.';

  @override
  String get yeniDuyuru => 'NOVO ANÚNCIO';

  @override
  String get str90Gun3Ay => '90 dias (3 meses)';

  @override
  String get duyuruSilindi => 'O anúncio foi excluído.';

  @override
  String get hataSnapshoterror => 'Erro: instantâneo.error';

  @override
  String get yorumGonderilemedi => 'Não foi possível enviar o comentário.';

  @override
  String get duyuruyuSil => 'Excluir anúncio';

  @override
  String get buHikayeyeIlkYorumu => 'Seja o primeiro a comentar esta história!';

  @override
  String get ilkBolumuYaz => 'Escreva o primeiro capítulo';

  @override
  String get gelismisDuzenleyici => 'Editor Avançado';

  @override
  String get bildirimIcerigi => 'Conteúdo de notificação';

  @override
  String get bolumBasligi => 'Título da seção...';

  @override
  String get buHikayeninTelifHaklari =>
      'Os direitos autorais desta história pertencem a mim.';

  @override
  String get coinMiktari1 => 'Quantidade de moedas';

  @override
  String get sesEslemeleriKaydedildi => 'Correspondências de voz gravadas!';

  @override
  String get str3YazarNotuAciklama => '3. Nota/Descrição do Autor (Opcional)';

  @override
  String get kirpBaslangic => 'Início do corte';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Ganhe dinheiro com seus trabalhos, aumente seu status de autor e participe de eventos.';

  @override
  String get enCokOkunan => 'Mais lido';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Anúncio pop-up multilíngue publicado com sucesso!';

  @override
  String get sesliOkumaTts => 'Ler em voz alta (TTS)';

  @override
  String get fiyatCurrencysym => 'PREÇO (moedaSym)';

  @override
  String get onizleTest => 'Visualização (teste)';

  @override
  String get ceviriHatasiE => 'Erro de tradução: e';

  @override
  String get hataE => 'Erro: e';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Erro ao selecionar arquivo de áudio: e';

  @override
  String get konumAlinamadiE => 'Falha ao obter localização: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Os reparos salvam dados de sequência.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Entregue com sucesso a todos os usuários.';

  @override
  String get anaSayfayaDon => 'Retornar à página inicial';

  @override
  String get yeniSohbetBaslat => 'Iniciar novo bate-papo';

  @override
  String get satis => 'VENDA';

  @override
  String get vazgec => 'Cancelar';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Escreva uma frase ou citação contundente que chame a atenção dos leitores.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Faça upgrade para uma experiência sem anúncios, episódios exclusivos e muito mais.';

  @override
  String get koleksiyonAdi => 'Nome da coleção...';

  @override
  String get yeniYorum => 'Novo comentário';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Sua história se tornará visível para os leitores. Você quer continuar?';

  @override
  String get kucult => 'reduzir';

  @override
  String get sistemOnarildiResult => '✅ Sistema reparado: resultado[';

  @override
  String get topluSistemMesaji => 'Mensagem do sistema em massa';

  @override
  String get str365Gun1Yil => '365 dias (1 ano)';

  @override
  String get burasiHenuzBaglanmadi => 'Este lugar ainda não está conectado!';

  @override
  String get dileOzelTopluBildirim =>
      'Notificação em massa específica de idioma';

  @override
  String get mesajIcerigi => 'Conteúdo da mensagem';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episódios que você pode ouvir de dubladores mestres';

  @override
  String get ayarlarYakindaEklenecek =>
      'As configurações serão adicionadas em breve';

  @override
  String get simdiYukselt => 'ATUALIZE AGORA';

  @override
  String get yorumBegenisi => 'Comentário Curtidas';

  @override
  String get oynatmaHatasiE => 'Erro de reprodução: e';

  @override
  String get gorselAfisUrlIstege => 'URL da imagem/banner (opcional - comum)';

  @override
  String get hemenBaslayalim => 'Vamos começar agora!';

  @override
  String get gecersizGorselUrl => '⚠️ URL de imagem inválido';

  @override
  String get ileri => 'Próximo';

  @override
  String get gumus => 'prata';

  @override
  String get yazarlar => 'Autores';

  @override
  String get siteyeDon => 'Retornar ao site';

  @override
  String get destekYaniti => 'Resposta de suporte';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Compartilhe citações no feed de descoberta';

  @override
  String get str1HikayeBaglantisiIstege => '1. Link da história (opcional)';

  @override
  String get usernameStreakGunSeri =>
      '@nomedeusuário • 🔥 série de dias consecutivos • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Renovado automaticamente mensalmente';

  @override
  String get ornIncele => 'Ex: revisão';

  @override
  String get yetiskinIcerik18 => 'Conteúdo adulto (18+)';

  @override
  String get yorumunuzGonderildi => 'Seu comentário foi enviado!';

  @override
  String get baskaBirHikayedenIlham => 'Inspirado em outra história';

  @override
  String get baslikVeIcerikBos => 'Título e conteúdo não podem ficar vazios!';

  @override
  String get lutfenOnceBirDilde =>
      'Escreva primeiro o título e a mensagem em um idioma e depois traduza automaticamente.';

  @override
  String get herkeseGonder => 'ENVIAR PARA TODOS';

  @override
  String get kapakFotografi => 'Foto da capa';

  @override
  String get cikar => 'REMOVER';

  @override
  String get henuzYasVerisiBulunmuyor => 'Ainda não há dados de idade.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Título (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Insira uma citação ou texto teaser.';

  @override
  String get mesajiniz => 'Sua mensagem...';

  @override
  String get hataOlustuE => 'Ocorreu um erro: e';

  @override
  String get bildirimlerGonderiliyor =>
      '🚀 Notificações estão sendo enviadas...';

  @override
  String get yalnizcaCodex => 'Somente Códice';

  @override
  String get toplulugunEnCokOkudugu =>
      'As histórias que a comunidade mais lê e fala';

  @override
  String get ortakliktanCikar => 'Parceria de saída';

  @override
  String get bolumKaydedildi => 'Episódio gravado';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Acesse ferramentas de administração do sistema, moderação, finanças e demonstração.';

  @override
  String get alintilandi => 'Citado';

  @override
  String get dahaFazlaGor => 'Ver mais';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Comece com Wizard (introdução + 2 finais)';

  @override
  String get str1Gun => '1 dia';

  @override
  String get gorselGonder => 'Enviar imagem';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NÃO HÁ PEDIDOS DE ASSINATURA PENDENTES.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Histórias e narrativas de áudio';

  @override
  String get bolumSilindi => 'Seção excluída';

  @override
  String get ornHarikaHaber => 'Ex: Ótimas notícias! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Detalhe sua história e compartilhe-a com o mundo';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Descubra, escreva e compartilhe suas histórias.';

  @override
  String get hikayeyiGoruntule => 'Ver história';

  @override
  String get bildirimBasligi => 'Título da notificação';

  @override
  String get ornYeniBolumYayinlandi =>
      'Ex: O novo episódio foi lançado, leia agora! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Novos escritores brilhantes da comunidade';

  @override
  String get silinecek => 'Será excluído';

  @override
  String get buPaneleErismekIcin =>
      'Você deve fazer login para acessar este painel.';

  @override
  String get str2AlintiTeaserMetni => '2. Texto de citação e teaser';

  @override
  String get henuzAktifOkurVerisi => 'Ainda não há dados de leitores ativos.';

  @override
  String get tirnakIcineAl => '❝ Coloque-o entre aspas';

  @override
  String get ornBolum4 => 'Ex: Capítulo 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Anúncio multilíngue atualizado!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ contar usuário atualizado, perfil ausente reparado!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Pérolas escondidas com pontuações altas esperando para serem descobertas';

  @override
  String get fiyat => 'PREÇO (\\)';

  @override
  String get kirpBitisSil => 'Fim do corte (excluir)';

  @override
  String get kapsamliSistemOnarimi => 'Reparo abrangente do sistema';

  @override
  String get romanVeyaOykuKurgusu => 'Crie um romance ou conto';

  @override
  String get str4GorselDegradeTasarimi => '4. Design visual e gradiente';

  @override
  String get henuzBolumEklenmemis => 'Nenhum capítulo foi adicionado ainda.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Por favor, escreva uma citação ou sinopse.';

  @override
  String get teaserPaylas => 'Compartilhar teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Ganhar dinheiro, compras e responsabilidades';

  @override
  String get voiceMappingsSaved => 'Correspondências de voz gravadas!';

  @override
  String get storyLinkOptional => '1. Link da história (opcional)';

  @override
  String get quoteTeaserTextTitle => '2. Texto de citação e teaser';

  @override
  String get writeCatchySentenceOrQuote =>
      'Escreva uma frase ou citação contundente que chame a atenção dos leitores.';

  @override
  String get authorNoteOptional => '3. Nota/Descrição do Autor (Opcional)';

  @override
  String get addShortNoteOrContext =>
      'Você pode adicionar uma breve nota de rodapé ou contexto.';

  @override
  String get imageAndGradientDesign => '4. Design visual e gradiente';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Carregue uma foto de fundo personalizada ou personalize gradientes de cores.';

  @override
  String get copyrightBelongsToMe =>
      'Os direitos autorais desta história pertencem a mim.';

  @override
  String get matureContent18 => 'Conteúdo adulto (18+)';

  @override
  String get storyContainsMatureContent =>
      'Esta história contém conteúdo adulto.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Série exclusiva que você só pode ler no Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'As histórias que a comunidade mais lê e fala';

  @override
  String get top10ReadStories => 'As 10 histórias mais lidas';

  @override
  String get audioStoriesAndNarrations => '🎙️ Histórias e narrativas de áudio';

  @override
  String get episodesNarratedByMasters =>
      'Episódios que você pode ouvir de dubladores mestres';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magia, aventura, escola e universos imersivos';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Novos escritores brilhantes da comunidade';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Pérolas escondidas com pontuações altas esperando para serem descobertas';

  @override
  String get manageAccountSecurityPreferences =>
      'Gerencie a segurança da sua conta e as preferências do usuário.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Ganhe dinheiro com seus trabalhos, aumente seu status de autor e participe de eventos.';

  @override
  String get platformRulesTermsPrivacy =>
      'Regras da plataforma, termos de uso e políticas de privacidade.';

  @override
  String get accessAdminToolsAndFinance =>
      'Acesse ferramentas de administração do sistema, moderação, finanças e demonstração.';

  @override
  String get startNewStory => 'Comece uma nova história';

  @override
  String get createNovelOrStoryPlot => 'Crie um romance ou conto';

  @override
  String get shareQuoteInExploreFeed =>
      'Compartilhe citações no feed de descoberta';

  @override
  String get supportReply => 'Resposta de suporte';

  @override
  String get invalidImageUrlWarning => '⚠️ URL de imagem inválido';

  @override
  String get incomeHeader => 'RENDA';

  @override
  String get expenseHeader => 'VAI';

  @override
  String get salesHeader => 'VENDA';

  @override
  String get bulkSystemMessage => 'Mensagem do sistema em massa';

  @override
  String get sendsNotificationToAllUsers =>
      'Envia notificação para todos os usuários.';

  @override
  String get languageSpecificBulkNotification =>
      'Notificação em massa específica de idioma';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Ele envia notificações de flores emoji de acordo com o idioma do dispositivo do usuário.';

  @override
  String get updateRankings => 'Atualizar classificação';

  @override
  String get repairsRecordOrderData => 'Os reparos salvam dados de sequência.';

  @override
  String get comprehensiveSystemRepair => 'Reparo abrangente do sistema';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Exclui todos os dados fantasmas e sincroniza os contadores com dados reais.';

  @override
  String get coverPhotoLabel => 'Foto da capa';

  @override
  String get coverPhotoDesc =>
      'Imagem grande que aparecerá no topo do seu perfil. Recomendado: 1500x500px';

  @override
  String get profilePhotoLabel => 'Foto do perfil';

  @override
  String get profilePhotoDesc =>
      'Avatar circular que aparecerá em suas histórias e comentários.';

  @override
  String get silverTier => 'prata';

  @override
  String get goldTier => 'ouro';

  @override
  String get payAction => 'PAGAR';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Esta ação não pode ser desfeita. Sua história, seus capítulos e personagens são completamente excluídos.';

  @override
  String get sendAction => 'ENVIAR';

  @override
  String get quotedLabel => 'Citado';

  @override
  String get likesLabel => 'gosto';

  @override
  String get commentLikesLabel => 'Comentário Curtidas';

  @override
  String get newReplyLabel => 'Nova resposta';

  @override
  String get chaptersHeader => 'SEÇÕES';

  @override
  String get appearanceHeader => 'VER';

  @override
  String get libraryNav => 'biblioteca';

  @override
  String get evetOkumaEkraninda => 'Sim! Na tela de leitura';

  @override
  String get epikDunyalar => 'Mundos épicos';

  @override
  String get kaldiginYerdenDevamEt => 'Continue de onde parou';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'O tempo era uma ilusão; Éramos duas almas perdidas nessa ilusão.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Para editar as configurações de preços, primeiro você deve ter publicado um trabalho original pago no portal do autor.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Você pode precisar obtê-lo ou simplesmente MainScreen';

  @override
  String get sifremiUnuttum => 'Esqueci minha senha?';

  @override
  String get kalbimeDanisirim => 'eu consulto meu coração';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World é uma seção especial que permite detalhar o universo de uma história. Possui três guias:\\n\\n• Personagens: perfis, características e relacionamentos dos personagens da história.\\n• Mundo e dicionário: termos, lugares e conceitos específicos da história.\\n• Linha do tempo: ordem cronológica dos eventos na história.\\n\\nNa página de detalhes da história.';

  @override
  String get tartismaCodex => 'Discussão – Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Capítulo';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Erro de selo de autoria: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'MÉTRICAS DE DESEMPENHO';

  @override
  String get hikayeDiliniSecin => 'Escolha o idioma da história';

  @override
  String get maceraVeKesif => 'Aventura e exploração';

  @override
  String get baglanmadi => 'Não conectado!';

  @override
  String get islemIptalEdildi => 'A transação foi cancelada.';

  @override
  String get googlePlayStoreGuvenli => 'Pagamento seguro da Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Usuário registrado';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'O tempo final deve ser antes do início!';

  @override
  String get kuslar => 'pássaros';

  @override
  String get ispanya => 'Espanha';

  @override
  String get ctrOrani => 'Taxa de CTR';

  @override
  String get premium => 'Prêmio\\';

  @override
  String get hizliGecildi => 'FOI RÁPIDO';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Desbloqueie com moedas $coinCost';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Adicionado: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Erro no manipulador de mensagens em segundo plano: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Desconto para compra em massa (livro inteiro)';

  @override
  String get aytugCan => 'Aytug pode';

  @override
  String get empatiVeSefkat => 'Empatia e compaixão';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Fundos insuficientes ou ocorreu um erro.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Faça esta seção apenas para seus assinantes.';

  @override
  String get codexCoinPackage => 'Pacote de moedas Codex';

  @override
  String get muzikZatenCaliyor => 'A música já está tocando.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Depuração de ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Relatórios de vendas';

  @override
  String get subscriptionpricecoins => 'assinaturaPriceCoins';

  @override
  String get goToProfileSettings =>
      'Vá para Perfil > Configurações > Idioma para alternar entre turco, inglês e outros idiomas suportados.';

  @override
  String get hakkimizda => 'Sobre nós';

  @override
  String get kategori => 'Categoria';

  @override
  String get guvendigimInsanlaraSorarim =>
      'Eu pergunto às pessoas em quem confio';

  @override
  String get kalpCarpintisi => 'Palpitações cardíacas';

  @override
  String get sistemTemaAyarlari => 'Configurações de sistema e tema';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Velocidade';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-\$ moedas de taxa de plataforma';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Você pode acessá-lo com o botão.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Caso você não veja o e-mail em sua caixa de entrada, verifique sua pasta **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg atrás';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Qual arma você escolheria na batalha?';

  @override
  String get insanSesiniOnPlana => 'Traz a voz humana à tona';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Para criar sua primeira história';

  @override
  String get aylikAbonelik => 'assinatura mensal';

  @override
  String get gonderiniYenidenPaylasti =>
      '] compartilhou novamente sua postagem.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Erro de transmissão popular: $e';
  }

  @override
  String get istatistiklerPerformans => 'Estatísticas e Desempenho';

  @override
  String get butonunuKullanin => 'Use o botão.';

  @override
  String get morRuya => 'Sonho Roxo';

  @override
  String get ruyalarindaNeGorursun => 'O que você vê em seus sonhos?';

  @override
  String get liderBenYonetirim => 'Líder – eu lidero';

  @override
  String get studyoYankisi => 'Eco do estúdio';

  @override
  String get yazarinMelekYatirimcisiOl => 'Torne-se o Investidor Anjo do Autor';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coins creditados em sua conta automaticamente todos os meses.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Você pode acessar suas notificações no ícone do sino na barra superior. Você receberá notificações de eventos como novos seguidores, curtidas de episódios, comentários e partidas.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Comece a escrever seus capítulos escolhendo um dos formatos. Você pode formatar seu texto com o editor de rich text avançado.';

  @override
  String get baskalariniKorumayaCalisirim => 'Eu tento proteger os outros';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Você ainda não escreveu essa parte da história...';

  @override
  String get digerBelirtilmemis => 'Outro / Não especificado';

  @override
  String get hikayeTamamlandiMi => 'A história está completa?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Erro ao buscar perfil: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Você pode excluir permanentemente sua conta em Perfil > Configurações > Gerenciamento de conta. A verificação da senha é necessária para exclusão. Esta ação é irreversível e todas as suas histórias, comentários e dados serão excluídos permanentemente.';

  @override
  String get abonelikBasarili => 'Assinatura realizada com sucesso!';

  @override
  String get esi => 'esposa';

  @override
  String get sirlar => 'segredos';

  @override
  String get enKaliteliGorunumIcin =>
      'Para obter a melhor qualidade de visualização, recomendamos escolher uma imagem com proporção 1:1 (Quadrado) e tamanho mínimo de 1080x1080px.';

  @override
  String get rusca => '🇷🇺 Russo (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Breve Descrição (Sinopse / Sinopse)';

  @override
  String get kalkisaSonOnSaniye =>
      'Dez segundos até a decolagem. Não olhei para trás até que o mundo se tornou um pequeno ponto azul abaixo. Éramos as últimas pessoas vivas.';

  @override
  String get ogle => 'meio-dia';

  @override
  String get eserUcretlendirmesi => 'Preços de trabalho';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays dias';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NÃO CONECTADO A QUALQUER LUGAR (toque para selecionar)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Investidores anjos da história (Boss Wall)';

  @override
  String get yonetimPaneli => 'Painel de Administração';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'O e-mail de verificação foi enviado novamente. Por favor, verifique sua caixa de entrada.';

  @override
  String get yeniProfilCercevenAktif => 'Seu novo quadro de perfil está ativo!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Deixe-o correr em direção à floresta escura';

  @override
  String get yasSiniri => 'Limite de idade';

  @override
  String get kategori1 => 'CATEGORIA *';

  @override
  String get seftali => '🍑 Pêssego';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$moedas';
  }

  @override
  String get basarili => 'bem sucedido';

  @override
  String get ispanyolcaEs => 'Espanhol (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Todos os anúncios são removidos, experiência de leitura ininterrupta.';

  @override
  String get ortalamaOkunmaHikaye => 'MÉDIA DE LEITURAS / HISTÓRIAS';

  @override
  String get derinSulardaGecenBir =>
      'Uma luta pela sobrevivência em águas profundas.';

  @override
  String get cevrimici => ') • On-line';

  @override
  String get gecmistenSil => 'Excluir do histórico';

  @override
  String get sosyalMedyaBaglantilar => 'Mídias Sociais e Links';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle está ativo! Comece a ler agora.';
  }

  @override
  String get userProfileSynced => '👤 Perfil de usuário sincronizado';

  @override
  String get kapakResmi => 'IMAGEM DA CAPA';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$nome - Perfil - Codex';
  }

  @override
  String get yazili => 'escrito';

  @override
  String get tartismaKonusu => 'Tópico de discussão';

  @override
  String get googlePlayUzerinden => 'através do Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Ouça $widget.storyTitle - $widget.chapterTitle\\n$formatDuration(_position):\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$desconto Desconto em massa';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'parágrafos.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Título da história';

  @override
  String get hizSpeed => 'Velocidade';

  @override
  String get yeniMesajYaz => 'Escreva uma nova mensagem';

  @override
  String get yildizTozuGunlukleri => 'Crônicas de Poeira Estelar';

  @override
  String get affederimHerkesHataYapar => 'Me desculpe, todo mundo comete erros';

  @override
  String get topluBildirimGonder => 'ENVIAR NOTIFICAÇÃO EM MASSA';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Ilha Misteriosa: Primeiro Passo';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Permissão de notificação concedida!';

  @override
  String get magarayaSaklan => 'esconda-se na caverna';

  @override
  String get arabic1 => 'Árabe';

  @override
  String get kitapOkurArastirmaYaparim => 'Leio livros e faço pesquisas.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Moedas / Capítulo';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) Visualizações';
  }

  @override
  String get earnedcoins => 'moedas ganhas';

  @override
  String get birHikayeninDetaySayfasinda =>
      'Na página de detalhes de uma história';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Eu passo tempo com meus amigos';

  @override
  String get geriBildirimlerIletisim => 'Feedback e contato';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Taxa de assinatura mensal (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Erro de exclusão de notificação em massa (algumas podem já ter sido excluídas): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Você pode criar uma nova história clicando no botão. Adicione título, imagem de capa, categoria, tags e informações do personagem à sua história. Então';

  @override
  String get satinAlmalarGeriYukleniyor => 'Restaurando compras...';

  @override
  String get bolumlerHalinde => 'em seções';

  @override
  String get okumaEkranininAltKismindaki =>
      'Você pode comentar o episódio clicando no ícone de comentário na parte inferior da tela de leitura. Você também pode selecionar um parágrafo no texto e deixar um comentário embutido diretamente nessa seção.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Erro ao sincronizar o perfil do usuário: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Erro de estatísticas de sincronização silenciosa: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Tabela de classificação semanal';

  @override
  String get toplamBegeni => 'Total de curtidas';

  @override
  String get okuyucuSeviyeGruplariRpg => 'GRUPOS DE NÍVEL DE LEITOR (RPG)';

  @override
  String get ingilizceEn => 'Inglês (PT)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Com uma invenção que mudou o mundo';

  @override
  String get mutluDonus => 'Feliz retorno';

  @override
  String get terkSayisi => 'Número de desistências';

  @override
  String get karanlikSular => 'Águas Negras';

  @override
  String get studyoMikseri => 'Misturador de estúdio';

  @override
  String get golgeSehir => 'Cidade das Sombras';

  @override
  String get hikayeBasariylaYayinlandi => 'História publicada com sucesso!';

  @override
  String get zirveOdakClimax => 'FOCO NA CÚPULA (CLIMÁX)';

  @override
  String get okumayaHazirMisin => 'Você está pronto para ler?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Adicione coautores com quem você pode escrever ou editar sua história.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'As alterações de nome de usuário são restritas. Após $days você poderá escolher um novo nome.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Eu me tornei ]! Qual personagem você é? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Quando eu estava no último limite do universo, não havia mais nada para olhar para trás.';

  @override
  String get kitaplar => 'LIVROS';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Perfil de usuário armazenado em cache: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin é uma moeda virtual no aplicativo. Você pode ganhar das seguintes maneiras:\\n\\n• Login diário\\n• Lendo histórias\\n• Comentando\\n• Ganhando emblemas de conquistas\\n• Classificando-se no topo do placar\\n\\nTambém na Loja de Moedas\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Você pode enviar uma gorjeta de moeda ao autor clicando no ícone. É uma ótima maneira de apoiar o autor.';

  @override
  String get tumVerileriToplarim => 'Eu coleto todos os dados';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match é um recurso social que permite combinar com outros leitores com gostos de leitura semelhantes. Você pode curtir ou ignorar outros usuários com a interface de deslizamento semelhante ao Tinder. Se houver uma curtida mútua, você será correspondido e poderá iniciar um bate-papo diretamente. Você pode especificar seus critérios preferidos de gênero e idioma com configurações de filtro.';

  @override
  String get populer => 'POPULAR';

  @override
  String get dunya => 'mundo';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Você ainda não adicionou uma decisão do leitor.\\nVocê pode adicionar no máximo duas maneiras diferentes.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Não foi possível criar o AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'A assinatura é gerenciada pelo Google Play. Ele será renovado automaticamente, a menos que seja cancelado pelo menos 24 horas antes da data de vencimento.';

  @override
  String get buyu => 'magia';

  @override
  String get yuksekOnemliBildirimler => 'Notificações muito importantes';

  @override
  String get isimsiz => 'Sem Título';

  @override
  String get belcika => 'Bélgica';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Preço atualizado com sucesso! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Clique em Sie Ihren Posteingang (e Spam-Ordner) e clique em Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Escolha a cor do gradiente';

  @override
  String get yazardanOzel => '📖 Especial do autor';

  @override
  String get ozelLinkUrlHttps => 'URL do link personalizado (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sistema reparado: $resultado[';
  }

  @override
  String get hemenHareketeGecerim => 'Eu tomarei medidas imediatamente';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Erro de pesquisa de história: $e';
  }

  @override
  String get bildirim => 'notificação';

  @override
  String get hayattaEnOnemliDegerin =>
      'Qual é o seu valor mais importante na vida?';

  @override
  String get buBolumSadeceYazarin =>
      'Esta seção é exclusiva apenas para assinantes do autor. Você deve se inscrever no autor para lê-lo.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] respondeu ao comentário: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      'ícone na tela de leitura para enviar uma dica de moeda ao autor. Isso\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'O e-mail ainda não foi verificado. Por favor, clique no link em sua caixa de entrada.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Liste e gerencie usuários que você bloqueou.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Eu não conseguia tirar os olhos dele. Éramos só nós dois na chuva e foi como se o tempo tivesse parado.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio é uma ferramenta profissional que permite gravar sua história com áudio. Você pode gravar áudio, pausá-lo, adicionar marcadores, ajustar a velocidade e editar sua gravação. Sons gravados podem ser adicionados a partes da sua história como narração de voz.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Falha ao enviar e-mail de redefinição:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Erro: $logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => 'Pronto!';

  @override
  String get instagramKullaniciAdi => 'Nome de usuário do Instagram';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail também seleção';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Mensagem recebida em segundo plano: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Erro ao criar bate-papo: nenhum dado do usuário encontrado';

  @override
  String birthdateprofiledata(Object profileData) {
    return '-data de nascimento=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Apenas plugin de áudio não encontrado: $e';
  }

  @override
  String get profildekiKanalAdi => 'Nome do canal no perfil';

  @override
  String get yonet => 'Gerenciar';

  @override
  String get yazarAdiVeyaKullanici =>
      'Digite o nome do autor ou nome de usuário';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'Configurações e metadados da história';

  @override
  String get toplulukGundemi => 'Agenda Comunitária';

  @override
  String get userProfileSynced1 => '✅ Perfil de usuário sincronizado';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Erro de pesquisa de argumento: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Se sua história estiver completa, ative esta opção.';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => 'novato';

  @override
  String get baslangicSecildiIlerletip => 'Comece selecionado. avançar';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Depois de confirmar, o valor especificado será deduzido de sua carteira. Seu apoio chega diretamente ao autor!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Serviço de música indisponível – ignorado.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Arquivo de entrada não encontrado: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Você já tem um canal. Você só pode criar um canal.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ USUÁRIOS MAIS ATIVOS E TEMPO DE LEITURA';

  @override
  String get toplamBolum => 'SEÇÃO TOTAL';

  @override
  String get emailAdresineBirDogrulama =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e spam) e clique no link.';

  @override
  String get isiHaritasi => 'Mapa de calor';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Nas histórias interativas, os leitores determinam o curso da história com as escolhas que fazem.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Os autores podem converter parte da receita em moedas de suas seções bloqueadas em dinheiro real. Você pode ver seus ganhos brutos, deduções fiscais e ganhos líquidos na tela da carteira. Você pode criar uma solicitação de saque quando atingir o valor mínimo.';

  @override
  String get favoriRepligimOldu => 'Tornou-se minha frase favorita';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Texto do anúncio ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Moedas';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Leia milhares de histórias originais, escreva seu próprio mundo e interaja com uma grande comunidade de leitores.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesminutos atrás';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Erro no perfil do usuário: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Qual é a sua primeira reação quando você se depara com um perigo?';

  @override
  String get maincharacters => 'Personagens principais';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBUIÇÃO POR CIDADE E PAÍS';

  @override
  String get deniseFrancais => 'Denise (francesa)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Acesse todas as ferramentas administrativas, incluindo estatísticas, vendas, solicitações de retirada, confirmações de autores, vitrine e configurações do sistema.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Palavras - a diplomacia é a melhor arma';

  @override
  String get barisGetirenBirLider => 'Como um líder que traz paz';

  @override
  String get abonelikBasvurulari => 'Aplicativos de assinatura';

  @override
  String get icerikBos => 'O conteúdo está vazio...';

  @override
  String get silver => 'PRATA';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'PIPELINE DE RECEITAS FINANCEIRAS';

  @override
  String get emojiEkleHizliDokun => 'Adicionar Emoji (toque rápido):';

  @override
  String get ortalamaBegeniHikaye => 'MÉDIA DE GOSTOS/HISTÓRIAS';

  @override
  String get murdum => '🌙 Ameixa';

  @override
  String get epostamiDogruladim => 'Eu verifiquei meu e-mail';

  @override
  String get buEserUcretsizdirGelir =>
      'Este trabalho é gratuito. Para ver as estatísticas de receita, você deve tornar o produto premium/pago no painel de configurações.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Desbloquear todos os capítulos por moedas de \$ price? (20% de desconto!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Falha ao buscar o contador do usuário em CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'EM REVISÃO';

  @override
  String get premiumUyeliginizAktif => 'Sua assinatura premium está ativa!';

  @override
  String get enPopuler => 'Mais populares';

  @override
  String get ispremium => 'éPremium';

  @override
  String get bizeUlasin => 'Contate-nos';

  @override
  String get sesiTakipEt => 'siga a voz';

  @override
  String get startingCharacterSession => '🤖 Iniciando Sessão de Personagem...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Erro ao carregar perfil: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Você pode conversar individualmente com outros usuários por meio de mensagens no aplicativo. Você também pode participar de bate-papos em grupo ingressando nos canais da comunidade. Os canais são organizados em torno de tópicos específicos.';

  @override
  String get yeniKesifler => '✨ Novas descobertas';

  @override
  String get okumaAlaniGenisligi => 'Largura da área de leitura';

  @override
  String kesfetHatasiE(Object e) {
    return 'Erro de descoberta: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'O placar classifica os autores de acordo com diversas métricas:\\n\\n• Contagem de palavras\\n• Número de obras\\n• Número de leituras\\n• Número de capítulos\\n• Pontuação de revisão\\n• Número de comentários\\n• Número de seguidores\\n\\nVocê pode filtrar selecionando diferentes métricas. Os 3 principais usuários são especialmente apresentados no pódio.';

  @override
  String get bolumBasinaUcret => 'Preço por episódio';

  @override
  String diffindaysGunOnce(Object diff) {
    return 'Há $diff.inDays dias';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Torne-se um apoiador com Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Comentários de estilo Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Aviso: escrever histórias ramificadas exige muito foco e planejamento. É uma espécie muito difícil. Recomendado apenas para escritores experientes.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Você pode ativar o modo Leitura em voz alta clicando no ícone do alto-falante na barra de ferramentas da tela de leitura. O aplicativo lê a seção em voz alta para você. Você pode ajustar a velocidade e o volume de leitura. Seu progresso é salvo automaticamente.';

  @override
  String get kategoriOlustur => 'Criar categoria';

  @override
  String get premiumexpirydate => 'data de expiração premium';

  @override
  String get premiumSubscriptionProductNot =>
      'Produto de assinatura premium não encontrado';

  @override
  String get buOzellikSuAn =>
      'Este recurso está atualmente desativado pelo administrador.';

  @override
  String get premiumBenefits => 'Benefícios Premium';

  @override
  String get katiliSimdiAnladim => 'Eu entendo o assassino agora';

  @override
  String get gemiSeniFarkEtti =>
      'O navio notou você! Você se reuniu com sua família e casa com segurança.';

  @override
  String get onceki => 'Anterior';

  @override
  String get satirAraligi => 'Espaçamento entre linhas';

  @override
  String get str0Bolum => '] ?? 0 Seção';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Você pode atualizar seu nome de usuário, biografia, perfil e foto de capa clicando no botão.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Erro de inicialização: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Não foi possível restaurar as compras: $e';
  }

  @override
  String get guncellendi => 'Atualizado';

  @override
  String get ozetBlurb => 'RESUMO / SINOPSE';

  @override
  String get henuzAktifVeyaKayitli =>
      'Ainda não há anúncios ativos ou registrados';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI permite que você converse com IA com personagens da história. O modelo AI funciona diretamente no seu aparelho (Codex AI 2B), não requer internet e seus dados não saem do seu aparelho. Você pode acessar o bate-papo do personagem na página de detalhes da história.';

  @override
  String get gencKizEdebiyati => 'Literatura para meninas';

  @override
  String get coinbalance => 'moedaBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Seção de áudio: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'Ver tudo >';

  @override
  String get bilgiler => 'INFORMAÇÕES';

  @override
  String get aksam => 'noite';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Digite seu endereço de e-mail para receber um link de redefinição de senha.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Capítulos ($count.length)';
  }

  @override
  String get bilinmiyor => 'DESCONHECIDO';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Examine o número de leitores, as interações e o gráfico de crescimento da sua história.';

  @override
  String get kaydirarakHikayeKesfet => 'Descubra histórias deslizando';

  @override
  String get dil => 'IDIOMA *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Erro de configuração de áudio: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Temas de leitura estética';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] comentou em sua postagem: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'O mundo digital da literatura e da imaginação';

  @override
  String get vitrinIcerik => 'MOSTRA E CONTEÚDO';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Episódio de áudio: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENU DE GESTÃO';

  @override
  String get ozelKoleksiyonlar => 'Coleções Especiais';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '-isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Digite uma tag e digite';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Erro de redefinição do selo: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Novo capítulo!';
  }

  @override
  String get characterThoughts => 'PENSAMENTOS DO PERSONAGEM';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. CAPÍTULO';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return 'Discussão $authorName - Codex';
  }

  @override
  String get fiyatUsd => 'Preço (\$ USD)';

  @override
  String get gunBatimi => 'pôr do sol';

  @override
  String get netKazanc => 'Lucro líquido';

  @override
  String get onceAnalizEderim => 'eu analiso primeiro';

  @override
  String get kapiCalma => 'Batendo na porta';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Quando todas as portas foram fechadas, estrelas começaram a brilhar pelas janelas.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Mais de 45 anos';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Acompanhe seu saldo e gerencie suas solicitações de pagamento.';

  @override
  String get kapagiDegistir => 'Substitua a tampa';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Erro de login da Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Erro ao salvar perfil completo: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNÓSTICO] ProfileCheckWrapper -> Retornando AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Vantagens especiais para assinantes:';

  @override
  String get cinsiyetDagilimi => 'DISTRIBUIÇÃO DE GÊNERO';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Distintivo especial de chefe que brilha nos comentários e no perfil';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Erro de descarte do jogador: $e';
  }

  @override
  String get youCanCreateReading =>
      'Você pode criar listas de leitura em seu perfil ou na seção Explorar. Crie coleções temáticas para compartilhar com outros usuários (por exemplo,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Erro ao carregar o editor: $e';
  }

  @override
  String get yazarStudyosu => 'Estúdio de Escritor';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Saiba como seus dados são processados.';

  @override
  String get yoneticiPaneliCodex => 'Painel de administração - Codex';

  @override
  String get aliciBulunamadi => 'Comprador não encontrado';

  @override
  String get buHikayeyiVeDiger =>
      'Para ler esta história e outros capítulos, faça login em sua conta Codex.';

  @override
  String get hikayeSayfasindaki => '👑 Na página da história';

  @override
  String get epostaniziDogrulayin => 'Verifique seu e-mail';

  @override
  String get yanitAlinamadi => 'Nenhuma resposta recebida.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Erro de compartilhamento: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Gerenciar configurações de assinatura';

  @override
  String bolumI1(Object i) {
    return 'Seção $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'O mecanismo de bate-papo não foi iniciado. Tente novamente fechando e abrindo o aplicativo.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Depuração de ProfileCheckWrapper: provedorData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'O Codex Premium oferece os seguintes benefícios com uma assinatura mensal:\\n\\n• Experiência sem anúncios\\n• 45 Codex Coins por mês\\n• Selo premium especial em seu perfil e comentários\\n\\nA assinatura é gerenciada pelo Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Email de verificação reenviado. Verifique sua caixa de entrada.';

  @override
  String get francais => 'francês';

  @override
  String get yetersizCodexCoinBakiyesi => 'Saldo insuficiente de Codex Coin.';

  @override
  String get bolumdekiDigerOkurlar => 'Outros leitores da seção';

  @override
  String get kategorisiz => 'Sem categoria';

  @override
  String get yasGruplari => 'FAIXAS ETÁRIAS';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Taxa de assinatura mensal (Codex Coin):';

  @override
  String get isaret => 'sinal';

  @override
  String get parazitFiltresi => 'Filtro de ruído';

  @override
  String paragrafIndex1(int index) {
    return 'Parágrafo #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Se você não receber um e-mail em sua postagem, verifique se você **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Fluxo Equilibrado';

  @override
  String get okumaEkranindaBirMetin =>
      'Na tela de leitura, selecione um trecho de texto mantendo-o pressionado e';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Você pode salvar a história em seu dispositivo clicando no botão de download na página de detalhes da história. As histórias baixadas podem ser lidas sem conexão com a internet. Você pode acessar todas as histórias baixadas na guia Biblioteca > Downloads.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Erro de fluxo de acompanhamento: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analiso a situação e tento entender o porquê';

  @override
  String get ilkYorumuSenYaz => 'Seja o primeiro a comentar! ✨';

  @override
  String get erisimi => 'acesso';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Erro de verificação de status de autenticação: $e';
  }

  @override
  String get eBasin => 'Pressione .';

  @override
  String get kaydetVeUygula => 'SALVAR E APLICAR';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Comentário';
  }

  @override
  String get biyografiHakkimda => 'Biografia / Sobre mim';

  @override
  String get kararlilikVeGuc => 'Determinação e força';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Apoie a história desde o início e obtenha privilégios especiais!';

  @override
  String get characteranalysis => 'análise de personagem';

  @override
  String get edebiEstetikYaziTipleri => 'Fontes Literárias e Estéticas';

  @override
  String paragraphsidxviews(Object idx) {
    return 'parágrafos.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minutos/Usuário';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Espanhol (Espanhol)';

  @override
  String get pasif => 'PASSIVO';

  @override
  String get studyodanCik => 'Sair do estúdio?';

  @override
  String get hedefKitleyiSecin => 'Escolha o público-alvo';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Eu confronto, falo diretamente';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory (resultado de $stories.length)';
  }

  @override
  String get takipEdiliyor => 'SENDO SEGUIDO';

  @override
  String get premiumAvantajlari => 'Benefícios Premium';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Você pode começar a escrever imediatamente tocando nos locais que marcamos!';

  @override
  String get isminiSuAnGeri => 'Você pode recuperar seu nome agora mesmo.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(curtidas) curtidas';
  }

  @override
  String get henuzYeniBirAktivite => 'Ainda não há novas atividades.';

  @override
  String get str3544Yas => '35 - 44 anos';

  @override
  String get francais1 => '🇫🇷Francês';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Publicar seus capítulos regularmente e responder aos comentários dos leitores aumenta a taxa de descoberta de sua história em 60%.';

  @override
  String get gecersizDugum => 'Nó inválido!';

  @override
  String get okuyucuSayfasi => 'Página do leitor';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Erro de limpeza de cache: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Renomear categoria';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Reenviar e-mail de verificação';

  @override
  String get authorispremium => 'autorIsPremium';

  @override
  String get llBeDirectedTo => 'será direcionado para a Coin Store.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'O painel de administração está disponível apenas para administradores de sistema. Você não tem permissão para acessar esta página.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Erro ao buscar postagens de usuários: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 anos atrás';
  }

  @override
  String get paragraphindex => 'parágrafoIndex';

  @override
  String get yeniPaketEkle => 'Adicionar novo pacote';

  @override
  String get coin => 'Moeda';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Assista e ouça as citações e trailers de áudio mais marcantes das histórias em formato reels.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName publicou uma nova história: $storyTitle';
  }

  @override
  String get buycoins => 'comprar moedas';

  @override
  String get henriFrancais => 'Henri (Francês)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Estação de gerenciamento e controle do sistema';

  @override
  String get hikayeBulunamadi => 'Nenhuma história encontrada.';

  @override
  String get italyancaIt => 'Italiano (TI)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Dica de receita: sua taxa de conversão é de $conversionRate.toStringAsFixed(1)%! Considere ajustar o preço do capítulo de 5 para 8 moedas para aumentar o lucro líquido em quase 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Digite o nome do personagem e Enter';

  @override
  String get arapca => '🇸🇦 Árabe (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Quer desbloquear todos os capítulos com moedas de $price? (20% de desconto!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Estúdio de Escrita - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Não foi possível criar a senha: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Moeda / Capítulo';
  }

  @override
  String get bildirimlerCodex => 'Notificações - Codex';

  @override
  String get okumaModuTercihi => 'PREFERÊNCIA DE MODO DE LEITURA';

  @override
  String get ilkBolumeTiklaVe =>
      'Clique no primeiro capítulo e comece a contar sua história.';

  @override
  String get istatistik => 'ESTATÍSTICAS';

  @override
  String get suresiDoldu => 'EXPIRADO';

  @override
  String get epostaGonder => 'Enviar e-mail';

  @override
  String get newProfileFrameUnlocked => 'Nova moldura de perfil desbloqueada!';

  @override
  String get coinMagazasiCodex => 'Loja de moedas - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length adicionado à coleção';
  }

  @override
  String get sistemDuyurusu => 'Anúncio do sistema';

  @override
  String get hikayeOzeti => 'RESUMO DA HISTÓRIA';

  @override
  String get spirituel => 'espiritual';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Coins são adicionadas automaticamente à sua conta todos os meses.';

  @override
  String get henuzCody => 'Cody ainda';

  @override
  String get sagUstMenudekiCekmece =>
      'No menu da gaveta no menu superior direito';

  @override
  String get oGeceSokakLambalari =>
      'As luzes da rua nunca se apagaram naquela noite. Mas a escuridão estava mais nítida do que nunca. Eu não sabia o que estava me esperando...';

  @override
  String get ingilizceEnglish => '🇬🇧 Inglês';

  @override
  String get goToProfileSettings1 =>
      'Vá para Perfil > Configurações > Gerenciamento de conta para excluir permanentemente sua conta. A verificação da senha é necessária. Esta ação não pode ser desfeita e removerá permanentemente todas as suas histórias, comentários e dados.';

  @override
  String get birDildeYazinTek =>
      'Escreva em um idioma e ele será traduzido automaticamente para todos os idiomas com um clique.';

  @override
  String get yourPremiumMembershipIs => 'Sua assinatura premium está ativa!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNÓSTICO] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Erro na seleção da foto do perfil: $e';
  }

  @override
  String get editorunSeckileri => 'Escolhas do Editor';

  @override
  String get begeniOrani => 'Taxa de curtidas';

  @override
  String get someChaptersInOriginal =>
      'Alguns capítulos das histórias da série Original podem estar bloqueados. Você pode desbloqueá-los gastando moedas. Quando você toca em um capítulo bloqueado, a quantidade de moedas necessária é exibida. Se você não';

  @override
  String get kaderiniSec => 'ESCOLHA SEU DESTINO';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Erro ao salvar notificação: $e';
  }

  @override
  String get yazarBulunamadi => 'Autor não encontrado.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Encontrarei uma solução diplomaticamente';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Erro de sincronização do perfil do usuário: $e';
  }

  @override
  String get hizliEmojiEkle => 'Adicionar Emoji Rápido:';

  @override
  String get latestversion => 'versão mais recente';

  @override
  String get buKanalUygulamaIci => 'Este canal é para alertas no aplicativo.';

  @override
  String get kilicDogrudanVeGuclu => 'Espada – direta e poderosa';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Erro ao carregar perfil de usuário: $e';
  }

  @override
  String get suresiz => 'Indefinidamente';

  @override
  String get duyurular => 'ANÚNCIOS';

  @override
  String get bilinmeyenYazar => 'Autor desconhecido';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Você pode criar listas de leitura na sua página de perfil ou na seção Explorar. Você pode preparar listas temáticas e compartilhá-las com outros usuários (por exemplo,';

  @override
  String get gizliSehir => 'Cidade Secreta';

  @override
  String get toUpdateYourUsername =>
      'para atualizar seu nome de usuário, biografia, foto de perfil e imagem de capa.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculadoPricePerChapterWithDiscount Coin';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Sons estranhos vindos das árvores assustam você. O que você fará?';

  @override
  String get kesfetCodex => 'Descobrir - Codex';

  @override
  String get cevriliyor => 'Traduzindo...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsMoedas ganhas';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Preço ($currencySym)';
  }

  @override
  String get grossCoins => 'moedas brutas';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para email. Verifique o spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Uma vida pacífica com entes queridos';

  @override
  String get immersifKaydirma => 'Mudança Imersiva';

  @override
  String get platformPayi30 => 'Participação na plataforma (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$latestVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.firstAppearance: $firstAppearance';
  }

  @override
  String get issizSahil => 'Costa Deserta';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papel';

  @override
  String get ozetHizliAksiyon => 'Resumo e ação rápida';

  @override
  String get profilEkraninizda => 'Na tela do seu perfil';

  @override
  String get enCokBegeniAlan => 'AUTORES MAIS GOSTOSOS';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'Mensagem em massa';

  @override
  String get ask => '#amor';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Gerenciar - Codex';
  }

  @override
  String get silindi => ']!) (Excluído)';

  @override
  String get etkilesim => 'INTERAÇÃO';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Descobrir - Codex';
  }

  @override
  String get matchprofile => 'perfil de correspondência';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Você não tem uma história publicada. Cody também de forma independente';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Você pode convidar qualquer autor que desejar usando o botão.';

  @override
  String get platformOzeti => 'RESUMO DA PLATAFORMA';

  @override
  String get sessizOkumaOdasiSilent =>
      'Sala de Leitura Silenciosa (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Olá, meu nome é $characterName. Esta é a minha voz.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Você pode alterar o idioma do aplicativo entre turco, inglês ou outros idiomas suportados na seção Perfil > Configurações > Idioma.';

  @override
  String get kesifAkisi => 'Fluxo de descoberta';

  @override
  String get str14GunlukOkumaGrafigi => 'Gráfico de leitura de 14 dias';

  @override
  String get marsGunlukleri => 'Crônicas de Marte';

  @override
  String get ruscaRu => 'Russo (RU)';

  @override
  String get str2534Yas => '25 - 34 anos';

  @override
  String get sikSorulanSorular => 'Perguntas frequentes';

  @override
  String get sicakKumlarVeUcsuz =>
      'Areias quentes e mar sem fim... Há uma silhueta no horizonte.';

  @override
  String get toplamOkunma => 'Total de leituras';

  @override
  String genderprofiledata(Object profileData) {
    return '- gênero=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Para assinar o autor, inscreva-se por meio do aplicativo móvel Codex.';

  @override
  String get tiktokKullaniciAdi => 'Nome de usuário TikTok';

  @override
  String get kapali => 'Fechado';

  @override
  String get kapakResmiIcin169 =>
      'Para a imagem de capa, recomenda-se escolher uma imagem de alta resolução com proporção 16:9 (Widescreen) (Ex: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (feminino)';

  @override
  String get esyazar => 'Coautor';

  @override
  String get profilepic => 'perfilPic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Falha ao atualizar o contador de usuários em CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Na tela do seu perfil, toque em';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Recomendação de streaming: %$completionTaxa de leitores que leram o livro até o fim. Você pode fortalecer as taxas de suspense (elemento de curiosidade) nos primeiros capítulos.';
  }

  @override
  String get yeniEklenenler => 'Recém-adicionado';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Os autores podem converter uma parte da receita de moedas de seus capítulos bloqueados em dinheiro real. Na tela da Carteira virtual, você pode ver seus ganhos brutos, deduções fiscais e ganhos líquidos. Depois de atingir o limite mínimo, você pode enviar uma solicitação de saque.';

  @override
  String get enCokYorumAlan => 'AUTORES COM MAIS COMENTÁRIOS';

  @override
  String get abonelik => 'ASSINATURA';

  @override
  String get tekrarGonderSecondss => 'Reenviar (segundoss)';

  @override
  String get appleAppStoreGuvenli =>
      'Pagamento seguro da Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 Chinês (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Parabéns! Você se tornou o Investidor Anjo oficial de $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Faça login para ler';

  @override
  String get yayindanAl => 'Recuperar';

  @override
  String get oglu => 'filho';

  @override
  String get stratejikOyunlarOynarim => 'Eu jogo jogos estratégicos';

  @override
  String tokenHatasiE(Object e) {
    return 'Erro de token: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$moedas';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Escolha uma voz diferente para cada personagem. Durante a leitura do TTS, os diálogos serão lidos automaticamente com a voz emparelhada.';

  @override
  String get kizi => 'filha';

  @override
  String get hazirDegradeTemalari => 'Temas de gradiente prontos';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length parágrafo';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Erro de operação da biblioteca: $e';
  }

  @override
  String get ayarlarCodex => 'Configurações - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Aumente seu lucro líquido em 60% aumentando';

  @override
  String get telifSecin => 'Selecione direitos autorais';

  @override
  String get anaKategori => 'Categoria principal';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Exemplo: 1 semana de acesso antecipado a novos episódios, direito de nomear o personagem...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Erro de retirada de taxa de câmbio: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Erro de plataforma (música): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: inicialização expirou após 15s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Use a opção. Os usuários que você bloqueou podem ser gerenciados em Configurações > Usuários bloqueados.';

  @override
  String get okunmaOrani => 'Taxa de leitura';

  @override
  String get brutKazanc => 'Lucro Bruto';

  @override
  String get amerikaBirlesikDevletleri => 'Estados Unidos';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Você pode alterar seu nome de usuário a cada 2 semanas. Você pode recuperar seu nome antigo em 2 semanas.';

  @override
  String get cormorantGaramond => 'Cormorão Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Erro no serviço de notificação: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-mail verificado com sucesso!';

  @override
  String get kufur2 => 'palavrões2';

  @override
  String get telifHakki => 'DIREITOS AUTORAIS';

  @override
  String get konumSehir => 'Localização / Cidade';

  @override
  String get gorselYuklenemedi => 'Falha ao carregar imagem';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Nenhum episódio lançado ou gravado ainda';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: verificação de requisitos falhou ou expirou: $e';
  }

  @override
  String get tartismalarCodex => 'Discussões - Codex';

  @override
  String get yazarlikAraclari => 'FERRAMENTAS DE ESCRITA';

  @override
  String get kapi => 'porta';

  @override
  String get birArkadasinSeniHayal =>
      'Um amigo decepcionou você. O que quer que você faça?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Escreva 2 finais diferentes dependendo da escolha do leitor.';

  @override
  String get coinSales => 'Moeda e vendas';

  @override
  String get ucretsizEser => 'Trabalho Gratuito';

  @override
  String hataOlustuE1(Object e) {
    return 'Ocorreu um erro: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Vejo você novamente mais tarde! 👋';

  @override
  String get iletisim => 'Contato';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Erro no upload da foto: $e';
  }

  @override
  String get telifHakkiLisansi => 'Licença de direitos autorais';

  @override
  String get muzikBittiVeDurdu => 'A música terminou e parou.';

  @override
  String get altMenudeki => 'No submenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link para Zurücksetzen e email enviado. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Usuário desconhecido';

  @override
  String get seninleEtkilesimeGecti => 'interagiu com você';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATA: $formatDate(dados[';
  }

  @override
  String get str1317Yas => '13 - 17 anos';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Você pode adicionar a história à sua biblioteca clicando no botão. Sua biblioteca consiste em duas partes: Lista de leitura (histórias que você salvou) e Downloads (histórias que você baixou para leitura offline).';

  @override
  String get paraCekmeTalepleri => 'Solicitações de retirada';

  @override
  String get silver1 => 'Prata';

  @override
  String get basliksiz => 'SEM TÍTULO';

  @override
  String get enCokBegenilenler => 'MAIS GOSTOSOS';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Erro de armazenamento: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promoções';

  @override
  String get ortakYazarAraEkle => 'Pesquisar e adicionar coautores';

  @override
  String get yazarlikStudyosu => 'Estúdio de redação';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Tentarei resolver a situação diplomaticamente.';

  @override
  String get ozelLinkBasligi => 'Título do link personalizado';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REAÇÕES DO LEITOR (EMOÇÃO)';

  @override
  String profileInitErrorE(Object e) {
    return 'Erro de inicialização do perfil: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'O processo de patrocínio não pôde ser concluído. Pode haver fundos insuficientes.';

  @override
  String get hikayeyiYayinla => 'Publique a história';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Erro de parada: $e';
  }

  @override
  String get yazarTavsiyesi => 'Recomendação do autor';

  @override
  String get henuzBirOrtakYazar => 'Nenhum coautor foi adicionado ainda.';

  @override
  String get abonelikAppStoreUzerinden =>
      'A assinatura é gerenciada pela App Store. Ele será renovado automaticamente, a menos que seja cancelado pelo menos 24 horas antes da data de vencimento.';

  @override
  String get maraton => 'maratona';

  @override
  String get characterdescription => 'personagemDescrição';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'O personagem deveria entrar no antigo castelo ou fugir para a floresta?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Inicie a conversa enviando a primeira mensagem!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Histórias envolventes de mistério e suspense antes de dormir';

  @override
  String get yayinlananHikayeler => 'Histórias publicadas';

  @override
  String get newprofileimage => 'novoProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Etapa $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Use a opção. Sua citação será criada como um visual estiloso com a capa da história e você poderá compartilhá-la nas redes sociais.';

  @override
  String get cokDilliDuyuruSistemi => 'Sistema de anúncio multilíngue';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Leve sua experiência de leitura para o próximo nível';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories História • $fmt(seguidores) Seguidores';
  }

  @override
  String get hizliAtlanan => '⚡ Pular rápido';

  @override
  String get profilCodex => 'Perfil - Códice';

  @override
  String get estetikOkumaTemalariPastel =>
      'Temas de leitura estética e modos pastel';

  @override
  String usernameprofiledata(Object profileData) {
    return '- nome de usuário=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Configurações de preços de trabalho';

  @override
  String get askinBinbirTonu => 'Mil Tons de Amor';

  @override
  String get fransizcaFr => 'Francês (FR)';

  @override
  String get kaldir => 'Remover';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => 'provedor premium';

  @override
  String get secenekA => 'Opção A';

  @override
  String get incele => 'Revisão';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'As discussões são uma área de fórum onde os membros da comunidade podem postar sobre histórias ou tópicos gerais. Você pode criar postagens, comentar, curtir e participar das postagens de outras pessoas.';

  @override
  String get haftaninEnIyileri => 'MELHOR DA SEMANA';

  @override
  String get acikTema => 'Abrir tema';

  @override
  String get turkiye => 'Turquia';

  @override
  String get sesli => 'ALTO';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Você pensou que estava preso, mas se viu em uma cidade subterrânea avançada...';

  @override
  String get ispremiumonly => 'éPremiumOnly';

  @override
  String get enAktifAksam => 'Mais ativo: noite';

  @override
  String get gezinmekIcinYonTuslari =>
      'Teclas de seta / barra de espaço para navegar';

  @override
  String get narrationBasariylaYuklendi => 'Narração enviada com sucesso!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Erro de seleção de imagem: $e';
  }

  @override
  String get topluSistemMesaji1 => 'MENSAGEM DO SISTEMA EM GRANEL';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'parágrafos.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Viagem no tempo';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Erro de escuta de configuração: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Marcador adicionado: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNÓSTICO] ProfileCheckWrapper -> Retornando o andaime de carregamento';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUIÇÃO DE IDIOMA DO USUÁRIO';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'O que acontece a seguir na história?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Você pode ingressar no sistema de assinatura de autores e enviar sua inscrição para obter suporte de seus leitores. Sua inscrição será analisada pelos administradores.';

  @override
  String get bagimsizCody => 'Cody Independente';

  @override
  String konumHatasiE(Object e) {
    return 'Erro de localização: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Ainda não há seção publicada para o mapa de calor.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'O link de redefinição de senha foi enviado para email. Verifique sua caixa de entrada e pasta de spam.';

  @override
  String get yazmayaDevamEtmekIcin => 'Clique para continuar escrevendo';

  @override
  String get yorumunuBegendi => ' gostou do seu comentário.';

  @override
  String get studyoAraclari => 'Ferramentas de estúdio';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'A escuridão está chegando, você deve estar preparado.';

  @override
  String get turkce => '🇹🇷 Turco';

  @override
  String get yeniKoleksiyonOlustur => 'Criar nova coleção';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Parabéns! Você encontrou o tesouro perdido nas profundezas da floresta e ficou rico.';

  @override
  String get yazarAbonesi => 'AUTOR ASSINANTE';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Vá para a página de perfil do usuário que deseja bloquear e no menu';

  @override
  String get ozelLinkUrl => 'URL do link personalizado';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Erro de verificação da biblioteca: $e';
  }

  @override
  String get str1Bolum1 => 'Parte 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Falha ao inicializar o Firebase – ignorando autenticação';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] citou sua postagem: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Mediador – que todos sejam felizes';

  @override
  String get turkceAhmetemel => 'Turco (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Termos de uso do Codex e diretrizes da comunidade.';

  @override
  String get coinGelir => 'Moeda e renda';

  @override
  String get devamEtmekIcinRecord => 'Grave\\para continuar.';

  @override
  String get hazirlaniyor => 'Preparando-se...';

  @override
  String get moderasyonBasvuru => 'MODERAÇÃO E APLICAÇÃO';

  @override
  String get codexAiLetsYou =>
      'Codex AI permite conversar com personagens da história usando inteligência artificial. O modelo AI (Codex AI 2B) funciona inteiramente no seu dispositivo, não requer internet e seus dados nunca saem do seu telefone. Acesse o bate-papo do personagem na página de detalhes da história.';

  @override
  String get iniKesfet => 'Descubra';

  @override
  String get platformIstatistikleri => 'Estatísticas da plataforma';

  @override
  String get charactername => 'personagemNome';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Exclua permanentemente sua conta. Esta ação não pode ser desfeita.';

  @override
  String get sadeceAbonelerIcin => 'Apenas para assinantes';

  @override
  String get buyuBilgiGuctur => 'Magia – conhecimento é poder';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Alguns capítulos das histórias da série Original podem estar bloqueados. Você pode abrir essas seções gastando moedas. Quando você clica em uma seção bloqueada, a quantidade necessária de moedas é mostrada. Se você não tiver fundos suficientes, visite Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interesses e gêneros';

  @override
  String get ozelAbonelikSistemiIle =>
      'Comece a gerar renda com um sistema especial de assinatura.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Criado com Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Total de $sortedEntries.length idioma diferente';
  }

  @override
  String get firstappearance => 'primeira aparição';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspirando as multidões';

  @override
  String get toplamOkunma1 => 'LEITURAS TOTAIS';

  @override
  String get secenekEklenmemisYolKesik =>
      'Nenhuma Opção Adicionada (Caminho Interrompido)';

  @override
  String get oGeceSokakLambalari1 =>
      'As luzes da rua nunca se apagaram naquela noite. Mas a escuridão estava mais nítida do que nunca.';

  @override
  String get ask1 => 'amor';

  @override
  String get hikayenizeCarpiciBirIsim => 'Dê um nome marcante à sua história';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'MENSAGEM ESPECIAL PARA $userName';
  }

  @override
  String get henuzBirBolumYok => 'Ainda não há capítulos';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'Mensagens - Códice';

  @override
  String get kullaniciAdiHandle => 'Nome de usuário (@handle)';

  @override
  String get appStoreUzerinden => 'através da App Store';

  @override
  String get anaKarakterler => 'PERSONAGENS PRINCIPAIS';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return 'Moeda de $selectedGift!.cost';
  }

  @override
  String get baslik => 'TÍTULO *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'O autor escreverá o próximo capítulo de acordo com a opção mais votada! ($poll.totalVotes votos expressos)';
  }

  @override
  String get efektlerUygulaniyor => 'Os efeitos são aplicados...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'A música foi interrompida manualmente.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Escreva uma breve descrição que atraia leitores. Este é o texto de apresentação da sua história...';

  @override
  String get hikayeTaslagaAlindi => 'História redigida';

  @override
  String hataEmessage(Object e) {
    return 'Erro: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Motor não ligou)';

  @override
  String get icgudumeGuvenirim => 'Eu confio no meu instinto';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Desbloqueie com $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'DA MENTE DO HERÓI';

  @override
  String get enCokOkunanlar => 'MAIS LIDO';

  @override
  String get birKullanici => 'um usuário';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Sim! Como autor, você pode adicionar notas de voz aos seus capítulos. Os leitores podem ouvir a nota de voz do autor enquanto lêem o capítulo. Esse recurso fortalece o vínculo leitor-escritor.';

  @override
  String get fransizcaFrancais => '🇫🇷 Francês (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Erro de carregamento de configuração: $e';
  }

  @override
  String get populerYazarlar => 'Autores populares';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Escreva novas ficções, direcione capítulos e aumente seu número de leitores.';

  @override
  String yorumHatasiE(Object e) {
    return 'Erro de comentário: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Amores apaixonados, encontros inesquecíveis e emoções intensas';

  @override
  String get premiumOnly => 'Somente Premium';

  @override
  String get seniEnIyiTanimlayan => 'Qual característica define você melhor?';

  @override
  String get uyeliginizAktif => 'Sua assinatura está ativa';

  @override
  String get cografiKonum => 'LOCALIZAÇÃO GEOGRÁFICA';

  @override
  String get kararNoktasi => 'PONTO DE DECISÃO';

  @override
  String get example1WeekEarly =>
      'Exemplo: acesso antecipado de 1 semana aos capítulos, direitos de nomeação de personagens...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Use o painel esquerdo para iniciar mensagens ou abrir uma nova conversa.';

  @override
  String get editorunVitrini => 'MOSTRA DO EDITOR';

  @override
  String get paylastiginBirSeyiBegendi =>
      'gostou de algo que você compartilhou';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Você não pode interagir com este usuário.';

  @override
  String get str0Coin => '] ?? 0 MOEDA';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$contar usuários (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'pedir ajuda';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Reinos mágicos, dragões e jornadas lendárias';

  @override
  String get bolumBitirmeOrani => 'Taxa de conclusão do departamento';

  @override
  String get yetersiz => 'INSUFICIENTE';

  @override
  String get alintiBegeni => 'Citação / Curtir';

  @override
  String get sonAktiviteler => 'ÚLTIMAS ATIVIDADES';

  @override
  String get codexOrijinal => 'ORIGINAL CODEX';

  @override
  String get ingiltere => 'Inglaterra';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Aumente sua credibilidade obtendo um selo de autor verificado.';

  @override
  String get gunlukOkuma => 'Leitura Diária';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Envie notificações envolventes com emojis para atrair usuários para o aplicativo.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Adicione uma enquete no final da seção onde os leitores podem votar.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Erro de extração de texto: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Erro de saída: $e';
  }

  @override
  String get yasDagilimi => '🎂 DISTRIBUIÇÃO DE IDADE';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Dica de renda: sua taxa de conversão é de $conversionRate.toStringAsFixed(1)%! Custo de moedas por episódio: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Falha na verificação do status premium: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 DISTRIBUIÇÃO DE GÊNERO';

  @override
  String get birKullanici1 => 'Um usuário';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Ainda não há histórico de mensagens.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Erro do ouvinte FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Taxa de Seção Normal';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'A descrição da história ainda não foi adicionada.';

  @override
  String get sesNetlestirme => 'Esclarecimento de voz';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Erro na seleção da imagem da capa: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Adicionar à coleção';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Enviado!';
  }

  @override
  String get seviyeAtladin => 'VOCÊ SUBIR DE NÍVEL! 🎉';

  @override
  String get birGruptaHangiRolu =>
      'Qual o papel que você desempenha em um grupo?';

  @override
  String get finansMagaza => 'FINANÇAS E LOJA';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Você pode alternar entre o modo noturno e o modo diurno usando o botão de alternância de tema no menu da gaveta no menu superior direito.';

  @override
  String get enCokTakipciliYazarlar => 'AUTORES MAIS SEGUIDOS';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Ele presenteou sua parte!';

  @override
  String get firtinaHerSeyiYok =>
      'A tempestade destruiu tudo. Você agora é o novo governante desta ilha...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Leia esta ótima história interativa no aplicativo Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Fluxo e Perda';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Erro de busca de tendência: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Nenhuma biografia foi adicionada ainda.';

  @override
  String get coinprice => 'preço da moeda';

  @override
  String get sonYildizGemisi => 'A última nave estelar';

  @override
  String get iyiBirBaslikVe =>
      'Um bom título e resumo atrai 60% mais o seu leitor. Escreva curto e envolvente.';

  @override
  String get profileimg => 'perfilImg';

  @override
  String get ozgurluk => 'liberdade';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Se você sair, seu cadastro será excluído. Tem certeza?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'O selo premium especial aparece em seu perfil e comentários.';

  @override
  String get isvicre => 'Suíça';

  @override
  String bolumDocid(Object doc) {
    return 'Seção $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'MAIS COMENTADOS';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Os primeiros passos da vida no planeta vermelho.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Erro ao criar bate-papo: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Ainda não há crônica ou descrição detalhada sobre esta região.';

  @override
  String get yukle => 'Carregar';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Com um herói lembrado como uma lenda';

  @override
  String get hataOlustu1 => 'Ocorreu um erro:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Você pode começar do zero ou configurar sua história em segundos usando nosso modelo pronto.';

  @override
  String get girisYapKayitOl => 'Login / Inscreva-se';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Mensagem recebida em primeiro plano: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Renomear sala';

  @override
  String get onemliBilgilendirme => '⚠️ INFORMAÇÕES IMPORTANTES';

  @override
  String get isimsizDugum => 'Nó sem Título';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 meses atrás';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Atualize a senha da sua conta com segurança.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Você ainda não tem nenhum histórico de leitura.\\nComece a ler uma história!';

  @override
  String bolumI11(Object i) {
    return 'Seção $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'PONTO DE ABANDONO RISCO';

  @override
  String get gizliGucSessizceHallederim =>
      'Poder oculto - eu lido com isso silenciosamente';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Quando você abriu os olhos, você se viu em uma ilha desconhecida. Existem dois caminhos diante de você...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Bem-vindo, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Erro de login do Google: $e';
  }

  @override
  String get cikVeSil => 'Sair e excluir';

  @override
  String get codexIkiAnaHikaye =>
      'O Codex oferece dois formatos principais de história:\\n\\n• História normal: escrever capítulos no estilo de livro tradicional.\\n• História de bate-papo: contar histórias em formato de mensagens (diálogo no estilo WhatsApp).\\n\\nVocê pode adicionar, editar e publicar capítulos em ambos os formatos.';

  @override
  String get codexPremiumMonthlySubscription =>
      'A assinatura mensal do Codex Premium oferece:\\n\\n• Experiência sem anúncios\\n• 45 Codex Coins por mês\\n• Selo premium exclusivo em seu perfil e comentários\\n\\nA assinatura é gerenciada pelo Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Nome de usuário do Twitter/X';

  @override
  String get bolumSayisi => 'Número de episódios';

  @override
  String get kitaplikta => 'na biblioteca';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Liste 2 decisões diferentes que o leitor pode tomar.';

  @override
  String get yazarOnaylariMaviTik => 'Aprovação do autor (marca azul)';

  @override
  String get yayinlananHikaye => 'HISTÓRIA PUBLICADA';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Clique acima para mostrar um anúncio especial aos usuários que abrirem o aplicativo.';

  @override
  String get yayinlaniyor => 'Publicando...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Moeda/mês';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Faça login/logout com uma conta diferente';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Esta mensagem será enviada a todos os usuários da plataforma, sem exceção. Por favor, use com cuidado.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'O tempo está acabando. Encontraremos a verdade?';

  @override
  String get yazarStudyosu1 => 'ESTÚDIO DE ESCRITOR';

  @override
  String get secki => 'SELEÇÃO';

  @override
  String get danismanPlanYaparim => 'Consultor - eu faço planos';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Quando eu estava no último limite do universo, não havia mais nada para olhar para trás. Apenas um sussurro e uma memória brilhante.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Erro ao enviar mensagem de voz: $e';
  }

  @override
  String get herTurluSoruVe => 'Para quaisquer dúvidas e sugestões';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Chuva fraca e ritmo lofi em sincronia com leitores em sala silenciosa';

  @override
  String get profilCodex1 => ' - Perfil - Códice';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Erro de reprodução de música: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Toque no ícone de comentário na parte inferior da tela de leitura para escrever um comentário sobre o capítulo. Você também pode selecionar um parágrafo para deixar um comentário embutido diretamente nessa seção específica.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Ontem $DateFormat.Hm().format(data)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Descanso para os olhos (filtro de luz azul)';

  @override
  String get podcastTarzi => 'estilo podcast';

  @override
  String get tumHikayeler => 'Todas as histórias';

  @override
  String get baslangic => 'Início';

  @override
  String get kararAnketiEkle => 'Adicionar pesquisa de decisão';

  @override
  String get buttonInTheBottom =>
      'botão no menu inferior para criar uma nova história. Adicione um título, imagem de capa, categoria, tags e informações do personagem. Então escolha entre';

  @override
  String get dileGoreBildirimGonder => 'ENVIAR NOTIFICAÇÃO POR IDIOMA';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Clique em uma história na página inicial ou na seção Explorar. Na página de detalhes da história';

  @override
  String get oGeceSokakLambalari2 =>
      'As luzes da rua nunca se apagaram naquela noite. Mas a escuridão estava mais nítida do que nunca...';

  @override
  String get interaktif => 'interativo';

  @override
  String get codexYazari => 'Autor do Códice';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Erro ao ler Swipes (verificar regras): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Ao assinar este autor, você obtém acesso a episódios exclusivos, conteúdo de bastidores e privilégios da comunidade de autores.';

  @override
  String diffinhourssOnce(Object diff) {
    return 'Há $diff.inHourss';
  }

  @override
  String get comez => 'novato';

  @override
  String get introduceTuCorreoPara =>
      'Apresente seu correio para receber um link de restabelecimento.';

  @override
  String get dileGoreBildirim => 'Notificação por idioma';

  @override
  String get topluAlimdaBolumUcreti => 'Taxa de seção para compra em massa';

  @override
  String get fotograf => 'foto';

  @override
  String get donusumOrani => 'Taxa de conversão';

  @override
  String get kategoriSecin => 'Selecione a categoria';

  @override
  String get netGelirYazaraKalan => 'Lucro líquido (resto ao autor)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Nos capítulos com narração em áudio, um reprodutor de áudio premium é aberto. Ele oferece recursos como rastreamento de texto no estilo karaokê, equalizador, marcadores, controle de velocidade, temporizador e downloads.';

  @override
  String get geceOkumalari => 'Leituras noturnas';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Um selo exclusivo aparece em seu perfil e comentários.';

  @override
  String get profileimageurl => 'perfilImageUrl';

  @override
  String get thisStoryIsFree =>
      'Esta história é gratuita. Altere as opções de preços nas configurações para começar a ganhar moedas.';

  @override
  String get kullaniciDuzeltildi => '] usuário corrigido.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Tudo aqui é muito diferente do que parece...';

  @override
  String get genelBakis => 'VISÃO GERAL';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return 'Erro: $e';
  }

  @override
  String get secenekB => 'Opção B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:disse|ele perguntou|gritou|sussurrou|disse)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX MOEDA';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins são a moeda virtual do aplicativo. Você pode ganhá-los:\\n\\n• Login diário\\n• Ler histórias\\n• Sair\\n• Ganhar emblemas de conquistas\\n• Ter uma classificação elevada na tabela de classificação\\n\\nVocê também pode comprar moedas na Loja de Moedas pelo Google Play.';

  @override
  String get yonetDuzenle => 'Gerenciar e editar';

  @override
  String get sonSoruSeninHikyen =>
      'Última pergunta: como sua história deve terminar?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Você pode começar a ler pressionando o botão. Você pode alterar o tamanho do texto, fonte, espaçamento entre linhas e tema de leitura (claro, escuro, sépia, papel) na tela de leitura.';

  @override
  String get tamamlandi1 => 'concluído';

  @override
  String get takipciler => 'seguidores';

  @override
  String get dugum => 'Nó';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Junte-se a nós para escrever sua própria história, discutir com a comunidade e muito mais.';

  @override
  String get premiumEserinizBulunmuyor => 'Você não tem um trabalho premium';

  @override
  String get huzun => '#tristeza';

  @override
  String get buyukSavaslarVeZaferler => 'Grandes batalhas e vitórias';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNÓSTICO] ProfileCheckWrapper -> Retornando CompleteProfileScreen';

  @override
  String get takipEt => 'SIGA';

  @override
  String get noPremiumStoriesYet => 'Ainda não há histórias premium';

  @override
  String get turkceTr => 'Turco (TR)';

  @override
  String get islemler => 'Transações';

  @override
  String get dengeliOkuma => 'LEITURA EQUILIBRADA';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'As sombras do passado nos seguem...';

  @override
  String get ortKalmaSuresi => 'Média Duração da estadia';

  @override
  String get kufur1 => 'palavrões1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Seção: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Ajude este autor a produzir histórias melhores e a criar novos mundos apoiando-o! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Vincule o seu a uma história sua publicada.';

  @override
  String get aktifKullanicilarGorecek => 'Ativo (os usuários verão)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders lê nesta seção';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Descobrir - Codex';
  }

  @override
  String get butonunaTiklayin => 'Clique no botão.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Tenho um grande segredo para te contar... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount pessoas estão lendo esta história com você';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Discussões - Codex';
  }

  @override
  String get channelNameOnProfile => 'Nome do canal no perfil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Erro de mensagem inicial: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'HORAS DE LEITURA ATIVA DO DIA';

  @override
  String get profilimCodex => 'Meu perfil - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Ao clicar, você poderá ver todas as histórias que leu, o último episódio que parou e seu tempo de leitura.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNÓSTICO] ProfileCheckWrapper -> Retornando MainScreen!';

  @override
  String get bunuOkuyanlarSunuDa => 'Pessoas que leram isso também leram isso';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Gerencie aqui os anúncios que aparecem quando os usuários abrem o aplicativo ou site, sua duração e taxas de visualização/cliques.';

  @override
  String get banaGercektenGuveniyorMusun => 'Você realmente confia em mim?';

  @override
  String get yazaski => 'Amor de verão';

  @override
  String get kagit1 => 'papel';

  @override
  String get chaptersWithAudioNarration =>
      'Os capítulos com narração em áudio abrem um reprodutor de áudio premium com rastreamento de texto no estilo karaokê, equalizador, marcadores, controle de velocidade, temporizador e opções de download.';

  @override
  String get isimsizEser => 'Trabalho sem título';

  @override
  String get henuzHikayeBulunamadi => 'Nenhuma história encontrada ainda';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$categoria - Explorar - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'O som que você ouve quando fecha os olhos é na verdade o grito silencioso do passado.';

  @override
  String get kullaniciYok => 'Nenhum usuário!';

  @override
  String get str1824Yas => '18 - 24 anos';

  @override
  String get yorumOrani => 'Taxa de comentários';

  @override
  String get isimsizKitap => 'Livro sem título';

  @override
  String get muzikJustaudioIleBaslatildi => 'A música começou com just_audio.';

  @override
  String get terkNoktasi => '🔴 Ponto de Abandono';

  @override
  String get italya => 'Itália';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculadoPricePerChapterWithDiscount Coins';
  }

  @override
  String get sistemYapilandirma => 'SISTEMA E CONFIGURAÇÃO';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes minutos atrás';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'O que você faz no seu tempo livre?';

  @override
  String get ara => 'Pesquisar...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours horas atrás';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netMoedas ganhas';
  }

  @override
  String get acilisPopupDuyurulari => 'Abrindo anúncios pop-up';

  @override
  String get zorBirKararVermek =>
      'Você tem que tomar uma decisão difícil. O que quer que você faça?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] gostou de algo que você compartilhou.';

  @override
  String get profilepicurl => 'perfilPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Deixe-o abrir a porta secreta do castelo';

  @override
  String get sistemMesaji => 'System Message';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Target Language';

  @override
  String get ozet => 'SUMMARY';

  @override
  String get satislar => 'SALES';

  @override
  String get odemeler => 'PAYMENTS';

  @override
  String get magaza => 'STORE';

  @override
  String get belirtmekIstemiyorum => 'Prefer Not to Say';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Like';

  @override
  String get yeniYanit => 'New Reply';

  @override
  String get konumIzniReddedildi => 'Location permission denied';

  @override
  String get harikaBirHikayeYaz => 'Write a Great Story!';

  @override
  String get paylas => 'Share';

  @override
  String get yolunSonuBelirsiz => 'The end of the path is uncertain...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Earning, purchasing and responsibilities';

  @override
  String get codexWrapped1 => 'Codex Wrapped';

  @override
  String get memberAddedSuccessfully => 'Member added successfully!';

  @override
  String get addMember => 'Add Member';

  @override
  String get searchByUsername => 'Search by username...';

  @override
  String get shareChannel => 'Share Channel';

  @override
  String get addMembers1 => 'Add Members';

  @override
  String get editChannel1 => 'Edit Channel';

  @override
  String get deleteChannel => 'Delete Channel';

  @override
  String get thisActionCannotBeUndone => 'This action cannot be undone';

  @override
  String get deleteChannel1 => 'Delete Channel?';

  @override
  String get leaveChannel => 'Leave Channel';

  @override
  String get youWillNoLongerReceiveMessages =>
      'You will no longer receive messages';

  @override
  String get leaveChannel1 => 'Leave Channel?';

  @override
  String get inviteOthersToJoin => 'Invite others to join';

  @override
  String get channelId => 'Channel ID';

  @override
  String get channelIdCopiedToClipboard => 'Channel ID copied to clipboard';

  @override
  String get channelOwner => 'CHANNEL OWNER';

  @override
  String get roomManagement => 'ROOM MANAGEMENT';

  @override
  String get changePassword1 => 'Change Password';

  @override
  String get detayPaneli => 'Detail Panel';

  @override
  String get dilLanguage => 'Language';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Repair System';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Write a striking sentence or quote to attract readers.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'You can add a short subtitle or context.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Upload a custom background photo or customize color gradients.';

  @override
  String get hikayenizeCarpiciBirIsimVerin => 'Give your story a striking name';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'I own the copyright of this story.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'This story contains adult content.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Most read and discussed stories by the community';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 Most Read Stories';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magic, adventure, school and immersive universes';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'High-rated, hidden gems waiting to be discovered';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Manage your account security and user preferences.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Earn from your works, upgrade your author status and join events.';

  @override
  String get toplulukEtkinlikler => 'Community & Events';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Platform rules, terms of use and privacy policies.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Access system management, moderation, finance and showcase tools.';

  @override
  String get kutuphane => 'Library';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Create a novel or story fiction';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'This channel is for in-app alerts.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Sends emoji notifications based on device language.';

  @override
  String get addPeopleToRoom => 'Add People to Room';

  @override
  String get searchMembers1 => 'Search members';

  @override
  String get noAccessibleMembersFound => 'No accessible members found.';

  @override
  String get roomName => 'Room Name';

  @override
  String get categoryName => 'Category Name';

  @override
  String get voiceRoomFree => 'Voice Room (Free)';

  @override
  String get imageUrlOptional => 'Image URL (Optional)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Sync Stats';

  @override
  String get shareToChannel => 'Share to Channel';

  @override
  String commentCountYorum(int count) {
    return '$count Comments';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Stories • $followers Followers';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Created with Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Coins/month';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Words';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LOGO SIZE: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATE: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Type a tag and press Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Type a character name and press Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Exclusive series you can only read on Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Codex Wrapped $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex Wrapped $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $authorName';
  }

  @override
  String markerIndex(int index) {
    return 'Marker $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'I\'m $name! $description';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ System Repaired: $result';
  }

  @override
  String get varsayilan => 'DEFAULT';

  @override
  String get ornBolum4tenDiyalog =>
      'Ex.: Um diálogo inesquecível do Capítulo 4...';

  @override
  String get profilFotografiSubtitle =>
      'Avatar circular que aparecerá em suas histórias e comentários.';

  @override
  String get kapakFotografiSubtitle =>
      'Imagem ampla que aparecerá no topo do seu perfil. Recomendado: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName presenteou você com o capítulo \"$chapterTitle\"!';
  }

  @override
  String get birOkur => 'Um Leitor';

  @override
  String get codysStudyo => 'ESTÚDIO CODY\'S';

  @override
  String get yeniCodysTeaserOlustur => 'Criar Novo Teaser do Cody\'s';

  @override
  String get codysYayinla => 'Publicar Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publicar Teaser do Cody\'s no Explorar';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (Optional)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Vincule seu teaser do Cody\'s a uma de suas histórias publicadas.';

  @override
  String get alintiTeaserMetni => '2. Citação e Texto do Teaser';

  @override
  String get yazarNotuAciklama => '3. Nota do Autor / Descrição (Opcional)';

  @override
  String get gorselDegradeTasarimi => '4. Design Visual e Gradiente';

  @override
  String get bagimsizCodys => 'Cody\'s Independente';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Você não tem histórias publicadas. Também pode publicar o Cody\'s de forma independente.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Você deve fazer login para compartilhar um Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s publicado com sucesso! 🎉';

  @override
  String get codysOlusturCodex => 'Criar Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Tem certeza de que deseja excluir o nó \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" excluído.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Leia esta incrível história interativa no aplicativo Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Escreva uma breve descrição para cativar os leitores. Este é o texto de vitrine da sua história...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Não foi possível criar a senha: $error';
  }

  @override
  String get buradanBaslaUst => '1. COMECE AQUI';

  @override
  String get hikayeSonuUst => 'FIM DA HISTÓRIA';

  @override
  String get kararNoktasiUst => 'PONTO DE DECISÃO';

  @override
  String get son => 'Fim';

  @override
  String get eksik => 'Incompleto';

  @override
  String get baslikZorunlu => 'TÍTULO *';

  @override
  String get kategoriZorunlu => 'CATEGORIA *';

  @override
  String get dilZorunlu => 'IDIOMA *';

  @override
  String get hedefKitle => 'PÚBLICO-ALVO';

  @override
  String get kapakResmiUst => 'IMAGEM DE CAPA';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'História sem Título';

  @override
  String get azOnce => 'Agora mesmo';

  @override
  String get begen => 'Curtir';

  @override
  String get yorum => 'Comentário';

  @override
  String get hediye => 'Presente';

  @override
  String get geri => 'Voltar';

  @override
  String get yetiskin => 'Adulto';

  @override
  String get karakterler => 'Personagens';

  @override
  String get evet => 'Sim';

  @override
  String get hayir => 'Não';

  @override
  String get genel => 'Geral';

  @override
  String get detaylar => 'Detalhes';

  @override
  String get ayarlar => 'Configurações';

  @override
  String get yeniHikayeOlustur => 'Criar Nova História';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Defina as informações básicas da sua história';

  @override
  String get anonim => 'Anônimo';

  @override
  String get bolumlerUpper => 'CAPÍTULOS';

  @override
  String get yazarUpper => 'AUTOR';

  @override
  String get yorumlarUpper => 'COMENTÁRIOS';

  @override
  String get duetBadge => 'DUETO';

  @override
  String get interaktifUpper => 'INTERATIVO';

  @override
  String get goruntulenmeStat => 'Visualizações';

  @override
  String get begeniStat => 'Curtidas';

  @override
  String get yorumStat => 'Comentários';

  @override
  String get kelimeStat => 'Palavras';

  @override
  String get okumaStat => 'Leitura';

  @override
  String get yayinTarihiLabel => 'Data de publicação';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Idioma';

  @override
  String get telifLabel => 'Direitos autorais';

  @override
  String get hedefKitleLabel => 'Público-alvo';

  @override
  String get kelimeSuffix => 'palavras';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Capítulo $number';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'Leituras';

  @override
  String get likesCountSuffix => 'Curtidas';

  @override
  String get collectionNightReadsTitle => 'Leituras Noturnas';

  @override
  String get collectionNightReadsSubtitle =>
      'Histórias envolventes de mistério e suspense antes de dormir';

  @override
  String get collectionEpicWorldsTitle => 'Mundos Épicos';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Reinos mágicos, dragões e jornadas lendárias';

  @override
  String get collectionHeartbeatTitle => 'Batimento Cardíaco';

  @override
  String get collectionHeartbeatSubtitle =>
      'Amores apaixonados, encontros inesquecíveis e emoções intensas';

  @override
  String get tagTrailers => '🎬 Trailers';

  @override
  String get tagAudio => '🎙️ Áudio';

  @override
  String get tagNewDiscoveries => '✨ Novas Descobertas';

  @override
  String get startCodysFeed => 'Iniciar Feed do Cody\'s';

  @override
  String get firstChapter => 'Capítulo 1';

  @override
  String get untitledBook => 'Livro sem título';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Mais recente';

  @override
  String get sonuc => 'Resultados';

  @override
  String get aboutUs => 'Sobre nós';

  @override
  String get rules => 'Regras da comunidade';

  @override
  String get contact => 'Contato e suporte';

  @override
  String get legalNotice => 'Aviso Legal';

  @override
  String get aboutUsTitle => 'Sobre o Codex';

  @override
  String get aboutUsContent =>
      'BEM-VINDO AO CODEX - O FUTURO DA CONTAÇÃO DE HISTÓRIAS DIGITAL\n\n1. QUEM SOMOS\nCodex é uma plataforma interativa de leitura de histórias e escrita criativa de última geração projetada para leitores e autores em todo o mundo. Combinamos design visual imersivo, mecânica de escolha narrativa baseada em ramificações, discussões na comunidade e monetização de criadores em uma experiência multiplataforma integrada disponível na Web, iOS e Android.\n\n2. EXPERIÊNCIA DE LEITURA INTERATIVA\n- Escolhas do leitor: molde o enredo nos principais pontos de junção e explore finais alternativos.\n- Cody Short Quotes: Descubra momentos cativantes da história, citações e teasers criados com cartões gradientes personalizados.\n- Áudio e narração: ouça histórias com áudio de narração rico e reprodução de trilha sonora envolvente.\n- Discussões ao vivo e comentários em linha: conecte-se com outros leitores diretamente nos parágrafos dos capítulos.\n\n3. PARA ESCRITORES E CRIADORES\n- Monetização para criadores: ganhe dinheiro com suas histórias por meio de bloqueios de capítulos premium, gorjetas aos leitores e assinaturas exclusivas de autores.\n- Creator Studio: rascunhe histórias, gerencie fichas de personagens, defina nós de ramificação, rastreie análises e personalize preços de desbloqueio de capítulos.\n- Selos de autor verificado: construa reputação, ganhe visibilidade em outdoors de tendências e retire os ganhos diretamente para sua conta bancária.\n\n4. ACESSIBILIDADE GLOBAL\nO Codex está localizado em 60 idiomas globais com tradução instantânea e web design responsivo, capacitando contadores de histórias e leitores em todos os continentes.\n\nMissão: Capacitar cada voz para contar sua história e fornecer aos leitores mundos imersivos sem limites.';

  @override
  String get communityRulesTitle =>
      'Diretrizes da comunidade e regras de conteúdo';

  @override
  String get communityRulesContent =>
      'DIRETRIZES DA COMUNIDADE E POLÍTICAS DE CONTEÚDO DO CODEX\nÚltima atualização: 2026\n\n1. RESPEITO E SEGURANÇA\nCodex é uma comunidade acolhedora para expressão criativa. Mantemos tolerância zero para:\n- Assédio, intimidação, ameaças ou discurso de ódio contra raça, etnia, religião, deficiência, género ou orientação sexual.\n- Doxxing, compartilhamento de dados pessoais privados ou personificação de outros indivíduos ou criadores.\n\n2. PROPRIEDADE INTELECTUAL E OBRA ORIGINAL\n- Você retém 100% dos seus direitos de propriedade intelectual para histórias originais publicadas no Codex.\n- Plágio, cópia, tradução sem permissão explícita ou upload de trabalhos protegidos por direitos autorais são estritamente proibidos.\n- A repetição da violação de direitos autorais resulta na suspensão permanente da conta e na remoção de conteúdo.\n\n3. CONTEÚDO MADURO E SENSÍVEL\n- Histórias contendo temas adultos (violência, romance explícito, thrillers psicológicos) devem ser devidamente marcadas com o rótulo 18+ Mature no momento da publicação.\n- Conteúdo explícito não rotulado ou conteúdo que envolva danos a menores será excluído permanentemente imediatamente.\n\n4. USO JUSTO E CONDUTA COMUNITÁRIA\n- Não faça spam em seções de comentários, fóruns de discussão ou listas de leitura com links promocionais ou conteúdo irrelevante.\n- A manipulação de métricas de leitura, aumento artificial de votos ou botting de contas é estritamente proibida.';

  @override
  String get contactUsTitle => 'Central de contato e ajuda';

  @override
  String get contactUsContent =>
      'PRECISA DE AJUDA OU TEM DÚVIDAS? ESTAMOS AQUI PARA VOCÊ\n\n1. E-MAIL DE SUPORTE OFICIAL\nPara assistência técnica, dúvidas sobre contas, perguntas sobre pagamento/carteira ou feedback geral:\n- E-mail: hello@codexstories.com\n- Tempo de resposta típico: dentro de 24 a 48 horas úteis.\n\n2. AUTOR E SUPORTE DE VERIFICAÇÃO\nSe você é um escritor que está solicitando status de crachá verificado, parceria de receita de assinatura ou consultas de contrato:\n- Prefixo da linha de assunto: [Suporte ao autor] ou [Solicitação de verificação]\n- Enviar para: hello@codexstories.com\n\n3. AVISOS DE REMOÇÃO DE DIREITOS AUTORAIS E DMCA\nSe você acredita que o conteúdo do Codex viola seus direitos autorais, forneça:\n- Identificação da obra protegida por direitos autorais.\n- URL/Link do material infrator.\n- Prova de propriedade e informações de contato.\n- Enviar para: hello@codexstories.com com assunto [Aviso DMCA].\n\n4. SOCIAL E COMUNITÁRIO\nSiga nossos canais oficiais para atualizações da plataforma, concursos de redação e desafios de leitura.';

  @override
  String get legalDisclosureFullContent =>
      'INFORMAÇÕES LEGAIS, POLÍTICA DE MONETIZAÇÃO E ISENÇÃO DE RESPONSABILIDADE\nÚltima atualização: 2026\n\n1. ECONOMIA DE MOEDAS DIGITAIS\n- As moedas compradas no Codex são bens virtuais no aplicativo usados exclusivamente para desbloquear capítulos premium, dar dicas a autores e acessar conteúdo exclusivo.\n- As moedas virtuais não contêm equivalente em dinheiro e não podem ser reembolsadas ou transferidas fora da plataforma.\n\n2. GANHOS E RETIRADAS DO ESCRITOR\n- Escritores verificados que ganham moedas por meio de capítulos bloqueados, passes de assinante e gorjetas podem solicitar pagamentos fiduciários por meio da Carteira do Escritor.\n- As solicitações de pagamento estão sujeitas a limites mínimos de saque, verificação de processamento padrão e regulamentos fiscais regionais.\n\n3. TAXA DA PLATAFORMA E CUSTOS OPERACIONAIS\n- Codex retém uma taxa de plataforma padrão para cobrir infraestrutura de servidor, armazenamento de dados em nuvem, comissões de processador de pagamento e manutenção contínua de recursos.\n\n4. ISENÇÃO DE RESPONSABILIDADE\n- Todas as histórias, comentários e discussões geradas por usuários representam exclusivamente as opiniões de seus respectivos autores.\n- A Codex não garante que o serviço será ininterrupto ou livre de erros, mas busca a máxima confiabilidade e integridade dos dados.';

  @override
  String get webGuestBannerText =>
      'Faça login para ler histórias e capítulos no Codex.';

  @override
  String get storyPricingSettings => 'Configurações de preços de histórias';

  @override
  String get manageStory => 'Gerenciar';

  @override
  String get notificationsSeoDesc =>
      'Centro de notificações e feedback do Codex.';

  @override
  String get notificationsSubtitle =>
      'Atividade em suas histórias, interações de leitura e anúncios da comunidade';

  @override
  String get markAllReadSuccess => 'Todas as notificações marcadas como lidas.';

  @override
  String get supportAndFeedback => 'Suporte e comentários';

  @override
  String get noNotificationsYet => 'Nenhuma notificação ainda.';

  @override
  String get contactCodexTeam => 'Entre em contato com a equipe do Codex';

  @override
  String get contactCodexTeamDesc =>
      'Compartilhe seus comentários, ideias de recursos ou problemas técnicos conosco.';

  @override
  String get feedbackSentSuccess =>
      'Seu feedback foi enviado com sucesso. Obrigado!';

  @override
  String get loginToViewNotifications =>
      'Faça login para ver suas notificações';

  @override
  String get leaderboardSeoDesc =>
      'Tabela de classificação do Codex: escritores mais bem classificados, trabalhos em alta e leitores mais ativos.';

  @override
  String get leaderboardSubtitle =>
      'Escritores mais bem classificados, obras populares e leitores mais ativos no Codex';

  @override
  String get metricReads => 'Lê';

  @override
  String get liste => 'Lista';

  @override
  String get alinti => 'Citação';

  @override
  String get kategorilerVeKanallar => 'Categorias e canais';

  @override
  String get tartismaBaslatAciklama =>
      'Compartilhe suas idéias com a comunidade, faça perguntas ou discuta teorias.';

  @override
  String get reklamKoduHtmlScript =>
      'Código de anúncio (HTML/Script/Google AdSense)';

  @override
  String get yayinlaKisaYol => 'para publicar rapidamente';

  @override
  String get gundemdekiKonular => 'Tópicos populares';

  @override
  String get ilkTartismayiSenBaslat =>
      'Nenhum tópico foi aberto aqui ainda. Seja o primeiro a iniciar uma discussão!';

  @override
  String get etiketEkleHint =>
      'Adicione tags (por exemplo, #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Conteúdo da discussão';

  @override
  String get hikayeBagla => 'Anexar história';

  @override
  String get reklamKoduHint =>
      'Cole seu código <script>...</script> ou <ins class=\'adsbygoogle\'>...</ins> aqui';

  @override
  String get inceleDetay => 'Explorar';

  @override
  String get sohbetlerdeAra => 'Pesquisar em bate-papos...';

  @override
  String get bannerBaslik => 'Título do Banner';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Permite posicionamentos de anúncios nativos e de script em todo o site.';

  @override
  String get saatOnce => 'horas atrás';

  @override
  String get lutfenBirBaslikGirin => 'Por favor insira um título';

  @override
  String get sponsorlu => 'Patrocinado';

  @override
  String get sponsorluIcerik => 'Conteúdo patrocinado';

  @override
  String get gorsel => 'Imagem';

  @override
  String get kanallardaAra => 'Pesquisar em canais...';

  @override
  String get sen => 'Você';

  @override
  String get tartismaBasariylaOlusturuldu => 'Discussão publicada com sucesso!';

  @override
  String get oku => 'Leia';

  @override
  String get tartismaIcerikHint =>
      'Quais são seus pensamentos? Escreva detalhes aqui...';

  @override
  String get hikayeSec => 'Selecione uma história';

  @override
  String get tartismaBasligiHint =>
      'Escreva um título atraente resumindo o tópico principal...';

  @override
  String get sponsorluIcerikAciklama =>
      'Recomendações selecionadas e anúncios de editores para nossa comunidade.';

  @override
  String get baglantiPanoyaKopyalandi =>
      'Link copiado para a área de transferência!';

  @override
  String get haftaninYazarlari => 'Escritores da semana';

  @override
  String get egik => 'Itálico';

  @override
  String get birHataOlustu => 'Ocorreu um erro';

  @override
  String get teoriVeInceleme => 'Teoria e Revisão';

  @override
  String get yenile => 'Atualizar';

  @override
  String get gorselEkle => 'Adicionar imagem';

  @override
  String get ayarlarBasariylaKaydedildi => 'Configurações salvas com sucesso!';

  @override
  String get lutfenBirIcerikGirin => 'Insira o conteúdo da discussão';

  @override
  String get yazarlarYukleniyor => 'Carregando escritores...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Configurações personalizadas de banner de promoção/patrocinador';

  @override
  String get sonucBulunamadi => 'Nenhum resultado encontrado';

  @override
  String get ornekBannerAciklama =>
      'por exemplo: Descubra nossa nova série de fantasia agora!';

  @override
  String get yeniBirTartismaBaslat => 'Iniciar uma nova discussão';

  @override
  String get iptal => 'Cancelar';

  @override
  String get dakikaOnce => 'minutos atrás';

  @override
  String get mesajlar => 'Mensagens';

  @override
  String get toplulukKurallariKisa =>
      'Use uma linguagem respeitosa, avise sobre spoilers e respeite os direitos autorais.';

  @override
  String get ornekBannerBaslik => 'por exemplo: Livro em destaque da semana';

  @override
  String get birKanalSecin => 'Selecione um canal';

  @override
  String get reklamAyarlariniKaydet => 'Salvar configurações de anúncios';

  @override
  String get bannerHedefBaglanti => 'Link de destino do banner (URL)';

  @override
  String get kanallar => 'Canais';

  @override
  String get reklamlariEtkinlestir => 'Ativar anúncios';

  @override
  String get tartismaBasligi => 'Título da discussão';

  @override
  String get kalin => 'Ousado';

  @override
  String get hikayeAraHint => 'Pesquisar título ou autor da história...';

  @override
  String get bagliHikaye => 'História anexada';

  @override
  String get yeniBirSohbetBaslatin =>
      'Pesquise ou use o botão de nova mensagem para começar a conversar com um leitor ou escritor.';

  @override
  String get tartismayiYayinla => 'Publicar discussão';

  @override
  String get profil => 'Perfil';

  @override
  String get yazarlikTavsiyesi => 'Conselhos para redação';

  @override
  String get kod => 'Código';

  @override
  String get reklamYonetimi => 'Gerenciamento de anúncios';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Compartilhe seus pensamentos, teorias ou perguntas com a comunidade...';

  @override
  String get reklamYonetimiAciklama =>
      'Configure espaços de anúncios e patrocinadores em todo o site.';

  @override
  String get toplulukKurallari => 'Diretrizes da comunidade';

  @override
  String get hikayeHakkinda => 'Sobre a história';

  @override
  String get bannerAciklama => 'Descrição do banner';

  @override
  String get bannerGorselUrl => 'URL da imagem do banner';

  @override
  String get direktMesajlar => 'Mensagens Diretas';

  @override
  String get kesfet => 'Explorar';

  @override
  String get birSohbetSecin => 'Selecione um bate-papo';

  @override
  String get pulseSixtyLanguagesLiterature => 'Literatura em 60 idiomas';

  @override
  String get pulseAudioStoriesAndNarration => 'Histórias em áudio e narrações';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interativo e multiautor';

  @override
  String get pulseWriterAndReaderClubs => 'Clubes de escritores e leitores';

  @override
  String get appleSignInAdminTitle => 'Iniciar sessão com a Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Mostrar ou ocultar a opção Iniciar sessão com a Apple para utilizadores web e móveis.';

  @override
  String get secureAuthNote =>
      'Início de sessão seguro e encriptado • A sua privacidade está protegida';

  @override
  String get kitapKulubu => 'Clube do livro';

  @override
  String get yazarlikTavsiyeleri => 'Dicas de escrita';

  @override
  String get karakterAnalizi => 'Análise de personagens';

  @override
  String get evrenTasarimi => 'Construção de mundos';

  @override
  String get sesliHikayeler => 'Histórias em áudio';

  @override
  String get codexUyesi => 'Membro Codex';

  @override
  String get tartisma => 'Discussão';

  @override
  String get tumAkis => 'Todos os feeds';

  @override
  String get populerVeTrend => 'Populares & Tendências';

  @override
  String get benimBasliklarim => 'Meus tópicos';

  @override
  String get okur => 'Leitor';

  @override
  String get anladim => 'ENTENDI';

  @override
  String get baglantiyiKopyala => 'Copiar link';

  @override
  String get tartisBaglantiKopyalandi =>
      'Link da discussão copiado para a área de transferência!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Tem certeza de que deseja excluir este comentário?';

  @override
  String get yorumuSil => 'Excluir comentário';

  @override
  String get userProfileNotFoundDesc =>
      'O perfil de usuário que você procura não existe ou foi excluído.';

  @override
  String get accountDeleted => 'Conta excluída';

  @override
  String get accountDeletedDesc =>
      'Este usuário excluiu sua conta ou a conta não está mais ativa.';

  @override
  String get yazaraAboneOl => 'Inscrever-se no autor';

  @override
  String get jetonPaketleri => 'Pacotes de moedas';

  @override
  String get codyBaglantisiKopyalandi =>
      'Link do Cody\'s copiado para a área de transferência!';

  @override
  String get seckinIcerik => 'Conteúdo premium';

  @override
  String get yazarProfilineGit => 'IR PARA O PERFIL';

  @override
  String get kayitliKitaplar => 'Histórias salvas';

  @override
  String get kutuphanemdeAraHint =>
      'Pesquisar na biblioteca (título, autor)...';

  @override
  String get sonEklenenler => 'Adicionados recentemente';

  @override
  String get sonOkunanlar => 'Lidos recentemente';

  @override
  String get dilVeBolge => 'Idioma e região';

  @override
  String get gorselIipucu => 'Dica de imagem';

  @override
  String get galeriyiAc => 'Abrir galeria';

  @override
  String get versiyon => 'Versão';

  @override
  String get bugunKatildin => 'Entrou hoje';

  @override
  String get bugunKatildi => 'Entrou hoje';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Você ainda não tem assinaturas de autores.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Você pode se inscrever em seus autores favoritos para apoiá-los.';

  @override
  String get toplamAbonelik => 'Total de assinaturas';

  @override
  String get sizeOzelAvantajlar => 'Seus benefícios exclusivos:';

  @override
  String get bolumOkundu => 'cap. lidos';

  @override
  String get kararSorusu => 'Pergunta de decisão';

  @override
  String get kararSorusuOrnek => 'ex.: Sarah deve abrir a porta?';

  @override
  String get henuzAbonenizBulunmuyor => 'Você ainda não tem assinantes.';

  @override
  String get satinAlAction => 'COMPRAR';

  @override
  String get tumunuSatinAl => 'Comprar todos os capítulos';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'Desbloqueie todos os capítulos de uma vez';

  @override
  String get tumBolumlerAcildi => 'Todos os capítulos desbloqueados! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Preços atualizados com sucesso! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Definir preços de capítulos e desbloqueio em massa';

  @override
  String get yetersizBakiyeHata => 'Saldo insuficiente ou ocorreu um erro.';

  @override
  String get readAction => 'Ler';

  @override
  String get inceleAction => 'Ver';

  @override
  String get yeniListeOlustur => 'Criar nova lista';

  @override
  String get koleksiyonOlusturuldu => 'Coleção criada!';

  @override
  String get listeyiSil => 'Excluir lista';

  @override
  String get listeSilindi => 'Lista excluída.';

  @override
  String get inLibrary => 'Na biblioteca';

  @override
  String get addToLibrary => 'Adicionar à biblioteca';

  @override
  String get harikaExclamation => 'Incrível!';

  @override
  String get abonelereSunulanAvantajlar => 'Benefícios para assinantes:';

  @override
  String get toplamAbone => 'Total de assinantes';

  @override
  String get communityNewsHeadline => 'Pulso da comunidade';

  @override
  String get communityLiveBadge => 'AO VIVO';

  @override
  String communityUserJoined(String name) {
    return '$name entrou no Codex! Seja bem-vindo(a)! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name publicou o seu primeiro livro: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name partilhou uma nova história: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» está em alta! 🔥';
  }

  @override
  String get communityJustNow => 'Agora mesmo';

  @override
  String get communityViewAction => 'Ver';

  @override
  String get differentExperiences => 'Experiências Únicas';

  @override
  String get interactiveStoriesTitle => 'Histórias Interativas';

  @override
  String get interactiveStoriesSubtitle => 'Defina o final com suas escolhas';

  @override
  String get interactiveStoriesBadge => 'Sua Escolha';

  @override
  String get duetStoriesTitle => 'Histórias em Dueto';

  @override
  String get duetStoriesSubtitle => 'Dois autores, uma lenda';

  @override
  String get duetStoriesBadge => 'Coautoria';

  @override
  String dailyReadingStreak(int count) {
    return 'Sequência de leitura de $count dias';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return 'Lidos $current/$target min hoje • Você está indo bem!';
  }

  @override
  String get dailyQuoteTitle => 'CITAÇÃO DO DIA';

  @override
  String get quoteSampleText =>
      '“As palavras são como estrelas no céu; sozinhas brilham, mas juntas criam um universo.”';

  @override
  String get quoteAuthor => 'Clube Literário Codex';

  @override
  String get quoteStory => 'O Sussurro das Estrelas';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'Confira o perfil de $name (@$username) no Codex:\n$url';
  }

  @override
  String get channelTitle => 'Canal';

  @override
  String monthlySupportCoins(int price) {
    return 'Apoio Mensal: $price Moedas Codex';
  }

  @override
  String get confirmUpper => 'CONFIRMAR';

  @override
  String get newReadingListTitle => 'Nova Lista de Leitura';

  @override
  String get enterListNameHint => 'Digite o nome da lista...';

  @override
  String get addFirstBoardPhoto => 'Adicione sua primeira foto ao mural';

  @override
  String get codysTeasersTitle => 'TEASERS CODYS';

  @override
  String get followingStatus => 'Seguindo';

  @override
  String get followAction => 'Seguir';

  @override
  String get ratingUpper => 'AVALIAÇÃO';

  @override
  String get savedUpper => 'SALVO';

  @override
  String get authorsNoteUpper => 'NOTA DO AUTOR';

  @override
  String get showLess => 'Mostrar Menos';

  @override
  String get readMore => 'Ler Mais';

  @override
  String charactersCountNoun(int count) {
    return '$count personagens';
  }

  @override
  String get vibeDarkAtmosphere => 'Atmosfera Sombria';

  @override
  String get vibeTimeTravel => 'Viagem no Tempo';

  @override
  String get vibeEmotionalDepth => 'Profundidade Emocional';

  @override
  String get vibeMysteryIntrigue => 'Mistério & Intriga';

  @override
  String get vibeFastPaced => 'Ritmo Acelerado';

  @override
  String get vibeEpicMagic => 'Magia Épica';

  @override
  String get vibeImmersiveStory => 'História Envolvente';

  @override
  String get vibeUniqueWorld => 'Mundo Único';

  @override
  String get storyVibesUpper => 'CLIMA DA HISTÓRIA';

  @override
  String get characterThoughtsUpper => 'PENSAMENTOS DO PERSONAGEM';

  @override
  String get tableOfContentsUpper => 'ÍNDICE';

  @override
  String get searchChaptersTooltip => 'Pesquisar capítulos';

  @override
  String get sortNewestFirst => 'Mais recentes primeiro';

  @override
  String get sortOldestFirst => 'Mais antigos primeiro';

  @override
  String get searchChapterHint => 'Pesquisar nome ou número do capítulo...';

  @override
  String get noMatchingChapters => 'Nenhum capítulo correspondente encontrado';

  @override
  String get audioUpper => 'ÁUDIO';

  @override
  String get nextUpper => 'PRÓXIMO';

  @override
  String readingTimeRemaining(int minutes) {
    return 'Restam $minutes min de leitura';
  }

  @override
  String get bookCompletedMessage => 'Livro concluído! 🎉';

  @override
  String get readingProgressUpper => 'PROGRESSO DE LEITURA';

  @override
  String reviewsCount(int count) {
    return '$count avaliações';
  }

  @override
  String get rateAndReview => 'Avaliar & Comentar';

  @override
  String get rateAndReviewUpper => 'AVALIAR';

  @override
  String get rateAndReviewDesc =>
      'Compartilhe suas impressões sobre a história com outros leitores.';

  @override
  String get writeReviewHint => 'Escreva sua avaliação aqui...';

  @override
  String get reviewSharedSuccess => 'Avaliação compartilhada com sucesso!';

  @override
  String get submitReviewUpper => 'ENVIAR AVALIAÇÃO';

  @override
  String get reReadUpper => 'RELER';

  @override
  String continueFromChapter(int chapter, int pct) {
    return 'CONTINUAR DO CAP. $chapter ($pct%)';
  }

  @override
  String get readersAlsoRead => 'Leitores Também Leram';

  @override
  String angelInvestorSuccess(String title) {
    return 'Parabéns! Você se tornou o Investidor Anjo oficial de $title!';
  }

  @override
  String get angelInvestorFailed =>
      'O patrocínio não pôde ser concluído. Saldo insuficiente.';

  @override
  String get tierGold => 'Ouro';

  @override
  String get perkPatronWall =>
      'Nome permanente no \'Mural de Patronos\' da história';

  @override
  String get perkSecretEpilogue =>
      'Acesso ao \'Epílogo Secreto / Bastidores\' exclusivo do autor';

  @override
  String get perkPatronBadge =>
      'Distintivo exclusivo de Patrono brilhando nos comentários e no perfil';

  @override
  String becomePatronWithCoins(int coins) {
    return 'Torne-se um Patrono com $coins Moedas Codex';
  }

  @override
  String get exploreSubtitle => 'Descubra histórias, universos e autores';

  @override
  String get popularGenres => 'Gêneros Populares';

  @override
  String get genresCountSuffix => 'Gêneros';

  @override
  String get curatedBadge => 'Curadoria';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'EM ALTA';

  @override
  String get storyCountUnit => 'obras';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Novos Lançamentos';

  @override
  String get popularAuthors => 'Autores Populares';

  @override
  String get anonymousUser => 'Anônimo';

  @override
  String get newBadge => 'NOVO';

  @override
  String get chapterDecisionPoll => 'ENQUETE DE DECISÃO DE FIM DE CAPÍTULO';

  @override
  String get pollClosed => 'Encerrada';

  @override
  String pollSubtitleDesc(int count) {
    return 'O autor pode moldar o próximo capítulo com base na opção mais votada • $count votos';
  }

  @override
  String pollVoteCount(int count) {
    return '$count votos';
  }

  @override
  String get endOfChapterPollTitle => 'Enquete de decisão de fim de capítulo';

  @override
  String get addEndOfChapterPoll => 'Adicionar enquete ao fim do capítulo';

  @override
  String get endOfChapterPollDesc =>
      'Os leitores podem votar nos rumos da história no final do capítulo.';

  @override
  String get updateChapterAndPollDesc =>
      'Atualizar alterações e configurações da enquete.';

  @override
  String get pollBadge => 'Enquete';

  @override
  String get versionHistory => 'Version History';

  @override
  String get versionPreview => 'Version Preview';

  @override
  String get restoreThisVersion => 'Restore this version';

  @override
  String get restoreVersionDialogTitle => 'Restore this version?';

  @override
  String get restoreVersionDialogDesc =>
      'The editor text will be replaced with this version. It is not published; save when you are ready. The change is kept as a new version so it can be undone.';

  @override
  String get versionSourceInitial => 'Original';

  @override
  String get versionSourceRestore => 'Restored';

  @override
  String get versionSourceSave => 'Saved';

  @override
  String get versionLatest => 'Latest';

  @override
  String get versionNoText => 'This version has no text.';

  @override
  String get versionNoHistory =>
      'No versions yet. They appear here each time you save.';

  @override
  String get versionLoadFailed => 'Could not load versions.';

  @override
  String get versionRestoredSnackbar =>
      'Version restored. It will be added as a new version when you save.';

  @override
  String get wordsUnit => 'words';

  @override
  String get vsCurrentText => 'vs. current text';

  @override
  String differingParagraphs(int count) {
    return '$count differing paragraphs';
  }

  @override
  String get whatHappenedPreviously => 'What Happened in Previous Chapters?';

  @override
  String get onDeviceAiSummary => '🤖 On-Device AI Summary';

  @override
  String get smartRecapReminder => '📖 Smart Recap';

  @override
  String get recapUnderstood => 'Got it, I remember';

  @override
  String get summarizingChapter => 'Summarizing chapter...';

  @override
  String get localAiAnalyzing => 'On-device AI model is analyzing...';

  @override
  String get chapterSummaryAiTitle => 'Chapter Summary (Codex AI)';

  @override
  String get chapterSummaryTitle => 'Chapter Summary';

  @override
  String get copySummary => 'Copy Summary';

  @override
  String get summaryCopied => 'Summary copied to clipboard!';

  @override
  String get summarizeAction => 'Summarize';

  @override
  String get summaryFailed => 'Could not generate summary.';
}
