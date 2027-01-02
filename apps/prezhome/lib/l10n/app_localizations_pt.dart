// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String avTitle(String name) {
    return 'Escolhe o desenho de $name';
  }

  @override
  String get avPick => 'Desenho de perfil';

  @override
  String get avSub => 'Aparece nas tarefas, na divisão e no marcador';

  @override
  String get avUseInitial => 'Inicial';

  @override
  String avChange(String name) {
    return 'Mudar o desenho de $name';
  }

  @override
  String tabLabel(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'inicio': 'Hoje',
      'comidas': 'Refeições',
      'compra': 'Compras',
      'despensa': 'Despensa',
      'tareas': 'Casa',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get country => 'País';

  @override
  String get countryHint => 'Moeda, supermercados e preços de referência';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get back => 'Voltar';

  @override
  String get oneMoment => 'Um momento…';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get loginAccountCreated => 'Conta criada. Bem-vindo ao PrezHome';

  @override
  String get loginConfirmEmailSent =>
      'Enviámos-te um e-mail para confirmar a conta. Abre-o neste telemóvel e entras automaticamente.';

  @override
  String get loginAuthError => 'Erro de autenticação';

  @override
  String loginProviderError(String provider) {
    return 'Não foi possível entrar com $provider';
  }

  @override
  String get loginResetNeedsEmail =>
      'Escreve primeiro o teu e-mail e envio-te o link para redefinir a palavra-passe.';

  @override
  String get loginResetSent =>
      'Enviei-te um e-mail para redefinir a palavra-passe.';

  @override
  String get loginResetError => 'Não foi possível enviar o e-mail';

  @override
  String get loginWelcomeBack => 'Olá de novo';

  @override
  String get loginCreateAccount => 'Cria a tua conta';

  @override
  String get loginTagline => 'PrezHome, a tua casa organizada';

  @override
  String loginContinueWith(String provider) {
    return 'Continuar com $provider';
  }

  @override
  String get loginOrEmail => 'ou com o teu e-mail';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginEmailInvalid => 'Introduz um e-mail válido';

  @override
  String get loginPassword => 'Palavra-passe';

  @override
  String get loginShowPassword => 'Mostrar palavra-passe';

  @override
  String get loginHidePassword => 'Ocultar palavra-passe';

  @override
  String get loginPasswordShort => 'Mínimo 6 caracteres';

  @override
  String get loginForgot => 'Esqueceste-te da palavra-passe?';

  @override
  String get loginSignIn => 'Entrar';

  @override
  String get loginSignUp => 'Registar-me';

  @override
  String get loginNoAccount => 'Não tens conta? Regista-te';

  @override
  String get loginHaveAccount => 'Já tens conta? Inicia sessão';

  @override
  String get homeCodeFormat =>
      'O código tem 8 letras e números (por exemplo ABCD-EFGH).';

  @override
  String get homeSetupError => 'Não foi possível configurar a casa';

  @override
  String get homeLastStep => 'Último passo: a tua casa';

  @override
  String get homeCreateHint =>
      'Cria-a agora e, quando quiseres, convida quem vive contigo a partir de Hoje.';

  @override
  String get homeCreate => 'Criar a minha casa';

  @override
  String get homeInvited => 'Fui convidado para uma casa';

  @override
  String get homeInviteCode => 'Código de convite';

  @override
  String get homeJoin => 'Juntar-me a uma casa';

  @override
  String get sessionLoadError => 'Não foi possível carregar o teu perfil.';

  @override
  String get onbSectionHome => 'A tua casa';

  @override
  String get onbPeopleTitle => 'Quem vive em casa?';

  @override
  String get onbPeopleHint =>
      'Também quem não vai usar a app. Assim saem as porções, as tarefas e o espaço dos pequenos.';

  @override
  String get onbSectionGoals => 'O que te ocupa';

  @override
  String get onbGoalsTitle => 'O que queres tirar da cabeça?';

  @override
  String get onbGoalsHint =>
      'Escolhe tudo o que quiseres. O resto fica escondido.';

  @override
  String get onbPickOne => 'Escolhe pelo menos uma';

  @override
  String onbContinueCount(int count) {
    return 'Continuar ($count)';
  }

  @override
  String get onbSectionKitchen => 'Na cozinha';

  @override
  String get onbCookingTitle => 'Como cozinham?';

  @override
  String get onbCookingHint =>
      'Assim sabemos se organizamos lotes e congelador.';

  @override
  String get onbSectionShopping => 'As compras';

  @override
  String get onbShopTitle => 'Onde fazes compras?';

  @override
  String get onbShopHint =>
      'O primeiro será o teu supermercado principal: vamos procurar lá os produtos da tua lista de compras.';

  @override
  String get onbSkipSeeHome => 'Saltar e ver a minha casa';

  @override
  String get onbSeeHome => 'Ver a minha casa';

  @override
  String get onbSlogan => 'A casa em ordem, a cabeça tranquila.';

  @override
  String get onbStart => 'Começar';

  @override
  String get onbHaveAccount => 'Já tenho conta';

  @override
  String get onbOneLess => 'Uma a menos';

  @override
  String get onbOneMore => 'Uma a mais';

  @override
  String onbPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pessoas',
      one: 'Só eu',
    );
    return '$_temp0';
  }

  @override
  String get onbProfileBadge => 'O teu perfil de casa';

  @override
  String onbProfileName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo': 'A solo',
      'duo': 'O duo',
      'tribu': 'A tribo',
      'other': 'A família',
    });
    return '$_temp0';
  }

  @override
  String onbProfileDescription(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo':
          'A casa toda depende de ti. O PrezHome lembra-se do que há, do que está a acabar o prazo e do que é preciso fazer, para que não tenhas de o fazer.',
      'duo':
          'Duas pessoas e uma casa. O PrezHome divide a carga à vista, para que ninguém tenha de guardar tudo na cabeça.',
      'familia':
          'Cada um com os seus horários, gostos e coisas. A PrezHome planeia refeições, compras e tarefas a pensar em todos, e avisa cada um do que lhe toca.',
      'other':
          'Muitas bocas e muitas coisas ao mesmo tempo. O PrezHome planeia refeições, compras e tarefas para todos, e lembra cada um do que lhe cabe.',
    });
    return '$_temp0';
  }

  @override
  String get onbLoadToday => 'Carga mental hoje';

  @override
  String get onbLoadWithApp => 'Com PrezHome';

  @override
  String onbLoad(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'pesada',
      'medium': 'média',
      'other': 'leve',
    });
    return '$_temp0';
  }

  @override
  String get onbCreateAccount => 'Criar a minha conta';

  @override
  String onbFeature(String f) {
    String _temp0 = intl.Intl.selectLogic(f, {
      'compra': 'Lista de compras',
      'comidas': 'O que comemos',
      'despensa': 'Despensa e validades',
      'tareas': 'A casa e as tarefas',
      'other': 'Gastos da casa',
    });
    return '$_temp0';
  }

  @override
  String goalLabel(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'O que comemos',
      'compra': 'As compras',
      'despensa': 'O que há em casa',
      'tareas': 'Tarefas de casa',
      'lote': 'Cozinhar em lote',
      'other': 'Gastos da casa',
    });
    return '$_temp0';
  }

  @override
  String goalHint(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Plano de refeições e receitas',
      'compra': 'Uma lista que se escreve sozinha',
      'despensa': 'Despensa, frigorífico e validades',
      'tareas': 'Divisão justa e lembretes',
      'lote': 'Caixas e congelador organizados',
      'other': 'Orçamento e talões',
    });
    return '$_temp0';
  }

  @override
  String cookingLabel(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Todos os dias',
      'lote': 'Em lote',
      'mixto': 'Um pouco de tudo',
      'other': 'Quase nunca',
    });
    return '$_temp0';
  }

  @override
  String cookingHint(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Cozinho na hora',
      'lote': 'Preparo vários dias de uma vez',
      'mixto': 'Alguns dias em lote',
      'other': 'Como fora ou algo rápido',
    });
    return '$_temp0';
  }

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Bom dia',
      'afternoon': 'Boa tarde',
      'other': 'Boa noite',
    });
    return '$_temp0';
  }

  @override
  String get homeCustomize => 'Personalizar Hoje';

  @override
  String get homeYourData => 'Os teus dados';

  @override
  String get homeYourHome => 'A tua casa';

  @override
  String homeTodayTag(String meal) {
    return 'Hoje · $meal';
  }

  @override
  String mealType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Pequeno-almoço',
      'lunch': 'Almoço',
      'snack': 'Lanche',
      'dinner': 'Jantar',
      'dessert': 'Sobremesa',
      'drink': 'Bebida',
      'other': 'Refeição',
    });
    return '$_temp0';
  }

  @override
  String get homeEatingOut => 'Fora de casa';

  @override
  String get homeWhatToEat => 'O que comemos hoje?';

  @override
  String get homeNothingPlanned => 'Ainda não há nada planeado para hoje.';

  @override
  String get homePlan => 'Planear';

  @override
  String get homeWithWhatIHave => 'Com o que tenho';

  @override
  String get homeExpiring => 'A expirar';

  @override
  String homeTasksToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tarefas hoje',
      one: 'Tarefa hoje',
    );
    return '$_temp0';
  }

  @override
  String get homeInShopping => 'Na lista';

  @override
  String get homeShortcuts => 'Atalhos';

  @override
  String get homeForToday => 'Para hoje';

  @override
  String get homeSeeAll => 'Ver tudo';

  @override
  String get homeYourDay => 'O teu dia';

  @override
  String get homeNextUp => 'A seguir';

  @override
  String get homeNextDone => 'Feito';

  @override
  String get homeNextLater => 'Mais tarde';

  @override
  String get homeNextOpen => 'Ver';

  @override
  String homeDefrost(String names) {
    return 'Tirar do congelador: $names';
  }

  @override
  String homeExpiringLine(String names) {
    return 'A caducar em breve: $names';
  }

  @override
  String homeExpiredLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produtos fora de prazo',
      one: '1 produto fora de prazo',
    );
    return '$_temp0';
  }

  @override
  String homeExpiredShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fora de prazo',
      one: '1 fora de prazo',
    );
    return '$_temp0';
  }

  @override
  String homeMoreTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e mais $count tarefas',
      one: 'e mais 1 tarefa',
    );
    return '$_temp0';
  }

  @override
  String homeShoppingLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produtos na lista de compras',
      one: '1 produto na lista de compras',
    );
    return '$_temp0';
  }

  @override
  String get homeAllDone => 'A casa está em dia';

  @override
  String get homeAllDoneSub => 'Não falta nada para hoje.';

  @override
  String homePoints(int points) {
    return '$points pts';
  }

  @override
  String homePointsSnack(int points) {
    return '+$points pontos';
  }

  @override
  String get homeToday => 'Hoje';

  @override
  String get homeTomorrow => 'Amanhã';

  @override
  String get homeCaloriesTitle => 'Calcula o teu objetivo de calorias';

  @override
  String get homeCaloriesHint =>
      'Responde a umas perguntas rápidas e adapto o PrezHome a ti.';

  @override
  String homeOf(String total) {
    return 'de $total';
  }

  @override
  String get homeCaloriesToday => 'Calorias de hoje';

  @override
  String homeKcal(int kcal) {
    return '$kcal kcal';
  }

  @override
  String homeKcalLeft(int kcal) {
    return 'Faltam-te $kcal kcal';
  }

  @override
  String homeKcalOver(int kcal) {
    return 'Passaste $kcal kcal';
  }

  @override
  String get homeMonthSpend => 'Gasto do mês';

  @override
  String homeMoneyLeft(String amount) {
    return 'Faltam-te $amount';
  }

  @override
  String homeMoneyOver(String amount) {
    return 'Passaste $amount do orçamento';
  }

  @override
  String get save => 'Guardar';

  @override
  String get homeCardsSection => 'Cartões (arrasta para ordenar)';

  @override
  String get homeQuickSection => 'Acessos rápidos';

  @override
  String get homeQuickHint => 'Escolhe os atalhos que vês no topo de Hoje.';

  @override
  String dashCard(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'meals': 'Refeições de hoje',
      'calories': 'Calorias de hoje',
      'tasks': 'Tarefas',
      'other': 'Gasto do mês',
    });
    return '$_temp0';
  }

  @override
  String quickAction(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'add_inventory': 'Adicionar à despensa',
      'scan_ticket': 'Ler talão',
      'shopping': 'Lista de compras',
      'add_recipe': 'Nova receita',
      'meal_plan': 'Plano semanal',
      'other': 'Diário de calorias',
    });
    return '$_temp0';
  }

  @override
  String get shopPickStore => 'Escolher supermercado';

  @override
  String get shopStoreModeOn => 'Estou na loja';

  @override
  String get shopStoreModeOff => 'Sair do modo loja';

  @override
  String get shopAddFromPlan => 'Adicionar o plano da semana';

  @override
  String get shopListOptions => 'Opções da lista';

  @override
  String get shopAllInCart => 'Tudo no carrinho';

  @override
  String shopPending(int pending, int done) {
    return '$pending por comprar · $done no carrinho';
  }

  @override
  String shopUnpriced(int count) {
    return ' · $count sem preço';
  }

  @override
  String get shopAddProduct => 'Adicionar produto';

  @override
  String get shopSearchStore => 'Procurar no supermercado';

  @override
  String get shopAddDetailed => 'Adicionar com detalhes';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get less => 'Menos';

  @override
  String get more => 'Mais';

  @override
  String shopAdded(String name) {
    return '$name, adicionado';
  }

  @override
  String shopAdd(String name) {
    return 'Adicionar $name';
  }

  @override
  String get shopLiveOffline =>
      'Sem ligação em direto agora; atualiza ao recarregar.';

  @override
  String get couldNotUpdate => 'Não foi possível atualizar';

  @override
  String shopSavedToPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produtos guardados em casa',
      one: '1 produto guardado em casa',
    );
    return '$_temp0';
  }

  @override
  String get shopRemoveFromList => 'Tirar da lista';

  @override
  String shopRemovedOne(String name) {
    return 'Removido \"$name\"';
  }

  @override
  String get couldNotChangePhoto => 'Não foi possível mudar a foto';

  @override
  String get shopAddToList => 'Adicionar à lista';

  @override
  String get shopTypeFood => 'Comida';

  @override
  String get shopTypeHome => 'Casa/Limpeza';

  @override
  String get name => 'Nome';

  @override
  String get product => 'Produto';

  @override
  String get quantity => 'Quantidade';

  @override
  String get unit => 'Unidade';

  @override
  String get cancel => 'Cancelar';

  @override
  String get add => 'Adicionar';

  @override
  String get nameEmpty => 'O nome não pode estar vazio.';

  @override
  String get couldNotAdd => 'Não foi possível adicionar';

  @override
  String get shopPlanAllAtHome => 'Já tens em casa tudo o que o plano pede';

  @override
  String shopAddedFromPlan(int count) {
    return 'Adicionados $count produtos do plano';
  }

  @override
  String get shopListTitle => 'Lista de compras';

  @override
  String get shopMainList => 'Lista principal';

  @override
  String get couldNotCreateList => 'Não foi possível criar a lista';

  @override
  String get shopRecipesUseStore =>
      'Os produtos da tua lista serão procurados neste supermercado. As receitas servem para qualquer um.';

  @override
  String get shopStoreSaveError =>
      'Não foi possível guardar o supermercado. Tenta novamente.';

  @override
  String get shopGroupByAisle => 'Agrupar por corredor';

  @override
  String get shopGroupHint => 'Legumes, carne, limpeza…';

  @override
  String get shopShowPhotos => 'Mostrar fotos dos produtos';

  @override
  String get shopShowIcons => 'Mostrar desenhos quando não há foto';

  @override
  String get shopMyLists => 'As minhas listas';

  @override
  String get categories => 'Categorias';

  @override
  String get shopFinish => 'Terminar compra';

  @override
  String shopFinishCount(int count) {
    return 'Terminar compras ($count)';
  }

  @override
  String get shopScanTicket => 'Ler talão';

  @override
  String get shopAllBought => 'Tudo para o carrinho';

  @override
  String get shopToBuy => 'Por comprar';

  @override
  String get shopUsual => 'O habitual';

  @override
  String get shopInCart => 'No carrinho';

  @override
  String shopRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Removidos $count produtos',
      one: 'Removido 1 produto',
    );
    return '$_temp0';
  }

  @override
  String get couldNotRemove => 'Não foi possível remover';

  @override
  String get undo => 'Desfazer';

  @override
  String get couldNotUndo => 'Não foi possível desfazer';

  @override
  String get shopToCart => 'Para o carrinho';

  @override
  String get shopFromPlan => 'Do plano';

  @override
  String get shopCountIn => 'Contar em';

  @override
  String get shopCountPack => 'Embalagens do supermercado';

  @override
  String get shopCountPiece => 'Peças';

  @override
  String get shopCountWeight => 'Peso ou volume';

  @override
  String get shopPackNotFound =>
      'Não encontro a embalagem deste produto no teu supermercado';

  @override
  String shopPackNeed(String need) {
    return 'para $need';
  }

  @override
  String get changePhoto => 'Mudar foto';

  @override
  String get shopEmptyTitle => 'A tua lista está vazia';

  @override
  String get shopEmptyHint =>
      'Escreve em cima o que precisas ou traz o do plano.';

  @override
  String get shopFromPlanAction => 'Do plano';

  @override
  String get shopDoneTitle => 'Compras concluídas';

  @override
  String get shopDoneHint => 'Já tens tudo o que está na lista. Bom trabalho!';

  @override
  String panUsedInOne(String meal) {
    return 'Retirado o que usaste em $meal';
  }

  @override
  String panUsedInMany(int count) {
    return 'Retirado o que usaste em $count refeições do plano';
  }

  @override
  String get view => 'Ver';

  @override
  String get couldNotDelete => 'Não foi possível eliminar';

  @override
  String panNoLongerShop(String name) {
    return '$name já não vai aparecer nas compras.';
  }

  @override
  String panBackToShop(String name) {
    return '$name vai voltar a aparecer nas compras.';
  }

  @override
  String panCouldNotMarkOut(String name) {
    return 'Não foi possível marcar $name como esgotado';
  }

  @override
  String panMarkedOut(String name) {
    return 'Marquei $name como esgotado.';
  }

  @override
  String panOutNotAdded(String name) {
    return '$name ficou esgotado, mas não consegui adicioná-lo às compras';
  }

  @override
  String panAlreadyInList(String name) {
    return '$name já está na tua lista de compras.';
  }

  @override
  String panAddedToShop(String name) {
    return 'Adicionei $name às compras';
  }

  @override
  String get panAddManual => 'Adicionar à mão';

  @override
  String get panScanBarcode => 'Ler código de barras';

  @override
  String get panFreezeDish => 'Prato cozinhado para o congelador';

  @override
  String get panFreezeDishHint => 'Escolhe a receita e quantas doses';

  @override
  String get panSaveRecipeFirst => 'Primeiro guarda uma receita.';

  @override
  String get panWhichDish => 'Que prato vais congelar?';

  @override
  String get panHowManyServings => 'Quantas doses congelas?';

  @override
  String get panTitle => 'Despensa e frigorífico';

  @override
  String get panAddTooltip => 'Adicionar à despensa';

  @override
  String get panLoadError => 'Não foi possível carregar o inventário';

  @override
  String get panEmptyTitle => 'A tua despensa está vazia';

  @override
  String get panEmptyHint =>
      'Adiciona o que tens em casa ou risca as compras e aparece sozinho.';

  @override
  String get panAddProduct => 'Adicionar produto';

  @override
  String get panWhatToCook => 'O que cozinho com isto?';

  @override
  String panReviewTitle(int position, int total) {
    return 'Revisão rápida · $position de $total';
  }

  @override
  String panReviewAsk(String name) {
    return 'Ainda está bom: $name?';
  }

  @override
  String panReviewExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias',
      one: '1 dia',
    );
    return 'Expirou há $_temp0';
  }

  @override
  String get panReviewOk => 'Ainda bom';

  @override
  String get panReviewUsed => 'Acabou';

  @override
  String get panReviewThrown => 'Ao lixo';

  @override
  String get panExpiringHeader => 'Fora de prazo e quase a expirar';

  @override
  String get panNothingHere => 'Aqui não há nada.';

  @override
  String kitchenZone(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'nevera': 'Frigorífico',
      'congelador': 'Congelador',
      'despensa': 'Despensa',
      'bebidas': 'Bebidas',
      'especias': 'Condimentos',
      'limpieza': 'Limpeza',
      'hogar': 'Vários',
      'other': '$zone',
    });
    return '$_temp0';
  }

  @override
  String get kitchenReview => 'Rever';

  @override
  String expiryGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'expired': 'Fora de prazo',
      'week': 'Esta semana',
      'later': 'Mais tarde',
      'other': 'Sem data',
    });
    return '$_temp0';
  }

  @override
  String panExpiredAgo(int days) {
    return 'Expirou há $days dias';
  }

  @override
  String get panExpiredYesterday => 'Expirou ontem';

  @override
  String get panExpiresToday => 'Expira hoje';

  @override
  String get panExpiresTomorrow => 'Expira amanhã';

  @override
  String panExpiresIn(int days) {
    return 'Expira em $days dias';
  }

  @override
  String panDays(int days) {
    return '$days dias';
  }

  @override
  String get panNotBought => 'Não se compra';

  @override
  String get panConsumed => 'Consumido';

  @override
  String get panToShopping => 'Para as compras';

  @override
  String panCouldNotAddToShop(String name) {
    return 'Não consegui adicionar $name às compras';
  }

  @override
  String panExpiredDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produtos fora de prazo eliminados',
      one: 'Produto fora de prazo eliminado',
    );
    return '$_temp0';
  }

  @override
  String get panMyKitchen => 'A minha cozinha';

  @override
  String get panUsedHistory => 'O que se gastou';

  @override
  String get panNothingExpired => 'Nada fora de prazo';

  @override
  String panDeleteExpired(int count) {
    return 'Eliminar fora de prazo ($count)';
  }

  @override
  String panEmptyZone(String where) {
    return 'Esvaziar $where';
  }

  @override
  String panEmptyAsk(String where) {
    return 'Esvaziar $where?';
  }

  @override
  String panWillDelete(int count) {
    return 'Serão eliminados $count produtos.';
  }

  @override
  String get panEmpty => 'Esvaziar';

  @override
  String panDeleted(int count) {
    return '$count produtos eliminados';
  }

  @override
  String get edit => 'Editar';

  @override
  String get panShopAgain => 'Voltar a adicionar às compras';

  @override
  String get panDontShop => 'Não adicionar às compras';

  @override
  String get panStapleHint => 'Para básicos que tens sempre';

  @override
  String get panWillAddToShop => 'Vou adicioná-lo às compras';

  @override
  String get delete => 'Eliminar';

  @override
  String panDeleteAsk(String name) {
    return 'Eliminar $name?';
  }

  @override
  String panConsumedOn(String name, String day) {
    return '$name, consumido $day';
  }

  @override
  String get todayLower => 'hoje';

  @override
  String get yesterdayLower => 'ontem';

  @override
  String panOnDate(int day, int month) {
    return 'a $day/$month';
  }

  @override
  String get panWhen => 'Quando?';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String get panOtherDay => 'Outro dia';

  @override
  String get panWhichDay => 'Que dia?';

  @override
  String get panHowMany => 'Quantos?';

  @override
  String panAll(String qty) {
    return 'Tudo ($qty)';
  }

  @override
  String get couldNotLoad => 'Não foi possível carregar';

  @override
  String get panNothingYet => 'Ainda não há nada.';

  @override
  String get panWhenCooking => 'Ao cozinhar';

  @override
  String get planHowLong => 'Para quanto tempo?';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String planWeeks(int count) {
    return '$count semanas';
  }

  @override
  String get planMonth4 => 'Um mês (4 semanas)';

  @override
  String get planPickDates => 'Escolher datas';

  @override
  String get planDates => 'Datas do plano';

  @override
  String get planMaxTwoMonths => 'No máximo dois meses de cada vez.';

  @override
  String planCostEstimate(String amount) {
    return 'Este plano vai custar cerca de $amount em ingredientes.';
  }

  @override
  String get planReadyAllHome =>
      'Plano pronto. Já tens em casa tudo o que precisas';

  @override
  String planListReady(int count) {
    return 'Plano pronto. Lista de compras com $count produtos';
  }

  @override
  String get planBackInPlan => 'Voltou ao plano';

  @override
  String planEntryTitle(String meal, String recipe) {
    return '$meal · $recipe';
  }

  @override
  String get planNoRecipe => 'Sem receita';

  @override
  String get planChangeRecipe => 'Mudar receita';

  @override
  String get planWhoEats => 'Quem come';

  @override
  String get planMarkHome => 'Marcar em casa';

  @override
  String get planMarkOut => 'Marcar como fora';

  @override
  String get planStopRepeat => 'Deixar de repetir';

  @override
  String get planStopRepeatHint => 'Retira as próximas vezes';

  @override
  String get planRepeat => 'Repetir';

  @override
  String get planRepeatHint =>
      'Todos os dias, todas as semanas… ou para sempre';

  @override
  String get planRemove => 'Tirar do plano';

  @override
  String planRepeatTitle(String meal) {
    return 'Repetir $meal';
  }

  @override
  String get planHowOften => 'De quanto em quanto tempo?';

  @override
  String planEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'De $days em $days dias',
      one: 'Todos os dias',
    );
    return '$_temp0';
  }

  @override
  String planEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'De $weeks em $weeks semanas',
      one: 'Todas as semanas',
    );
    return '$_temp0';
  }

  @override
  String get planUntilWhen => 'Até quando?';

  @override
  String get planForever => 'Para sempre';

  @override
  String planMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '1 mês',
    );
    return '$_temp0';
  }

  @override
  String get planRepeatDone =>
      'Feito. Vais vê-lo no plano nas próximas semanas; se um dia já tiver outra coisa, mantém-se.';

  @override
  String get planWhoAtHome => 'Quem come em casa?';

  @override
  String get planCalendarPermission =>
      'Dá permissão ao calendário nas definições do telemóvel';

  @override
  String get planInFast => 'Calha no jejum';

  @override
  String get planSettings => 'Definições do plano';

  @override
  String get planBatchCook => 'Cozinho em lote';

  @override
  String get planBatchCookHint => 'Dia de compras, de cozinha e marmitas';

  @override
  String get planAddDish => 'Adicionar outro prato';

  @override
  String get planAutoDessert => 'Sobremesa automática';

  @override
  String get planAutoDessertHint =>
      'O plano junta uma sobremesa a estas refeições';

  @override
  String get planBoughtReady => 'Comprado feito';

  @override
  String get planBoughtReadyHint =>
      'Um prato pronto do supermercado, sem cozinhar';

  @override
  String get planYourReady => 'Os teus pratos prontos';

  @override
  String get planReadySearch => 'Procurar no supermercado';

  @override
  String get planReadyEmpty =>
      'Ainda não tens pratos prontos de confiança. Procura-os no catálogo do supermercado.';

  @override
  String get planReadyMain => 'Prato';

  @override
  String get planReadyDessert => 'Sobremesa';

  @override
  String get planReadyKcal => 'Calorias por dose (opcional)';

  @override
  String get planReadyRemove => 'Tirar dos teus pratos prontos';

  @override
  String get planTimes => 'Horas';

  @override
  String get planFasting => 'Jejum intermitente';

  @override
  String get no => 'Não';

  @override
  String planEatWindow(String from, String to) {
    return 'Comes das $from às $to. Acompanha a hora do jantar.';
  }

  @override
  String get planCalendar => 'Calendário';

  @override
  String get planToCalendar => 'Passar para o calendário';

  @override
  String get planCalendarLinked => 'Calendário ligado';

  @override
  String get planCalendarHint =>
      'Refeições e tarefas com hora, no Google Calendar';

  @override
  String get planCalendarUpdates => 'Atualiza ao abrir o plano';

  @override
  String get remove => 'Remover';

  @override
  String get planPickRecipe => 'Escolhe uma receita';

  @override
  String get planDayFull => 'Esse dia já tem todas as refeições.';

  @override
  String get planWhichMeal => 'Que refeição adicionas?';

  @override
  String get planTitle => 'Plano semanal';

  @override
  String get planNoHome => 'Não pertences a nenhum lar.';

  @override
  String get planMake => 'Fazer plano';

  @override
  String get planRemake => 'Refazer plano';

  @override
  String get planNeedRecipes => 'Adiciona primeiro algumas receitas';

  @override
  String get planNeedRecipesHint =>
      'O planeador distribui as tuas receitas pela semana. Guarda algumas em Receitas ou começa com umas caseiras e preparo a semana e as compras.';

  @override
  String get planPrevWeek => 'Semana anterior';

  @override
  String get planNextWeekLabel => 'Próxima semana';

  @override
  String get planLastWeek => 'Semana passada';

  @override
  String get planWeek => 'Semana';

  @override
  String get planBackToToday => 'Voltar a hoje';

  @override
  String get planNextWeek => 'Semana seguinte';

  @override
  String get planDay => 'Dia';

  @override
  String get planMonthCalendar => 'Calendário do mês';

  @override
  String get planNoPlanYet => 'Ainda não há plano para esta semana.';

  @override
  String get recipe => 'Receita';

  @override
  String get planCookMode => 'Modo cozinha';

  @override
  String get planCookWeek => 'Cozinha a semana de uma vez';

  @override
  String get planBatch => 'Cozinha em lote';

  @override
  String planCookDays(int days, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias de cozinha',
      one: '1 dia de cozinha',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: '$recipes receitas',
      one: '1 receita',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get planBatchEmpty =>
      'Com o plano feito digo-te quando comprar, quando cozinhar e o que vai para o frigorífico ou congelador.';

  @override
  String get planCookedToFreezer => 'Já cozinhado · para o congelador';

  @override
  String planFrozen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pratos guardados no congelador.',
      one: 'Guardado no congelador com a foto.',
    );
    return '$_temp0';
  }

  @override
  String get planEnergyLow => 'Pouco';

  @override
  String get planEnergyNormal => 'Normal';

  @override
  String get planEnergyHigh => 'Muito';

  @override
  String get planEnergyHint =>
      'Com \"pouco\" o plano escolhe receitas rápidas e usa o congelador e os teus pratos prontos.';

  @override
  String get planHowMuchCook => 'Quanto cozinhar';

  @override
  String planServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses',
      one: '1 dose',
    );
    return '$_temp0';
  }

  @override
  String get close => 'Fechar';

  @override
  String get planSearchRecipe => 'Procurar receita...';

  @override
  String get planNoMatch => 'Sem receitas correspondentes.';

  @override
  String get diaDeleteError => 'Não foi possível apagar a refeição.';

  @override
  String get diaManual => 'À mão';

  @override
  String get diaManualHint => 'Escreve o nome e as calorias';

  @override
  String get diaFromRecipe => 'A partir de uma receita';

  @override
  String get diaFromRecipeHint => 'Regista uma receita tua como refeição';

  @override
  String get diaWithPhoto => 'Com uma foto';

  @override
  String get diaWithPhotoHint =>
      'Tira uma foto ao prato e calculamos as calorias';

  @override
  String get diaAddManual => 'Adicionar à mão';

  @override
  String get diaKcalField => 'Calorias (kcal)';

  @override
  String get diaMealTypeOptional => 'Tipo de refeição (opcional)';

  @override
  String get diaNoType => 'Sem tipo';

  @override
  String get diaProteinG => 'Proteína (g)';

  @override
  String get diaCarbsG => 'Hidratos (g)';

  @override
  String get diaFatG => 'Gordura (g)';

  @override
  String get diaNeedNameKcal => 'Indica pelo menos um nome e as calorias.';

  @override
  String get diaSaveError => 'Não foi possível guardar a refeição.';

  @override
  String get diaRecipesLoadError => 'Não foi possível carregar as receitas.';

  @override
  String get diaNoRecipes => 'Ainda não tens receitas para registar.';

  @override
  String diaKcalPerServing(int kcal) {
    return '$kcal kcal por dose';
  }

  @override
  String get diaNoKcal => 'Sem calorias registadas';

  @override
  String get diaServings => 'Doses';

  @override
  String get diaServingsError => 'Indica um número de doses maior que 0.';

  @override
  String get diaLog => 'Registar';

  @override
  String get diaRecipeLogError => 'Não foi possível registar a receita.';

  @override
  String get diaTitle => 'O meu diário';

  @override
  String get diaAddMeal => 'Adicionar refeição';

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Seguinte';

  @override
  String get diaDayCalories => 'Calorias do dia';

  @override
  String diaOfTarget(int kcal) {
    return 'de $kcal kcal';
  }

  @override
  String get diaNoTarget =>
      'Completa o teu perfil para definir um objetivo diário de calorias e ver quanto te falta cada dia.';

  @override
  String get diaCompleteProfile => 'Completar o meu perfil';

  @override
  String get diaOthers => 'Outras';

  @override
  String get diaMeal => 'Refeição';

  @override
  String get diaLast7 => 'Os teus últimos 7 dias';

  @override
  String diaTargetPerDay(int kcal) {
    return 'Objetivo: $kcal kcal por dia';
  }

  @override
  String get diaTarget => 'Objetivo';

  @override
  String get diaTodaySplit => 'Distribuição de hoje';

  @override
  String get diaNoMacros => 'Ainda não há macros registados hoje.';

  @override
  String get diaProtein => 'Proteína';

  @override
  String get diaCarbs => 'Hidratos';

  @override
  String get diaFat => 'Gordura';

  @override
  String get diaAteThePlan => 'Comeste o que estava no plano?';

  @override
  String diaAskLine(String day, String meal, String name, int kcal) {
    return '$day, $meal: $name · $kcal kcal';
  }

  @override
  String get yes => 'Sim';

  @override
  String get diaAnswerError => 'Não foi possível guardar a resposta.';

  @override
  String get diaAskFirst => 'Perguntar-me antes de registar o plano';

  @override
  String get diaAskOn => 'Perguntamos se comeste cada refeição do plano.';

  @override
  String get diaAskOff =>
      'As refeições do plano registam-se sozinhas depois da hora.';

  @override
  String get diaSettingError => 'Não foi possível guardar a definição.';

  @override
  String get diaEmpty =>
      'Ainda não registaste nada neste dia.\nAdiciona a tua primeira refeição.';

  @override
  String get diaKcalLeft => 'kcal ainda te restam hoje';

  @override
  String get diaKcalLeftPast => 'kcal ficaram por comer';

  @override
  String get diaKcalOver => 'kcal a mais';

  @override
  String get diaKcalLogged => 'kcal registadas';

  @override
  String get diaKcalAverage => 'kcal por dia em média';

  @override
  String get diaEatenToday => 'Hoje comeste';

  @override
  String get diaUsual => 'O costume';

  @override
  String get diaFewer => 'Menos doses';

  @override
  String get diaMore => 'Mais doses';

  @override
  String get diaLogMeal => 'Registar refeição';

  @override
  String diaLogged(String name) {
    return 'Registado: $name';
  }

  @override
  String get diaMacrosAverage => 'Em média por dia';

  @override
  String get recUnfavorite => 'Remover dos favoritos';

  @override
  String get recFavorite => 'Marcar como favorita';

  @override
  String get recDelete => 'Eliminar receita';

  @override
  String get recDeleteAsk => 'Eliminar receita?';

  @override
  String recRemoveAsk(String name) {
    return '\"$name\" e os seus ingredientes serão apagados.';
  }

  @override
  String recDeleted(String name) {
    return '\"$name\" eliminada.';
  }

  @override
  String get recTitle => 'Receitas';

  @override
  String get recNew => 'Nova receita';

  @override
  String get recLoadError => 'Não consegui carregar as receitas';

  @override
  String get recEmptyTitle => 'Ainda não há receitas';

  @override
  String get recEmptyHint => 'Cria a primeira ou pede ideias com o que tens.';

  @override
  String get recIdeas => 'Ideias com o que tenho';

  @override
  String get recNoResults => 'Sem resultados';

  @override
  String recCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receitas',
      one: '1 receita',
    );
    return '$_temp0';
  }

  @override
  String get recWhatToCook => 'O que cozinho com o que tenho?';

  @override
  String get recPantryIdeas => 'Ideias com o que há na tua despensa';

  @override
  String get recAll => 'Todas';

  @override
  String get recFavorites => 'Favoritas';

  @override
  String get recReadyNow => 'Podes fazer já';

  @override
  String get recHaveAll => 'Tens tudo';

  @override
  String get recMissingOne => 'Falta 1';

  @override
  String get recOther => 'Outras';

  @override
  String recSeeAll(int count) {
    return 'Ver as $count';
  }

  @override
  String get recNoFilter =>
      'Não há receitas com este filtro.\nExperimenta outra categoria.';

  @override
  String get clear => 'Limpar';

  @override
  String recNoMatch(String query) {
    return 'Não há receitas que correspondam a\n\"$query\".';
  }

  @override
  String get rdPhoto => 'Foto da receita';

  @override
  String get rdAutoPhoto => 'Procurar outra foto automática';

  @override
  String get rdAutoPhotoHint => 'Procura uma imagem nova pelo nome';

  @override
  String get rdGallery => 'Escolher da galeria';

  @override
  String get rdAiPhoto => 'Criar foto do prato';

  @override
  String get rdAiPhotoHint =>
      'Cria uma foto nova do prato. Gasta 1 foto do mês';

  @override
  String get rdAiPhotoWorking => 'A criar a foto do prato…';

  @override
  String get rdAiPhotoError => 'Não foi possível criar a foto';

  @override
  String get rdNoBetterPhoto => 'Não encontrei outra foto melhor por agora';

  @override
  String get rdRemovePhoto => 'Remover a foto';

  @override
  String get rdRemovePhotoHint => 'Verá a ilustração do prato';

  @override
  String get rdUploadError => 'Não foi possível carregar a foto';

  @override
  String rdShareText(String title, String code) {
    return 'Envio-te a minha receita de $title no PrezHome. Na app, vai a Receitas, toca em Adicionar receita e depois Com um código: $code';
  }

  @override
  String get rdSavedFreezer => 'Guardado no congelador.';

  @override
  String get couldNotSave => 'Não foi possível guardar';

  @override
  String get rdVideoError => 'Não foi possível abrir a ligação do vídeo';

  @override
  String get rdWatchVideo => 'Ver vídeo';

  @override
  String get share => 'Partilhar';

  @override
  String get rdEdit => 'Editar receita';

  @override
  String get rdMinutes => 'Minutos';

  @override
  String get rdKcalServing => 'Kcal/dose';

  @override
  String get rdPerServingShort => 'por dose';

  @override
  String rdServingWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Doses',
      one: 'Dose',
    );
    return '$_temp0';
  }

  @override
  String get rdFreezable => 'Congelável';

  @override
  String get rdIngredients => 'Ingredientes';

  @override
  String get rdStepsWord => 'Passos';

  @override
  String rdSteps(int count) {
    return 'Passos ($count)';
  }

  @override
  String get rdNutrition => 'Nutrição';

  @override
  String get rdNoIngredients => 'Sem ingredientes registados.';

  @override
  String rdOriginal(String servings) {
    return 'Receita original: $servings';
  }

  @override
  String rdForHome(String servings) {
    return 'Para o teu lar hoje: $servings';
  }

  @override
  String get rdHaveAll => 'Tens tudo em casa';

  @override
  String rdHaveSome(int have, int total) {
    return 'Tens $have de $total em casa';
  }

  @override
  String rdMissing(int count) {
    return 'Faltam $count';
  }

  @override
  String get rdCook => 'Cozinhar';

  @override
  String rdAddNToShop(int count) {
    return 'Adicionar $count às compras';
  }

  @override
  String get rdAtHome => 'Em casa';

  @override
  String get rdLacking => 'Falta';

  @override
  String get rdNoSteps =>
      'Esta receita não tem passos. Podes adicioná-los ao editá-la.';

  @override
  String get rdPerServingTitle => 'Por dose';

  @override
  String get rdNoNutrition => 'Sem dados nutricionais.';

  @override
  String rdPerServing(String amount) {
    return '$amount por dose';
  }

  @override
  String rdTotal(String amount) {
    return '≈ $amount no total';
  }

  @override
  String get rdApproxCost =>
      'Custo aproximado. Lê talões para o afinar com os teus preços reais.';

  @override
  String get rdStartCooking => 'Começar a cozinhar';

  @override
  String rdAddedMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adicionados $count produtos às compras',
      one: 'Adicionado à lista de compras',
    );
    return '$_temp0';
  }

  @override
  String get rdNeedProfile =>
      'Completa um perfil nutricional para ver quantos gramas e calorias cabem a cada pessoa.';

  @override
  String get rdMember => 'Membro';

  @override
  String get rdAdjustSplit =>
      'Ajusta a distribuição de calorias por refeição no perfil para este tipo de receita.';

  @override
  String get rdByProfile => 'Segundo o perfil de cada um';

  @override
  String get rdByProfileHint =>
      'Quantidade e calorias por pessoa para esta refeição.';

  @override
  String get arWriteName => 'Escreve o nome';

  @override
  String get arWriteNameHint => 'Escreve o nome ou cola uma receita inteira…';

  @override
  String get arGenerate => 'Gerar';

  @override
  String get arFilled => 'Receita preenchida. Revê-a antes de guardar.';

  @override
  String get arFillError => 'Não foi possível completar a receita';

  @override
  String get arImport => 'Importar receita';

  @override
  String get arPasteRecipe => 'Cola a receita';

  @override
  String get arOpenPost => 'Abrir a publicação';

  @override
  String get arInstaHint =>
      'O Instagram não deixa ler esta publicação. Abre-a, copia a descrição e volta: cola-se sozinha.';

  @override
  String get arImportHint =>
      'Cola a ligação do TikTok, YouTube ou de um site, ou o texto da receita. No Instagram copia a descrição do post e cola-a aqui.';

  @override
  String get arLinkOrText => 'Ligação ou texto da receita';

  @override
  String get arRecipeText => 'Texto da receita';

  @override
  String get paste => 'Colar';

  @override
  String get arImportBtn => 'Importar';

  @override
  String get arNeedLink => 'Cola uma ligação ou o texto completo da receita.';

  @override
  String get arImported => 'Receita importada. Revê-a antes de guardar.';

  @override
  String get arImportLinkError =>
      'Não consegui importar a receita dessa ligação';

  @override
  String get arImportError => 'Não foi possível importar';

  @override
  String get arPickMealType => 'Escolhe pelo menos um tipo de refeição.';

  @override
  String get arVideoNotUrl =>
      'A ligação do vídeo não parece um URL, mas guardamos na mesma.';

  @override
  String get arRecalculated =>
      'Calorias e macros recalculadas com os ingredientes.';

  @override
  String arPhotoFailed(String error) {
    return 'Receita guardada, mas não foi possível carregar a foto: $error';
  }

  @override
  String get arSaveError => 'Erro ao guardar';

  @override
  String get arReadingVideo => 'A ler a receita do vídeo…';

  @override
  String get arCompleting => 'A completar a receita…';

  @override
  String get arAddPhoto => 'Adicionar foto (opcional)';

  @override
  String get arTitleField => 'Título';

  @override
  String get arTitleRequired => 'Dá-lhe um título';

  @override
  String get arDescription => 'Descrição (opcional)';

  @override
  String get arVideoLink => 'Ligação de vídeo (opcional)';

  @override
  String get arMealTypes => 'Tipo de refeição (podes escolher vários)';

  @override
  String get arAuto => 'Auto';

  @override
  String get arServingsHelper => 'Para quantas é';

  @override
  String get arGramsServing => 'Gramas / dose';

  @override
  String get arNutritionTitle => 'Valores nutricionais (por dose)';

  @override
  String get arCooking => 'Cozinha';

  @override
  String get arPrepMin => 'Preparação (min)';

  @override
  String get arCookMin => 'Cozedura (min)';

  @override
  String get arAppliance => 'Aparelho principal';

  @override
  String get arFreezable => 'É congelável';

  @override
  String get arAddIngredient => 'Adicionar ingrediente';

  @override
  String get arStepsTitle => 'Passos de preparação';

  @override
  String get arStepsHint => 'Escreve os passos, um por linha…';

  @override
  String get arSaveChanges => 'Guardar alterações';

  @override
  String get arSaveRecipe => 'Guardar receita';

  @override
  String get arIngredient => 'Ingrediente';

  @override
  String get tskWhoDid => 'Quem fez a tarefa?';

  @override
  String get tskTheHome => 'o lar';

  @override
  String tskPointsFor(int points, String who) {
    return '+$points pontos para $who';
  }

  @override
  String tskPointsForPantry(int points, String who, int count) {
    return '+$points pontos para $who. $count produtos para a despensa';
  }

  @override
  String tskYou(String name) {
    return '$name (tu)';
  }

  @override
  String get tskThisMember => 'este membro';

  @override
  String get tskResetPoints => 'Repor pontos';

  @override
  String tskResetAsk(String name) {
    return 'Os pontos de $name vão ficar a 0. Isto não se pode desfazer. Tens a certeza?';
  }

  @override
  String get tskReset => 'Repor';

  @override
  String tskResetDone(String name) {
    return 'Pontos de $name repostos.';
  }

  @override
  String get tskDeleteTitle => 'Eliminar tarefa?';

  @override
  String tskDeleteAsk(String title) {
    return '\"$title\" será apagada.';
  }

  @override
  String tskClaimed(String title) {
    return '\"$title\" é tua';
  }

  @override
  String get tskDone => 'Feita';

  @override
  String get tskToTomorrow => 'Passar para amanhã';

  @override
  String get tskToNextWeek => 'Passar para a próxima semana';

  @override
  String get tskTitle => 'Tarefas';

  @override
  String get tskEmptyTitle => 'Ainda não há tarefas';

  @override
  String get tskEmptyHint => 'Adiciona a primeira.';

  @override
  String get tskNew => 'Nova tarefa';

  @override
  String get tskAnyone => 'Qualquer um';

  @override
  String get tskRotates => 'Por turnos';

  @override
  String get tskRotatesHint => 'Depois de feita, passa para a pessoa seguinte';

  @override
  String tskTurnOf(String name) {
    return 'Vez de $name';
  }

  @override
  String get tskForToday => 'Para hoje';

  @override
  String get tskUpcoming => 'Próximos dias';

  @override
  String get tskPoolEmpty => 'Nada no saco. Tudo tem dono.';

  @override
  String get tskSwipeToClaim => 'Desliza para a esquerda para a pedires.';

  @override
  String get tskNothingDone => 'Hoje ainda não há nada feito.';

  @override
  String get tskAll => 'Todas';

  @override
  String get tskMine => 'Minhas';

  @override
  String get tskAllDoneToday => 'Hoje está tudo feito';

  @override
  String get tskNextBelow => 'O seguinte, em baixo.';

  @override
  String get tskNothingLeft => 'Não falta nada.';

  @override
  String get tskScoreboard => 'Placar';

  @override
  String get tskPointsPerPerson => 'Pontos por pessoa';

  @override
  String get tskNoPoints => 'Ainda não há pontos';

  @override
  String get tskNoPointsHint => 'Completa tarefas para ir somando.';

  @override
  String get tskSomeDays => 'Alguns dias';

  @override
  String get tskOnce => 'Uma vez';

  @override
  String get tskNothingToday => 'Nada para hoje';

  @override
  String get tskAllDone => 'Tudo feito';

  @override
  String tskLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count',
      one: 'Falta 1',
    );
    return '$_temp0';
  }

  @override
  String tskOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atrasadas',
      one: '1 atrasada',
    );
    return '$_temp0';
  }

  @override
  String tskMarkDone(String title) {
    return 'Marcar $title como feita';
  }

  @override
  String tskClaim(String title) {
    return 'Ficar com $title';
  }

  @override
  String get tskOverdue => 'Atrasada';

  @override
  String tskPts(int points) {
    return '$points pts';
  }

  @override
  String tskView(String view) {
    String _temp0 = intl.Intl.selectLogic(view, {
      'pending': 'Pendentes',
      'pool': 'Sem atribuir',
      'other': 'Feitas',
    });
    return '$_temp0';
  }

  @override
  String get tskOtherDay => 'Outro dia';

  @override
  String get tskEdit => 'Editar tarefa';

  @override
  String get tskNameHint => 'Nome da tarefa';

  @override
  String get tskOrTypeAnother => 'Ou escreve outra';

  @override
  String get tskWhen => 'Quando';

  @override
  String get tomorrow => 'Amanhã';

  @override
  String get tskNoDate => 'Sem data';

  @override
  String get tskRepeats => 'Repete-se';

  @override
  String get tskWho => 'Quem';

  @override
  String get tskMe => 'Eu';

  @override
  String get tskAddPersonHint =>
      'Para a atribuir a alguém, adiciona essa pessoa em Lar (mesmo sem conta).';

  @override
  String get tskDetails => 'Detalhes';

  @override
  String get tskNoTime => 'Sem hora';

  @override
  String get tskRemoveTime => 'Tirar hora';

  @override
  String tskFreeAt(String time) {
    return 'Livre às $time';
  }

  @override
  String get tskNotes => 'Notas';

  @override
  String get tskPoints => 'Pontos';

  @override
  String get tskAdd => 'Adicionar tarefa';

  @override
  String get arcTitle => 'Adicionar receita';

  @override
  String get arcLinkTitle => 'Colar link de vídeo';

  @override
  String get arcLinkSub => 'Do TikTok ou YouTube, ou o texto do Instagram';

  @override
  String get arcNameTitle => 'Escreve o nome';

  @override
  String get arcNameSub => 'Completa-se com ingredientes, passos e macros';

  @override
  String get arcIdeasTitle => 'Ideias para ti';

  @override
  String get arcIdeasSub => 'Segundo o teu supermercado, objetivo e orçamento';

  @override
  String get arcManualTitle => 'À mão';

  @override
  String get arcManualSub => 'Preenche tu cada campo';

  @override
  String get arcCodeTitle => 'Com um código';

  @override
  String get arcCodeSub => 'Guarda uma receita que partilharam contigo';

  @override
  String get arcCodeDialog => 'Código da receita';

  @override
  String get search => 'Pesquisar';

  @override
  String get arcNoCode => 'Não há nenhuma receita com esse código';

  @override
  String arcIngredientsAsk(int count) {
    return '$count ingredientes. Guardas nas tuas receitas?';
  }

  @override
  String get arcSaved => 'Receita guardada';

  @override
  String get nutLoadError => 'Erro ao carregar o perfil';

  @override
  String get nutSaved => 'Perfil guardado';

  @override
  String get nutSaveError => 'Erro ao guardar';

  @override
  String get nutBirthDate => 'Data de nascimento';

  @override
  String get nutTitle => 'O meu perfil nutricional';

  @override
  String get nutDiary => 'Diário de calorias';

  @override
  String get nutWizard => 'Configurar passo a passo';

  @override
  String get nutWizardSub =>
      'Um assistente faz-te umas perguntas e calcula o teu objetivo.';

  @override
  String get nutHowCook => 'Como cozinhas?';

  @override
  String get nutDaily => 'Do dia';

  @override
  String get nutDailySub => 'Cozinho todos os dias';

  @override
  String get nutBatch => 'Cozinhar em lote';

  @override
  String get nutBatchSub => 'Cozinho de uma vez para vários dias';

  @override
  String get nutAmounts => 'Quantidades';

  @override
  String get nutPractical => 'Práticas';

  @override
  String get nutPracticalSub => 'Formatos do supermercado';

  @override
  String get nutExact => 'Exatas';

  @override
  String get nutExactSub => 'Ao grama';

  @override
  String get nutSex => 'Sexo';

  @override
  String get nutFemale => 'Mulher';

  @override
  String get nutMale => 'Homem';

  @override
  String get nutSelect => 'Selecionar…';

  @override
  String nutAge(int age) {
    return '($age anos)';
  }

  @override
  String get nutHeight => 'Altura (cm)';

  @override
  String get nutWeight => 'Peso (kg)';

  @override
  String get nutActivityLevel => 'Nível de atividade';

  @override
  String get nutGoalLabel => 'Objetivo';

  @override
  String nutActivity(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'sedentary': 'Sedentário (pouco ou nenhum exercício)',
      'light': 'Ligeiro (1-3 dias/semana)',
      'moderate': 'Moderado (3-5 dias/semana)',
      'active': 'Ativo (6-7 dias/semana)',
      'other': 'Muito ativo (exercício intenso ou trabalho físico)',
    });
    return '$_temp0';
  }

  @override
  String nutGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Perder peso',
      'gain': 'Ganhar peso',
      'other': 'Manter o peso',
    });
    return '$_temp0';
  }

  @override
  String get nutSplit => 'Distribuição de calorias por refeição';

  @override
  String nutTotal(int pct) {
    return 'Total: $pct%';
  }

  @override
  String get nutSplitHint =>
      'Põe 0% nas refeições que não fazes. A soma deve ser 100%.';

  @override
  String get nutAtHome => 'Refeições em casa';

  @override
  String get nutAtHomeHint =>
      'Marca os dias em que fazes cada refeição em casa. Se comes fora (p. ex. no trabalho), desmarca esse dia e não conta.';

  @override
  String get nutShare => 'Partilhar o meu perfil com o lar';

  @override
  String get nutShareSub => 'Se estiver desativado, o teu perfil é privado.';

  @override
  String get nutSave => 'Guardar perfil';

  @override
  String get nutIncomplete =>
      'Completa sexo, data de nascimento, altura e peso para calcular as tuas calorias e macros diários.';

  @override
  String get nutDailyTarget => 'O teu objetivo diário (aprox.)';

  @override
  String nutKcalDay(int kcal) {
    return '$kcal kcal / dia';
  }

  @override
  String nutPerMeal(int kcal, int meals) {
    return '≈ $kcal kcal por refeição ($meals refeições)';
  }

  @override
  String get ecoBudgetTitle => 'Orçamento mensal';

  @override
  String ecoAmount(String symbol) {
    return 'Valor ($symbol)';
  }

  @override
  String get ecoDeleteTicket => 'Eliminar talão?';

  @override
  String get ecoDeleteTicketSub => 'Deixará de contar nos teus gastos.';

  @override
  String ecoRedeemed(String title) {
    return 'Trocaste \"$title\"';
  }

  @override
  String get ecoRedeemFail => 'Não foi possível trocar. Talvez te falte saldo.';

  @override
  String get ecoNewReward => 'Nova recompensa';

  @override
  String get ecoRewardTitle => 'Título';

  @override
  String get ecoRewardDesc => 'Descrição (opcional)';

  @override
  String get ecoRewardCost => 'Custo em pontos';

  @override
  String get ecoTitle => 'Gastos e talões';

  @override
  String get ecoStats => 'Estatísticas das compras';

  @override
  String get ecoScan => 'Digitalizar talão';

  @override
  String ecoTicketsOf(String month) {
    return 'Talões de $month';
  }

  @override
  String get ecoPointsBalance => 'Balança de pontos';

  @override
  String get ecoPointsBalanceSub =>
      'Saldo de cada membro para trocar recompensas.';

  @override
  String get ecoNoPoints => 'Ainda não há pontos para repartir';

  @override
  String get ecoNoPointsSub =>
      'Completem tarefas do lar para encher a balança.';

  @override
  String get ecoRewards => 'Recompensas';

  @override
  String ecoBalance(int points) {
    return 'O teu saldo: $points pts';
  }

  @override
  String get ecoRedeem => 'Trocar';

  @override
  String get ecoNoRewards => 'Ainda não há recompensas';

  @override
  String get ecoNoRewardsSub =>
      'Cria a primeira com o botão \"Nova recompensa\".';

  @override
  String get ecoTotalSpent => 'Gasto total registado';

  @override
  String ecoTicketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count talões no total',
      one: '1 talão no total',
    );
    return '$_temp0';
  }

  @override
  String get ecoThisMonth => 'Este mês';

  @override
  String ecoBudget(String amount) {
    return 'Orçamento: $amount';
  }

  @override
  String get ecoSetBudget => 'Definir orçamento';

  @override
  String ecoOver(String amount) {
    return 'Passaste $amount do orçamento';
  }

  @override
  String ecoLeft(String amount) {
    return 'Restam-te $amount';
  }

  @override
  String get ecoLastMonths => 'Gasto dos últimos meses';

  @override
  String ecoBudgetPerMonth(String amount) {
    return 'Orçamento: $amount por mês';
  }

  @override
  String get ecoBudgetShort => 'Orçamento';

  @override
  String get ecoNoTrend =>
      'Ainda não há gasto registado nos últimos meses.\nQuando digitalizares talões verás aqui a tua tendência.';

  @override
  String get ecoTicket => 'Talão';

  @override
  String get ecoNoTickets =>
      'Ainda não há talões este mês.\nDigitaliza o primeiro.';

  @override
  String get stOthers => 'Outros';

  @override
  String get stNoCategory => 'Sem categoria';

  @override
  String get stThisWeek => 'Esta';

  @override
  String get stTitle => 'Os teus dados';

  @override
  String get stSpendByMonth => 'Gasto por mês';

  @override
  String get stForecastFooter => 'Em claro, o que falta para a previsão';

  @override
  String get stNoSpend => 'Digitaliza um talão e verás o teu gasto mês a mês.';

  @override
  String get stWhereSpend => 'Em que gastas este mês';

  @override
  String get stNoTicketsMonth => 'Ainda não há talões este mês.';

  @override
  String get stTopProducts => 'O que mais compras';

  @override
  String get stTopProductsFooter => 'Vezes nos teus talões dos últimos 3 meses';

  @override
  String get stTopProductsEmpty => 'Aparece quando digitalizares talões.';

  @override
  String get stPantry => 'A tua despensa';

  @override
  String get stMealsHome => 'Refeições em casa';

  @override
  String get stPerWeek => 'Por semana';

  @override
  String stMealsOut(int count) {
    return 'Por semana · $count fora de casa';
  }

  @override
  String get stMealsEmpty => 'Planeia refeições e verás quantas fazem em casa.';

  @override
  String get stTasksDone => 'Tarefas feitas';

  @override
  String get stTasksFooter => 'Por semana e quem fez mais este mês';

  @override
  String get stTasksEmpty => 'Quando completarem tarefas aparecem aqui.';

  @override
  String get stSoFar => 'Gastaste este mês';

  @override
  String get stForecast => 'Previsão: ';

  @override
  String stMoreThanAvg(int pct) {
    return ', $pct% acima da tua média';
  }

  @override
  String stLessThanAvg(int pct) {
    return ', $pct% abaixo da tua média';
  }

  @override
  String get stTickets => 'Talões';

  @override
  String get stExpired => 'Fora de prazo';

  @override
  String get stExpiringSoon => 'Expira em breve';

  @override
  String get stFresh => 'Bem';

  @override
  String stOverForecast(String amount) {
    return 'A este ritmo vais passar $amount do orçamento';
  }

  @override
  String stForecastTip(String amount) {
    return 'Previsão $amount';
  }

  @override
  String get pwPickOption => 'Escolhe uma opção para continuar.';

  @override
  String get pwPickBirth => 'Seleciona a tua data de nascimento.';

  @override
  String get pwBadHeight => 'Escreve uma altura válida em centímetros.';

  @override
  String get pwBadWeight => 'Escreve um peso válido em quilos.';

  @override
  String get pwCompleteStep => 'Completa este passo para continuar.';

  @override
  String get pwStart => 'Começar a usar o PrezHome';

  @override
  String get pwSeeGoal => 'Ver o meu objetivo';

  @override
  String get pwFinish => 'Terminar';

  @override
  String get pwIntroTitle => 'Vamos conhecer-te';

  @override
  String get pwIntroSub =>
      'Umas perguntas rápidas para adaptar o PrezHome a ti. Podes mudar quando quiseres.';

  @override
  String get pwTrackKcal => 'Quero contar as calorias';

  @override
  String get pwTrackKcalSub =>
      'As refeições do plano registam-se sozinhas quando passam.';

  @override
  String get pwOnlyHome => 'Só organizar a casa';

  @override
  String get pwOnlyHomeSub => 'Sem peso nem medidas.';

  @override
  String get pwSex => 'O teu sexo';

  @override
  String get pwSexSub =>
      'Usamo-lo para calcular o teu metabolismo com mais precisão.';

  @override
  String get pwPickDate => 'Selecionar data';

  @override
  String get pwBirthTitle => 'Quando nasceste?';

  @override
  String get pwBirthSub => 'A idade ajuda-nos a afinar o cálculo de calorias.';

  @override
  String pwAgeYears(int age) {
    return '$age anos';
  }

  @override
  String get pwHeightTitle => 'Quanto medes?';

  @override
  String get pwHeightSub => 'Indica a tua altura em centímetros.';

  @override
  String get pwWeightTitle => 'Quanto pesas?';

  @override
  String get pwWeightSub => 'Indica o teu peso atual em quilos.';

  @override
  String get pwActivityTitle => 'O teu nível de atividade';

  @override
  String get pwActivitySub =>
      'Escolhe a opção que melhor descreve a tua semana.';

  @override
  String get pwGoalTitle => 'Qual é o teu objetivo?';

  @override
  String get pwGoalSub => 'Ajustamos as tuas calorias ao que queres conseguir.';

  @override
  String pwGoalDesc(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Défice suave para perder peso aos poucos.',
      'gain': 'Excedente suave para ganhar massa de forma saudável.',
      'other': 'Manter o teu peso atual e sentir-te bem.',
    });
    return '$_temp0';
  }

  @override
  String get pwDietTitle => 'Como te alimentas?';

  @override
  String get pwDietSub => 'As receitas adaptam-se à tua dieta.';

  @override
  String pwDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegetariana': 'Vegetariana',
      'vegana': 'Vegana',
      'pescetariana': 'Pescetariana',
      'baja_carbo': 'Baixa em hidratos',
      'sin_gluten': 'Sem glúten',
      'other': 'De tudo',
    });
    return '$_temp0';
  }

  @override
  String get pwAllergiesTitle => 'Alergias ou intolerâncias';

  @override
  String get pwOptional => 'Opcional.';

  @override
  String pwAllergy(String allergy) {
    String _temp0 = intl.Intl.selectLogic(allergy, {
      'frutossecos': 'frutos secos',
      'lactosa': 'lactose',
      'gluten': 'glúten (doença celíaca)',
      'huevo': 'ovo',
      'marisco': 'marisco',
      'soja': 'soja',
      'other': 'peixe',
    });
    return '$_temp0';
  }

  @override
  String get pwCuisinesTitle => 'O que gostas de comer?';

  @override
  String get pwCuisinesSub => 'Escolhe as que quiseres.';

  @override
  String pwCuisine(String cuisine) {
    String _temp0 = intl.Intl.selectLogic(cuisine, {
      'casera': 'Caseira de sempre',
      'mediterranea': 'Mediterrânica',
      'ligera': 'Leve',
      'rapida': 'Rápida e simples',
      'italiana': 'Italiana',
      'asiatica': 'Asiática',
      'mexicana': 'Mexicana',
      'other': 'De todo o mundo',
    });
    return '$_temp0';
  }

  @override
  String get pwAppliancesTitle => 'O que tens na cozinha?';

  @override
  String get pwAppliancesSub => 'O plano só usa receitas que consegues fazer.';

  @override
  String appliance(String appliance) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Forno',
      'stovetop': 'Frigideira',
      'pot': 'Panela',
      'airfryer': 'Airfryer',
      'microwave': 'Micro-ondas',
      'blender': 'Varinha',
      'other': 'Nenhum',
    });
    return '$_temp0';
  }

  @override
  String get pwDislikedTitle => 'Ingredientes de que não gostas';

  @override
  String get pwDislikedSub => 'Separados por vírgulas. Opcional.';

  @override
  String get pwDislikedHint => 'cebola, coentros...';

  @override
  String get pwCookTimeTitle => 'Quanto tempo queres cozinhar?';

  @override
  String get pwCookTimeSub =>
      'Assim ajusto as receitas ao teu ritmo. Podes deixar sem escolher.';

  @override
  String pwCookTime(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Rápido (menos de 20 min)',
      'elaborado': 'Elaborado (gosto de cozinhar)',
      'other': 'Normal',
    });
    return '$_temp0';
  }

  @override
  String pwCookTimeDesc(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Pratos feitos em pouco tempo.',
      'elaborado': 'Gosto de cozinhar com calma.',
      'other': 'Um equilíbrio entre rápido e elaborado.',
    });
    return '$_temp0';
  }

  @override
  String get pwCookStyleTitle => 'Como preferes cozinhar?';

  @override
  String get pwChangeAnytime => 'Podes mudar quando quiseres.';

  @override
  String cookStyle(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Em lote',
      'mixed': 'Misto',
      'other': 'Diário',
    });
    return '$_temp0';
  }

  @override
  String cookStyleSub(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Cozinho em lotes para vários dias',
      'mixed': 'Combino lotes e cozinha do dia',
      'other': 'Cozinho todos os dias na hora',
    });
    return '$_temp0';
  }

  @override
  String get pwModulesTitle => 'O que queres ativar?';

  @override
  String get pwModulesSub => 'O que desligares não aparece.';

  @override
  String homeModule(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Modo pontos',
      'tasks': 'Tarefas',
      'other': 'Cozinha em lote',
    });
    return '$_temp0';
  }

  @override
  String homeModuleDesc(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Ganha pontos e recompensas pelas tuas tarefas.',
      'tasks': 'Organiza as tarefas do lar.',
      'other': 'Cozinha em lotes e planeia preparações.',
    });
    return '$_temp0';
  }

  @override
  String get pwAllSet => 'Tudo pronto';

  @override
  String get pwAllSetSub =>
      'Receitas, plano e compras adaptam-se ao que contaste.';

  @override
  String get pwDailyGoal => 'O teu objetivo diário';

  @override
  String get pwKcalDay => 'kcal / dia';

  @override
  String get pwEstimate =>
      'É uma estimativa para começar. As refeições do plano registam-se sozinhas no diário quando passarem.';

  @override
  String get phCantAnalyze => 'Não foi possível analisar a refeição';

  @override
  String phAnalyzeError(String error) {
    return 'Erro ao analisar a foto: $error';
  }

  @override
  String get phAnalyzeFail => 'Erro ao analisar a foto';

  @override
  String get phAddOne => 'Adiciona pelo menos um alimento com nome.';

  @override
  String get phTitle => 'Registar com foto';

  @override
  String get phLooking => 'A olhar para o prato…';

  @override
  String get phStartTitle => 'Tira uma foto ao teu prato';

  @override
  String get phStartSub =>
      'Calculamos os alimentos e as calorias. Podes corrigir antes de guardar.';

  @override
  String get takePhoto => 'Tirar foto';

  @override
  String get phReview => 'Revê e corrige o que foi detetado';

  @override
  String get phApprox => 'As calorias são aproximadas.';

  @override
  String get phMealType => 'Refeição (opcional)';

  @override
  String get phNoType => 'Nenhum';

  @override
  String get day => 'Dia';

  @override
  String get phNothing =>
      'Não foi reconhecido nenhum alimento. Adiciona à mão.';

  @override
  String phFoods(int count) {
    return 'Alimentos ($count)';
  }

  @override
  String get phAddFood => 'Adicionar alimento';

  @override
  String get phFood => 'Alimento';

  @override
  String get phGrams => 'g (aprox.)';

  @override
  String get phP => 'P (g)';

  @override
  String get phC => 'HC (g)';

  @override
  String get phF => 'G (g)';

  @override
  String get total => 'Total';

  @override
  String kcalAmount(int kcal) {
    return '$kcal kcal';
  }

  @override
  String get phSave => 'Guardar no diário';

  @override
  String get stkOpenError => 'Não foi possível abrir o talão';

  @override
  String get stkReadError => 'Não foi possível ler o talão';

  @override
  String get stkSlow =>
      'O talão está a demorar demasiado. Tenta outra vez ou com uma foto mais nítida.';

  @override
  String get stkScanError => 'Erro ao digitalizar';

  @override
  String get stkPantryError =>
      'O talão foi guardado, mas não foi possível atualizar a despensa';

  @override
  String stkCrossed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produtos riscados da lista',
      one: '1 produto riscado da lista',
    );
    return '$_temp0';
  }

  @override
  String get stkEdit => 'Editar talão';

  @override
  String get stkReading => 'A ler o talão…';

  @override
  String get stkStartTitle => 'Digitaliza o talão das compras';

  @override
  String get stkStartSub => 'Tiramos os produtos e preços. Podes rever depois.';

  @override
  String get stkReview => 'Revê e corrige o que for preciso';

  @override
  String get stkRemember =>
      'As tuas correções ficam guardadas para a próxima vez.';

  @override
  String get stkStore => 'Loja';

  @override
  String get date => 'Data';

  @override
  String get stkAddPantry => 'Adicionar à despensa';

  @override
  String get stkAddPantrySub => 'Cada produto vai para a sua zona';

  @override
  String stkProducts(int count) {
    return 'Produtos ($count)';
  }

  @override
  String stkRaw(String name) {
    return 'Talão: \"$name\"';
  }

  @override
  String get category => 'Categoria';

  @override
  String get stkQty => 'Qtd.';

  @override
  String get stkSave => 'Guardar talão';

  @override
  String foodCategory(String cat) {
    String _temp0 = intl.Intl.selectLogic(cat, {
      'verdura': 'Legumes',
      'fruta': 'Fruta',
      'carne': 'Carne',
      'pescado': 'Peixe',
      'lacteos': 'Laticínios',
      'preparados': 'Pratos preparados',
      'panaderia': 'Padaria',
      'cereales': 'Massa, arroz e leguminosas',
      'conservas': 'Conservas',
      'congelados': 'Congelados',
      'dulces': 'Doces e snacks',
      'bebidas': 'Bebidas',
      'especias': 'Especiarias e condimentos',
      'higiene': 'Higiene',
      'limpieza': 'Limpeza',
      'hogar': 'Casa',
      'other': 'Outros',
    });
    return '$_temp0';
  }

  @override
  String get cookMode => 'Modo cozinha';

  @override
  String get bpMeanwhile => 'Entretanto';

  @override
  String bpTapers(String title) {
    return 'Marmitas · $title';
  }

  @override
  String get bpBatchCook => 'Cozinha em lote';

  @override
  String get bpStart => 'Começar passo a passo';

  @override
  String bpHeroTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receitas de uma vez',
      one: '1 receita de uma vez',
    );
    return '$_temp0';
  }

  @override
  String bpSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passos',
      one: '1 passo',
    );
    return '$_temp0';
  }

  @override
  String get bpStepsTitle => 'Como vai correr';

  @override
  String get bpCooking => 'O que vais cozinhar';

  @override
  String get cmTimer => 'Temporizador';

  @override
  String cmIngredientsReady(int done, int total) {
    return '$done de $total prontos';
  }

  @override
  String get bpEmpty => 'Não há nada para cozinhar agora';

  @override
  String get bpEmptySub =>
      'Quando tiveres receitas planeadas, preparo aqui um plano para fazeres tudo de uma vez.';

  @override
  String get bpNeed => 'O que precisas';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get ready => 'Pronto';

  @override
  String get pause => 'Pausar';

  @override
  String get start => 'Iniciar';

  @override
  String get reset => 'Repor';

  @override
  String cmStep(int n) {
    return 'Passo $n';
  }

  @override
  String get cmTime => 'Tempo';

  @override
  String get cmSeeStep => 'Ver passo';

  @override
  String get ok => 'Ok';

  @override
  String get cmMicPermission =>
      'Para usar a voz, permite o microfone nas Definições.';

  @override
  String get ingredients => 'Ingredientes';

  @override
  String get cmExit => 'Sair do modo cozinha';

  @override
  String get cmHandsFreeOff => 'Desligar mãos livres';

  @override
  String get cmHandsFree => 'Mãos livres';

  @override
  String get cmVoiceHint =>
      'Diz «seguinte», «repete», «quanto sal?» ou «temporizador 10 minutos»';

  @override
  String get cmStop => 'Parar';

  @override
  String cmStepOf(int n, int total) {
    return 'Passo $n de $total';
  }

  @override
  String get cmTimerRunning => 'Temporizador a correr';

  @override
  String get cmThen => 'Depois';

  @override
  String get cmBeforeStart => 'Antes de começar';

  @override
  String get cmPrepTitle => 'Tenha os ingredientes à mão';

  @override
  String get cmLetsGo => 'Começar a cozinhar';

  @override
  String get cmAllSteps => 'Todos os passos';

  @override
  String get shopSugDue => 'Está na hora';

  @override
  String get shopSugOut => 'Falta em casa';

  @override
  String get shopOutAtHome => 'Esgotado em casa';

  @override
  String get shopGridView => 'Ver em grelha';

  @override
  String get shopGridHint => 'Fotos grandes, duas por linha';

  @override
  String get shopShowSuggestions => 'Mostrar sugestões';

  @override
  String get shopSuggestionsHint =>
      'O que está na hora de repor e o que acabou em casa';

  @override
  String get shopShowPrices => 'Mostrar preços';

  @override
  String shopEveryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'A cada $n dias',
      one: 'Todos os dias',
    );
    return '$_temp0';
  }

  @override
  String get slNewList => 'Nova lista';

  @override
  String get slMyLists => 'As minhas listas';

  @override
  String get slActive => 'Ativa';

  @override
  String get slNewCat => 'Nova categoria';

  @override
  String get slRenameCat => 'Mudar o nome da categoria';

  @override
  String get slCategories => 'Categorias';

  @override
  String get slAddCat => 'Adicionar categoria';

  @override
  String get slNoCats =>
      'Ainda não há categorias. Adiciona a primeira com o botão em baixo.';

  @override
  String get rename => 'Mudar o nome';

  @override
  String ppDayMeals(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count refeições',
      one: '1 refeição',
    );
    return '$day, $_temp0';
  }

  @override
  String ppFastTime(String time) {
    return '$time · Jejum';
  }

  @override
  String get ppEatOut => '· Fora';

  @override
  String mealAdd(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Adicionar pequeno-almoço',
      'lunch': 'Adicionar almoço',
      'snack': 'Adicionar lanche',
      'dinner': 'Adicionar jantar',
      'dessert': 'Adicionar sobremesa',
      'other': 'Adicionar refeição',
    });
    return '$_temp0';
  }

  @override
  String get ppFromFreezer => 'Do congelador';

  @override
  String ppServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses',
      one: '1 dose',
    );
    return '$_temp0';
  }

  @override
  String get ppFresh => 'Acabado de fazer';

  @override
  String ppFridge(String days) {
    return 'Frigorífico · $days';
  }

  @override
  String ppFreezer(String days) {
    return 'Congelador · $days';
  }

  @override
  String get ppTapersAuto =>
      'As marmitas ficam registadas sozinhas em A minha cozinha';

  @override
  String drGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Perder gordura',
      'gain': 'Ganhar músculo',
      'protein': 'Rica em proteína',
      'other': 'Manter',
    });
    return '$_temp0';
  }

  @override
  String drDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'veg': 'Vegetariana',
      'vegan': 'Vegana',
      'quick': 'Rápida',
      'lowcarb': 'Baixa em hidratos',
      'other': 'Sem restrições',
    });
    return '$_temp0';
  }

  @override
  String drFreeOf(String allergen) {
    String _temp0 = intl.Intl.selectLogic(allergen, {
      'gluten': 'Sem glúten (doença celíaca)',
      'lactosa': 'Sem lactose',
      'huevo': 'Sem ovo',
      'marisco': 'Sem marisco',
      'soja': 'Sem soja',
      'other': 'Sem frutos secos',
    });
    return '$_temp0';
  }

  @override
  String get drAnyType => 'Qualquer';

  @override
  String get drNoIdeas => 'Não foram recebidas ideias';

  @override
  String get drSaved => 'Guardada nas tuas receitas';

  @override
  String get drSearchSuper => 'Procurar supermercado...';

  @override
  String get drNoSuper => 'Não encontrámos esse supermercado.';

  @override
  String get drTitlePantry => 'O que cozinho com isto?';

  @override
  String get drTitle => 'Ideias personalizadas';

  @override
  String get drNewIdeas => 'Ideias novas';

  @override
  String get drWithPantry => 'Com o que tenho';

  @override
  String get drPantryLoading => 'A ver a tua despensa…';

  @override
  String get drPantryEmpty =>
      'A tua despensa está vazia: adiciona o que tens em casa para receber ideias.';

  @override
  String drPantryUse(int count) {
    return 'Vamos usar $count alimentos da tua despensa, a começar pelo que expira primeiro.';
  }

  @override
  String get drCraving => 'O que te apetece?';

  @override
  String get drSupers => 'Supermercados';

  @override
  String get drSupersHint =>
      'Opcional. Se não escolheres nenhum, as receitas servem para qualquer supermercado.';

  @override
  String get drGoalTitle => 'Objetivo';

  @override
  String get drDietTitle => 'Dieta';

  @override
  String drDietLocked(String diet) {
    return 'Usamos a dieta do teu perfil: $diet';
  }

  @override
  String get drAllergyTitle => 'Intolerâncias e alergias';

  @override
  String get drAllergyHint => 'Nunca vão aparecer nas receitas.';

  @override
  String get drAppliances => 'Eletrodomésticos';

  @override
  String get drMaxCost => 'Custo máximo por dose';

  @override
  String get drMaxCostHint => 'Opcional, p. ex. 2,50';

  @override
  String get drSearching => 'À procura de ideias…';

  @override
  String get drSeeIdeas => 'Ver ideias';

  @override
  String drAddedToShop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produtos adicionados às compras',
      one: 'Adicionado à lista de compras',
    );
    return '$_temp0';
  }

  @override
  String get drAddFail =>
      'Não foi possível adicionar às compras. Verifica a ligação e tenta de novo.';

  @override
  String drProteinShort(String grams) {
    return 'P: ${grams}g';
  }

  @override
  String get drCostTip =>
      'Indicativo: preços dos teus talões ou, se não, preços médios de supermercado.';

  @override
  String drPerServing(String price) {
    return '≈ $price/dose';
  }

  @override
  String get drHave => 'Tens:';

  @override
  String get drMissing => 'Falta-te:';

  @override
  String get drAddedShort => 'Adicionado às compras';

  @override
  String get drAddMissing => 'Adicionar o que falta';

  @override
  String get drSavedShort => 'Guardada';

  @override
  String get drSaveToRecipes => 'Guardar nas minhas receitas';

  @override
  String taskKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bano': 'Casa de banho',
      'ropa': 'Roupa',
      'compra': 'Compras',
      'basura': 'Lixo',
      'platos': 'Loiça',
      'limpieza': 'Limpeza',
      'plantas': 'Plantas',
      'cama': 'Cama',
      'mascota': 'Animal',
      'cocinar': 'Cozinhar',
      'pagos': 'Pagamentos',
      'mantenimiento': 'Manutenção',
      'other': 'Tarefa',
    });
    return '$_temp0';
  }

  @override
  String taskPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'dishes': 'Lavar a loiça',
      'vacuum': 'Aspirar',
      'bathroom': 'Limpar a casa de banho',
      'laundry': 'Pôr a máquina a lavar',
      'trash': 'Levar o lixo',
      'shopping': 'Fazer as compras',
      'plants': 'Regar as plantas',
      'other': 'Mudar os lençóis',
    });
    return '$_temp0';
  }

  @override
  String get recQuick => 'Rápidas';

  @override
  String get recLight => 'Leves';

  @override
  String get recFreezer => 'Congeláveis';

  @override
  String get recSearchHint => 'Pesquisa por nome ou ingrediente';

  @override
  String get recSort => 'Ordenar';

  @override
  String get recSortRecent => 'Mais recentes';

  @override
  String get recSortAz => 'De A a Z';

  @override
  String get recSortFastest => 'Mais rápidas primeiro';

  @override
  String get recSortLightest => 'Menos calorias primeiro';

  @override
  String get recClearFilters => 'Limpar filtros';

  @override
  String get recMore => 'Mais';

  @override
  String get recLess => 'Menos';

  @override
  String get planBusyAware => 'Organizar segundo o meu calendário';

  @override
  String get planBusyAwareHint =>
      'Nos dias cheios, receitas rápidas ou do congelador; cozinha-se no dia mais livre e as tarefas sem hora vão para um espaço livre. Aplica-se ao fazer o plano.';

  @override
  String get planBusyDay => 'Dia cheio';

  @override
  String get nutAlternate => 'Dia sim, dia não';

  @override
  String get nutAlternateSub =>
      'Cozinho a mais e no dia seguinte como as sobras';

  @override
  String get planHowYouCook => 'Como cozinhas';

  @override
  String get planModeDaily => 'Todos os dias';

  @override
  String get planModeAlternate => 'De 2 em 2 dias';

  @override
  String get planModeBatch => 'Em lote';

  @override
  String get planLeftoverMeals => 'O que se repete no dia seguinte';

  @override
  String get planLeftover => 'Sobras de ontem';

  @override
  String get planOldTapersTitle => 'Marmitas do plano anterior';

  @override
  String planOldTapersBody(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ficam $count marmitas',
      one: 'fica 1 marmita',
    );
    return 'No frigorífico $_temp0 que o plano novo já não usa: $names. Tiras de A minha cozinha?';
  }

  @override
  String get planOldTapersKeep => 'Deixá-las';

  @override
  String get hhCreateError => 'Não foi possível criar a casa';

  @override
  String get hhJoinTitle => 'Juntar-me a uma casa';

  @override
  String get hhInviteCode => 'Código de convite';

  @override
  String get hhJoin => 'Juntar-me';

  @override
  String get hhCodeFormat => 'O código tem 8 letras e números';

  @override
  String get hhCodeInvalid => 'Código inválido ou expirado';

  @override
  String get hhCodeCreateError => 'Não foi possível criar o código';

  @override
  String get hhThisMember => 'este membro';

  @override
  String hhRemoveMemberTitle(String name) {
    return 'Tirar $name da casa?';
  }

  @override
  String get hhRemoveMemberBody =>
      'Deixa de ver as compras, a despensa e o plano.';

  @override
  String get hhRemoveError => 'Não foi possível tirar';

  @override
  String get hhAddGuestTitle => 'Adicionar pessoa sem conta';

  @override
  String get hhAddGuestBody =>
      'Para alguém de casa que não usa a app. Podes atribuir-lhe tarefas e registar as que fizer.';

  @override
  String get hhAddError => 'Não foi possível adicionar';

  @override
  String hhRemoveGuestTitle(String name) {
    return 'Tirar $name?';
  }

  @override
  String get hhRemoveGuestBody =>
      'Os pontos serão apagados e as tarefas ficam sem ninguém atribuído.';

  @override
  String get hhLeaveTitle => 'Sair da casa?';

  @override
  String get hhLeaveBody =>
      'Deixas de ver os dados. Para voltar precisas de um código novo.';

  @override
  String get hhLeave => 'Sair';

  @override
  String get hhLeaveError => 'Não foi possível sair da casa';

  @override
  String get hhNameTitle => 'Nome da casa';

  @override
  String get hhRenameError => 'Não foi possível mudar o nome';

  @override
  String get hhDeleteAccountTitle => 'Apagar a tua conta?';

  @override
  String get hhDeleteAccountBody =>
      'A tua conta e os teus dados serão apagados. Se fores a única pessoa da casa, a casa também. Não se pode desfazer.';

  @override
  String get hhDeleteConfirm => 'Apagar';

  @override
  String get hhDeleteAccountError => 'Não foi possível apagar a conta';

  @override
  String get hhDeleteAccount => 'Apagar a minha conta';

  @override
  String get hhMyHome => 'A minha casa';

  @override
  String get hhSignOut => 'Terminar sessão';

  @override
  String get hhNoHome => 'Ainda não pertences a nenhuma casa.';

  @override
  String get hhCreateHome => 'Criar uma casa nova';

  @override
  String get hhJoinExisting => 'Juntar-me a uma casa existente';

  @override
  String get hhRename => 'Mudar nome da casa';

  @override
  String hhPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uma casa de $count pessoas.',
      one: 'A tua casa, por agora só para ti.',
    );
    return '$_temp0';
  }

  @override
  String hhMembers(int count) {
    return 'Membros ($count)';
  }

  @override
  String get hhAdmin => 'Administrador';

  @override
  String get hhRemoveFromHome => 'Tirar da casa';

  @override
  String get hhYou => 'Tu';

  @override
  String get hhNoAccount => 'Sem conta';

  @override
  String get hhLeaveHome => 'Sair da casa';

  @override
  String get hhSettings => 'Casa e definições';

  @override
  String get modeTitle => 'Como usas o PrezHome';

  @override
  String get modeHint =>
      'Escolhe o que queres ver. Podes mudar quando quiseres.';

  @override
  String get modeCustomHint =>
      'Ajustaste-o à tua maneira. Escolhe um modo para voltar a um destes.';

  @override
  String get modeEssential => 'Essencial';

  @override
  String get modeEssentialSub => 'Compras, despensa e o que comer';

  @override
  String get modeKitchen => 'Cozinha';

  @override
  String get modeKitchenSub => 'O essencial, mais cozinhar em lote e calorias';

  @override
  String get modeComplete => 'Completo';

  @override
  String get modeCompleteSub => 'Tudo: tarefas por turnos, pontos e cozinha';

  @override
  String get hhAppearance => 'Aparência';

  @override
  String get hhPhoneAlerts => 'Avisos no telemóvel';

  @override
  String get hhYourData => 'Os teus dados';

  @override
  String get hhYourDataSub => 'Gráficos de gastos, compras, cozinha e tarefas';

  @override
  String get hhExpenses => 'Gastos e talões';

  @override
  String get hhExpensesSub => 'Orçamento, talões digitalizados e gasto por mês';

  @override
  String get hhYourPlan => 'O teu plano';

  @override
  String get hhYourPlanSub => 'Utilizações que te restam este mês';

  @override
  String get hhNutrition => 'O meu perfil nutricional';

  @override
  String get hhNutritionSub =>
      'Objetivo de calorias, preferências e assistente';

  @override
  String get hhInvite => 'Convidar alguém';

  @override
  String get hhCreateCode => 'Criar código';

  @override
  String get hhCopy => 'Copiar';

  @override
  String get hhCodeCopied => 'Código copiado';

  @override
  String hhValidUntil(String date) {
    return 'Válido até $date';
  }

  @override
  String get hhNewCode => 'Novo código';

  @override
  String get hhChoose => 'Escolher';

  @override
  String get hhSupersHint =>
      'As receitas adaptam-se ao que há nos teus supermercados. É opcional.';

  @override
  String get hhNoSuper => 'Nenhum supermercado escolhido.';

  @override
  String get hhCountryError => 'Não foi possível mudar o país';

  @override
  String get hhWhereShop => 'Onde fazem compras?';

  @override
  String get hhPickMany => 'Podes escolher vários. É opcional.';

  @override
  String get hhSaveError => 'Não foi possível guardar';

  @override
  String themeMode(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'claro': 'Claro',
      'oscuro': 'Escuro',
      'other': 'Sistema',
    });
    return '$_temp0';
  }

  @override
  String get bcNotFound =>
      'Não conheço esse código. Procura-o no supermercado ou escreve-o: da próxima vez vou reconhecê-lo.';

  @override
  String get bcTitle => 'Ler código';

  @override
  String get bcSearching => 'A procurar o produto…';

  @override
  String get bcNoPermission =>
      'Preciso de permissão da câmara para ler o código. Podes dá-la nas definições do telemóvel.';

  @override
  String get bcCameraError =>
      'Não consegui abrir a câmara. Podes adicionar o produto à mão na despensa.';

  @override
  String planFeature(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'scan_ticket': 'Ler talões',
      'recipes': 'Ideias e receitas',
      'meal_photo': 'Fotos do prato e do frigorífico',
      'other': 'Receitas a partir de um link',
    });
    return '$_temp0';
  }

  @override
  String puPlanName(String plan) {
    String _temp0 = intl.Intl.selectLogic(plan, {
      'pro': 'Plano Pro',
      'other': 'Plano grátis',
    });
    return '$_temp0';
  }

  @override
  String get puExplain =>
      'A despensa, as compras, as tarefas e o plano não têm limite. Isto é o que te resta este mês; renova-se no dia 1. Se algo falhar, não conta.';

  @override
  String get puGoPro => 'Passar a Pro';

  @override
  String puLeft(int left, int limit) {
    return 'Restam-te $left de $limit';
  }

  @override
  String get psTitle => 'Estatísticas das compras';

  @override
  String get psMostBought => 'O que mais compras';

  @override
  String get psMostSpent => 'Onde mais gastas';

  @override
  String get psPriciest => 'Os mais caros (por unidade)';

  @override
  String get psHistory => 'O teu histórico de compras';

  @override
  String psTotal(String amount) {
    return 'Gasto total registado: $amount';
  }

  @override
  String get psNoPrices => 'Ainda não há dados de preços suficientes.';

  @override
  String get psEmptyTitle => 'Ainda não há estatísticas';

  @override
  String get psEmptyBody =>
      'Lê os talões e aqui vais ver o que mais compras, onde gastas mais e os produtos mais caros.';

  @override
  String get meals => 'Refeições';

  @override
  String get mcNoHome => 'Não pertences a nenhuma casa.';

  @override
  String mcPrep(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'compra': 'Compras',
      'cocina': 'Cozinhar',
      'other': 'Tirar',
    });
    return '$_temp0';
  }

  @override
  String get mcPlanIt => 'Planear';

  @override
  String get mcSeeInPlan => 'Ver no plano';

  @override
  String get mcNothing => 'Nada planeado neste dia.';

  @override
  String get tasks => 'Tarefas';

  @override
  String proPeriod(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'annual': 'Por ano',
      'sixMonth': 'A cada 6 meses',
      'threeMonth': 'A cada 3 meses',
      'twoMonth': 'A cada 2 meses',
      'monthly': 'Por mês',
      'weekly': 'Por semana',
      'lifetime': 'Para sempre',
      'other': 'Pro',
    });
    return '$_temp0';
  }

  @override
  String get proAlready => 'Já tens Pro';

  @override
  String get proMoreUses => 'Mais utilizações por mês';

  @override
  String get proRestSame =>
      'O resto fica igual: sem limite e para toda a casa.';

  @override
  String get proFree => 'Grátis';

  @override
  String get proSoon => 'O Pro estará disponível muito em breve.';

  @override
  String get proNothingToRestore => 'Não há compras para restaurar.';

  @override
  String get proRestore => 'Restaurar compras';

  @override
  String get proRenews =>
      'Renova-se sozinho. Podes cancelar quando quiseres na loja.';

  @override
  String get proTerms => 'Condições';

  @override
  String get proPrivacy => 'Privacidade';

  @override
  String get aiSaveError => 'Erro ao guardar';

  @override
  String get aiStoreProduct => 'Produto do supermercado';

  @override
  String get aiRemoveProduct => 'Tirar produto';

  @override
  String get aiEditTitle => 'Editar produto';

  @override
  String get aiAddTitle => 'Adicionar à despensa';

  @override
  String get aiChangePhoto => 'Mudar foto';

  @override
  String get aiProductType => 'Tipo de produto';

  @override
  String get aiWhatIsIt => 'O que é?';

  @override
  String aiDishKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'ingredient': 'Ingrediente para cozinhar',
      'base': 'Base já preparada',
      'other': 'Prato pronto a comer',
    });
    return '$_temp0';
  }

  @override
  String get aiSearchStore => 'Procurar no supermercado';

  @override
  String get aiSearchStoreLong => 'Procurar o produto do supermercado com foto';

  @override
  String get aiQuickAdd => 'Adiciona os do costume com um toque';

  @override
  String get aiLocation => 'Localização';

  @override
  String get aiCategory => 'Categoria';

  @override
  String get aiQuantity => 'Quantidade';

  @override
  String get aiUnit => 'Unidade';

  @override
  String get aiServings => 'Doses que representa (opcional)';

  @override
  String get aiFrozenDate => 'Data de congelação';

  @override
  String get aiFrozenOn => 'Congelado em (opcional)';

  @override
  String get aiWillEstimate =>
      'Vamos calcular quanto tempo aguenta no congelador.';

  @override
  String aiBestBefore(String date) {
    return 'Consumir de preferência antes de $date (aprox.).';
  }

  @override
  String get aiExpiryDate => 'Data de validade';

  @override
  String get aiExpires => 'Expira em';

  @override
  String get aiExpiresApprox => 'Expira em (aprox.)';

  @override
  String get aiNotToList => 'Não adicionar às compras';

  @override
  String get aiStaplesSub => 'Básicos que tens sempre';

  @override
  String get aiSaveChanges => 'Guardar alterações';

  @override
  String get aiSaveNew => 'Guardar na despensa';

  @override
  String get kzMyKitchen => 'A minha cozinha';

  @override
  String kzSoonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expiram em breve',
      one: '1 expira em breve',
    );
    return '$_temp0';
  }

  @override
  String kzExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expirados',
      one: '1 expirado',
    );
    return '$_temp0';
  }

  @override
  String get kzEmpty => 'Vazia';

  @override
  String get kzAllGood => 'Em dia';

  @override
  String get phStore => 'Escolher produto do supermercado';

  @override
  String get phCamera => 'Tirar uma foto';

  @override
  String get phGallery => 'Escolher da galeria';

  @override
  String get phError => 'Não foi possível mudar a foto';

  @override
  String get psStoreTitle => 'Produtos do supermercado';

  @override
  String psStoreTitleOf(String store) {
    return 'Produtos de $store';
  }

  @override
  String get psHint => 'Leite, iogurte grego, detergente…';

  @override
  String get psTypeHint => 'Escreve um produto e toca em procurar.';

  @override
  String get psThrottled =>
      'Demasiadas pesquisas seguidas. Tenta daqui a um minuto.';

  @override
  String get psOffline => 'Sem ligação à internet. Podes adicioná-lo na mesma.';

  @override
  String get psDown =>
      'A pesquisa de produtos não responde agora. Tenta mais tarde ou adiciona na mesma.';

  @override
  String get psNotInStore =>
      'Não está no supermercado. Podes adicioná-lo na mesma.';

  @override
  String psNoResultsIn(String store) {
    return 'Sem resultados no $store. Estes são de outros supermercados.';
  }

  @override
  String psNotYet(String store) {
    return 'Ainda não temos os produtos do $store. Estes são de outros supermercados.';
  }

  @override
  String get psOffData => 'Dados do Open Food Facts.';

  @override
  String psMemberPrice(String price) {
    return '$price com Lidl Plus';
  }

  @override
  String psPriceFrom(String date) {
    return 'a partir de $date';
  }

  @override
  String psAddAsIs(String q) {
    return 'Adicionar \"$q\" sem escolher produto';
  }

  @override
  String get offlineExplain =>
      'Compras e despensa continuam a funcionar; envia-se quando a ligação voltar.';

  @override
  String get offlineNow => 'Sem ligação neste momento';

  @override
  String streakMilestone(int days) {
    return '$days dias seguidos!';
  }

  @override
  String streakMilestoneSub(int next) {
    return 'Marco alcançado. Próximo: $next dias.';
  }

  @override
  String streakDoneSub(int next) {
    return 'Hoje já conta. Próximo marco: $next dias.';
  }

  @override
  String get streakKeepSub =>
      'Risca uma tarefa ou aponta uma refeição para continuar.';

  @override
  String get streakStart => 'Começa a tua sequência';

  @override
  String get streakStartSub => 'Risca uma tarefa ou aponta uma refeição hoje.';

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias seguidos',
      one: '1 dia seguido',
    );
    return '$_temp0';
  }

  @override
  String get syncSaved => 'Guardado. Vai sincronizzar quando a ligação voltar.';

  @override
  String get fzTitle => 'Guardas doses no congelador?';

  @override
  String get fzSave => 'Guardar no congelador';

  @override
  String get notNow => 'Agora não';

  @override
  String get fastIn => 'Em jejum';

  @override
  String get fastCanEat => 'Podes comer';

  @override
  String fastLeft(String left, String time) {
    return 'Faltam $left · Comes às $time';
  }

  @override
  String fastUntil(String time) {
    return 'Até às $time';
  }

  @override
  String get shWeekReady =>
      'A tua semana está pronta: almoços, jantares e lista de compras';

  @override
  String get comingSoon => 'Em breve';

  @override
  String psSummary(int distinct, int lines) {
    return '$distinct produtos diferentes · $lines compras';
  }

  @override
  String get errNoConnection =>
      'Parece que não há ligação. Tenta de novo daqui a pouco.';

  @override
  String get errBadLogin => 'O e-mail ou a palavra-passe não estão corretos.';

  @override
  String get errConfirmEmail =>
      'Confirma o teu e-mail (vê a caixa de entrada) e tenta de novo.';

  @override
  String get errSession => 'A tua sessão expirou. Inicia sessão de novo.';

  @override
  String get errPermission => 'Não tens permissão para fazer isto nesta casa.';

  @override
  String get errRateLimit =>
      'Demasiados pedidos seguidos. Tenta daqui a pouco.';

  @override
  String get errExists => 'Isso já existe.';

  @override
  String get errUpload =>
      'Não foi possível carregar a imagem. Tenta uma mais pequena.';

  @override
  String get errGeneric => 'Algo correu mal. Tenta de novo.';

  @override
  String get errBadQuantity => 'Introduz uma quantidade válida.';

  @override
  String get errRecipeComplete => 'Não foi possível completar a receita';

  @override
  String get errRecipeImport => 'Não consegui importar a receita desse link';

  @override
  String get someone => 'Alguém';

  @override
  String get reward => 'Recompensa';

  @override
  String remKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tasks': 'Tarefas com hora',
      'notes': 'Notas com aviso',
      'kitchen': 'Congelador e cozinha',
      'expiry': 'Produtos a expirar',
      'other': 'Semana da casa',
    });
    return '$_temp0';
  }

  @override
  String remTaskOne(String title) {
    return 'Agora: $title';
  }

  @override
  String remTaskMany(int count) {
    return '$count tarefas para fazer';
  }

  @override
  String get remTaskOneBody => 'Quando acabares, risca-a para ganhar pontos.';

  @override
  String remTaskManyBody(String list) {
    return '$list. Risca-as ao acabar para ganhar pontos.';
  }

  @override
  String remExpiryOne(String name) {
    return 'Expira amanhã: $name';
  }

  @override
  String remExpiryMany(int count) {
    return 'Amanhã expiram $count produtos';
  }

  @override
  String get remExpiryBody =>
      'Cozinha hoje com isso ou congela o que não fores usar.';

  @override
  String remStreakMilestone(int days) {
    return 'Hoje chegas aos $days dias';
  }

  @override
  String get remStreakMilestoneBody =>
      'Risca uma tarefa ou aponta uma refeição e celebra.';

  @override
  String remStreakDays(int days) {
    return '$days dias com a casa em dia';
  }

  @override
  String get remStreakDaysBody =>
      'Risca uma tarefa ou aponta uma refeição para não perder a sequência.';

  @override
  String get remHowIsHome => 'Como está a casa hoje?';

  @override
  String get remHowIsHomeBody =>
      'Um gesto basta para somar mais um dia à sequência.';

  @override
  String get remStreakAlive => 'A tua sequência continua viva';

  @override
  String get remStreakAliveBody =>
      'Aponta o que comeste ou risca uma tarefa antes de dormir.';

  @override
  String listAnd(String head, String last) {
    return '$head e $last';
  }

  @override
  String listMore(String items, int count) {
    return '$items e mais $count';
  }

  @override
  String get planMovedLater => 'Fica para outra altura';

  @override
  String get planTheDish => 'o prato';

  @override
  String planMovedTo(String recipe, String day) {
    return '$recipe passou para $day';
  }

  @override
  String weekday(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'segunda',
      '2': 'terça',
      '3': 'quarta',
      '4': 'quinta',
      '5': 'sexta',
      '6': 'sábado',
      'other': 'domingo',
    });
    return '$_temp0';
  }

  @override
  String weekdayShortName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'seg',
      '2': 'ter',
      '3': 'qua',
      '4': 'qui',
      '5': 'sex',
      '6': 'sáb',
      'other': 'dom',
    });
    return '$_temp0';
  }

  @override
  String get prepShopTitle => 'Fazer as compras';

  @override
  String prepShopLine(String day) {
    return 'Para cozinhar em lote na $day';
  }

  @override
  String get prepCookTitle => 'Cozinhar em lote';

  @override
  String get prepAutoTapers =>
      'As marmitas são registadas sozinhas em A minha cozinha';

  @override
  String get prepThawTitle => 'Do congelador para o frigorífico';

  @override
  String prepThawLine(String recipe, int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count marmitas',
      one: '1 marmita',
    );
    return '$recipe: $_temp0 para $day';
  }

  @override
  String get taperFresh => 'acabado de fazer';

  @override
  String taperFridge(String days) {
    return 'frigorífico para $days';
  }

  @override
  String taperFreezer(String days) {
    return 'congelador para $days';
  }

  @override
  String stepPrepare(String recipe) {
    return 'Preparar $recipe';
  }

  @override
  String stepUseAppliance(String appliance, String recipes) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Liga o forno',
      'stovetop': 'Liga o fogão',
      'pot': 'Liga a panela',
      'airfryer': 'Liga a airfryer',
      'microwave': 'Liga o micro-ondas',
      'blender': 'Liga a varinha',
      'other': 'Usa $appliance',
    });
    return '$_temp0 para $recipes';
  }

  @override
  String comidasTab(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'plan': 'Plano',
      'recipes': 'Receitas',
      'other': 'Diário',
    });
    return '$_temp0';
  }

  @override
  String bannerExpiring(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Expira em breve',
    );
    return '$_temp0';
  }

  @override
  String get bannerIdeas => 'Ideias';

  @override
  String get bannerHide => 'Ocultar até amanhã';

  @override
  String get loading => 'A carregar';

  @override
  String get mascot => 'Mascote';

  @override
  String voiceStep(int n) {
    return 'Passo $n.';
  }

  @override
  String voiceTime(String what) {
    return 'Tempo. $what.';
  }

  @override
  String get voiceLastStep => 'É o último passo.';

  @override
  String get voiceNoTime => 'Este passo não tem tempo.';

  @override
  String voiceTimer(int minutes) {
    return 'Temporizador de $minutes minutos.';
  }

  @override
  String get voiceNoTimers => 'Não há temporizadores.';

  @override
  String get voiceStopped => 'Parado.';

  @override
  String get voiceNoIngredients => 'Não há lista de ingredientes.';

  @override
  String unitOne(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'unidade',
      'diente': 'dente',
      'loncha': 'fatia',
      'lata': 'lata',
      'bote': 'frasco',
      'bolsa': 'saco',
      'comida': 'refeição',
      'cucharada': 'colher de sopa',
      'cucharadita': 'colher de chá',
      'pizca': 'pitada',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitMany(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'unidades',
      'diente': 'dentes',
      'loncha': 'fatias',
      'lata': 'latas',
      'bote': 'frascos',
      'bolsa': 'sacos',
      'comida': 'refeições',
      'cucharada': 'colheres de sopa',
      'cucharadita': 'colheres de chá',
      'pizca': 'pitadas',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitShort(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'un.',
      'cucharada': 'c. sopa',
      'cucharadita': 'c. chá',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitToTaste(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'a_ojo': 'a olho',
      'other': 'a gosto',
    });
    return '$_temp0';
  }

  @override
  String aiItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'hogar': 'Casa/Limpeza',
      'other': 'Comida',
    });
    return '$_temp0';
  }

  @override
  String aiKindShort(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'prep': 'Preparado',
      'dish': 'Prato pronto',
      'other': 'Ingrediente',
    });
    return '$_temp0';
  }

  @override
  String get settingsTitle => 'Definições';

  @override
  String get hhSettingsSub => 'Modo de uso, aparência, avisos e país';

  @override
  String get hhCustomizeHomeSub => 'Cartões e atalhos de Hoje';

  @override
  String get tskWeekShare => 'Divisão da semana';

  @override
  String get tskWeekShareEmpty => 'Ainda ninguém fez tarefas esta semana.';

  @override
  String get tskYourTurn => 'É a tua vez';

  @override
  String get tskYouShort => 'Tu';

  @override
  String get shopInStore => 'Modo loja';

  @override
  String shopInStoreAt(String store) {
    return 'Estás no $store';
  }

  @override
  String get planCookNow => 'Hora de cozinhar';

  @override
  String get planEaten => 'Comido';

  @override
  String get rdToShopping => 'Para a lista';

  @override
  String get rdInList => 'Na lista';

  @override
  String get shopCompare => 'Comparar supermercados';

  @override
  String get shopCompareTitle => 'Onde fica mais barato?';

  @override
  String get shopCompareCheapest => 'O mais barato';

  @override
  String shopCompareFound(int found, int total) {
    return '$found de $total produtos';
  }

  @override
  String shopCompareCommon(int count) {
    return 'Comparado com os $count produtos que existem em todos';
  }

  @override
  String get shopComparePartial => 'Com poucos produtos';

  @override
  String get shopComparePartialWhy =>
      'O site deles quase não mostra preços. Digitaliza um talão de lá para ver os teus.';

  @override
  String get shopCompareFromTickets => 'Preço de talões';

  @override
  String get shopCompareSetMain => 'Comprar aqui';

  @override
  String get shopCompareIsMain => 'O teu supermercado';

  @override
  String get shopCompareNote =>
      'Preços do site de cada supermercado (atualizados à segunda-feira) e de talões digitalizados. Na loja podem mudar.';

  @override
  String get shopCompareEmpty =>
      'Não encontrámos os teus produtos em nenhum supermercado.';

  @override
  String get shopCompareError => 'Não foi possível comparar.';

  @override
  String get shopCompareRetry => 'Tentar de novo';

  @override
  String shopCompareMissing(String names) {
    return 'Não encontrados: $names';
  }

  @override
  String get shopCompareOneStore => '1 super';

  @override
  String get shopCompareTwoStores => 'Dividir em 2';

  @override
  String shopCompareSplitSave(String amount) {
    return 'Poupas ≈ $amount';
  }

  @override
  String get shopCompareSplitSame => 'Mesmo preço em 1 ou 2 supers';

  @override
  String shopCompareSplitCombined(String total) {
    return 'Total dos 2: ≈ $total';
  }

  @override
  String get shopCompareSplitOnlyHere => 'Só aqui';

  @override
  String shopCompareMissingOne(String name) {
    return 'falta $name';
  }

  @override
  String shopCompareMissingMany(int count) {
    return 'faltam $count';
  }

  @override
  String get shopCompareNotHere => 'Sem dados';

  @override
  String get shopCompareNotCounted => 'fora do total';

  @override
  String shopCompareSplitMissing(String names) {
    return 'Ficam nesta lista: $names';
  }

  @override
  String get shopCompareSplitBtn => 'Separar em 2 listas';

  @override
  String shopCompareSplitDone(
    String storeA,
    int countA,
    String storeB,
    int countB,
  ) {
    return 'Lista separada: $storeA ($countA) e $storeB ($countB)';
  }

  @override
  String get shopCompareScopeNearby => 'Perto de ti';

  @override
  String get shopCompareScopeMine => 'Os teus super';

  @override
  String get shopCompareScopeAll => 'Todos';

  @override
  String get shopCompareLocating => 'A procurar supermercados na tua zona…';

  @override
  String shopCompareNearbyCount(int count) {
    return '$count supermercados na zona';
  }

  @override
  String get shopCompareChangePlace => 'Mudar zona';

  @override
  String get shopCompareUseGps => 'Usar a minha localização';

  @override
  String get shopComparePlaceHint => 'Cidade ou código postal (ex. Lisboa)';

  @override
  String get shopCompareSearch => 'Procurar';

  @override
  String get shopCompareLocationDenied =>
      'Sem acesso à localização. Escreve uma cidade ou código postal:';

  @override
  String get shopComparePlaceNotFound =>
      'Não encontrámos essa zona. Tenta outra cidade ou código postal.';

  @override
  String shopCompareNearbyNoCatalog(String names) {
    return 'Também perto (sem catálogo online): $names. Digitaliza um talão para incluir os preços.';
  }

  @override
  String shopCompareNearbyEmpty(String place) {
    return 'Em $place ainda não temos preços para comparar esta lista.';
  }

  @override
  String get shopCompareShowAll => 'Ver todos os super';

  @override
  String get hhDetectNearby => 'Detetar na minha zona';

  @override
  String hhDetectedIn(String place) {
    return 'Encontrados em $place';
  }

  @override
  String get tskCatchUp => 'Pôr-me em dia';

  @override
  String get tskCatchUpExplain =>
      'As tarefas que se repetem passam para a próxima vez e as pontuais para hoje. Não ficam feitas nem dão pontos.';

  @override
  String get tskCaughtUp => 'Pronto, estás em dia';

  @override
  String get captureTitle => 'Apontar';

  @override
  String get captureToShopping => 'Compras';

  @override
  String get captureToPantry => 'Em casa';

  @override
  String get captureToTask => 'Tarefa';

  @override
  String get captureHintShopping => 'Leite, pão e ovos';

  @override
  String get captureHintPantry => 'O que acabaste de comprar';

  @override
  String get captureHintTask => 'Ligar ao canalizador';

  @override
  String get captureSave => 'Apontar';

  @override
  String captureDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apontados',
      one: 'Apontado',
    );
    return '$_temp0';
  }

  @override
  String get onbFoodTitle => 'Há algo que não se possa comer em casa?';

  @override
  String get onbFoodHint =>
      'O plano de refeições nunca o vai propor. Podes mudar isto no teu perfil.';

  @override
  String get onbFoodNone => 'Comemos de tudo';

  @override
  String get onbFoodAllergies => 'Alergias ou intolerâncias';

  @override
  String get onbFoodDiet => 'Dieta';

  @override
  String get onbFoodVeg => 'Vegetariana';

  @override
  String get onbFoodVegan => 'Vegana';

  @override
  String rdAllergyWarn(String allergen) {
    return 'Leva $allergen e alguém em casa não pode comê-lo.';
  }

  @override
  String rdDietWarn(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegana': 'vegana',
      'pescetariana': 'pescetariana',
      'other': 'vegetariana',
    });
    return 'Não encaixa na dieta de casa ($_temp0).';
  }

  @override
  String remDefrostOne(String name) {
    return 'Tira $name do congelador';
  }

  @override
  String remDefrostMany(int count) {
    return 'Tira $count pratos do congelador';
  }

  @override
  String get remDefrostBody =>
      'Deixa-o no frigorífico esta noite e amanhã estará pronto.';

  @override
  String get remBatchTomorrow => 'Amanhã é dia de cozinhar em lote';

  @override
  String remBatchTomorrowBody(int servings) {
    return '$servings doses. Vê se tens tudo antes de dormir.';
  }

  @override
  String get shopShareList => 'Enviar a lista';

  @override
  String shopShareTitle(String name) {
    return 'Lista de compras: $name';
  }

  @override
  String get shopShareFooter => 'Feita com PrezHome';

  @override
  String get shopShareCopied => 'Lista copiada: cola-a onde quiseres';

  @override
  String get hhSendInvite => 'Enviar convite';

  @override
  String hhInviteMessage(String code) {
    return 'Junta-te à nossa casa no PrezHome! Assim partilhamos o plano de refeições, a lista de compras e as tarefas.\n\n1. Instala o PrezHome e cria a tua conta.\n2. Copia esta mensagem e toca em \"Fui convidado para uma casa\": o código aparece sozinho.\n\nCódigo: $code';
  }

  @override
  String homeDefrostTomorrow(String names) {
    return 'Para amanhã, tira do congelador: $names';
  }

  @override
  String get homeDefrostTomorrowSub =>
      'Para o frigorífico esta noite e amanhã estará pronto';

  @override
  String homeOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas atrasadas',
      one: '1 tarefa atrasada',
    );
    return '$_temp0';
  }

  @override
  String get homeOverdueSub =>
      'As que se repetem passam para a próxima vez e as pontuais para hoje';

  @override
  String homeTomorrowTag(String meal) {
    return 'Amanhã · $meal';
  }

  @override
  String get homeYouHaveAll => 'Tens tudo em casa';

  @override
  String homePutFor(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'lunch': 'Para o almoço de hoje',
      'other': 'Para o jantar de hoje',
    });
    return '$_temp0';
  }

  @override
  String get homeNextWeekEmpty => 'A próxima semana está vazia';

  @override
  String get homeNextWeekSub =>
      'Preparo-a com o que mais gostaram e deixo a lista feita.';

  @override
  String get homeNextWeekGo => 'Prepará-la';

  @override
  String get winsTitle => 'O teu mês em casa';

  @override
  String get winsRescued => 'aproveitados antes de expirar';

  @override
  String get winsThrown => 'para o lixo';

  @override
  String get winsMeals => 'refeições em casa';

  @override
  String get winsTasks => 'tarefas feitas';

  @override
  String winsThrownLess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menos $count produtos no lixo do que no mês passado',
      one: 'Menos 1 produto no lixo do que no mês passado',
    );
    return '$_temp0';
  }

  @override
  String get winsEmpty =>
      'Quando usares a despensa, o plano e as tarefas, verás aqui o que levas este mês.';

  @override
  String get proHeadline => 'Mais ajuda no que te tira mais tempo';

  @override
  String get proHeadlineSub =>
      'Lê mais talões, tira mais receitas de links e fotos e propõe mais ideias cada mês. Uma subscrição serve para toda a casa.';

  @override
  String pantryShelf(String shelf) {
    String _temp0 = intl.Intl.selectLogic(shelf, {
      'preparados': 'Pratos e preparados',
      'verduraFruta': 'Fruta e legumes',
      'carnePescado': 'Carne e peixe',
      'lacteos': 'Laticínios e ovos',
      'bebidas': 'Bebidas',
      'panCereales': 'Pão, massa e arroz',
      'conservas': 'Conservas',
      'dulces': 'Doces e snacks',
      'otros': 'Outros',
      'other': '$shelf',
    });
    return '$_temp0';
  }

  @override
  String homeDoneOf(int done, int total) {
    return '$done de $total feito';
  }

  @override
  String get shopPackSizeEdit => 'Conteúdo de cada embalagem…';

  @override
  String shopPackSizeTitle(String name) {
    return 'Quanto traz cada embalagem de $name?';
  }

  @override
  String get shopPackSizeHint =>
      'Por exemplo, 570 g, ou 2 un numa caixa de 2 coulants. A lista contará embalagens inteiras e a despensa tirará só o que cada receita gasta.';

  @override
  String get shopLeaveStore => 'Sair do modo loja';

  @override
  String shopAllBoughtAsk(int count) {
    return 'Marcar os $count produtos como comprados?';
  }

  @override
  String get shopAllBoughtAskHint => 'Passam para o carrinho.';

  @override
  String get panLevelHalf => 'A meio';

  @override
  String get panLevelLow => 'Quase a acabar';

  @override
  String get planShowWeek => 'Ver a semana';

  @override
  String get planShowDay => 'Ver o dia';

  @override
  String get compraSubList => 'Lista';

  @override
  String get compraSubHome => 'Em casa';

  @override
  String get shopSaveToHome => 'Guardar em casa';

  @override
  String shopSaveToHomeCount(int count) {
    return 'Guardar em casa ($count)';
  }

  @override
  String get stkAlreadyInPantryNotice =>
      'Já guardaste esta compra em casa há pouco tempo. Por defeito vamos guardar só os preços para não duplicar.';

  @override
  String get panSearchHint => 'Procurar em casa…';

  @override
  String get panSearchEmpty => 'Não encontro nada com esse nome.';

  @override
  String get panUseSoonTitle => 'Para gastar já';

  @override
  String get panOpenedBadge => 'Aberto';

  @override
  String panPackLabel(String size) {
    return 'Embalagem $size';
  }

  @override
  String get panMoveZone => 'Mover de zona';

  @override
  String panMovedTo(String zone) {
    return 'Movido para $zone';
  }

  @override
  String get panThawToFridge => 'Para o frigorífico';

  @override
  String get captureVoiceTooltip => 'Ditar por voz';

  @override
  String get captureVoiceListening => 'A ouvir…';

  @override
  String get captureBarcode => 'Código de barras';

  @override
  String get captureTicket => 'Talão';

  @override
  String get captureRecipe => 'Receita';

  @override
  String get captureMeal => 'O que comi';

  @override
  String get mealQuickTitle => 'Registar o que comi';

  @override
  String get mealQuickHint => 'Um biscoito, 2 torradas com azeite…';

  @override
  String get mealQuickSave => 'Registar';

  @override
  String get mealQuickPhoto => 'Com uma foto';

  @override
  String get mealQuickRepeat => 'O do costume';

  @override
  String mealQuickDone(String name, String kcal) {
    return 'Registado: $name · $kcal kcal';
  }

  @override
  String mealQuickDoneNoKcal(String name) {
    return 'Registado: $name. Não consegui calcular as calorias; acrescenta-as no diário.';
  }

  @override
  String get mealQuickError => 'Não foi possível registar. Tenta outra vez.';

  @override
  String get onbCountryLabel => 'País';

  @override
  String get onbPickCountry => 'Escolhe o teu país';

  @override
  String get onbSummaryTitle => 'Assim fica a tua casa';

  @override
  String get recFilterReady => 'Com o que tenho';

  @override
  String recPantryReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Podes fazer $count receitas tuas agora mesmo',
      one: 'Podes fazer 1 receita tua agora mesmo',
    );
    return '$_temp0';
  }

  @override
  String get rdCookedIt => 'Já cozinhei';

  @override
  String get rdCookedShort => 'Feito';

  @override
  String get pcTitle => 'Bom apetite!';

  @override
  String get pcDeductTitle => 'Descontar de Em casa';

  @override
  String pcDeductSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serão atualizados $count ingredientes',
      one: 'Será atualizado 1 ingrediente',
    );
    return '$_temp0';
  }

  @override
  String get pcNoIngredients =>
      'Não há ingredientes para descontar em Em casa.';

  @override
  String get pcAddFromPantry => 'Adicionar algo da despensa';

  @override
  String get pcEditHint =>
      'Toca nas quantidades se gastaste outra coisa: a app vai aprender.';

  @override
  String get pcLearnNote =>
      'Feito. Da próxima vez que cozinhares esta receita faço assim.';

  @override
  String get pcNotUsed => 'Não se mexe';

  @override
  String get pcPickTitle => 'Que mais usaste?';

  @override
  String get pcSearchPantry => 'Procurar na despensa';

  @override
  String pcMoreItems(int count) {
    return 'e mais $count';
  }

  @override
  String get pcLeftoversTitle => 'Sobram doses?';

  @override
  String get pcLeftoversHint => 'Guarda-as como prato pronto em Em casa';

  @override
  String get pcFridgeLabel => 'Frigorífico (recipiente)';

  @override
  String get pcFridgeHint => 'Aguenta ~3 dias';

  @override
  String get pcFreezerLabel => 'Congelador';

  @override
  String get pcFreezerGreat => 'Congela ótimo';

  @override
  String get pcFreezerHint => 'Pronto para outro dia';

  @override
  String pcServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses',
      one: '1 dose',
      zero: '0',
    );
    return '$_temp0';
  }

  @override
  String get pcConfirm => 'Guardar em Em casa';

  @override
  String get pcJustClose => 'Pronto';

  @override
  String pcSummaryDeducted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredientes descontados',
      one: '1 ingrediente descontado',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFridge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses no frigorífico',
      one: '1 dose no frigorífico',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFreezer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses no congelador',
      one: '1 dose no congelador',
    );
    return '$_temp0';
  }

  @override
  String get pcUndone => 'Alterações anuladas';

  @override
  String get arImportFromPhoto => 'Carregar captura ou foto';

  @override
  String get arImportPhotoHint =>
      'Se a receita só aparece no vídeo ou em papel, carrega uma captura.';

  @override
  String get hhPacks => 'Embalagens habituais';

  @override
  String get hhPacksSub =>
      'O que traz cada embalagem que compras sempre igual: grão 570 g, leite 1 L. As compras contam embalagens inteiras e Em casa desconta o que cada receita gasta.';

  @override
  String get packsEmpty =>
      'Ainda não há embalagens guardadas. Adiciona as que compras sempre do mesmo tamanho.';

  @override
  String get packsAdd => 'Adicionar embalagem';

  @override
  String get packsNameHint => 'Produto (ex. grão)';

  @override
  String get hhLearned => 'O que a app aprendeu';

  @override
  String get hhLearnedShort =>
      'Embalagens por supermercado e o que gastas ao cozinhar';

  @override
  String get hhLearnedSub =>
      'O que a app aprendeu sobre como compras e cozinhas. Toca para mudar, ou apaga e a app volta a calcular sozinha.';

  @override
  String get learnedWhichStore => 'Em que supermercado?';

  @override
  String get learnedAnyStore => 'Em qualquer supermercado';

  @override
  String get learnedCooking => 'Ao cozinhar';

  @override
  String get learnedCookingSub =>
      'O que corrigiste em «Descontar de Em casa». Usa-se sempre que cozinhas essa receita, também ao descontar o plano.';

  @override
  String learnedPerRecipe(String amount) {
    return '$amount por receita';
  }

  @override
  String get learnedCounting => 'Como contas';

  @override
  String get learnedCountingSub =>
      'O que escolheste em «Contar em» na lista de compras.';

  @override
  String get learnedZones => 'Onde o guardas';

  @override
  String get learnedZonesSub =>
      'Os produtos que mudaste de sítio. Da próxima vez vão para lá (as caixas e pratos não contam).';

  @override
  String get learnedExpiry => 'Quanto te duram';

  @override
  String get learnedExpirySub =>
      'O que duram os produtos quando corrigiste a data, contando desde que entram em casa.';

  @override
  String learnedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get learnedEmpty =>
      'Ainda não aprendeu nada. Quando mudares uma embalagem na lista ou corrigires o que sai da despensa ao cozinhar, aparece aqui.';

  @override
  String packsForStore(String store) {
    return 'No $store';
  }

  @override
  String get hhPacksShort => 'Grão 570 g, leite 1 L…';

  @override
  String get captureToNote => 'Nota';

  @override
  String get captureHintNote => 'O que te vier à cabeça';

  @override
  String get inboxTitle => 'Para arrumar';

  @override
  String get inboxHint =>
      'O que apontaste com o +. Toca para passar às compras, fazer tarefa ou receber um aviso.';

  @override
  String get inboxEmptyTitle => 'Nada para arrumar';

  @override
  String get inboxEmptyHint =>
      'Aponta qualquer coisa com o + e decide depois o que é.';

  @override
  String get inboxToShopping => 'Para as compras';

  @override
  String get inboxToTask => 'Fazer tarefa';

  @override
  String get inboxRemind => 'Avisar-me…';

  @override
  String get inboxDone => 'Já está (apagar)';

  @override
  String get inboxToShoppingDone => 'Passado para as compras';

  @override
  String get inboxToTaskDone => 'Já é uma tarefa';

  @override
  String inboxPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coisas para arrumar',
      one: '1 coisa para arrumar',
    );
    return '$_temp0';
  }

  @override
  String get inboxPendingSub => 'O que apontaste com o +';

  @override
  String get remNoteBody => 'Apontaste isto para agora.';

  @override
  String planEveryMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'De $months em $months meses',
      one: 'Todos os meses',
    );
    return '$_temp0';
  }

  @override
  String planEveryYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'De $years em $years anos',
      one: 'Todos os anos',
    );
    return '$_temp0';
  }

  @override
  String maintPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'fridge': 'Limpar o frigorífico',
      'washer': 'Limpar a máquina de lavar',
      'filters': 'Limpar os filtros',
      'oven': 'Limpar o forno',
      'mattress': 'Virar o colchão',
      'curtains': 'Lavar as cortinas',
      'boiler': 'Revisão da caldeira',
      'other': 'Inspeção do carro',
    });
    return '$_temp0';
  }

  @override
  String get tskMaintTitle => 'Manutenção da casa';

  @override
  String get tskMaintHint =>
      'O que volta de poucos em poucos meses. Lembramos-te quando chegar a altura.';

  @override
  String get tskMaintSuggest => 'Adicionar com um toque';

  @override
  String tskMaintNext(String date) {
    return 'Previsto a $date';
  }

  @override
  String get tskMaintAsk => 'Quando o fizeste pela última vez?';

  @override
  String get tskMaintDueNow => 'Está na altura';

  @override
  String get tskMaintDueNowSub => 'Vai aparecer hoje nas tuas tarefas';

  @override
  String get tskMaintRecent => 'Fiz há pouco';

  @override
  String tskMaintRecentSub(String when) {
    return 'Volta a $when';
  }

  @override
  String get tskMaintAdded => 'Adicionada à manutenção';

  @override
  String get tskMaintHide => 'Ocultar sugestões';

  @override
  String tskMaintMore(int count) {
    return 'Ver mais $count';
  }

  @override
  String get pcDiaryTitle => 'Registar no meu diário';

  @override
  String pcDiarySub(int kcal) {
    return '1 dose · $kcal kcal, na refeição de agora';
  }

  @override
  String get pcDiaryOnly => 'Registar no diário';

  @override
  String get pcSummaryDiary => 'Registado no teu diário';

  @override
  String get hhLookTitle => 'Estilo';

  @override
  String hhLookName(String look) {
    String _temp0 = intl.Intl.selectLogic(look, {
      'calida': 'Cozinha acolhedora',
      'other': 'Clássico',
    });
    return '$_temp0';
  }

  @override
  String warmMinutes(int n) {
    return '$n min';
  }

  @override
  String warmServings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n doses',
      one: '1 dose',
    );
    return '$_temp0';
  }

  @override
  String get warmCookNow => 'Cozinhar agora';

  @override
  String get warmSeePlan => 'Ver o plano';

  @override
  String get warmToBuy => 'Para comprar';

  @override
  String get warmUseUp => 'Gasta já';

  @override
  String get warmTasks => 'Tarefas pendentes';

  @override
  String warmDoneToday(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n feitas hoje',
      one: '1 feita hoje',
    );
    return '$_temp0';
  }

  @override
  String get warmNothingPlanned => 'Ainda sem plano';

  @override
  String get gsTitle => 'Pesquisar';

  @override
  String get gsHint => 'Receitas, produtos, tarefas…';

  @override
  String get gsTip =>
      'Pesquisa na lista, no que tens em casa, nas receitas e nas tarefas.';

  @override
  String get gsClear => 'Limpar';

  @override
  String gsSection(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'shopping': 'Na lista',
      'pantry': 'Em casa',
      'recipe': 'Receitas',
      'other': 'Tarefas',
    });
    return '$_temp0';
  }

  @override
  String gsNothing(String q) {
    return 'Nada com «$q».';
  }

  @override
  String gsAddToList(String q) {
    return 'Adicionar «$q» à lista';
  }

  @override
  String gsAdded(String q) {
    return '«$q» está na lista';
  }

  @override
  String get gsAddFailed => 'Não foi possível adicionar. Tenta outra vez.';

  @override
  String get gsBought => 'no carrinho';

  @override
  String wToBuy(int n) {
    return '$n para comprar';
  }

  @override
  String wTasks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tarefas pendentes',
      one: '1 tarefa pendente',
    );
    return '$_temp0';
  }

  @override
  String get wsTitle => 'A tua semana em casa';

  @override
  String get wsClose => 'Fechar resumo';

  @override
  String get wsMeals => 'refeições em casa';

  @override
  String get wsSpent => 'em talões';

  @override
  String get wsRescued => 'aproveitado a tempo';

  @override
  String get wsTasks => 'tarefas feitas';

  @override
  String wsThrownLess(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Deitaram fora menos $n coisas do que na semana passada.',
      one: 'Deitaram fora menos 1 coisa do que na semana passada.',
    );
    return '$_temp0';
  }

  @override
  String get wsNothingThrown => 'Esta semana não se deitou nada fora.';

  @override
  String wsThrown(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Deitaram-se fora $n coisas.',
      one: 'Deitou-se fora 1 coisa.',
    );
    return '$_temp0';
  }

  @override
  String get colTitle => 'A minha coleção';

  @override
  String colIntro(int won, int total) {
    return 'Tens $won de $total. Cada semana da casa completa (6 de 7 dias em dia) aproxima-vos de uma ilustração nova.';
  }

  @override
  String colWon(int n) {
    return 'Ganha com $n semanas completas';
  }

  @override
  String colLocked(int n, int left) {
    return 'Com $n semanas completas. Faltam $left.';
  }

  @override
  String colDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n semanas',
      one: '1 semana',
    );
    return '$_temp0';
  }

  @override
  String get colWonShort => 'Ganha';

  @override
  String colMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Faltam $n semanas',
      one: 'Falta 1 semana',
    );
    return '$_temp0';
  }

  @override
  String get wtTitle => 'O teu peso';

  @override
  String get wtEmpty => 'Aponta-o de vez em quando e vê como muda.';

  @override
  String wtChange(String kg) {
    return '$kg kg num mês';
  }

  @override
  String get wtAdd => 'Apontar';

  @override
  String get wtDialogTitle => 'O teu peso hoje';

  @override
  String get wtInvalid => 'Escreve um peso entre 20 e 400 kg';

  @override
  String planKcalOf(int kcal, int target) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return '$kcalString de $targetString kcal';
  }

  @override
  String get planKcalHint =>
      'Calorias de uma dose do que está planeado, face ao teu objetivo diário';

  @override
  String get sxTitle => 'Despesas partilhadas';

  @override
  String get sxTile => 'Despesas partilhadas';

  @override
  String get sxTileSub => 'Quem pagou o quê e quem deve a quem';

  @override
  String get sxYou => 'Tu';

  @override
  String get sxAdd => 'Adicionar despesa';

  @override
  String get sxEmpty =>
      'Registem aqui o que cada um paga para a casa e a app diz-vos como ficar quites.';

  @override
  String get sxPending => 'Por acertar';

  @override
  String get sxEven => 'Estão quites';

  @override
  String get sxToSettle => 'Para ficarem quites';

  @override
  String sxTotal(String total, int n) {
    return '$total dividido em partes iguais por $n pessoas';
  }

  @override
  String sxOwes(String from, String amount, String to) {
    return '$from dá $amount a $to';
  }

  @override
  String get sxSettle => 'Acertar contas';

  @override
  String get sxSettleTitle => 'Acertar contas?';

  @override
  String get sxSettleBody =>
      'Façam os pagamentos acima. Todas as despesas pendentes ficam acertadas.';

  @override
  String sxPaidBy(String name, String date) {
    return 'Pagou $name · $date';
  }

  @override
  String get sxDelete => 'Apagar despesa';

  @override
  String get sxAmount => 'Valor';

  @override
  String get sxAmountInvalid => 'Escreve um valor maior que 0';

  @override
  String get sxConcept => 'Descrição';

  @override
  String get sxConceptHint => 'Compras, luz, internet…';

  @override
  String get sxDefaultConcept => 'Despesa da casa';

  @override
  String get sxWhoPaid => 'Quem pagou?';

  @override
  String get pushChannel => 'Avisos da casa';

  @override
  String get pushShoppingTitle => 'Vai às compras';

  @override
  String pushShoppingBody(String who) {
    return '$who vai ao supermercado. Falta alguma coisa? Adiciona à lista.';
  }

  @override
  String get pushTaskTitle => 'Tens uma tarefa nova';

  @override
  String pushTaskBody(String who, String task) {
    return '$who deu-te: $task';
  }

  @override
  String get pushShopAction => 'Avisar a casa de que vais às compras';

  @override
  String get pushShopSent => 'Avisado. O que adicionarem aparece na lista.';

  @override
  String get pushShopNobody => 'Mais ninguém em casa tem os avisos ativados.';

  @override
  String get pushNotReady => 'Os avisos ainda não estão ativados.';

  @override
  String get pushShopFailed => 'Não foi possível avisar. Tenta outra vez.';

  @override
  String get kindReady => 'Pronto a comer';

  @override
  String get kindFromFreezer => 'Do congelador';

  @override
  String get kindNoCook => 'Sem cozinhar';

  @override
  String get kindSeeRecipe => 'Ver receita';

  @override
  String get kindNow => 'Agora';

  @override
  String get kindDone => 'Feito';

  @override
  String get kindNoCookSwitch => 'Não é preciso cozinhar';

  @override
  String get kindNoCookSwitchSub =>
      'Como um café ou um iogurte: não aparece no modo cozinha nem na cozinha em lote.';

  @override
  String get ncAction => 'Hoje não me apetece';

  @override
  String get ncTitle => 'O que te apetece então?';

  @override
  String get ncBody =>
      'Isto é o que já tens pronto. A receita de hoje passa para o próximo dia livre da semana.';

  @override
  String get ncDishes => 'Já feito em casa';

  @override
  String get ncFrozen => 'No congelador, tem de descongelar';

  @override
  String get ncFridge => 'No frigorífico';

  @override
  String get ncReady => 'Os teus pratos prontos';

  @override
  String get ncAtHome => 'Tens em casa';

  @override
  String get ncNotAtHome => 'Já não há em casa';

  @override
  String get ncQuick => 'Algo rápido';

  @override
  String get ncNothing =>
      'Não há sobras, pratos prontos nem receitas rápidas. Os pratos prontos que guardares no plano aparecem aqui.';

  @override
  String get ncOut => 'Hoje comemos fora';

  @override
  String get ncDoneNoMove => 'Feito, hoje não se cozinha.';

  @override
  String ncDoneMoved(String title, String day) {
    return 'Feito. $title passa para $day.';
  }

  @override
  String get recUsual => 'As do costume';

  @override
  String get apTitle => 'Pôr no plano';

  @override
  String get apDay => 'Dia';

  @override
  String get apMeal => 'Refeição';

  @override
  String get apToday => 'Hoje';

  @override
  String get apTomorrow => 'Amanhã';

  @override
  String get apAdd => 'Adicionar ao plano';

  @override
  String apDone(String meal, String day) {
    return 'Adicionada a $meal de $day.';
  }

  @override
  String get recReadyMeals => 'Os teus pratos prontos';

  @override
  String get recReadyRemove => 'Tirar dos teus pratos prontos';

  @override
  String get rlTitle => 'Guardo nos teus pratos prontos?';

  @override
  String get rlBody =>
      'Compraste isto já feito. Se guardares, proponho-o nos dias em que não te apetecer cozinhar.';

  @override
  String get rlYes => 'Guardar';

  @override
  String get rlNo => 'Agora não';

  @override
  String get pgStepRecipes => 'A ver as tuas receitas e o que tens em casa…';

  @override
  String get pgStepWeek => 'A distribuir as refeições da semana…';

  @override
  String get pgStepShopping => 'A preparar a lista de compras…';

  @override
  String pgEmpty(int count, String meals) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count refeições ficaram vazias',
      one: '1 refeição ficou vazia',
    );
    return '$_temp0 porque faltam receitas de $meals.';
  }

  @override
  String get pgEmptyAction => 'Ideias';

  @override
  String warmOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atrasadas',
      one: '1 atrasada',
    );
    return '$_temp0';
  }

  @override
  String get hiTitle => 'Ficha da casa';

  @override
  String get hiTile => 'Ficha da casa';

  @override
  String get hiTileSub => 'Wi-Fi, contactos úteis e garantias';

  @override
  String get hiIntro =>
      'O que todos em casa precisam de ter à mão. Visível para toda a casa.';

  @override
  String get hiWifi => 'Wi-Fi';

  @override
  String get hiContacts => 'Contactos';

  @override
  String get hiAppliances => 'Eletrodomésticos';

  @override
  String get hiNotes => 'Notas';

  @override
  String get hiAdd => 'Adicionar';

  @override
  String get hiEdit => 'Editar';

  @override
  String get hiDelete => 'Apagar';

  @override
  String get hiSave => 'Guardar';

  @override
  String get hiDeleted => 'Apagado';

  @override
  String get hiCopied => 'Copiado';

  @override
  String get hiCopy => 'Copiar';

  @override
  String get hiCopyKey => 'Copiar palavra-passe';

  @override
  String get hiShareWifi => 'Partilhar o Wi-Fi com uma visita';

  @override
  String get hiCall => 'Ligar';

  @override
  String get hiWifiNetwork => 'Rede';

  @override
  String get hiWifiKey => 'Palavra-passe';

  @override
  String get hiFieldWho => 'Quem (senhorio, canalizador…)';

  @override
  String get hiFieldAppliance => 'Eletrodoméstico';

  @override
  String get hiFieldTitle => 'Título';

  @override
  String get hiFieldModel => 'Marca, modelo ou onde está a fatura';

  @override
  String get hiFieldNote => 'Nota';

  @override
  String get hiFieldPhone => 'Telefone';

  @override
  String get hiFieldWarranty => 'Garantia até…';

  @override
  String hiWarrantyUntil(String date) {
    return 'Garantia até $date';
  }

  @override
  String hiWarrantyExpired(String date) {
    return 'A garantia acabou a $date';
  }

  @override
  String get hiSugWifi => 'Wi-Fi de casa';

  @override
  String get hiSugLandlord => 'Senhorio';

  @override
  String get hiSugPlumber => 'Canalizador';

  @override
  String get hiSugInsurance => 'Seguro da casa';

  @override
  String get hiSugBuilding => 'Condomínio';

  @override
  String get hiSugWasher => 'Máquina de lavar';

  @override
  String get hiSugFridge => 'Frigorífico';

  @override
  String get hiSugBoiler => 'Caldeira';

  @override
  String get hiSugBins => 'Dias do lixo e reciclagem';

  @override
  String get dxTile => 'Descarregar os meus dados';

  @override
  String get dxTileSub =>
      'Receitas, despensa, plano, compras e mais num ficheiro';

  @override
  String get dxWorking => 'A preparar os teus dados…';

  @override
  String get dxError => 'Não foi possível descarregar os teus dados';

  @override
  String get fsFacts => 'Curiosidades';

  @override
  String get stTabMoney => 'Dinheiro';

  @override
  String get stTabKitchen => 'Cozinha';

  @override
  String get fsSecMoney => 'Dinheiro e compras';

  @override
  String get fsSecKitchen => 'Cozinha e despensa';

  @override
  String get fsSecHome => 'Casa';

  @override
  String get fsSecYou => 'Tu';

  @override
  String get fsSecYouNote => 'Só tu vês isto';

  @override
  String get fsFactBoughtCaption => 'Comprados este mês';

  @override
  String fsFactStoreShare(int count) {
    return '$count em cada 10 talões';
  }

  @override
  String get fsFactShopDay => 'O teu dia de ir às compras';

  @override
  String fsFactRecord(String place) {
    return 'Talão recorde · $place';
  }

  @override
  String fsFactTopRecipe(int count) {
    return 'O que mais comem · $count vezes';
  }

  @override
  String get fsFactRescued => 'Salvos antes de expirar este mês';

  @override
  String fsFactStreak(int best) {
    return 'Dias seguidos · o teu recorde: $best';
  }

  @override
  String fsDayPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'De manhã',
      'afternoon': 'À tarde',
      'other': 'À noite',
    });
    return '$_temp0';
  }

  @override
  String fsFactDayPart(int count) {
    return '$count em cada 10 tarefas';
  }

  @override
  String get fsFactDistinct => 'Produtos diferentes em 6 meses';

  @override
  String get fsFactKcal => 'Kcal por dia em média';

  @override
  String fsFactWeight(String date) {
    return 'Desde $date';
  }

  @override
  String get fsByStore => 'Por supermercado';

  @override
  String fsByStoreFooter(String avg, int count) {
    return 'Talão médio $avg · $count talões em 6 meses';
  }

  @override
  String get fsShopDays => 'Que dia fazes compras';

  @override
  String get fsShopDaysFooter => 'Talões por dia da semana, 6 meses';

  @override
  String get fsPrices => 'Preços que mudam';

  @override
  String get fsPricesFooter => 'Mesma loja, da primeira à última compra';

  @override
  String fsPriceSince(String before, String now, String date) {
    return '$before → $now · desde $date';
  }

  @override
  String get fsCheaper => 'Onde sai mais barato';

  @override
  String fsCheaperRow(
    String cheapStore,
    String cheap,
    String dearStore,
    String dear,
  ) {
    return '$cheapStore $cheap · $dearStore $dear';
  }

  @override
  String get fsCheaperFooter => 'Último preço em cada loja';

  @override
  String get fsBoughtMonth => 'Já compraste este mês';

  @override
  String get fsBoughtFooter => 'Unidades nos teus talões';

  @override
  String get fsTopRecipes => 'O que mais comem';

  @override
  String fsTopRecipesFooter(int now, int before) {
    return 'Pratos diferentes: $now este mês, $before no anterior';
  }

  @override
  String get fsTopRecipesEmpty =>
      'Planeia refeições e verás os vossos pratos estrela.';

  @override
  String get fsWaste => 'Aproveitado e deitado fora';

  @override
  String get fsRescued => 'Aproveitado';

  @override
  String get fsThrown => 'Deitado fora';

  @override
  String fsMostThrown(String list) {
    return 'O que mais se deita fora: $list';
  }

  @override
  String get fsWasteFooter =>
      'Aproveitado: usado quando estava quase a expirar';

  @override
  String get fsTaskTop => 'As tarefas mais feitas';

  @override
  String get fsTaskTopFooter => 'Vezes nos últimos 3 meses';

  @override
  String get fsTaskWhen => 'Quando se fazem as tarefas';

  @override
  String get fsMorning => 'Manhã';

  @override
  String get fsAfternoon => 'Tarde';

  @override
  String get fsNight => 'Noite';

  @override
  String fsTaskWhenFooter(String day) {
    return 'O dia em que mais se faz: $day';
  }

  @override
  String get fsActivity => 'A tua atividade';

  @override
  String get fsActivityFooter =>
      'Tarefas feitas e refeições registadas, 12 semanas';

  @override
  String fsActivityA11y(int days, int weeks) {
    return '$days dias com atividade em $weeks semanas';
  }

  @override
  String get fsStreakNow => 'Série';

  @override
  String get fsStreakBest => 'Melhor série';

  @override
  String get fsDaysActive => 'Dias ativos';

  @override
  String fsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get fsKcal => 'As tuas calorias';

  @override
  String get fsKcalFooter => 'Últimos 30 dias';

  @override
  String get fsKcalAvg => 'Média';

  @override
  String get fsKcalLogged => 'Registados';

  @override
  String get fsKcalOnTarget => 'No objetivo';

  @override
  String get fsGoal => 'Objetivo';

  @override
  String fsMacros(int p, int c, int f) {
    return 'Proteína $p % · Hidratos $c % · Gordura $f %';
  }

  @override
  String fsTopFoods(String list) {
    return 'O que mais registas: $list';
  }

  @override
  String get fsWeight => 'O teu peso';

  @override
  String fsWeightChange(String change, String date) {
    return '$change desde $date';
  }

  @override
  String get tskSplitTitle => 'Divisão da semana';

  @override
  String get tskSplitBalanced => 'Equilibrado';

  @override
  String get tskSplitUneven => 'Um pouco desigual';

  @override
  String tskSplitCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas',
      one: '1 tarefa',
    );
    return '$name · $_temp0';
  }

  @override
  String tskDoneOf(int done, int total) {
    return '$done de $total feitas';
  }

  @override
  String tskMaintInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Daqui a $days dias',
      one: 'É amanhã',
      zero: 'É hoje',
    );
    return '$_temp0';
  }

  @override
  String get warmInList => 'na lista';

  @override
  String get warmAllDone => 'tudo em dia';

  @override
  String get warmTapToPlan => 'Toca para planear';

  @override
  String get hhOwnStores => 'As tuas lojas de bairro';

  @override
  String get hhOwnStoresHint =>
      'Frutaria, talho, mercado… Se digitalizares um talão de uma loja nova, adiciona-se sozinha.';

  @override
  String get hhOwnStoreName => 'Nome (p. ex. Frutaria Maria)';

  @override
  String get hhOwnStoreAdd => 'Adicionar';

  @override
  String get lsTitle => 'Ficha da loja';

  @override
  String get lsAddress => 'Morada';

  @override
  String get lsFindAddress => 'Procurar morada';

  @override
  String get lsHere => 'Estou aqui';

  @override
  String get lsOpenMaps => 'Ver no Maps';

  @override
  String get lsPhoto => 'Foto da loja';

  @override
  String get lsPhotoAdd => 'Adicionar foto';

  @override
  String get lsPhotoChange => 'Mudar foto';

  @override
  String get lsPhotoRemove => 'Remover foto';

  @override
  String get lsShared => 'Mostrar a quem procurar supermercados perto';

  @override
  String get lsSharedHint =>
      'Vê-se o nome e onde fica, nunca quem a adicionou. Se partilhares preços, os seus talões ajudam outras pessoas (sempre anónimos).';

  @override
  String get lsOnMap => 'No mapa';

  @override
  String get lsNoPlace => 'Ainda sem localização';

  @override
  String get lsNotFound => 'Não encontrámos essa morada';

  @override
  String get lsRemove => 'Remover loja';

  @override
  String stkNewStore(String name) {
    return '«$name» adicionada às tuas lojas';
  }

  @override
  String get hhSharePrices => 'Partilhar preços dos meus talões';

  @override
  String get hhSharePricesHint =>
      'Ajuda todos a terem preços atualizados, também das lojas de bairro. É anónimo: só se usa a média quando 3 ou mais casas compram o mesmo.';

  @override
  String get stEditName => 'Mudar o teu nome';

  @override
  String get stNameHint => 'É assim que a tua casa te vê';

  @override
  String get stNameSaved => 'Nome guardado';

  @override
  String get stSecApp => 'A app';

  @override
  String get stSecAlerts => 'Avisos';

  @override
  String get stSecHome => 'A tua casa';

  @override
  String get stSecData => 'Os teus dados';

  @override
  String get stSecAccount => 'Conta';

  @override
  String get stSecHelp => 'Ajuda';

  @override
  String get stLanguage => 'Idioma';

  @override
  String get stLanguageAuto => 'O do telemóvel';

  @override
  String get stSupport => 'Escrever ao suporte';

  @override
  String get stSupportSub => 'Dúvidas, erros ou ideias';

  @override
  String get stPersonalTitle => 'A tua alimentação';

  @override
  String get stPrivacy => 'Privacidade';

  @override
  String get stPrivacySub => 'Que dados a app guarda e para quê';

  @override
  String get stTerms => 'Termos de utilização';

  @override
  String get stTermsSub => 'As regras para usar o PrezHome e o Pro';

  @override
  String stkCartLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produtos do carrinho não estão no talão',
      one: '1 produto do carrinho não está no talão',
    );
    return '$_temp0';
  }

  @override
  String get stkCartLeftHint => 'Talvez venham com outro nome.';

  @override
  String get stkCartLeftDrop => 'Já vinham no talão';

  @override
  String get stkCartLeftSave => 'Guardá-los também';

  @override
  String get stkCartLeftKeep => 'Deixá-los';

  @override
  String get hwTitle => 'Semana da casa';

  @override
  String hwDaysDone(int n) {
    return '$n de 7';
  }

  @override
  String get hwTodayDone => 'Hoje já conta. Com 6 dias a semana fica completa.';

  @override
  String get hwTodayPending => 'Risca uma tarefa ou regista uma refeição hoje.';

  @override
  String get hwComplete => 'Semana completa! Vê a tua coleção.';

  @override
  String get aisleFruitVeg => 'Frutas e legumes';

  @override
  String get aisleMeatFish => 'Carne e peixe';

  @override
  String get aisleDairy => 'Laticínios';

  @override
  String get aisleReady => 'Pratos prontos';

  @override
  String get aisleBakery => 'Padaria';

  @override
  String get aisleFrozen => 'Congelados';

  @override
  String get aisleTins => 'Conservas';

  @override
  String get aislePastaCereal => 'Massas e cereais';

  @override
  String get aisleSweets => 'Doces e snacks';

  @override
  String get aisleDrinks => 'Bebidas';

  @override
  String get aisleHygiene => 'Higiene';

  @override
  String get aisleCleaning => 'Limpeza e casa';

  @override
  String get aisleSpices => 'Condimentos';

  @override
  String get aisleOther => 'Sem categoria';

  @override
  String zoneItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produtos',
      one: '1 produto',
    );
    return '$_temp0';
  }

  @override
  String get bpToFreezer => 'Para o congelador';

  @override
  String get bpToFridge => 'Para o frigorífico';

  @override
  String get bpSameDay => 'Fazes no próprio dia';

  @override
  String get bpTodayShort => 'hoje';

  @override
  String bpFreshLine(String days, int minutes) {
    return '$days · $minutes min';
  }

  @override
  String get keepFreezer => 'Congelador';

  @override
  String get keepFridge => 'Frigorífico';

  @override
  String get keepFresh => 'Na hora';

  @override
  String get keepCardTitle => 'Para cozinhar em lote';

  @override
  String get keepChange => 'Mudar';

  @override
  String get keepSheetTitle => 'Onde vai cada parte';

  @override
  String get keepSheetHint =>
      'O que escolheres aqui é usado ao distribuir as marmitas.';

  @override
  String keepFreezesBetter(String part) {
    return '$part (melhora)';
  }

  @override
  String keepFridgeOnly(String part, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias',
      one: '1 dia',
    );
    return '$part ($_temp0)';
  }

  @override
  String keepFreshPart(String part, int minutes) {
    return '$part ($minutes min)';
  }

  @override
  String get keepTipPotato =>
      'A batata fica farinhenta ao congelar: junta-a ao reaquecer.';

  @override
  String get keepTipBoiledEgg =>
      'O ovo cozido fica borrachento: põe-no ao servir.';

  @override
  String get keepTipCreamSauce =>
      'As natas ou o iogurte podem talhar: mexe ao aquecer.';

  @override
  String get keepTipMayo => 'Com maionese não se congela.';

  @override
  String get keepTipCrispy =>
      'Os fritos perdem o estaladiço: frita-os no próprio dia.';

  @override
  String get keepTipRawVeg =>
      'O que vai cru, no próprio dia para ficar fresco.';

  @override
  String get keepTipPasta => 'Coze a massa enquanto o resto aquece.';

  @override
  String get keepTipRice =>
      'O arroz cozido aguenta um dia no frigorífico: prepara-o enquanto o resto aquece.';

  @override
  String get kindFromTaper => 'Da marmita';

  @override
  String homeMakeFresh(String part, int minutes) {
    return 'Faz $part ($minutes min)';
  }

  @override
  String thawRateLine(String name) {
    return '$name descongelado: que tal estava?';
  }

  @override
  String thawRateTitle(String name) {
    return '$name: que tal estava?';
  }

  @override
  String get thawRateHint =>
      'Era do congelador. Com a tua resposta, o próximo lote guarda-o onde fica melhor.';

  @override
  String get thawRateGood => 'Bom, como acabado de fazer';

  @override
  String get thawRateBad => 'Assim-assim, melhor não congelar';

  @override
  String thawRateSaved(String name) {
    return 'Feito: $name vai para o frigorífico.';
  }

  @override
  String get planStarterRecipes => 'Começar com receitas caseiras';

  @override
  String get shopPlanEmpty =>
      'O plano não tem refeições para os próximos dias. Faz o plano em Refeições e a lista enche-se sozinha.';

  @override
  String stkFromList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Da tua lista: $count produtos',
      one: 'Da tua lista: 1 produto',
    );
    return '$_temp0';
  }

  @override
  String get stkFromListHint =>
      'São riscados da lista ao guardar. Desmarca o que quiseres manter.';

  @override
  String stkFromListLeft(String qty) {
    return 'Ficam $qty na lista';
  }

  @override
  String get stkPackSize => 'Tamanho';

  @override
  String get stkPackSizeHint =>
      'Ex.: 500 g ou 1,5 L. Vou lembrar-me da próxima vez';

  @override
  String get rdAddIngredients => 'Adicionar ingredientes';

  @override
  String get hhSecHouse => 'A casa';

  @override
  String get hhSecNumbers => 'Dinheiro e números';

  @override
  String get hhSecPrices => 'Preços';

  @override
  String get stSecForYou => 'Para ti';

  @override
  String get stSecLook => 'Aspeto';

  @override
  String get cmDoneTitle => 'Para a mesa!';

  @override
  String cmDoneSub(int steps, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps passos',
      one: '1 passo',
    );
    return '$_temp0 em $minutes min';
  }

  @override
  String get cmDoneSave => 'Registar e atualizar a despensa';

  @override
  String get cmDoneLater => 'Agora não';

  @override
  String get cmFinish => 'Terminar';

  @override
  String get swSaveWeek => 'Guardar esta semana';

  @override
  String get swSavedWeeks => 'Semanas guardadas';

  @override
  String swDefaultName(String date) {
    return 'Semana de $date';
  }

  @override
  String get swNameHint => 'Ex.: Semana de inverno';

  @override
  String swSaved(String name) {
    return '«$name» guardada. Está em ⋯ > Semanas guardadas.';
  }

  @override
  String get swEmpty =>
      'Ainda não guardaste nenhuma. Quando gostares de uma semana: ⋯ > Guardar esta semana.';

  @override
  String get swPickHint =>
      'Toca numa para a pôr nesta semana. Depois muda à mão o que quiseres.';

  @override
  String swMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count refeições',
      one: '1 refeição',
    );
    return '$_temp0';
  }

  @override
  String swApplyTitle(String name) {
    return 'Pôr «$name»';
  }

  @override
  String get swApplyHint =>
      'Esta semana já tem refeições. Preenches só os espaços vazios ou substituis tudo? As refeições que se repetem ficam.';

  @override
  String get swFillEmpty => 'Só os vazios';

  @override
  String get swReplace => 'Substituir';

  @override
  String get swNothingToAdd => 'Não havia espaços livres nessa semana.';

  @override
  String get phPortion => 'Quanto comeste?';

  @override
  String recAutoName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'winter': 'De inverno',
      'summer': 'De verão',
      'spoon': 'De colher',
      'beef': 'Com vitela',
      'chicken': 'Com frango',
      'pork': 'Com porco',
      'fish': 'Peixe e marisco',
      'legumes': 'Leguminosas',
      'pasta': 'Massa',
      'rice': 'Arrozes',
      'oven': 'No forno',
      'airfryer': 'Na airfryer',
      'other': 'Outras',
    });
    return '$_temp0';
  }

  @override
  String get recAutoTag => 'Automática';

  @override
  String get recYourBook => 'O teu livro de receitas';

  @override
  String get recViewList => 'Lista';

  @override
  String get recViewPhotos => 'Fotos';

  @override
  String get recSortUsual => 'As que mais fazem';

  @override
  String get recFilterTitle => 'Filtrar receitas';

  @override
  String get recFilterDone => 'Feito';

  @override
  String get recOrganize => 'Organizar';

  @override
  String get recOrganizeTitle => 'Organizar receitas';

  @override
  String get recOrganizeHint =>
      'Arrasta para mudar a ordem e esconde o que não usas. É igual para toda a casa.';

  @override
  String get recOrganizeAutoHint =>
      'As automáticas enchem-se sozinhas. Para escolheres tu, torna-a tua a partir do menu.';

  @override
  String recSecOwnSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receitas',
      one: '1 receita',
    );
    return '$_temp0 · tua';
  }

  @override
  String recSecAutoSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receitas',
      one: '1 receita',
    );
    return 'Automática · $_temp0';
  }

  @override
  String get recSecOutOfSeason => 'Automática · fora de época';

  @override
  String recSuggestText(int count, String name) {
    return 'Tens $count receitas que encaixam em «$name». Juntamo-las numa secção tua?';
  }

  @override
  String get recSuggestCreate => 'Criar secção';

  @override
  String get recSuggestLater => 'Agora não';

  @override
  String get recNewSection => 'Nova secção';

  @override
  String get recSectionNameHint => 'Receitas da avó, Cozidos…';

  @override
  String get recSectionName => 'Nome da secção';

  @override
  String get recSaveIn => 'Guardar em…';

  @override
  String get recSaveInHint => 'Pode estar em várias ao mesmo tempo.';

  @override
  String get recSaveInNone =>
      'Ainda não tens secções tuas. Cria a primeira, por exemplo «Receitas da avó».';

  @override
  String recAlsoAuto(String names) {
    return 'Já aparece em: $names.';
  }

  @override
  String get recDone => 'Feito';

  @override
  String get recSecRename => 'Mudar o nome';

  @override
  String get recSecAddRecipes => 'Adicionar receitas';

  @override
  String get recSecPlan => 'Planear com estas';

  @override
  String get recSecMakeOwn => 'Torná-la minha';

  @override
  String get recSecHide => 'Esconder secção';

  @override
  String get recSecDelete => 'Apagar secção';

  @override
  String recSecDeleteConfirm(String name) {
    return 'Apagar a secção «$name»? As receitas ficam.';
  }

  @override
  String recSecRemoveFrom(String name) {
    return 'Tirar de «$name»';
  }

  @override
  String get recSecEmpty =>
      'Ainda não tem receitas. Adiciona-as aqui ou em cada receita com «Guardar em…».';

  @override
  String recPickTitle(String name) {
    return 'Adicionar a «$name»';
  }

  @override
  String recPickSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardar $count receitas',
      one: 'Guardar 1 receita',
      zero: 'Guardar',
    );
    return '$_temp0';
  }

  @override
  String recPlanFocusTitle(String name) {
    return 'Refazer o plano dando prioridade a «$name»?';
  }

  @override
  String get recPlanFocusBody =>
      'Escolhes por quanto tempo e o plano usa sobretudo estas receitas. As outras preenchem o resto.';

  @override
  String get recPlanFocusGo => 'Escolher datas';

  @override
  String planFocusOn(String name) {
    return 'Com prioridade para «$name»';
  }

  @override
  String get recShowSection => 'Mostrar';

  @override
  String get recHideSection => 'Esconder';

  @override
  String get recSecMenu => 'Opções da secção';

  @override
  String get ppTitle => 'Foto do frigorífico';

  @override
  String get ppMenu => 'Foto do frigorífico ou da despensa';

  @override
  String get ppMenuHint => 'Revês antes de guardar';

  @override
  String get ppStartTitle => 'Tira uma foto ao frigorífico ou à despensa';

  @override
  String get ppStartSub =>
      'Sai uma lista do que se vê. Escolhes o que guardar, quantos e onde.';

  @override
  String get ppLooking => 'A ver o que há…';

  @override
  String get ppCantRead => 'Não foi possível ler a foto';

  @override
  String get ppSaveError => 'Não foi possível guardar';

  @override
  String get ppReview => 'Revê o que se vê';

  @override
  String get ppReviewSub =>
      'Pode faltar algo ou haver um nome errado, e as datas são aproximadas.';

  @override
  String get ppPlace => 'A foto é do/da';

  @override
  String get ppNothing => 'Nenhum produto reconhecido. Adiciona-os à mão.';

  @override
  String get ppAddRow => 'Adicionar produto';

  @override
  String get ppChangeZone => 'Mudar onde se guarda';

  @override
  String get ppChangeDate => 'Mudar a data';

  @override
  String get ppNoDate => 'Sem data';

  @override
  String get ppHave => 'Já tens';

  @override
  String get ppName => 'Produto';

  @override
  String get ppLess => 'Menos um';

  @override
  String get ppMore => 'Mais um';

  @override
  String ppExpires(String date) {
    return 'até $date';
  }

  @override
  String ppBestBefore(String date) {
    return 'congelado, até $date';
  }

  @override
  String ppSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardar $count produtos em casa',
      one: 'Guardar 1 produto em casa',
    );
    return '$_temp0';
  }

  @override
  String ppAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produtos guardados',
      one: '1 produto guardado',
    );
    return '$_temp0';
  }

  @override
  String get bwMenu => 'Semana equilibrada à medida';

  @override
  String get bwTitle => 'Semana equilibrada';

  @override
  String get bwExplain =>
      'Preparo esta semana com receitas novas pensadas para quem vive em casa: idade, objetivo, calorias, alergias e o que não gostam. Leguminosas, peixe e ovo distribuídos e legumes todos os dias.\n\nSubstitui as refeições desta semana (as que se repetem ficam) e refaz a lista de compras. Gasta 1 semana à medida do mês.';

  @override
  String get bwGo => 'Preparar';

  @override
  String get bwWorking =>
      'A preparar uma semana equilibrada… demora até um minuto.';

  @override
  String bwDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count refeições na tua semana',
      one: '1 refeição na tua semana',
    );
    return '$_temp0';
  }

  @override
  String get bwDoneHint =>
      'São receitas novas: só aparecem em Receitas quando as guardares na própria receita. Muda à mão a refeição que quiseres.';

  @override
  String get bwTrialHint =>
      'Receita nova da tua semana equilibrada. Ficas com ela?';

  @override
  String get bwKeep => 'Guardar';

  @override
  String get bwKept => 'Guardada nas tuas receitas';

  @override
  String get phEditFood => 'Corrigir alimento';

  @override
  String get phLess => 'Menos 10 g';

  @override
  String get phMore => 'Mais 10 g';

  @override
  String get onbMe => 'Tu';

  @override
  String onbMeNamed(String name) {
    return '$name (tu)';
  }

  @override
  String get onbMeHint => 'Toca para pôr o teu nome';

  @override
  String get onbAddPerson => 'Adicionar alguém';

  @override
  String get onbPersonName => 'Nome';

  @override
  String get onbYourName => 'O teu nome';

  @override
  String get onbRemovePerson => 'Remover';

  @override
  String get onbBornIn => 'Quando nasceu?';

  @override
  String ageGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Bebé (menos de 3 anos)',
      'child': 'Criança (3 a 12)',
      'teen': 'Adolescente',
      'other': 'Adulto',
    });
    return '$_temp0';
  }

  @override
  String ageGroupShort(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Bebé',
      'child': 'Criança',
      'teen': 'Adolescente',
      'other': 'Adulto',
    });
    return '$_temp0';
  }

  @override
  String ageMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '1 mês',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anos',
      one: '1 ano',
    );
    return '$_temp0';
  }

  @override
  String get onbYou => 'Tu';

  @override
  String get onbNewPerson => 'Mais alguém em casa';

  @override
  String get onbAgeTitle => 'Idade';

  @override
  String ageGroupRange(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Até 3 anos',
      'child': 'Dos 3 aos 12',
      'teen': 'Dos 12 aos 17',
      'other': '18 ou mais',
    });
    return '$_temp0';
  }

  @override
  String get onbCookTimeTitle => 'Durante a semana, para cozinhar têm';

  @override
  String get onbAppliancesTitle => 'Na cozinha há';

  @override
  String get onbSummaryEditHint => 'Toca numa linha para a mudar.';

  @override
  String get onbSumGoalsNone => 'Um pouco de tudo';

  @override
  String get onbSumGoalsSub => 'O que queres tirar da cabeça';

  @override
  String get onbSumBasicKitchen => 'Fogão e panela';

  @override
  String get onbSumFoodSub => 'O que não se come em casa';

  @override
  String get onbSumNoStores => 'Nenhum supermercado escolhido';

  @override
  String get fsTitle => 'Primeiros passos';

  @override
  String get fsSubtitle => 'O essencial para a app te ajudar desde hoje.';

  @override
  String fsProgress(int done, int total) {
    return '$done de $total';
  }

  @override
  String get fsHide => 'Ocultar';

  @override
  String get fsPlan => 'Vê a tua semana de refeições';

  @override
  String get fsPlanSub => 'Troca o que não te apetecer.';

  @override
  String get fsList => 'Revê a lista de compras';

  @override
  String get fsListSub => 'Sai sozinha do plano. Tira o que já tens.';

  @override
  String get fsPantry => 'Vê o que tens em casa';

  @override
  String get fsPantrySub => 'Aponta o que há e não compras a dobrar.';

  @override
  String get fsInvite => 'Convida quem vive contigo';

  @override
  String get fsInviteSub => 'Vão partilhar plano, lista e tarefas.';

  @override
  String get hintComidas =>
      'Aqui está a tua semana. Toca numa refeição para a trocar ou ver a receita.';

  @override
  String get hintCompra =>
      'O que riscas vai para o carrinho. Ao voltar, «Guardar em casa» e passa para Em casa.';

  @override
  String get hintTareas =>
      'Toca numa tarefa para a marcar feita. As que se repetem voltam sozinhas.';

  @override
  String get hintOk => 'Entendido';

  @override
  String get tourSkip => 'Saltar';

  @override
  String get tourNext => 'Seguinte';

  @override
  String get tourBack => 'Voltar';

  @override
  String get tourDone => 'Começar';

  @override
  String get tourHoyTitle => 'Hoje';

  @override
  String get tourHoyBody =>
      'O teu dia num relance: o que se come, o que há para fazer e o que expira em breve.';

  @override
  String get tourComidaTitle => 'Refeições';

  @override
  String get tourComidaBody =>
      'A tua semana de refeições. Toca numa para a mudar, ver a receita ou cozinhá-la passo a passo.';

  @override
  String get tourListaTitle => 'Lista de compras';

  @override
  String get tourListaBody =>
      'Sai sozinha do plano. O que marcas vai para o carrinho e, ao guardar, passa para Em casa.';

  @override
  String get tourEnCasaTitle => 'Em casa';

  @override
  String get tourEnCasaBody =>
      'O que tens, por zonas, e quando expira, para não comprares duas vezes.';

  @override
  String get tourTareasTitle => 'Casa';

  @override
  String get tourTareasBody =>
      'As tarefas e tudo da casa: animais, faturas, plantas ou o carro. O que se repete volta sozinho.';

  @override
  String get tourMasTitle => 'O botão +';

  @override
  String get tourMasBody =>
      'Para anotar o que for em qualquer ecrã: algo que falta, uma tarefa, o talão ou a foto de um prato.';

  @override
  String get tourCasaTitle => 'E quando quiseres, mais';

  @override
  String tourCasaBody(
    String home,
    String extras,
    String settings,
    String help,
  ) {
    return 'Animais, contas, plantas ou o carro ativam-se em $home > $extras. Este tour está em $settings > $help.';
  }

  @override
  String get stTour => 'Ver o tour da app';

  @override
  String get stTourSub => 'Uma volta rápida por cada separador';

  @override
  String get pqTitle => 'Pequenos';

  @override
  String get pqAgeTitle => 'Atenção à idade';

  @override
  String get pqDoctor =>
      'Guia geral baseado na AEP e na AESAN. Em caso de dúvida, pergunta ao pediatra.';

  @override
  String pqRule(String rule) {
    String _temp0 = intl.Intl.selectLogic(rule, {
      'milkOnly':
          'Até aos 6 meses, só leite (materno ou de fórmula). O pediatra dirá quando começar o resto.',
      'honey': 'Nada de mel antes de 1 ano.',
      'saltSugar': 'Sem sal nem açúcar adicionados até 1 ano.',
      'cowMilk': 'Leite de vaca ainda não como bebida (até 1 ano).',
      'leafy': 'Nem espinafres nem acelgas antes de 1 ano.',
      'bigFish':
          'Nada de espadarte, tubarão, atum-rabilho nem lúcio até aos 3 anos.',
      'bigFishLimit':
          'Espadarte, tubarão, atum-rabilho ou lúcio: no máximo 50 g por semana até aos 12 anos.',
      'nuts':
          'Frutos secos só moídos ou em pasta, nunca inteiros, até aos 5 anos.',
      'other':
          'Uvas, tomate cherry e azeitonas sempre cortados em quartos ao comprido.',
    });
    return '$_temp0';
  }

  @override
  String get pqFoodsTitle => 'Alimentos novos';

  @override
  String pqTriedCount(int n, int total) {
    return '$n de $total provados';
  }

  @override
  String get pqFoodsHint =>
      'Toca no que já provou e vês num instante o que falta.';

  @override
  String pqFoodGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'allergen': 'Alergénios',
      'veg': 'Legumes',
      'fruit': 'Fruta',
      'other': 'E ainda',
    });
    return '$_temp0';
  }

  @override
  String get pqAllergenHint => 'Um de cada vez, com uns dias entre cada novo.';

  @override
  String pqFood(String food) {
    String _temp0 = intl.Intl.selectLogic(food, {
      'egg': 'Ovo',
      'fish': 'Peixe branco',
      'gluten': 'Glúten (pão, massa)',
      'dairy': 'Iogurte natural',
      'peanut': 'Manteiga de amendoim',
      'nuts': 'Frutos secos moídos',
      'soy': 'Soja',
      'sesame': 'Sésamo (tahini)',
      'zucchini': 'Curgete',
      'carrot': 'Cenoura',
      'pumpkin': 'Abóbora',
      'broccoli': 'Brócolos',
      'potato': 'Batata',
      'greenBeans': 'Feijão-verde',
      'banana': 'Banana',
      'pear': 'Pera',
      'apple': 'Maçã',
      'avocado': 'Abacate',
      'orange': 'Laranja',
      'strawberry': 'Morangos',
      'chicken': 'Frango',
      'beef': 'Vitela',
      'lentils': 'Lentilhas',
      'chickpeas': 'Grão-de-bico',
      'rice': 'Arroz',
      'other': 'Aveia',
    });
    return '$_temp0';
  }

  @override
  String get pqBabyTitle => 'Coisas do bebé';

  @override
  String get pqBabyHint =>
      'O que acaba sem avisar. Um toque e vai para a lista.';

  @override
  String pqBabyItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'diapers': 'Fraldas',
      'wipes': 'Toalhitas',
      'formula': 'Leite de fórmula',
      'other': 'Creme da fralda',
    });
    return '$_temp0';
  }

  @override
  String get pqAddToList => 'Para a lista';

  @override
  String get pqInList => 'Na lista';

  @override
  String pqAdded(String name) {
    return '$name na lista';
  }

  @override
  String get pqOpen => 'Abrir Pequenos';

  @override
  String get stDrawings => 'Desenhos no dia a dia';

  @override
  String get stDrawingsSub =>
      'O gato e os desenhos (Hoje, Refeições, Compras, Casa). Sem eles, mais sóbria.';

  @override
  String homeDayRing(int done, int total) {
    return 'Hoje fizeste $done de $total tarefas';
  }

  @override
  String get homeDayRingToday => 'hoje';

  @override
  String get onbStyleTitle => 'Como a queres ver?';

  @override
  String get onbStyleDrawings => 'Com desenhos';

  @override
  String get onbStyleDrawingsSub => 'Hoje e compras, ilustrados';

  @override
  String get onbStyleSober => 'Sóbria';

  @override
  String get onbStyleSoberSub => 'Limpa, só o essencial';

  @override
  String get onbStyleHint => 'Podes mudar quando quiseres em Definições.';

  @override
  String get dlyTitle => 'O de cada dia';

  @override
  String get dlyTileSub =>
      'O que fazes ou tomam todos os dias: kefir, pão, café…';

  @override
  String get dlyEmpty =>
      'Aponta o que fazes ou tomam todos os dias. A app trata disso sozinha: desconta de Em casa, regista no diário e avisa-te nas compras antes de acabar.';

  @override
  String get dlyAdd => 'Adicionar';

  @override
  String get dlyNew => 'Novo';

  @override
  String get dlyName => 'O que é';

  @override
  String get dlyNameHint => 'Kefir, pão, café…';

  @override
  String get dlyMade => 'Faço eu';

  @override
  String get dlyBought => 'Compro';

  @override
  String get dlyRecipe => 'Receita';

  @override
  String get dlyRecipeNone => 'Sem receita';

  @override
  String get dlyRecipeHint =>
      'Ao marcar como feito, gasta os ingredientes de Em casa';

  @override
  String get dlySearchRecipe => 'Procurar receita';

  @override
  String get dlyEvery => 'De quanto em quanto tempo o fazes';

  @override
  String dlyEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De $count em $count dias',
      one: 'Todos os dias',
    );
    return '$_temp0';
  }

  @override
  String get dlyLess => 'Menos';

  @override
  String get dlyMore => 'Mais';

  @override
  String get dlyBatch => 'Quanto rende de cada vez';

  @override
  String get dlyUnit => 'Como contas';

  @override
  String get dlyPortion => 'Quanto toma cada pessoa por dia';

  @override
  String get dlyWho => 'Quem toma';

  @override
  String get dlyMeal => 'Quando';

  @override
  String get dlyMe => 'Eu';

  @override
  String get dlyDiary => 'Registar no meu diário';

  @override
  String get dlyDiarySub => 'Todos os dias, à sua hora';

  @override
  String get dlyKcal => 'Por toma';

  @override
  String get dlyActive => 'Ativo';

  @override
  String get dlyActiveSub => 'Desliga se parares por uns tempos';

  @override
  String get dlyPaused => 'Em pausa';

  @override
  String dlyEach(String qty) {
    return '$qty cada um';
  }

  @override
  String dlyPeople(int count) {
    return '$count pessoas';
  }

  @override
  String dlyDeleteQ(String name) {
    return 'Eliminar $name?';
  }

  @override
  String get dlyDone => 'Feito';

  @override
  String get dlyDue => 'É para fazer hoje';

  @override
  String get dlyMadeToday => 'Feito hoje';

  @override
  String dlyNext(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Daqui a $count dias',
      one: 'É amanhã',
    );
    return '$_temp0';
  }

  @override
  String dlyMadeSnack(String name) {
    return '$name: feito';
  }

  @override
  String dlyUsed(String list) {
    return 'Gasto: $list';
  }

  @override
  String dlyToFridge(String qty) {
    return '$qty para o frigorífico';
  }

  @override
  String dlyShopFor(String name) {
    return 'Para fazer $name';
  }

  @override
  String get dlyShopDaily => 'Tomam todos os dias';

  @override
  String get dlyFromRecipe => 'Faço todos os dias';

  @override
  String get xtTile => 'Mais coisas da casa';

  @override
  String get xtTileSub => 'Animais, faturas e viagens';

  @override
  String get xtTileAll => 'Escolhe que secções aparecem';

  @override
  String get xtSheetTitle => 'O que mais há em casa?';

  @override
  String get xtSheetSub => 'Liga só o que usas. Desligar não apaga nada.';

  @override
  String get xtPets => 'Animais';

  @override
  String get xtPetsSub => 'Comida, veterinário e vacinas';

  @override
  String get xtBills => 'Faturas e contratos';

  @override
  String get xtBillsSub => 'Luz, água, seguros e renovações';

  @override
  String get xtTodayLabel => 'Para a casa';

  @override
  String xtTodayMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mais $count',
      one: 'mais 1',
    );
    return '$_temp0';
  }

  @override
  String get xtDueToday => 'Hoje';

  @override
  String get xtDueTomorrow => 'Amanhã';

  @override
  String xtDueIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Em $count dias',
      one: 'Amanhã',
    );
    return '$_temp0';
  }

  @override
  String xtFoodLow(String pet) {
    return 'Comida de $pet';
  }

  @override
  String petKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'dog': 'Cão',
      'cat': 'Gato',
      'bird': 'Pássaro',
      'fish': 'Peixes',
      'rodent': 'Roedor',
      'other': 'Outro',
    });
    return '$_temp0';
  }

  @override
  String get petAdd => 'Adicionar animal';

  @override
  String petDeleteQ(String name) {
    return 'Eliminar $name?';
  }

  @override
  String get petDeleteBody => 'Os seus cuidados também são apagados.';

  @override
  String get petEmptyTitle => 'Quem mais vive em casa?';

  @override
  String get petEmptyMsg =>
      'Aponta a comida, o veterinário e as vacinas. Avisamos quando for altura.';

  @override
  String get petName => 'Nome';

  @override
  String get petBirth => 'Data de nascimento (opcional)';

  @override
  String get petFood => 'A sua comida';

  @override
  String get petFoodHint => 'Ração, latas, areia…';

  @override
  String get petFoodDays => 'Quantos dias dura uma embalagem?';

  @override
  String petFoodRunsOut(String date) {
    return 'Acaba por volta de $date';
  }

  @override
  String get petFoodOut => 'Está quase a acabar';

  @override
  String get petToShopping => 'Para as compras';

  @override
  String petAddedToShopping(String food) {
    return '$food, na lista de compras';
  }

  @override
  String get petAddFood => 'A sua comida';

  @override
  String get petAddVet => 'Veterinário';

  @override
  String get petVet => 'Veterinário';

  @override
  String get petVetName => 'Clínica ou veterinário';

  @override
  String get petCall => 'Ligar';

  @override
  String get petCareAdd => 'Cuidado';

  @override
  String careAddFor(String name) {
    return 'De que precisa $name?';
  }

  @override
  String get careHint => 'Põe as datas que o teu veterinário indicar.';

  @override
  String get careWhat => 'O que é';

  @override
  String get careRhythm => 'Repete-se';

  @override
  String get careOnce => 'Uma vez';

  @override
  String get careYear => 'Todos os anos';

  @override
  String careEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De $count em $count meses',
      one: 'Todos os meses',
    );
    return '$_temp0';
  }

  @override
  String get careNextPick => 'Quando é?';

  @override
  String careNextOn(String date) {
    return 'É a $date';
  }

  @override
  String careDueOn(String date) {
    return 'É a $date';
  }

  @override
  String careOverdue(String date) {
    return 'Era a $date';
  }

  @override
  String get careDone => 'Feito';

  @override
  String careDoneSnack(String title, String date) {
    return '$title, feito. A próxima é a $date';
  }

  @override
  String careDoneOnce(String title) {
    return '$title, feito';
  }

  @override
  String get careRabies => 'Vacina da raiva';

  @override
  String get careVaccineDog => 'Vacina polivalente';

  @override
  String get careVaccineCat => 'Vacina trivalente';

  @override
  String get careDewormIn => 'Desparasitação interna';

  @override
  String get careDewormOut => 'Pipeta ou coleira';

  @override
  String get careCheckup => 'Consulta no veterinário';

  @override
  String get careGrooming => 'Tosquia e banho';

  @override
  String billKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'power': 'Luz',
      'water': 'Água',
      'gas': 'Gás',
      'internet': 'Internet',
      'mobile': 'Telemóvel',
      'home_insurance': 'Seguro da casa',
      'car_insurance': 'Seguro do carro',
      'health_insurance': 'Seguro de saúde',
      'life_insurance': 'Seguro de vida',
      'rent': 'Renda',
      'mortgage': 'Crédito habitação',
      'subscription': 'Subscrição',
      'other': 'Outro',
    });
    return '$_temp0';
  }

  @override
  String get billOther => 'Outro';

  @override
  String get billChangeKind => 'Mudar tipo';

  @override
  String get billCompany => 'Empresa';

  @override
  String get billAmount => 'Valor (€)';

  @override
  String billEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De $count em $count meses',
      one: 'Por mês',
    );
    return '$_temp0';
  }

  @override
  String get billYear => 'Por ano';

  @override
  String get billRenewPick => 'Data de renovação (opcional)';

  @override
  String billRenews(String date) {
    return 'Renova a $date';
  }

  @override
  String billRenewsSoon(String date) {
    return 'Renova a $date: vê se te compensa';
  }

  @override
  String get billNotice => 'Avisar-me antes';

  @override
  String billNoticeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get billPhone => 'Telefone de apoio';

  @override
  String get billRef => 'N.º de contrato ou de cliente';

  @override
  String get billCopyRef => 'Copiar n.º de contrato';

  @override
  String get billMonthly => 'Fixos por mês';

  @override
  String billYearly(String amount) {
    return 'Cerca de $amount por ano';
  }

  @override
  String get billEmptyTitle => 'O que pagas, à mão';

  @override
  String get billEmptyMsg =>
      'Aponta cada fatura e quando renova. Avisamos-te antes para veres se compensa continuar.';

  @override
  String billDeleteQ(String name) {
    return 'Eliminar $name?';
  }

  @override
  String remCare(String title, String pet) {
    return '$title de $pet: é hoje';
  }

  @override
  String get remCareBody =>
      'Quando estiver feito, marca-o e avisamos-te da próxima vez.';

  @override
  String remFood(String pet) {
    return '$pet tem pouca comida';
  }

  @override
  String remFoodBody(String food) {
    return 'Adiciona-a às compras: $food.';
  }

  @override
  String remRenewal(String what, String date) {
    return '$what renova a $date';
  }

  @override
  String get remRenewalBody =>
      'Boa altura para ver se compensa ficar ou mudar.';

  @override
  String get onbPetsTitle => 'Há animais em casa';

  @override
  String get onbPetsHint => 'Lembramos a comida, o veterinário e os cuidados.';

  @override
  String get xtTrips => 'Vamos de viagem';

  @override
  String get xtTripsSub => 'Pausa o plano e prepara a casa';

  @override
  String get awWhen => 'Quando vão?';

  @override
  String get awEmptyTitle => 'Vão fora uns dias?';

  @override
  String get awEmptyMsg =>
      'Põe as datas: o plano não coloca refeições nesses dias, dizemos-te o que expira antes de voltarem e tens a lista para fechar a casa.';

  @override
  String awLeaveIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vão daqui a $count dias',
      one: 'Vão amanhã',
    );
    return '$_temp0';
  }

  @override
  String get awLeaveTomorrow => 'Vão amanhã';

  @override
  String get awLeaveToday => 'Vão hoje';

  @override
  String awAwayUntil(String date) {
    return 'De viagem até $date';
  }

  @override
  String awRange(String from, String until, int nights) {
    return 'De $from a $until · $nights dias';
  }

  @override
  String get awWhatChanges =>
      'Nesses dias o plano não põe refeições e não há avisos de cozinha nem de validades.';

  @override
  String get awChangeDates => 'Mudar datas';

  @override
  String get awCancel => 'Já não vamos';

  @override
  String get awCancelQ => 'Remover a viagem?';

  @override
  String get awCancelBody => 'O plano volta a contar com esses dias.';

  @override
  String get awBeforeLeaving => 'Gastar ou congelar antes de irem';

  @override
  String get awNothingExpires => 'Nada expira antes de voltarem.';

  @override
  String awExpiresOn(String date) {
    return 'Expira a $date';
  }

  @override
  String get awToFreezer => 'Para o congelador';

  @override
  String awFrozen(String name) {
    return '$name, para o congelador';
  }

  @override
  String get awCloseHouse => 'Para fechar a casa';

  @override
  String awChecklistCount(int done, int total) {
    return 'Já fizeste $done de $total';
  }

  @override
  String get awAddItem => 'Adicionar à lista';

  @override
  String get awPaused => 'Plano e avisos em pausa';

  @override
  String awChk(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'fridge': 'Gastar ou congelar o que expira',
      'trash': 'Levar o lixo',
      'plants': 'Regar as plantas ou pedir a alguém',
      'pets': 'Quem cuida dos animais',
      'windows': 'Fechar janelas e baixar estores',
      'plugs': 'Tirar da tomada o que não faz falta',
      'heating': 'Desligar o aquecimento ou o ar condicionado',
      'water': 'Fechar a água e o gás',
      'keys': 'Deixar chaves a alguém de confiança',
      'other': 'Outra coisa',
    });
    return '$_temp0';
  }

  @override
  String get remTripTomorrow => 'Amanhã vão de viagem';

  @override
  String get remTripTomorrowBody => 'Revê a lista para fechar a casa.';

  @override
  String get remTripBack => 'Hoje voltam a casa';

  @override
  String get remTripBackBody =>
      'Vê o que há em casa e faz as compras de regresso.';

  @override
  String get xtGuests => 'Convidados';

  @override
  String get xtGuestsSub => 'Menu para todos, compras e tarefas';

  @override
  String get xtPlants => 'Plantas';

  @override
  String get xtPlantsSub => 'Rega e adubo em Tarefas';

  @override
  String get xtCar => 'Carro';

  @override
  String get xtCarSub => 'Inspeção, oficina, pneus e imposto';

  @override
  String carEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De $count em $count anos',
      one: 'Todos os anos',
    );
    return '$_temp0';
  }

  @override
  String carDeleteQ(String name) {
    return 'Remover $name?';
  }

  @override
  String get carDeleteBody =>
      'As suas revisões também são apagadas. O seguro continua em Faturas.';

  @override
  String carInsuranceRenews(String date) {
    return 'Seguro · renova a $date';
  }

  @override
  String carCareKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'itv': 'Inspeção',
      'service': 'Revisão na oficina',
      'tyres': 'Mudar os pneus',
      'tax': 'Imposto de circulação',
      'other': 'Outra coisa',
    });
    return '$_temp0';
  }

  @override
  String get carCareOther => 'Outra coisa';

  @override
  String get carAdd => 'Adicionar carro';

  @override
  String get carEmptyTitle => 'Não deixes passar a inspeção';

  @override
  String get carEmptyMsg =>
      'Aponta o carro e avisamos-te da inspeção, da oficina, dos pneus e do imposto antes da altura.';

  @override
  String get carName => 'Como lhe chamam';

  @override
  String get carNameHint => 'O carro, a carrinha, a mota…';

  @override
  String get carPlate => 'Matrícula (opcional)';

  @override
  String carCareAddFor(String name) {
    return 'Algo de $name';
  }

  @override
  String get carItvHint =>
      'Põe a data do dístico. As regras dependem do país e da idade do carro.';

  @override
  String get carCareHint =>
      'Põe quando é e de quanto em quanto tempo. Avisamos-te nesse dia e em Hoje.';

  @override
  String get carAmount => 'O que costuma custar (€, opcional)';

  @override
  String plantMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e mais $count',
      one: 'e mais 1',
    );
    return '$_temp0';
  }

  @override
  String get plantAnd => 'e';

  @override
  String plantWaterTask(String names) {
    return 'Regar: $names';
  }

  @override
  String plantFeedTask(String names) {
    return 'Adubar: $names';
  }

  @override
  String plantWaterEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rega de $count em $count dias',
      one: 'Rega diária',
    );
    return '$_temp0';
  }

  @override
  String plantFeedEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adubo de $count em $count dias',
      one: 'Adubo diário',
    );
    return '$_temp0';
  }

  @override
  String plantEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De $count em $count dias',
      one: 'Todos os dias',
    );
    return '$_temp0';
  }

  @override
  String get plantAdd => 'Adicionar planta';

  @override
  String get plantEmptyTitle => 'Que não fique nenhuma sem regar';

  @override
  String get plantEmptyMsg =>
      'Aponta as tuas plantas e de quanto em quanto tempo se regam. As tarefas de rega e adubo aparecem sozinhas em Tarefas.';

  @override
  String get plantTasksTitle => 'Em Tarefas';

  @override
  String get plantTasksHint =>
      'As plantas com a mesma rega ficam numa só tarefa.';

  @override
  String get plantPresetHint =>
      'Escolhe que planta é e pomos a rega habitual. Podes mudar.';

  @override
  String plantKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'pothos': 'Pothos',
      'monstera': 'Monstera',
      'ficus': 'Ficus',
      'calathea': 'Calathea',
      'orchid': 'Orquídea',
      'snake': 'Espada-de-são-jorge',
      'succulent': 'Suculenta',
      'cactus': 'Cato',
      'herbs': 'Aromáticas',
      'other': 'Outra',
    });
    return '$_temp0';
  }

  @override
  String get plantName => 'Nome';

  @override
  String get plantRoom => 'Onde está (opcional)';

  @override
  String get plantRoomHint => 'Sala, terraço…';

  @override
  String get plantWater => 'Rega';

  @override
  String get plantFeed => 'Adubo';

  @override
  String get plantNoFeed => 'Sem adubo';

  @override
  String get plantTaskNote =>
      'No inverno costumam precisar de menos água: muda quando quiseres.';

  @override
  String guSavedSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menu no plano para $count',
      one: 'Menu no plano para 1',
    );
    return '$_temp0';
  }

  @override
  String get guToShopping => 'O que falta, para as compras';

  @override
  String get guNothingMissing => 'Tens tudo em casa ou já na lista';

  @override
  String guAddedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produtos para as compras',
      one: '1 produto para as compras',
    );
    return '$_temp0';
  }

  @override
  String guDeleteQ(String title) {
    return 'Cancelar «$title»?';
  }

  @override
  String get guDeleteBody =>
      'Retiram-se os pratos do plano e as tarefas que ainda não estejam feitas.';

  @override
  String guMeal(String meal) {
    String _temp0 = intl.Intl.selectLogic(meal, {
      'breakfast': 'Pequeno-almoço',
      'lunch': 'Almoço',
      'dinner': 'Jantar',
      'snack': 'Lanche',
      'other': 'Refeição',
    });
    return '$_temp0';
  }

  @override
  String guPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pessoas',
      one: '1 pessoa',
    );
    return '$_temp0';
  }

  @override
  String get guCancel => 'Cancelar';

  @override
  String get guNoMenu => 'Ainda sem menu';

  @override
  String guTasksDone(int done, int total) {
    return '$done de $total tarefas feitas';
  }

  @override
  String get guAddMenu => 'Definir o menu';

  @override
  String get guAdd => 'Vêm convidados';

  @override
  String get guEmptyTitle => 'Vem gente comer?';

  @override
  String get guEmptyMsg =>
      'Diz quando e quantos são, escolhe o menu e deixamo-lo no plano, com o que falta para as compras e as tarefas de antes e depois.';

  @override
  String get guAddDish => 'Adicionar um prato';

  @override
  String guDefaultTitle(String meal) {
    return '$meal com convidados';
  }

  @override
  String guTask(String key, String event) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Limpar a casa para $event',
      'drinks': 'Comprar bebida e gelo para $event',
      'table': 'Pôr a mesa para $event',
      'cook': 'Cozinhar para $event',
      'dishes': 'Arrumar e lavar a loiça depois de $event',
      'leftovers': 'Guardar as sobras de $event',
      'other': '$event',
    });
    return '$_temp0';
  }

  @override
  String guTaskChip(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Limpar na véspera',
      'drinks': 'Bebida e gelo',
      'table': 'Pôr a mesa',
      'cook': 'Cozinhar',
      'dishes': 'Arrumar e lavar',
      'leftovers': 'Guardar sobras',
      'other': 'Outra',
    });
    return '$_temp0';
  }

  @override
  String get guTitle => 'O que é';

  @override
  String get guTitleHint => 'Jantar com os primos, anos do Leo…';

  @override
  String get guHowMany => 'Quantos são';

  @override
  String get guHowManyHint => 'Contando com os de casa';

  @override
  String get guLess => 'Menos um';

  @override
  String get guMore => 'Mais um';

  @override
  String get guMenu => 'Menu';

  @override
  String guMenuHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vai para o plano desse dia para $count pessoas.',
      one: 'Vai para o plano desse dia para 1 pessoa.',
    );
    return '$_temp0';
  }

  @override
  String get guTasks => 'Tarefas';

  @override
  String get guTasksHint =>
      'Ficam apontadas em Tarefas no dia certo: na véspera, nesse dia ou no seguinte.';

  @override
  String xtGuestsDue(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pessoas',
      one: '1 pessoa',
    );
    return '$title · $_temp0';
  }

  @override
  String get remCarBody =>
      'Marca como feito em Carro e avisamos-te da próxima vez.';

  @override
  String remCarSoon(String title, String car) {
    return 'Daqui a uma semana: $title ($car)';
  }

  @override
  String get remCarSoonBody => 'Boa altura para marcar.';

  @override
  String remGuests(String title) {
    return 'Amanhã: $title';
  }

  @override
  String remGuestsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Para $count. Vê o menu, as compras e as tarefas.',
      one: 'Para 1. Vê o menu, as compras e as tarefas.',
    );
    return '$_temp0';
  }

  @override
  String get medTitle => 'Caixa de medicamentos';

  @override
  String get medExtraSub => 'Medicamentos, validade e avisos de toma';

  @override
  String get medZoneSub => 'Medicamentos e pensos';

  @override
  String get medNoDateHint =>
      'Aponta a data da caixa e recebes um aviso antes de expirar';

  @override
  String medRemoved(String name) {
    return '$name, retirado da caixa de medicamentos';
  }

  @override
  String medLeft(String n) {
    return 'Restam $n';
  }

  @override
  String get medNoneLeft => 'Não resta nenhum';

  @override
  String medRunningLow(String name) {
    return 'A acabar: $name';
  }

  @override
  String medAddedToShopping(String name) {
    return '$name, na lista (Farmácia)';
  }

  @override
  String get medReminderOn => 'Aviso guardado. Só tu o vês';

  @override
  String get medReminderOff => 'Aviso removido';

  @override
  String medExpired(String month) {
    return 'Expirou em $month';
  }

  @override
  String medExpires(String month) {
    return 'Expira em $month';
  }

  @override
  String get medNoDate => 'Sem data';

  @override
  String medReminderTip(String times) {
    return 'Aviso às $times';
  }

  @override
  String get medActions => 'Opções';

  @override
  String get medTakeOne => 'Gastar uma';

  @override
  String get medRemind => 'Aviso de toma';

  @override
  String get medRemindEdit => 'Mudar o aviso';

  @override
  String get medAdd => 'Adicionar medicamento';

  @override
  String get medEmptyTitle => 'Os medicamentos, à mão';

  @override
  String get medEmptyMsg =>
      'Aponta o que tens em casa e recebe um aviso antes de expirar ou acabar.';

  @override
  String get medAll => 'Tudo';

  @override
  String get medForAll => 'De todos';

  @override
  String get medExpiredNote =>
      'O que passou de validade entrega-se na farmácia: lá fazem a recolha.';

  @override
  String get medNoAdvice =>
      'A app não dá conselhos médicos. Segue o que disser o teu médico ou farmacêutico.';

  @override
  String medCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medicamentos',
      one: '1 medicamento',
    );
    return '$_temp0';
  }

  @override
  String medCountExpired(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fora de prazo',
      one: '1 fora de prazo',
    );
    return '$_temp0';
  }

  @override
  String medCountSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expiram em breve',
      one: '1 expira em breve',
    );
    return '$_temp0';
  }

  @override
  String medCountLow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count a acabar',
      one: '1 a acabar',
    );
    return '$_temp0';
  }

  @override
  String get medAllGood => 'Tudo dentro do prazo';

  @override
  String get medName => 'Nome';

  @override
  String medForm(String form) {
    String _temp0 = intl.Intl.selectLogic(form, {
      'pills': 'Comprimidos',
      'syrup': 'Xarope',
      'sachets': 'Saquetas',
      'drops': 'Gotas',
      'cream': 'Creme',
      'spray': 'Spray',
      'inhaler': 'Inalador',
      'firstaid': 'Primeiros socorros',
      'other': 'Outro',
    });
    return '$_temp0';
  }

  @override
  String get medPickExpiry => 'Data de validade';

  @override
  String get medFor => 'Para quem';

  @override
  String get medHowMany => 'Quanto resta';

  @override
  String get medUnitsLeft => 'Restam';

  @override
  String get medPackUnits => 'Uma caixa traz';

  @override
  String get medLowAt => 'Avisar quando restarem';

  @override
  String get medNotes => 'Notas';

  @override
  String get medExpiryTitle => 'Expira';

  @override
  String get medExpiryHint => 'Vem na caixa como VAL ou EXP';

  @override
  String get medRemindTitle => 'Aviso de toma';

  @override
  String get medRemindPrivate => 'Só tu o vês';

  @override
  String get medRemindTimes => 'A que horas';

  @override
  String get medRemindAddTime => 'Adicionar hora';

  @override
  String get medDose => 'O que tomas (opcional)';

  @override
  String get medRemindNoEnd => 'Sem data de fim';

  @override
  String medRemindUntil(String date) {
    return 'Até $date';
  }

  @override
  String get medRemindRemove => 'Remover o aviso';

  @override
  String medNotifTitle(String name) {
    return 'Está na hora: $name';
  }

  @override
  String get medNotifBody => 'O teu aviso de toma';

  @override
  String medToCabinet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artigos de farmácia, para a caixa de medicamentos',
      one: '1 artigo de farmácia, para a caixa de medicamentos',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoCamera => 'Foto da caixa';

  @override
  String get medPhotoCameraSub => 'Lê o nome, o conteúdo e a validade';

  @override
  String get medPhotoGallery => 'Escolher uma foto';

  @override
  String get medWriteIt => 'Escrever';

  @override
  String get medPhotoNone => 'Não se lê nenhum medicamento na foto';

  @override
  String get medPhotoReading => 'A ler a caixa…';

  @override
  String medPhotoSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guardados na caixa de medicamentos',
      one: '1 guardado na caixa de medicamentos',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoReview => 'Revê o que foi lido';

  @override
  String get medPhotoReviewSub => 'Toca num para corrigir antes de guardar.';

  @override
  String medPhotoSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardar $count',
      one: 'Guardar 1',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoAdds => 'Já o tens: soma-se';

  @override
  String medPhotoBox(String n) {
    return 'Traz $n';
  }

  @override
  String get medPhotoNoDate => 'Sem data: vê na caixa';

  @override
  String get homeNumbersTitle => 'Os teus números';

  @override
  String get homeNumbersSub => 'A semana da casa, calorias e gastos';

  @override
  String get shopSyncPlan => 'Atualizar com o plano';

  @override
  String get casaAddMore => 'Adicionar mais';

  @override
  String get casaYourHome => 'A tua casa';

  @override
  String get casaToDo => 'Por fazer';

  @override
  String get planChipAi => 'Com IA';

  @override
  String get planChipMonth => 'Mês';

  @override
  String get planChipSaved => 'As minhas semanas';

  @override
  String get frzTitle => 'O meu congelador';

  @override
  String frzReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses prontas',
      one: '1 dose pronta',
    );
    return '$_temp0';
  }

  @override
  String frzLegendDishes(int count) {
    return '$count em pratos';
  }

  @override
  String frzLegendKits(int count) {
    return '$count em sacos';
  }

  @override
  String frzLegendCombos(int count) {
    return '$count para montar';
  }

  @override
  String get frzEmptyTitle => 'O congelador a teu favor';

  @override
  String get frzEmptyMsg =>
      'Guarda pratos prontos, marinados prontos a cozinhar e ingredientes picados como cebola ou refogado de uma vez.';

  @override
  String get frzSessionTitle => 'Sessão de preparar';

  @override
  String get frzSessionHint => 'A app monta-a com o teu tempo e o que falta';

  @override
  String get frzWeek => 'Esta semana tiras';

  @override
  String get frzThawNight => 'Para o frigorífico na noite anterior';

  @override
  String get frzCombos => 'Monta uma marmita';

  @override
  String get frzCombosHint => 'com o que já tens';

  @override
  String frzComboCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dá para $count marmitas',
      one: 'Dá para 1 marmita',
    );
    return '$_temp0';
  }

  @override
  String get frzComboOwn => 'Montar outra';

  @override
  String get frzUseSoon => 'Gasta isto antes';

  @override
  String frzSince(String date) {
    return 'Desde $date';
  }

  @override
  String get frzToPlan => 'Ao plano';

  @override
  String get frzDishes => 'Pratos prontos';

  @override
  String get frzKits => 'Sacos para cozinhar';

  @override
  String get frzPieces => 'Para combinar';

  @override
  String frzRole(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'kit': 'Saco para cozinhar',
      'wrapped': 'Embrulhado, um a um',
      'base': 'Base',
      'protein': 'Proteína',
      'sauce': 'Molho',
      'veg': 'Legumes',
      'chopped': 'Legumes picados',
      'other': 'Prato pronto',
    });
    return '$_temp0';
  }

  @override
  String frzBags(int bags, int portions) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags sacos',
      one: '1 saco',
    );
    return '$_temp0 · $portions doses';
  }

  @override
  String frzPortions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses',
      one: '1 dose',
    );
    return '$_temp0';
  }

  @override
  String frzOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'E mais $count produtos comprados, em Em casa',
      one: 'E mais 1 produto comprado, em Em casa',
    );
    return '$_temp0';
  }

  @override
  String frzEntrySub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses prontas',
      one: '1 dose pronta',
      zero: 'Pratos, marinados e ingredientes',
    );
    return '$_temp0';
  }

  @override
  String get frzComboSub => 'Escolhe uma de cada. Tudo sai do teu congelador.';

  @override
  String get frzComboNone => 'Sem';

  @override
  String get frzComboNeed =>
      'Para montar uma marmita é preciso uma base (arroz, massa) e uma proteína no congelador.';

  @override
  String get frzComboNow => 'Para agora';

  @override
  String get frzComboFridge => 'Para o frigorífico para amanhã';

  @override
  String get frzComboDoneNow => 'Feito: descontado do congelador';

  @override
  String get frzComboDoneFridge => 'Marmita no frigorífico para amanhã';

  @override
  String frzComboFacts(int kcal, int protein) {
    return '$kcal kcal · $protein g de proteína';
  }

  @override
  String get frzComboMicro => 'Uns 5 min de micro-ondas';

  @override
  String get frzAnd => 'e';

  @override
  String frzSessionSub(int minutes) {
    return 'Uns $minutes min';
  }

  @override
  String frzSessionSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count refeições resolvidas para a semana',
      one: '1 refeição resolvida para a semana',
    );
    return '$_temp0';
  }

  @override
  String frzBestDay(String day) {
    return 'Melhor $day: é o teu dia mais livre';
  }

  @override
  String get frzTime30 => '30 min';

  @override
  String get frzTime60 => '1 hora';

  @override
  String get frzTime120 => '2 horas';

  @override
  String get frzProcessor => 'Tenho processador';

  @override
  String get frzOut => 'Sai daqui';

  @override
  String get frzOrder => 'Por esta ordem';

  @override
  String frzStepCook(String title, int minutes) {
    return 'Põe a cozinhar $title ($minutes min)';
  }

  @override
  String frzStepChop(String list) {
    return 'Pica tudo de uma vez: $list';
  }

  @override
  String frzStepChopProc(String list) {
    return 'Tritura tudo de uma vez no processador: $list';
  }

  @override
  String frzStepFill(String title, int bags) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: 'Enche $bags sacos',
      one: 'Enche 1 saco',
    );
    return '$_temp0: $title';
  }

  @override
  String get frzStepCool =>
      'Deixa arrefecer o cozinhado, no máximo 1 hora fora, e divide em doses';

  @override
  String get frzStepLabel =>
      'Espalma os sacos e para o congelador: a app regista as datas';

  @override
  String get frzNew => 'Nova';

  @override
  String frzShopping(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Às compras ($count)',
      one: 'Às compras (1)',
      zero: 'Tens tudo',
    );
    return '$_temp0';
  }

  @override
  String frzShoppingDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coisas às compras',
      one: '1 coisa às compras',
    );
    return '$_temp0';
  }

  @override
  String get frzDone => 'Feito, para o congelador';

  @override
  String frzDoneMsg(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coisas novas no congelador',
      one: '1 coisa nova no congelador',
    );
    return '$_temp0';
  }

  @override
  String get frzSessionEmpty => 'Nesse tempo não cabe nada. Tenta com mais.';

  @override
  String frzOutKit(int bags, int per) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags sacos',
      one: '1 saco',
    );
    String _temp1 = intl.Intl.pluralLogic(
      per,
      locale: localeName,
      other: '$per doses por saco',
      one: '1 dose por saco',
    );
    return '$_temp0 · $_temp1 · cozinha-se outro dia';
  }

  @override
  String get frzRemove => 'Tirar';

  @override
  String get frzFill => 'Encher os sacos';

  @override
  String frzNoCookTime(int minutes) {
    return '$minutes min · sem cozinhar';
  }

  @override
  String get frzLater => 'No dia';

  @override
  String get frzToday => 'Hoje';

  @override
  String frzCookMinutes(int minutes) {
    return '$minutes min ao lume';
  }

  @override
  String get frzPrepare => 'Preparar e congelar';

  @override
  String get frzPrepareTitle => 'Quantas doses vão para o congelador?';

  @override
  String frzBagSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sacos de $count doses',
      one: 'Sacos de 1 dose',
    );
    return '$_temp0';
  }

  @override
  String get frzPrepared => 'Congelado. Está em O meu congelador.';

  @override
  String get frzEditorLabel => 'Para o congelador';

  @override
  String get frzEditorHint =>
      'Um saco enche-se em cru e cozinha-se outro dia; uma peça combina-se em marmitas.';

  @override
  String get frzEditorNone => 'Não';

  @override
  String get frzRecipesSection => 'Para o congelador';

  @override
  String get frzPieceHint => 'Divide-se em doses para montar marmitas';

  @override
  String get frzRestock => 'Tens pouco no congelador';

  @override
  String get frzActionPlan => 'Pôr no plano';

  @override
  String get frzActionRecipe => 'Ver a receita';

  @override
  String get frzWrapped => 'Embrulhados, um a um';

  @override
  String get frzNoThaw => 'No forno ou no micro-ondas, sem descongelar';

  @override
  String frzStepWrap(String title, int count) {
    return 'Embrulha um a um em película ou papel de alumínio: $title ($count)';
  }

  @override
  String get frzWrappedHint => 'Um por pessoa; aquece-se sem descongelar';

  @override
  String frzUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unidades',
      one: '1 unidade',
    );
    return '$_temp0';
  }

  @override
  String get frzGroupReady => 'Refeições prontas';

  @override
  String get frzGroupReadyHint => 'Aquecer e comer';

  @override
  String get frzGroupSemi => 'Pronto a cozinhar';

  @override
  String get frzGroupSemiHint => 'Marinados e sacos em cru';

  @override
  String get frzGroupIng => 'Ingredientes e bases';

  @override
  String get frzGroupIngHint => 'Cebola picada, refogado, molhos e bases';

  @override
  String get frzFilterAll => 'Tudo';

  @override
  String get frzOthersTitle => 'Outros no congelador';

  @override
  String get frzOthersHint => 'De Em casa · toca para organizar';

  @override
  String get frzAdd => 'Adicionar';

  @override
  String get frzAddTitle => 'Adicionar ao congelador';

  @override
  String get frzAddNameHint => 'Ex. Lentilhas, frango marinado, cebola picada…';

  @override
  String get frzAddSave => 'Guardar no congelador';

  @override
  String get frzAddSaved => 'Guardado em O meu congelador';

  @override
  String get frzActionUse => 'Usar 1';

  @override
  String get frzActionUsed => 'Descontado do congelador';

  @override
  String get frzActionAddOne => 'Adicionar mais 1';

  @override
  String get frzActionMove => 'Tipo no congelador';

  @override
  String get frzActionDelete => 'Tirar do congelador';

  @override
  String get frzIdeasTitle => 'Ideias para preparar';

  @override
  String get frzPickMore => 'Adicionar outra ideia';

  @override
  String get frzPickerTitle => 'Escolher o que preparar';

  @override
  String get frzPreviewIngredients => 'Ingredientes';

  @override
  String get frzPreviewSteps => 'Como preparar';

  @override
  String get frzPreviewRecipeNote =>
      'Ao guardar no congelador também será adicionado às tuas receitas.';

  @override
  String get frzShoppingSheetTitle => 'Ingredientes em falta';

  @override
  String frzShoppingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adicionar $count à lista',
      one: 'Adicionar 1 à lista',
    );
    return '$_temp0';
  }

  @override
  String get adTitle => 'Adaptar receita';

  @override
  String get adEntryHint => 'Muda ingredientes, dieta ou picante';

  @override
  String adEntryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam-te $count: troca-os pelo que tens',
      one: 'Falta-te 1: troca-o pelo que tens',
    );
    return '$_temp0';
  }

  @override
  String get adMissingTitle => 'Não tenho';

  @override
  String get adMissingHint => 'Troco-o por algo que tenhas em casa.';

  @override
  String get adGoalsTitle => 'Como a queres';

  @override
  String adGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'vegetarian': 'Vegetariana',
      'vegan': 'Vegana',
      'glutenFree': 'Sem glúten',
      'lactoseFree': 'Sem lactose',
      'lighter': 'Mais leve',
      'moreProtein': 'Mais proteína',
      'lessSpicy': 'Menos picante',
      'quicker': 'Mais rápida',
      'kids': 'Para pequenos',
      'cheaper': 'Mais barata',
      'other': 'Outra',
    });
    return '$_temp0';
  }

  @override
  String get adNote => 'Outra coisa (opcional)';

  @override
  String get adGo => 'Adaptar';

  @override
  String get adCost => 'Gasta 1 utilização do mês.';

  @override
  String get adWorking => 'A adaptar a receita…';

  @override
  String get adResultTitle => 'Assim fica';

  @override
  String get adIngredients => 'Ver todos os ingredientes';

  @override
  String get adSaveNew => 'Guardar como receita nova';

  @override
  String get adReplace => 'Mudar esta receita';

  @override
  String get adReplaceTitle => 'Mudar a receita?';

  @override
  String get adReplaceBody =>
      'A versão atual perde-se. Para ficares com as duas, guarda-a como receita nova.';

  @override
  String get adSavedNew => 'Guardada como receita nova';

  @override
  String get adReplaced => 'Receita alterada';

  @override
  String get ptTitle => 'Semanas prontas';

  @override
  String get ptHint =>
      'Receitas novas para quem vive em casa. Substitui as refeições desta semana (as que se repetem ficam) e refaz as compras. Gasta 1 utilização do mês.';

  @override
  String ptName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Equilibrada',
      'cheap': 'Barata',
      'quick': 'Rápida',
      'protein': 'Rica em proteína',
      'veggie': 'Vegetariana',
      'light': 'Leve',
      'noOven': 'Sem forno',
      'lunchbox': 'Para a marmita',
      'kids': 'Para pequenos',
      'pantry': 'Com o de casa',
      'other': 'Semana',
    });
    return '$_temp0';
  }

  @override
  String ptBlurb(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Leguminosas, peixe e legumes bem distribuídos',
      'cheap': 'Da época e sem sobrar nada',
      'quick': 'Tudo em 30 minutos ou menos',
      'protein': '30 g ou mais por prato',
      'veggie': 'Sem carne nem peixe',
      'light': 'Menos calorias e jantares leves',
      'noOven': 'Frigideira, panela ou micro-ondas',
      'lunchbox': 'Refeições que aguentam bem para levar',
      'kids': 'Pratos de que os pequenos gostam',
      'pantry': 'Gasta o que tens e compra pouco',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String ptWorking(String name) {
    return 'A preparar a semana «$name»… demora até um minuto.';
  }

  @override
  String roomName(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Cozinha',
      'bathroom': 'Casa de banho',
      'bedroom': 'Quarto',
      'living': 'Sala',
      'laundry': 'Lavandaria',
      'outside': 'Terraço e jardim',
      'other': 'Toda a casa',
    });
    return '$_temp0';
  }

  @override
  String get roomSection => 'Por divisão';

  @override
  String get roomOther => 'Outra divisão';

  @override
  String get roomPick => 'Que divisão?';

  @override
  String roomDueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count para hoje',
      one: '1 para hoje',
    );
    return '$_temp0';
  }

  @override
  String roomDoneOf(int done, int total) {
    return '$done de $total hoje';
  }

  @override
  String get roomUpToDate => 'Em dia';

  @override
  String roomOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atrasadas',
      one: '1 atrasada',
    );
    return '$_temp0';
  }

  @override
  String get roomTasks => 'Tarefas';

  @override
  String get roomNoTasks => 'Ainda não há tarefas aqui.';

  @override
  String get roomNewTask => 'Nova tarefa aqui';

  @override
  String repasoTitle(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Arrumação da cozinha',
      'bathroom': 'Arrumação da casa de banho',
      'bedroom': 'Arrumação do quarto',
      'living': 'Arrumação da sala',
      'laundry': 'Arrumação da lavandaria',
      'outside': 'Arrumação do terraço',
      'other': 'Arrumação da casa',
    });
    return '$_temp0';
  }

  @override
  String repasoSteps(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen':
          'Arrumar a bancada: loiça na máquina, cada coisa no seu sítio|Limpar a placa|Passar um pano na bancada e na mesa|Esvaziar e secar o lava-loiça|Levar o lixo se estiver cheio|Varrer o chão',
      'bathroom':
          'Arejar|Arrumar: toalhas no sítio, roupa no cesto|Lavatório e torneira|Espelho|Sanita|Duche ou banheira: passar o rodo|Varrer e lavar o chão',
      'bedroom':
          'Abrir cortinas e arejar|Fazer a cama|Mesas de cabeceira: copos para a cozinha, papéis para o lixo, superfície limpa|Roupa no sítio: a suja no cesto|Cómoda: desimpedir e passar um pano|Limpar o pó',
      'living':
          'Arejar|Arrumar: cada coisa no seu sítio|Almofadas e mantas no lugar|Mesa: desimpedir e passar um pano|Limpar o pó|Aspirar',
      'laundry':
          'Pôr a máquina ou estender a roupa|Dobrar e guardar a roupa seca|Limpar o filtro da máquina de secar|Organizar os produtos',
      'outside': 'Arrumar|Regar as plantas|Limpar a mesa e as cadeiras|Varrer',
      'other': 'Arejar|Arrumar|Limpar o pó|Aspirar',
    });
    return '$_temp0';
  }

  @override
  String repasoInfo(int steps, int minutes) {
    return '$steps passos · cerca de $minutes min';
  }

  @override
  String get repasoStart => 'Começar arrumação';

  @override
  String get repasoAdd => 'Adicionar arrumação';

  @override
  String get repasoAddHint =>
      'Uma lista curta para a deixar em ordem num instante. Podes mudar os passos.';

  @override
  String repasoAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Arrumação há $days dias',
      one: 'Arrumação feita ontem',
      zero: 'Arrumação feita hoje',
    );
    return '$_temp0';
  }

  @override
  String get repasoNever => 'Ainda por arrumar';

  @override
  String repasoLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count',
      one: 'Falta 1',
      zero: 'Tudo feito',
    );
    return '$_temp0';
  }

  @override
  String get repasoFinish => 'Terminar arrumação';

  @override
  String get repasoFinishEarly => 'Terminar mesmo que falte algo';

  @override
  String get tskWhere => 'Onde?';

  @override
  String get tskSteps => 'Passos da arrumação';

  @override
  String get tskStepsHint =>
      'Um por linha. «Mesa de cabeceira: copos para a cozinha» acrescenta detalhe.';

  @override
  String tskStepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passos',
      one: '1 passo',
    );
    return '$_temp0';
  }

  @override
  String get hiDocuments => 'Documentos';

  @override
  String get hiFieldDocument => 'Que documento é';

  @override
  String get hiFieldLocation => 'Onde está o original';

  @override
  String get hiFieldBackup => 'Onde está a cópia';

  @override
  String get hiFieldExpiry => 'Data de validade';

  @override
  String hiExpires(String date) {
    return 'Caduca a $date';
  }

  @override
  String hiExpired(String date) {
    return 'Caducou a $date';
  }

  @override
  String hiCopyAt(String where) {
    return 'Cópia: $where';
  }

  @override
  String hiDocGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'identity': 'Identidade',
      'health': 'Saúde',
      'money': 'Dinheiro e seguros',
      'home': 'Casa e carro',
      'other': 'Outros',
    });
    return '$_temp0';
  }

  @override
  String hiDocPreset(String doc) {
    String _temp0 = intl.Intl.selectLogic(doc, {
      'dni': 'Cartão de cidadão',
      'passport': 'Passaporte',
      'license': 'Carta de condução',
      'health': 'Cartão de saúde',
      'family': 'Livro de família',
      'deeds': 'Escritura da casa',
      'car': 'Registo automóvel',
      'other': 'Documento',
    });
    return '$_temp0';
  }

  @override
  String docDueText(String title) {
    return '$title caduca';
  }

  @override
  String remDoc(String title, String date) {
    return '$title caduca a $date';
  }

  @override
  String get remDocBody => 'Marca a renovação com antecedência.';

  @override
  String kidSnackProduct(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'bocadillo': 'Pão para sandes',
      'sandwich': 'Pão de forma',
      'fruta': 'Fruta',
      'yogur': 'Iogurte líquido',
      'galletas': 'Bolachas',
      'york': 'Fiambre',
      'pavo': 'Peito de peru',
      'queso': 'Queijo fatiado',
      'serrano': 'Presunto',
      'tortilla': 'Ovos',
      'other': 'Chouriço',
    });
    return '$_temp0';
  }

  @override
  String kidSnackItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'bocadillo': 'Sandes',
      'sandwich': 'Sanduíche',
      'fruta': 'Fruta',
      'yogur': 'Iogurte',
      'other': 'Bolachas',
    });
    return '$_temp0';
  }

  @override
  String kidFilling(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Fiambre',
      'pavo': 'Peru',
      'queso': 'Queijo',
      'serrano': 'Presunto',
      'tortilla': 'Omelete',
      'other': 'Chouriço',
    });
    return '$_temp0';
  }

  @override
  String kidSandwichItem(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Sandes de fiambre',
      'pavo': 'Sandes de peru',
      'queso': 'Sandes de queijo',
      'serrano': 'Sandes de presunto',
      'tortilla': 'Sandes de omelete',
      'chorizo': 'Sandes de chouriço',
      'other': 'Sandes',
    });
    return '$_temp0';
  }

  @override
  String get kidSchoolTitle => 'Cantina';

  @override
  String kidHolidaysUntil(String date) {
    return 'De férias até $date';
  }

  @override
  String get kidHolidaysHint =>
      'Sem cantina, lanche nem atividades até esse dia.';

  @override
  String get kidHolidaysEnd => 'Já há escola';

  @override
  String get kidSnackTitle => 'Lanche para a escola';

  @override
  String get kidSnackDays => 'Que dias';

  @override
  String get kidSnackWhat => 'O que leva';

  @override
  String get kidSnackFillings => 'Recheio';

  @override
  String kidFrozenCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sandes congeladas',
      one: '1 sandes congelada',
      zero: 'Nenhuma sandes congelada',
    );
    return '$_temp0';
  }

  @override
  String get kidFrozenAdd => 'Apontar';

  @override
  String get kidFrozenHow =>
      'Embrulha-as uma a uma, sem alface, tomate nem maionese. Aguentam um mês. Tira uma de manhã e na hora do recreio está pronta.';

  @override
  String get kidFrozenSave => 'Guardar no congelador';

  @override
  String kidFrozenSaved(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sandes no congelador',
      one: '1 sandes no congelador',
    );
    return '$_temp0';
  }

  @override
  String get kidHowMany => 'Quantas';

  @override
  String get kidActivitiesTitle => 'Atividades';

  @override
  String get kidActivitiesEmpty => 'Aparecem em Hoje no dia certo.';

  @override
  String get kidActivityAdd => 'Adicionar atividade';

  @override
  String get kidActivityName => 'O que é';

  @override
  String get kidActivityDays => 'Que dias';

  @override
  String get kidActivityTime => 'A que horas';

  @override
  String get kidActivityNoTime => 'Sem hora';

  @override
  String get kidActivityBring => 'O que é preciso levar (opcional)';

  @override
  String kidActivityDelete(String name) {
    return 'Eliminar $name?';
  }

  @override
  String kidActivitySuggest(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'natacion': 'Natação',
      'futbol': 'Futebol',
      'ingles': 'Inglês',
      'musica': 'Música',
      'baile': 'Dança',
      'other': 'Judo',
    });
    return '$_temp0';
  }

  @override
  String kidActivityLine(String name, String kid, String time) {
    return '$name de $kid às $time';
  }

  @override
  String kidActivityLineNoTime(String name, String kid) {
    return 'Hoje $name de $kid';
  }

  @override
  String kidActivityBringLine(String what) {
    return 'Levar: $what';
  }

  @override
  String kidSandwichToday(String names) {
    return 'Tira do congelador a sandes de $names';
  }

  @override
  String kidSandwichTomorrow(String names) {
    return 'Amanhã: sandes do congelador para $names';
  }

  @override
  String get kidSandwichTaken => 'Tirada do congelador';

  @override
  String kidSnackToday(String names, String what) {
    return 'Lanche de $names: $what';
  }

  @override
  String get kidPlanSnack => 'Lanche da escola';

  @override
  String kidPlanCanteen(String names) {
    return 'Cantina: $names';
  }

  @override
  String remSandwich(String names) {
    return 'Tira a sandes de $names';
  }

  @override
  String get remSandwichBody =>
      'Do congelador para a mochila: no recreio estará pronta.';

  @override
  String remActivityBody(String what) {
    return 'Lembra-te: $what';
  }

  @override
  String kidSnackWith(String item, String filling) {
    return '$item de $filling';
  }

  @override
  String get kidOther => 'Outro…';

  @override
  String get kidOtherSnack => 'O que leva mais?';

  @override
  String get kidOtherFilling => 'Outro recheio';

  @override
  String kidSandwichCustom(String filling) {
    return 'Sandes de $filling';
  }

  @override
  String get kidFrozenSheetTitle => 'Sandes congeladas';

  @override
  String get kidWeekTitle => 'A sua semana';

  @override
  String get kidWeekHint => 'Toca num dia para o mudar';

  @override
  String get kidAtHome => 'Em casa';

  @override
  String get kidSnackShort => 'Lanche';

  @override
  String get kidSnackNone => 'Não leva lanche';

  @override
  String get kidTapToSet => 'Toca para escolher';

  @override
  String get kidSnackStop => 'Não leva nada';

  @override
  String get kidHolidaysTitle => 'Férias';

  @override
  String get kidSchoolOn => 'Há escola';

  @override
  String get kidHolidaysTap => 'Toca se estiver de férias';

  @override
  String shopCartCount(int count) {
    return '$count no carrinho';
  }

  @override
  String get shopCompareShort => 'Comparar';

  @override
  String get tskStartTypical => 'Começar com as habituais';

  @override
  String get savedSharesTitle => 'Receitas que guardaste';

  @override
  String get savedSharesHint =>
      'Guardaste-as a partir de Partilhar sem sair da app. Importa-as quando quiseres.';

  @override
  String get savedSharesLater => 'Depois';

  @override
  String get kidCanteenAsk => 'Almoça na cantina durante a semana?';

  @override
  String get kidCanteenWeekdays => 'Sim, de segunda a sexta';

  @override
  String get kidCanteenNever => 'Não, em casa';

  @override
  String get shopRangeTitle => 'Para quantos dias?';

  @override
  String get shopRangeHint =>
      'A lista traz o que pedem as refeições do plano nesses dias.';

  @override
  String get shopRangeTwo => 'Hoje e amanhã';

  @override
  String get shopRangeThree => 'Os próximos 3 dias';

  @override
  String get shopRangeWeek => 'A semana toda';

  @override
  String get avPhotoGallery => 'A tua foto';

  @override
  String get avPhotoCamera => 'Tirar foto';

  @override
  String get hiFieldOwner => 'De quem é?';

  @override
  String get hiOwnerHome => 'Da casa';

  @override
  String hiOwnerOf(String name) {
    return 'De $name';
  }

  @override
  String get billPayDay => 'Dia de cobrança';

  @override
  String get billPayDayNone => 'Sem dia fixo';

  @override
  String billPaysOn(int day) {
    return 'Cobrado no dia $day';
  }

  @override
  String modPetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count animais',
      one: '1 animal',
    );
    return '$_temp0';
  }

  @override
  String get modPetsSub => 'Comida, vacinas e veterinário, à mão';

  @override
  String modCarsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count carros',
      one: '1 carro',
    );
    return '$_temp0';
  }

  @override
  String get modCarsSub => 'Inspeção, seguro e revisões sem sustos';

  @override
  String modGuestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count refeições com convidados',
      one: '1 refeição com convidados',
      zero: 'Nada à vista',
    );
    return '$_temp0';
  }

  @override
  String get modGuestsSub => 'Menu, compras e tarefas de cada refeição';

  @override
  String modBillsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contas e contratos',
      one: '1 conta ou contrato',
    );
    return '$_temp0';
  }

  @override
  String get modBillsSub => 'O que pagas e quando renova';

  @override
  String get warmNothingSoon => 'tudo dentro do prazo';

  @override
  String get casaAlsoForHome => 'Também para a tua casa';

  @override
  String get casaTurnOn => 'Ativar';

  @override
  String get casaManage => 'Adicionar ou remover secções';

  @override
  String get loginCheckEmailTitle => 'Vê o teu email';

  @override
  String loginCheckEmailBody(String email) {
    return 'Enviámos um link para $email. Abre-o neste telemóvel e entras logo.';
  }

  @override
  String get loginCheckEmailDone => 'Já confirmei';

  @override
  String get loginEmailResend => 'Reenviar o email';

  @override
  String get loginEmailResent => 'Voltámos a enviá-lo.';

  @override
  String planPastEmpty(String meals) {
    return 'Já passou sem registo: $meals';
  }

  @override
  String get planPastEmptyAdd => 'Registar';

  @override
  String get planFillThisDay => 'Preencher este dia';

  @override
  String planFillDays(int count) {
    return 'Preencher estes $count dias';
  }

  @override
  String tskSplitFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas sem ninguém',
      one: '1 tarefa sem ninguém',
    );
    return '$_temp0';
  }

  @override
  String get tskSplitDo => 'Repartir';

  @override
  String tskSplitDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas repartidas por igual',
      one: '1 tarefa repartida',
    );
    return '$_temp0';
  }

  @override
  String homeFreezeFirst(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Congela já: $names. Expiram antes do dia do plano',
      one: 'Congela já: $names. Expira antes do dia do plano',
    );
    return '$_temp0';
  }

  @override
  String get homeFreezeFirstSub => 'Passa para o congelador e tira na véspera';

  @override
  String get homeJoinName => 'O teu nome';

  @override
  String get homeJoinNameNeeded =>
      'Diz-nos o teu nome para que em casa saibam quem és';

  @override
  String get cmTimeUp => 'Acabou o tempo';

  @override
  String get cmResume => 'Continuar a cozinhar';

  @override
  String get cmLateAlarm => 'Com o telemóvel bloqueado pode tocar com atraso.';

  @override
  String get cmAllow => 'Permitir';

  @override
  String get cmLess => 'Menos tempo';

  @override
  String get cmMore => 'Mais tempo';

  @override
  String voiceLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Faltam $minutes minutos',
      one: 'Falta 1 minuto',
    );
    return '$_temp0.';
  }

  @override
  String get cmNextShort => 'Seguinte';

  @override
  String cmSetTimer(int minutes) {
    return 'Pôr $minutes min';
  }

  @override
  String get homeCookedDone => 'Já está feita';

  @override
  String get pcPlanDeducted =>
      'O plano já o descontou de Em casa à hora da refeição.';

  @override
  String get fsTasks => 'Põe as tarefas da casa';

  @override
  String get fsTasksSub => 'Começa pelas do costume e tira as que não fazem.';

  @override
  String get kidMonToFri => 'De lunes a viernes';

  @override
  String get kidEveryDay => 'Todos los días';

  @override
  String pqFoodsCount(int tried, int total) {
    return '$tried de $total';
  }

  @override
  String get pqFoodsNone => 'Ninguno todavía';

  @override
  String get pqFoodsDone => 'Todos probados';
}
