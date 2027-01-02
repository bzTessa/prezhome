// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String avTitle(String name) {
    return 'Scegli il disegno di $name';
  }

  @override
  String get avPick => 'Disegno del profilo';

  @override
  String get avSub =>
      'Si vedrà nelle faccende, nella divisione e nel punteggio';

  @override
  String get avUseInitial => 'Iniziale';

  @override
  String avChange(String name) {
    return 'Cambia il disegno di $name';
  }

  @override
  String tabLabel(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'inicio': 'Oggi',
      'comidas': 'Pasti',
      'compra': 'Spesa',
      'despensa': 'Dispensa',
      'tareas': 'Casa',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get country => 'Paese';

  @override
  String get countryHint => 'Valuta, supermercati e prezzi di riferimento';

  @override
  String get continueLabel => 'Continua';

  @override
  String get back => 'Indietro';

  @override
  String get oneMoment => 'Un momento…';

  @override
  String get retry => 'Riprova';

  @override
  String get loginAccountCreated => 'Account creato. Benvenuto su PrezHome';

  @override
  String get loginConfirmEmailSent =>
      'Ti abbiamo inviato un\'email per confermare l\'account. Aprila da questo telefono e accederai.';

  @override
  String get loginAuthError => 'Errore di accesso';

  @override
  String loginProviderError(String provider) {
    return 'Impossibile accedere con $provider';
  }

  @override
  String get loginResetNeedsEmail =>
      'Scrivi prima la tua email e ti invierò il link per reimpostare la password.';

  @override
  String get loginResetSent =>
      'Ti ho inviato un\'email per reimpostare la password.';

  @override
  String get loginResetError => 'Impossibile inviare l\'email';

  @override
  String get loginWelcomeBack => 'Bentornato';

  @override
  String get loginCreateAccount => 'Crea il tuo account';

  @override
  String get loginTagline => 'PrezHome, la tua casa organizzata';

  @override
  String loginContinueWith(String provider) {
    return 'Continua con $provider';
  }

  @override
  String get loginOrEmail => 'o con la tua email';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginEmailInvalid => 'Inserisci un\'email valida';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginShowPassword => 'Mostra password';

  @override
  String get loginHidePassword => 'Nascondi password';

  @override
  String get loginPasswordShort => 'Almeno 6 caratteri';

  @override
  String get loginForgot => 'Hai dimenticato la password?';

  @override
  String get loginSignIn => 'Accedi';

  @override
  String get loginSignUp => 'Registrati';

  @override
  String get loginNoAccount => 'Non hai un account? Registrati';

  @override
  String get loginHaveAccount => 'Hai già un account? Accedi';

  @override
  String get homeCodeFormat =>
      'Il codice ha 8 lettere e numeri (ad esempio ABCD-EFGH).';

  @override
  String get homeSetupError => 'Impossibile configurare la casa';

  @override
  String get homeLastStep => 'Ultimo passo: la tua casa';

  @override
  String get homeCreateHint =>
      'Creala ora e, quando vuoi, invita chi vive con te da Oggi.';

  @override
  String get homeCreate => 'Crea la mia casa';

  @override
  String get homeInvited => 'Sono stato invitato in una casa';

  @override
  String get homeInviteCode => 'Codice di invito';

  @override
  String get homeJoin => 'Unisciti a una casa';

  @override
  String get sessionLoadError => 'Impossibile caricare il tuo profilo.';

  @override
  String get onbSectionHome => 'La tua casa';

  @override
  String get onbPeopleTitle => 'Chi vive in casa?';

  @override
  String get onbPeopleHint =>
      'Anche chi non userà l\'app. Servono per porzioni, faccende e lo spazio dei piccoli.';

  @override
  String get onbSectionGoals => 'Ciò che ti impegna';

  @override
  String get onbGoalsTitle => 'Cosa vuoi toglierti dalla testa?';

  @override
  String get onbGoalsHint =>
      'Scegli tutto ciò che vuoi. Il resto resterà nascosto.';

  @override
  String get onbPickOne => 'Scegline almeno una';

  @override
  String onbContinueCount(int count) {
    return 'Continua ($count)';
  }

  @override
  String get onbSectionKitchen => 'In cucina';

  @override
  String get onbCookingTitle => 'Come cucinate?';

  @override
  String get onbCookingHint =>
      'Così sappiamo se organizzare preparazioni e congelatore.';

  @override
  String get onbSectionShopping => 'La spesa';

  @override
  String get onbShopTitle => 'Dove fai la spesa?';

  @override
  String get onbShopHint =>
      'Il primo sarà il tuo supermercato principale: cercheremo lì i prodotti della tua lista della spesa.';

  @override
  String get onbSkipSeeHome => 'Salta e vedi la mia casa';

  @override
  String get onbSeeHome => 'Vedi la mia casa';

  @override
  String get onbSlogan => 'Casa in ordine, mente tranquilla.';

  @override
  String get onbStart => 'Inizia';

  @override
  String get onbHaveAccount => 'Ho già un account';

  @override
  String get onbOneLess => 'Una in meno';

  @override
  String get onbOneMore => 'Una in più';

  @override
  String onbPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: 'Solo io',
    );
    return '$_temp0';
  }

  @override
  String get onbProfileBadge => 'Il tuo profilo di casa';

  @override
  String onbProfileName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo': 'In solitaria',
      'duo': 'Il duo',
      'tribu': 'La tribù',
      'other': 'La famiglia',
    });
    return '$_temp0';
  }

  @override
  String onbProfileDescription(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo':
          'Tutta la casa dipende da te. PrezHome ricorda cosa c\'è, cosa scade e cosa tocca fare, così non devi farlo tu.',
      'duo':
          'Due persone, una casa. PrezHome divide il carico in modo visibile, così nessuno deve tenere tutto a mente.',
      'familia':
          'Ognuno con i suoi orari, i suoi gusti e le sue cose. PrezHome pianifica pasti, spesa e faccende pensando a tutti, e ricorda a ciascuno ciò che gli spetta.',
      'other':
          'Tante bocche e tante cose insieme. PrezHome pianifica pasti, spesa e faccende per tutti, e ricorda a ognuno la sua parte.',
    });
    return '$_temp0';
  }

  @override
  String get onbLoadToday => 'Carico mentale oggi';

  @override
  String get onbLoadWithApp => 'Con PrezHome';

  @override
  String onbLoad(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'pesante',
      'medium': 'media',
      'other': 'leggera',
    });
    return '$_temp0';
  }

  @override
  String get onbCreateAccount => 'Crea il mio account';

  @override
  String onbFeature(String f) {
    String _temp0 = intl.Intl.selectLogic(f, {
      'compra': 'Lista della spesa',
      'comidas': 'Cosa mangiamo',
      'despensa': 'Dispensa e scadenze',
      'tareas': 'La casa e le faccende',
      'other': 'Spese di casa',
    });
    return '$_temp0';
  }

  @override
  String goalLabel(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Cosa mangiamo',
      'compra': 'La spesa',
      'despensa': 'Cosa c\'è in casa',
      'tareas': 'Faccende di casa',
      'lote': 'Cucinare in anticipo',
      'other': 'Spese di casa',
    });
    return '$_temp0';
  }

  @override
  String goalHint(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Piano pasti e ricette',
      'compra': 'Una lista che si scrive da sola',
      'despensa': 'Dispensa, frigo e scadenze',
      'tareas': 'Divisione giusta e promemoria',
      'lote': 'Contenitori e congelatore in ordine',
      'other': 'Budget e scontrini',
    });
    return '$_temp0';
  }

  @override
  String cookingLabel(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Ogni giorno',
      'lote': 'In anticipo',
      'mixto': 'Un po\' e un po\'',
      'other': 'Quasi mai',
    });
    return '$_temp0';
  }

  @override
  String cookingHint(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Cucino al momento',
      'lote': 'Preparo più giorni in una volta',
      'mixto': 'Alcuni giorni in anticipo',
      'other': 'Mangio fuori o qualcosa di veloce',
    });
    return '$_temp0';
  }

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Buongiorno',
      'afternoon': 'Buon pomeriggio',
      'other': 'Buonasera',
    });
    return '$_temp0';
  }

  @override
  String get homeCustomize => 'Personalizza Oggi';

  @override
  String get homeYourData => 'I tuoi dati';

  @override
  String get homeYourHome => 'La tua casa';

  @override
  String homeTodayTag(String meal) {
    return 'Oggi · $meal';
  }

  @override
  String mealType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Colazione',
      'lunch': 'Pranzo',
      'snack': 'Merenda',
      'dinner': 'Cena',
      'dessert': 'Dolce',
      'drink': 'Bevanda',
      'other': 'Pasto',
    });
    return '$_temp0';
  }

  @override
  String get homeEatingOut => 'Fuori casa';

  @override
  String get homeWhatToEat => 'Cosa mangiamo oggi?';

  @override
  String get homeNothingPlanned =>
      'Non c\'è ancora niente in programma per oggi.';

  @override
  String get homePlan => 'Pianifica';

  @override
  String get homeWithWhatIHave => 'Con quello che ho';

  @override
  String get homeExpiring => 'In scadenza';

  @override
  String homeTasksToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faccende oggi',
      one: 'Faccenda oggi',
    );
    return '$_temp0';
  }

  @override
  String get homeInShopping => 'Nella spesa';

  @override
  String get homeShortcuts => 'Scorciatoie';

  @override
  String get homeForToday => 'Per oggi';

  @override
  String get homeSeeAll => 'Vedi tutto';

  @override
  String get homeYourDay => 'La tua giornata';

  @override
  String get homeNextUp => 'Prossimo passo';

  @override
  String get homeNextDone => 'Fatto';

  @override
  String get homeNextLater => 'Più tardi';

  @override
  String get homeNextOpen => 'Apri';

  @override
  String homeDefrost(String names) {
    return 'Da togliere dal freezer: $names';
  }

  @override
  String homeExpiringLine(String names) {
    return 'In scadenza: $names';
  }

  @override
  String homeExpiredLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti scaduti',
      one: '1 prodotto scaduto',
    );
    return '$_temp0';
  }

  @override
  String homeExpiredShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scaduti',
      one: '1 scaduto',
    );
    return '$_temp0';
  }

  @override
  String homeMoreTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e altre $count faccende',
      one: 'e 1 altra faccenda',
    );
    return '$_temp0';
  }

  @override
  String homeShoppingLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti nella lista della spesa',
      one: '1 prodotto nella lista della spesa',
    );
    return '$_temp0';
  }

  @override
  String get homeAllDone => 'La casa è in ordine';

  @override
  String get homeAllDoneSub => 'Non resta niente da fare per oggi.';

  @override
  String homePoints(int points) {
    return '$points pt';
  }

  @override
  String homePointsSnack(int points) {
    return '+$points punti';
  }

  @override
  String get homeToday => 'Oggi';

  @override
  String get homeTomorrow => 'Domani';

  @override
  String get homeCaloriesTitle => 'Calcola il tuo obiettivo di calorie';

  @override
  String get homeCaloriesHint =>
      'Rispondi a qualche domanda veloce e adatterò PrezHome a te.';

  @override
  String homeOf(String total) {
    return 'di $total';
  }

  @override
  String get homeCaloriesToday => 'Calorie di oggi';

  @override
  String homeKcal(int kcal) {
    return '$kcal kcal';
  }

  @override
  String homeKcalLeft(int kcal) {
    return 'Ti restano $kcal kcal';
  }

  @override
  String homeKcalOver(int kcal) {
    return 'Hai superato di $kcal kcal';
  }

  @override
  String get homeMonthSpend => 'Spesa del mese';

  @override
  String homeMoneyLeft(String amount) {
    return 'Ti restano $amount';
  }

  @override
  String homeMoneyOver(String amount) {
    return 'Hai superato il budget di $amount';
  }

  @override
  String get save => 'Salva';

  @override
  String get homeCardsSection => 'Schede (trascina per ordinare)';

  @override
  String get homeQuickSection => 'Accessi rapidi';

  @override
  String get homeQuickHint =>
      'Scegli le scorciatoie che vedrai in cima a Oggi.';

  @override
  String dashCard(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'meals': 'Pasti di oggi',
      'calories': 'Calorie di oggi',
      'tasks': 'Faccende',
      'other': 'Spesa del mese',
    });
    return '$_temp0';
  }

  @override
  String quickAction(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'add_inventory': 'Aggiungi alla dispensa',
      'scan_ticket': 'Scansiona scontrino',
      'shopping': 'Lista della spesa',
      'add_recipe': 'Nuova ricetta',
      'meal_plan': 'Piano settimanale',
      'other': 'Diario delle calorie',
    });
    return '$_temp0';
  }

  @override
  String get shopPickStore => 'Scegli supermercato';

  @override
  String get shopStoreModeOn => 'Sono al negozio';

  @override
  String get shopStoreModeOff => 'Esci dalla modalità negozio';

  @override
  String get shopAddFromPlan => 'Aggiungi il piano della settimana';

  @override
  String get shopListOptions => 'Opzioni della lista';

  @override
  String get shopAllInCart => 'Tutto nel carrello';

  @override
  String shopPending(int pending, int done) {
    return '$pending da comprare · $done nel carrello';
  }

  @override
  String shopUnpriced(int count) {
    return ' · $count senza prezzo';
  }

  @override
  String get shopAddProduct => 'Aggiungi prodotto';

  @override
  String get shopSearchStore => 'Cerca nel supermercato';

  @override
  String get shopAddDetailed => 'Aggiungi con dettagli';

  @override
  String get moreOptions => 'Altre opzioni';

  @override
  String get less => 'Meno';

  @override
  String get more => 'Più';

  @override
  String shopAdded(String name) {
    return '$name, aggiunto';
  }

  @override
  String shopAdd(String name) {
    return 'Aggiungi $name';
  }

  @override
  String get shopLiveOffline =>
      'Nessuna connessione in tempo reale; si aggiornerà ricaricando.';

  @override
  String get couldNotUpdate => 'Impossibile aggiornare';

  @override
  String shopSavedToPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti salvati in casa',
      one: '1 prodotto salvato in casa',
    );
    return '$_temp0';
  }

  @override
  String get shopRemoveFromList => 'Togli dalla lista';

  @override
  String shopRemovedOne(String name) {
    return 'Tolto \"$name\"';
  }

  @override
  String get couldNotChangePhoto => 'Impossibile cambiare la foto';

  @override
  String get shopAddToList => 'Aggiungi alla lista';

  @override
  String get shopTypeFood => 'Cibo';

  @override
  String get shopTypeHome => 'Casa/Pulizia';

  @override
  String get name => 'Nome';

  @override
  String get product => 'Prodotto';

  @override
  String get quantity => 'Quantità';

  @override
  String get unit => 'Unità';

  @override
  String get cancel => 'Annulla';

  @override
  String get add => 'Aggiungi';

  @override
  String get nameEmpty => 'Il nome non può essere vuoto.';

  @override
  String get couldNotAdd => 'Impossibile aggiungere';

  @override
  String get shopPlanAllAtHome => 'Hai già in casa tutto quello del piano';

  @override
  String shopAddedFromPlan(int count) {
    return 'Aggiunti $count prodotti dal piano';
  }

  @override
  String get shopListTitle => 'Lista della spesa';

  @override
  String get shopMainList => 'Lista principale';

  @override
  String get couldNotCreateList => 'Impossibile creare la lista';

  @override
  String get shopRecipesUseStore =>
      'I prodotti della tua lista verranno cercati in questo supermercato. Le ricette vanno bene per qualsiasi.';

  @override
  String get shopStoreSaveError =>
      'Impossibile salvare il supermercato. Riprova.';

  @override
  String get shopGroupByAisle => 'Raggruppa per corsia';

  @override
  String get shopGroupHint => 'Verdure, carne, pulizia…';

  @override
  String get shopShowPhotos => 'Mostra foto dei prodotti';

  @override
  String get shopShowIcons => 'Mostra disegni quando non c\'è la foto';

  @override
  String get shopMyLists => 'Le mie liste';

  @override
  String get categories => 'Categorie';

  @override
  String get shopFinish => 'Finisci la spesa';

  @override
  String shopFinishCount(int count) {
    return 'Termina la spesa ($count)';
  }

  @override
  String get shopScanTicket => 'Scansiona scontrino';

  @override
  String get shopAllBought => 'Tutto nel carrello';

  @override
  String get shopToBuy => 'Da comprare';

  @override
  String get shopUsual => 'Il solito';

  @override
  String get shopInCart => 'Nel carrello';

  @override
  String shopRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tolti $count prodotti',
      one: 'Tolto 1 prodotto',
    );
    return '$_temp0';
  }

  @override
  String get couldNotRemove => 'Impossibile togliere';

  @override
  String get undo => 'Annulla';

  @override
  String get couldNotUndo => 'Impossibile annullare';

  @override
  String get shopToCart => 'Nel carrello';

  @override
  String get shopFromPlan => 'Dal piano';

  @override
  String get shopCountIn => 'Contare in';

  @override
  String get shopCountPack => 'Confezioni del supermercato';

  @override
  String get shopCountPiece => 'Pezzi';

  @override
  String get shopCountWeight => 'Peso o volume';

  @override
  String get shopPackNotFound => 'Confezione non trovata nel tuo supermercato';

  @override
  String shopPackNeed(String need) {
    return 'per $need';
  }

  @override
  String get changePhoto => 'Cambia foto';

  @override
  String get shopEmptyTitle => 'La tua lista è vuota';

  @override
  String get shopEmptyHint =>
      'Scrivi sopra ciò che ti serve o porta quello del piano.';

  @override
  String get shopFromPlanAction => 'Dal piano';

  @override
  String get shopDoneTitle => 'Spesa completata';

  @override
  String get shopDoneHint => 'Hai tutto quello della lista. Ottimo lavoro!';

  @override
  String panUsedInOne(String meal) {
    return 'Tolto ciò che hai usato per $meal';
  }

  @override
  String panUsedInMany(int count) {
    return 'Tolto ciò che hai usato per $count pasti del piano';
  }

  @override
  String get view => 'Vedi';

  @override
  String get couldNotDelete => 'Impossibile eliminare';

  @override
  String panNoLongerShop(String name) {
    return '$name non apparirà più nella spesa.';
  }

  @override
  String panBackToShop(String name) {
    return '$name riapparirà nella spesa.';
  }

  @override
  String panCouldNotMarkOut(String name) {
    return 'Impossibile segnare $name come finito';
  }

  @override
  String panMarkedOut(String name) {
    return 'Ho segnato $name come finito.';
  }

  @override
  String panOutNotAdded(String name) {
    return '$name è finito, ma non sono riuscito ad aggiungerlo alla spesa';
  }

  @override
  String panAlreadyInList(String name) {
    return '$name è già nella tua lista della spesa.';
  }

  @override
  String panAddedToShop(String name) {
    return 'Ho aggiunto $name alla spesa';
  }

  @override
  String get panAddManual => 'Aggiungi a mano';

  @override
  String get panScanBarcode => 'Scansiona codice a barre';

  @override
  String get panFreezeDish => 'Piatto cucinato in freezer';

  @override
  String get panFreezeDishHint => 'Scegli la ricetta e quante porzioni';

  @override
  String get panSaveRecipeFirst => 'Prima salva una ricetta.';

  @override
  String get panWhichDish => 'Quale piatto congeli?';

  @override
  String get panHowManyServings => 'Quante porzioni congeli?';

  @override
  String get panTitle => 'Dispensa e frigo';

  @override
  String get panAddTooltip => 'Aggiungi alla dispensa';

  @override
  String get panLoadError => 'Impossibile caricare l\'inventario';

  @override
  String get panEmptyTitle => 'La tua dispensa è vuota';

  @override
  String get panEmptyHint =>
      'Aggiungi ciò che hai in casa o spunta la spesa e arriverà da solo.';

  @override
  String get panAddProduct => 'Aggiungi prodotto';

  @override
  String get panWhatToCook => 'Cosa cucino con questo?';

  @override
  String panReviewTitle(int position, int total) {
    return 'Controllo rapido · $position di $total';
  }

  @override
  String panReviewAsk(String name) {
    return 'Ancora buono: $name?';
  }

  @override
  String panReviewExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    return 'Scaduto da $_temp0';
  }

  @override
  String get panReviewOk => 'Ancora buono';

  @override
  String get panReviewUsed => 'Finito';

  @override
  String get panReviewThrown => 'Buttato';

  @override
  String get panExpiringHeader => 'Scaduti e in scadenza';

  @override
  String get panNothingHere => 'Qui non c\'è niente.';

  @override
  String kitchenZone(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'nevera': 'Frigo',
      'congelador': 'Freezer',
      'despensa': 'Dispensa',
      'bebidas': 'Bevande',
      'especias': 'Condimenti',
      'limpieza': 'Pulizia',
      'hogar': 'Varie',
      'other': '$zone',
    });
    return '$_temp0';
  }

  @override
  String get kitchenReview => 'Controlla';

  @override
  String expiryGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'expired': 'Scaduto',
      'week': 'Questa settimana',
      'later': 'Più avanti',
      'other': 'Senza data',
    });
    return '$_temp0';
  }

  @override
  String panExpiredAgo(int days) {
    return 'Scaduto da $days giorni';
  }

  @override
  String get panExpiredYesterday => 'Scaduto ieri';

  @override
  String get panExpiresToday => 'Scade oggi';

  @override
  String get panExpiresTomorrow => 'Scade domani';

  @override
  String panExpiresIn(int days) {
    return 'Scade tra $days giorni';
  }

  @override
  String panDays(int days) {
    return '$days giorni';
  }

  @override
  String get panNotBought => 'Non si compra';

  @override
  String get panConsumed => 'Consumato';

  @override
  String get panToShopping => 'Alla spesa';

  @override
  String panCouldNotAddToShop(String name) {
    return 'Non sono riuscito ad aggiungere $name alla spesa';
  }

  @override
  String panExpiredDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scaduti eliminati',
      one: 'Scaduto eliminato',
    );
    return '$_temp0';
  }

  @override
  String get panMyKitchen => 'La mia cucina';

  @override
  String get panUsedHistory => 'Ciò che è stato consumato';

  @override
  String get panNothingExpired => 'Niente di scaduto';

  @override
  String panDeleteExpired(int count) {
    return 'Elimina scaduti ($count)';
  }

  @override
  String panEmptyZone(String where) {
    return 'Svuota $where';
  }

  @override
  String panEmptyAsk(String where) {
    return 'Svuotare $where?';
  }

  @override
  String panWillDelete(int count) {
    return 'Verranno eliminati $count prodotti.';
  }

  @override
  String get panEmpty => 'Svuota';

  @override
  String panDeleted(int count) {
    return '$count prodotti eliminati';
  }

  @override
  String get edit => 'Modifica';

  @override
  String get panShopAgain => 'Aggiungi di nuovo alla spesa';

  @override
  String get panDontShop => 'Non aggiungere alla spesa';

  @override
  String get panStapleHint => 'Per i prodotti base che hai sempre';

  @override
  String get panWillAddToShop => 'Lo aggiungerò alla spesa';

  @override
  String get delete => 'Elimina';

  @override
  String panDeleteAsk(String name) {
    return 'Eliminare $name?';
  }

  @override
  String panConsumedOn(String name, String day) {
    return '$name, consumato $day';
  }

  @override
  String get todayLower => 'oggi';

  @override
  String get yesterdayLower => 'ieri';

  @override
  String panOnDate(int day, int month) {
    return 'il $day/$month';
  }

  @override
  String get panWhen => 'Quando?';

  @override
  String get today => 'Oggi';

  @override
  String get yesterday => 'Ieri';

  @override
  String get panOtherDay => 'Un altro giorno';

  @override
  String get panWhichDay => 'Quale giorno?';

  @override
  String get panHowMany => 'Quanti?';

  @override
  String panAll(String qty) {
    return 'Tutto ($qty)';
  }

  @override
  String get couldNotLoad => 'Impossibile caricare';

  @override
  String get panNothingYet => 'Ancora niente.';

  @override
  String get panWhenCooking => 'Cucinando';

  @override
  String get planHowLong => 'Per quanto tempo?';

  @override
  String get thisWeek => 'Questa settimana';

  @override
  String planWeeks(int count) {
    return '$count settimane';
  }

  @override
  String get planMonth4 => 'Un mese (4 settimane)';

  @override
  String get planPickDates => 'Scegli le date';

  @override
  String get planDates => 'Date del piano';

  @override
  String get planMaxTwoMonths => 'Al massimo due mesi alla volta.';

  @override
  String planCostEstimate(String amount) {
    return 'Questo piano ti costerà circa $amount di ingredienti.';
  }

  @override
  String get planReadyAllHome =>
      'Piano pronto. Hai già in casa tutto il necessario';

  @override
  String planListReady(int count) {
    return 'Piano pronto. Lista della spesa con $count prodotti';
  }

  @override
  String get planBackInPlan => 'È di nuovo nel piano';

  @override
  String planEntryTitle(String meal, String recipe) {
    return '$meal · $recipe';
  }

  @override
  String get planNoRecipe => 'Senza ricetta';

  @override
  String get planChangeRecipe => 'Cambia ricetta';

  @override
  String get planWhoEats => 'Chi mangia';

  @override
  String get planMarkHome => 'Segna a casa';

  @override
  String get planMarkOut => 'Segna come fuori';

  @override
  String get planStopRepeat => 'Smetti di ripetere';

  @override
  String get planStopRepeatHint => 'Toglie le prossime volte';

  @override
  String get planRepeat => 'Ripeti';

  @override
  String get planRepeatHint => 'Ogni giorno, ogni settimana… o per sempre';

  @override
  String get planRemove => 'Togli dal piano';

  @override
  String planRepeatTitle(String meal) {
    return 'Ripeti $meal';
  }

  @override
  String get planHowOften => 'Ogni quanto?';

  @override
  String planEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ogni $days giorni',
      one: 'Ogni giorno',
    );
    return '$_temp0';
  }

  @override
  String planEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Ogni $weeks settimane',
      one: 'Ogni settimana',
    );
    return '$_temp0';
  }

  @override
  String get planUntilWhen => 'Fino a quando?';

  @override
  String get planForever => 'Per sempre';

  @override
  String planMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi',
      one: '1 mese',
    );
    return '$_temp0';
  }

  @override
  String get planRepeatDone =>
      'Fatto. Lo vedrai nel piano nelle prossime settimane; se un giorno ha già altro, resta così.';

  @override
  String get planWhoAtHome => 'Chi mangia a casa?';

  @override
  String get planCalendarPermission =>
      'Consenti l\'accesso al calendario nelle impostazioni del telefono';

  @override
  String get planInFast => 'Cade durante il digiuno';

  @override
  String get planSettings => 'Impostazioni del piano';

  @override
  String get planBatchCook => 'Cucino in anticipo';

  @override
  String get planBatchCookHint => 'Giorno di spesa, di cucina e contenitori';

  @override
  String get planAddDish => 'Aggiungi un altro piatto';

  @override
  String get planAutoDessert => 'Dolce automatico';

  @override
  String get planAutoDessertHint => 'Il piano aggiunge un dolce a questi pasti';

  @override
  String get planBoughtReady => 'Comprato pronto';

  @override
  String get planBoughtReadyHint =>
      'Un piatto pronto del supermercato, senza cucinare';

  @override
  String get planYourReady => 'I tuoi piatti pronti';

  @override
  String get planReadySearch => 'Cerca al supermercato';

  @override
  String get planReadyEmpty =>
      'Non hai ancora piatti pronti di fiducia. Cercali nel catalogo del supermercato.';

  @override
  String get planReadyMain => 'Piatto';

  @override
  String get planReadyDessert => 'Dolce';

  @override
  String get planReadyKcal => 'Calorie per porzione (facoltativo)';

  @override
  String get planReadyRemove => 'Togli dai tuoi piatti pronti';

  @override
  String get planTimes => 'Orari';

  @override
  String get planFasting => 'Digiuno intermittente';

  @override
  String get no => 'No';

  @override
  String planEatWindow(String from, String to) {
    return 'Mangi dalle $from alle $to. Si sposta con l\'orario della cena.';
  }

  @override
  String get planCalendar => 'Calendario';

  @override
  String get planToCalendar => 'Passa al calendario';

  @override
  String get planCalendarLinked => 'Calendario collegato';

  @override
  String get planCalendarHint =>
      'Pasti e attività con orario, in Google Calendar';

  @override
  String get planCalendarUpdates => 'Si aggiorna aprendo il piano';

  @override
  String get remove => 'Togli';

  @override
  String get planPickRecipe => 'Scegli una ricetta';

  @override
  String get planDayFull => 'Quel giorno ha già tutti i pasti.';

  @override
  String get planWhichMeal => 'Quale pasto aggiungi?';

  @override
  String get planTitle => 'Piano settimanale';

  @override
  String get planNoHome => 'Non fai parte di nessuna casa.';

  @override
  String get planMake => 'Crea piano';

  @override
  String get planRemake => 'Rifai piano';

  @override
  String get planNeedRecipes => 'Aggiungi prima qualche ricetta';

  @override
  String get planNeedRecipesHint =>
      'Il pianificatore distribuisce le tue ricette nella settimana. Salvane qualcuna in Ricette o parti da alcune casalinghe e preparo settimana e spesa.';

  @override
  String get planPrevWeek => 'Settimana precedente';

  @override
  String get planNextWeekLabel => 'La prossima settimana';

  @override
  String get planLastWeek => 'La settimana scorsa';

  @override
  String get planWeek => 'Settimana';

  @override
  String get planBackToToday => 'Torna a oggi';

  @override
  String get planNextWeek => 'Settimana successiva';

  @override
  String get planDay => 'Giorno';

  @override
  String get planMonthCalendar => 'Calendario del mese';

  @override
  String get planNoPlanYet => 'Ancora nessun piano per questa settimana.';

  @override
  String get recipe => 'Ricetta';

  @override
  String get planCookMode => 'Modalità cucina';

  @override
  String get planCookWeek => 'Cucina la settimana in una volta';

  @override
  String get planBatch => 'Cucina in anticipo';

  @override
  String planCookDays(int days, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni di cucina',
      one: '1 giorno di cucina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: '$recipes ricette',
      one: '1 ricetta',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get planBatchEmpty =>
      'Con il piano pronto ti dico quando fare la spesa, quando cucinare e cosa va in frigo o in freezer.';

  @override
  String get planCookedToFreezer => 'Cucinato · in freezer';

  @override
  String planFrozen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count piatti salvati in freezer.',
      one: 'Salvato in freezer con la sua foto.',
    );
    return '$_temp0';
  }

  @override
  String get planEnergyLow => 'Poco';

  @override
  String get planEnergyNormal => 'Normale';

  @override
  String get planEnergyHigh => 'Molto';

  @override
  String get planEnergyHint =>
      'Con \"poco\" il piano sceglie ricette veloci e usa il congelatore e i tuoi piatti pronti.';

  @override
  String get planHowMuchCook => 'Quanto cucinare';

  @override
  String planServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porzioni',
      one: '1 porzione',
    );
    return '$_temp0';
  }

  @override
  String get close => 'Chiudi';

  @override
  String get planSearchRecipe => 'Cerca ricetta...';

  @override
  String get planNoMatch => 'Nessuna ricetta corrispondente.';

  @override
  String get diaDeleteError => 'Impossibile eliminare il pasto.';

  @override
  String get diaManual => 'A mano';

  @override
  String get diaManualHint => 'Scrivi il nome e le calorie';

  @override
  String get diaFromRecipe => 'Da una ricetta';

  @override
  String get diaFromRecipeHint => 'Registra una tua ricetta come pasto';

  @override
  String get diaWithPhoto => 'Con una foto';

  @override
  String get diaWithPhotoHint =>
      'Fai una foto al piatto e calcoliamo le calorie';

  @override
  String get diaAddManual => 'Aggiungi a mano';

  @override
  String get diaKcalField => 'Calorie (kcal)';

  @override
  String get diaMealTypeOptional => 'Tipo di pasto (facoltativo)';

  @override
  String get diaNoType => 'Senza tipo';

  @override
  String get diaProteinG => 'Proteine (g)';

  @override
  String get diaCarbsG => 'Carboidrati (g)';

  @override
  String get diaFatG => 'Grassi (g)';

  @override
  String get diaNeedNameKcal => 'Inserisci almeno un nome e le calorie.';

  @override
  String get diaSaveError => 'Impossibile salvare il pasto.';

  @override
  String get diaRecipesLoadError => 'Impossibile caricare le ricette.';

  @override
  String get diaNoRecipes => 'Non hai ancora ricette da registrare.';

  @override
  String diaKcalPerServing(int kcal) {
    return '$kcal kcal a porzione';
  }

  @override
  String get diaNoKcal => 'Nessuna caloria registrata';

  @override
  String get diaServings => 'Porzioni';

  @override
  String get diaServingsError =>
      'Inserisci un numero di porzioni maggiore di 0.';

  @override
  String get diaLog => 'Registra';

  @override
  String get diaRecipeLogError => 'Impossibile registrare la ricetta.';

  @override
  String get diaTitle => 'Il mio diario';

  @override
  String get diaAddMeal => 'Aggiungi pasto';

  @override
  String get previous => 'Precedente';

  @override
  String get next => 'Successivo';

  @override
  String get diaDayCalories => 'Calorie del giorno';

  @override
  String diaOfTarget(int kcal) {
    return 'su $kcal kcal';
  }

  @override
  String get diaNoTarget =>
      'Completa il tuo profilo per fissare un obiettivo calorico giornaliero e vedere quanto ti resta ogni giorno.';

  @override
  String get diaCompleteProfile => 'Completa il mio profilo';

  @override
  String get diaOthers => 'Altri';

  @override
  String get diaMeal => 'Pasto';

  @override
  String get diaLast7 => 'I tuoi ultimi 7 giorni';

  @override
  String diaTargetPerDay(int kcal) {
    return 'Obiettivo: $kcal kcal al giorno';
  }

  @override
  String get diaTarget => 'Obiettivo';

  @override
  String get diaTodaySplit => 'Ripartizione di oggi';

  @override
  String get diaNoMacros => 'Ancora nessun macro registrato oggi.';

  @override
  String get diaProtein => 'Proteine';

  @override
  String get diaCarbs => 'Carboidrati';

  @override
  String get diaFat => 'Grassi';

  @override
  String get diaAteThePlan => 'Hai mangiato quello del piano?';

  @override
  String diaAskLine(String day, String meal, String name, int kcal) {
    return '$day, $meal: $name · $kcal kcal';
  }

  @override
  String get yes => 'Sì';

  @override
  String get diaAnswerError => 'Impossibile salvare la risposta.';

  @override
  String get diaAskFirst => 'Chiedimi prima di registrare il piano';

  @override
  String get diaAskOn => 'Ti chiediamo se hai mangiato ogni pasto del piano.';

  @override
  String get diaAskOff =>
      'I pasti del piano si registrano da soli passata l\'ora.';

  @override
  String get diaSettingError => 'Impossibile salvare l\'impostazione.';

  @override
  String get diaEmpty =>
      'Non hai ancora registrato nulla in questo giorno.\nAggiungi il tuo primo pasto.';

  @override
  String get diaKcalLeft => 'kcal ti restano oggi';

  @override
  String get diaKcalLeftPast => 'kcal ti erano rimaste';

  @override
  String get diaKcalOver => 'kcal in più';

  @override
  String get diaKcalLogged => 'kcal registrate';

  @override
  String get diaKcalAverage => 'kcal al giorno in media';

  @override
  String get diaEatenToday => 'Oggi hai mangiato';

  @override
  String get diaUsual => 'I tuoi soliti';

  @override
  String get diaFewer => 'Meno porzioni';

  @override
  String get diaMore => 'Più porzioni';

  @override
  String get diaLogMeal => 'Registra un pasto';

  @override
  String diaLogged(String name) {
    return 'Registrato: $name';
  }

  @override
  String get diaMacrosAverage => 'In media al giorno';

  @override
  String get recUnfavorite => 'Togli dai preferiti';

  @override
  String get recFavorite => 'Segna come preferita';

  @override
  String get recDelete => 'Elimina ricetta';

  @override
  String get recDeleteAsk => 'Eliminare la ricetta?';

  @override
  String recRemoveAsk(String name) {
    return '\"$name\" e i suoi ingredienti verranno eliminati.';
  }

  @override
  String recDeleted(String name) {
    return '\"$name\" eliminata.';
  }

  @override
  String get recTitle => 'Ricette';

  @override
  String get recNew => 'Nuova ricetta';

  @override
  String get recLoadError => 'Non sono riuscito a caricare le ricette';

  @override
  String get recEmptyTitle => 'Ancora nessuna ricetta';

  @override
  String get recEmptyHint => 'Crea la prima o chiedi idee con quello che hai.';

  @override
  String get recIdeas => 'Idee con quello che ho';

  @override
  String get recNoResults => 'Nessun risultato';

  @override
  String recCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ricette',
      one: '1 ricetta',
    );
    return '$_temp0';
  }

  @override
  String get recWhatToCook => 'Cosa cucino con quello che ho?';

  @override
  String get recPantryIdeas => 'Idee con quello che hai in dispensa';

  @override
  String get recAll => 'Tutte';

  @override
  String get recFavorites => 'Preferite';

  @override
  String get recReadyNow => 'Pronte da cucinare';

  @override
  String get recHaveAll => 'Hai tutto';

  @override
  String get recMissingOne => 'Manca 1';

  @override
  String get recOther => 'Altre';

  @override
  String recSeeAll(int count) {
    return 'Vedi tutte e $count';
  }

  @override
  String get recNoFilter =>
      'Nessuna ricetta con questo filtro.\nProva un\'altra categoria.';

  @override
  String get clear => 'Cancella';

  @override
  String recNoMatch(String query) {
    return 'Nessuna ricetta corrisponde a\n\"$query\".';
  }

  @override
  String get rdPhoto => 'Foto della ricetta';

  @override
  String get rdAutoPhoto => 'Cerca un\'altra foto automatica';

  @override
  String get rdAutoPhotoHint => 'Cerca una nuova immagine dal nome';

  @override
  String get rdGallery => 'Scegli dalla galleria';

  @override
  String get rdAiPhoto => 'Crea foto del piatto';

  @override
  String get rdAiPhotoHint =>
      'Crea una nuova foto del piatto. Usa 1 foto del mese';

  @override
  String get rdAiPhotoWorking => 'Sto creando la foto del piatto…';

  @override
  String get rdAiPhotoError => 'Impossibile creare la foto';

  @override
  String get rdNoBetterPhoto => 'Per ora non ho trovato una foto migliore';

  @override
  String get rdRemovePhoto => 'Rimuovi la foto';

  @override
  String get rdRemovePhotoHint => 'Si vedrà il disegno del piatto';

  @override
  String get rdUploadError => 'Impossibile caricare la foto';

  @override
  String rdShareText(String title, String code) {
    return 'Ecco la mia ricetta di $title su PrezHome. Nell\'app, vai su Ricette, tocca Aggiungi ricetta e poi Con un codice: $code';
  }

  @override
  String get rdSavedFreezer => 'Salvato in freezer.';

  @override
  String get couldNotSave => 'Impossibile salvare';

  @override
  String get rdVideoError => 'Impossibile aprire il link del video';

  @override
  String get rdWatchVideo => 'Guarda il video';

  @override
  String get share => 'Condividi';

  @override
  String get rdEdit => 'Modifica ricetta';

  @override
  String get rdMinutes => 'Minuti';

  @override
  String get rdKcalServing => 'Kcal/porzione';

  @override
  String get rdPerServingShort => 'a porzione';

  @override
  String rdServingWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Porzioni',
      one: 'Porzione',
    );
    return '$_temp0';
  }

  @override
  String get rdFreezable => 'Congelabile';

  @override
  String get rdIngredients => 'Ingredienti';

  @override
  String get rdStepsWord => 'Passaggi';

  @override
  String rdSteps(int count) {
    return 'Passaggi ($count)';
  }

  @override
  String get rdNutrition => 'Nutrizione';

  @override
  String get rdNoIngredients => 'Nessun ingrediente registrato.';

  @override
  String rdOriginal(String servings) {
    return 'Ricetta originale: $servings';
  }

  @override
  String rdForHome(String servings) {
    return 'Per la tua casa oggi: $servings';
  }

  @override
  String get rdHaveAll => 'Hai tutto in casa';

  @override
  String rdHaveSome(int have, int total) {
    return 'Hai $have su $total in casa';
  }

  @override
  String rdMissing(int count) {
    return 'Ne mancano $count';
  }

  @override
  String get rdCook => 'Cucina';

  @override
  String rdAddNToShop(int count) {
    return 'Aggiungi $count alla spesa';
  }

  @override
  String get rdAtHome => 'In casa';

  @override
  String get rdLacking => 'Manca';

  @override
  String get rdNoSteps =>
      'Questa ricetta non ha passaggi. Puoi aggiungerli modificandola.';

  @override
  String get rdPerServingTitle => 'A porzione';

  @override
  String get rdNoNutrition => 'Nessun dato nutrizionale.';

  @override
  String rdPerServing(String amount) {
    return '$amount a porzione';
  }

  @override
  String rdTotal(String amount) {
    return '≈ $amount in totale';
  }

  @override
  String get rdApproxCost =>
      'Costo approssimativo. Scansiona gli scontrini per affinarlo con i tuoi prezzi reali.';

  @override
  String get rdStartCooking => 'Inizia a cucinare';

  @override
  String rdAddedMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aggiunti $count prodotti alla spesa',
      one: 'Aggiunto alla lista della spesa',
    );
    return '$_temp0';
  }

  @override
  String get rdNeedProfile =>
      'Completa un profilo nutrizionale per vedere quanti grammi e calorie spettano a ciascuno.';

  @override
  String get rdMember => 'Membro';

  @override
  String get rdAdjustSplit =>
      'Regola la ripartizione delle calorie per pasto nel profilo per questo tipo di ricetta.';

  @override
  String get rdByProfile => 'Secondo il profilo di ciascuno';

  @override
  String get rdByProfileHint =>
      'Quantità e calorie a persona per questo pasto.';

  @override
  String get arWriteName => 'Scrivi il nome';

  @override
  String get arWriteNameHint => 'Scrivi il nome o incolla una ricetta intera…';

  @override
  String get arGenerate => 'Genera';

  @override
  String get arFilled => 'Ricetta compilata. Controllala prima di salvare.';

  @override
  String get arFillError => 'Impossibile completare la ricetta';

  @override
  String get arImport => 'Importa ricetta';

  @override
  String get arPasteRecipe => 'Incolla la ricetta';

  @override
  String get arOpenPost => 'Apri il post';

  @override
  String get arInstaHint =>
      'Instagram non lascia leggere questo post. Aprilo, copia la descrizione e torna: si incolla da sola.';

  @override
  String get arImportHint =>
      'Incolla il link di TikTok, YouTube o di un sito, o il testo della ricetta. Su Instagram copia la descrizione del post e incollala qui.';

  @override
  String get arLinkOrText => 'Link o testo della ricetta';

  @override
  String get arRecipeText => 'Testo della ricetta';

  @override
  String get paste => 'Incolla';

  @override
  String get arImportBtn => 'Importa';

  @override
  String get arNeedLink => 'Incolla un link o il testo completo della ricetta.';

  @override
  String get arImported => 'Ricetta importata. Controllala prima di salvare.';

  @override
  String get arImportLinkError =>
      'Non sono riuscito a importare la ricetta da quel link';

  @override
  String get arImportError => 'Impossibile importare';

  @override
  String get arPickMealType => 'Scegli almeno un tipo di pasto.';

  @override
  String get arVideoNotUrl =>
      'Il link del video non sembra un URL, ma lo salviamo comunque.';

  @override
  String get arRecalculated => 'Calorie e macro ricalcolate dagli ingredienti.';

  @override
  String arPhotoFailed(String error) {
    return 'Ricetta salvata, ma non è stato possibile caricare la foto: $error';
  }

  @override
  String get arSaveError => 'Errore durante il salvataggio';

  @override
  String get arReadingVideo => 'Leggo la ricetta dal video…';

  @override
  String get arCompleting => 'Completo la ricetta…';

  @override
  String get arAddPhoto => 'Aggiungi foto (facoltativo)';

  @override
  String get arTitleField => 'Titolo';

  @override
  String get arTitleRequired => 'Dagli un titolo';

  @override
  String get arDescription => 'Descrizione (facoltativo)';

  @override
  String get arVideoLink => 'Link del video (facoltativo)';

  @override
  String get arMealTypes => 'Tipo di pasto (puoi sceglierne più di uno)';

  @override
  String get arAuto => 'Auto';

  @override
  String get arServingsHelper => 'Per quante persone';

  @override
  String get arGramsServing => 'Grammi / porzione';

  @override
  String get arNutritionTitle => 'Valori nutrizionali (a porzione)';

  @override
  String get arCooking => 'Cucina';

  @override
  String get arPrepMin => 'Preparazione (min)';

  @override
  String get arCookMin => 'Cottura (min)';

  @override
  String get arAppliance => 'Apparecchio principale';

  @override
  String get arFreezable => 'Si può congelare';

  @override
  String get arAddIngredient => 'Aggiungi ingrediente';

  @override
  String get arStepsTitle => 'Passaggi di preparazione';

  @override
  String get arStepsHint => 'Scrivi i passaggi, uno per riga…';

  @override
  String get arSaveChanges => 'Salva modifiche';

  @override
  String get arSaveRecipe => 'Salva ricetta';

  @override
  String get arIngredient => 'Ingrediente';

  @override
  String get tskWhoDid => 'Chi ha fatto il compito?';

  @override
  String get tskTheHome => 'la casa';

  @override
  String tskPointsFor(int points, String who) {
    return '+$points punti per $who';
  }

  @override
  String tskPointsForPantry(int points, String who, int count) {
    return '+$points punti per $who. $count prodotti in dispensa';
  }

  @override
  String tskYou(String name) {
    return '$name (tu)';
  }

  @override
  String get tskThisMember => 'questo membro';

  @override
  String get tskResetPoints => 'Azzera punti';

  @override
  String tskResetAsk(String name) {
    return 'I punti di $name verranno azzerati. Non si può annullare. Sicuro?';
  }

  @override
  String get tskReset => 'Azzera';

  @override
  String tskResetDone(String name) {
    return 'Punti di $name azzerati.';
  }

  @override
  String get tskDeleteTitle => 'Eliminare il compito?';

  @override
  String tskDeleteAsk(String title) {
    return '\"$title\" verrà eliminato.';
  }

  @override
  String tskClaimed(String title) {
    return '\"$title\" è tuo';
  }

  @override
  String get tskDone => 'Fatto';

  @override
  String get tskToTomorrow => 'Sposta a domani';

  @override
  String get tskToNextWeek => 'Sposta alla prossima settimana';

  @override
  String get tskTitle => 'Compiti';

  @override
  String get tskEmptyTitle => 'Ancora nessun compito';

  @override
  String get tskEmptyHint => 'Aggiungi il primo.';

  @override
  String get tskNew => 'Nuovo compito';

  @override
  String get tskAnyone => 'Chiunque';

  @override
  String get tskRotates => 'A turno';

  @override
  String get tskRotatesHint => 'Una volta fatta, passa alla persona successiva';

  @override
  String tskTurnOf(String name) {
    return 'Turno di $name';
  }

  @override
  String get tskForToday => 'Per oggi';

  @override
  String get tskUpcoming => 'Prossimi giorni';

  @override
  String get tskPoolEmpty => 'Niente nel mucchio. Tutto ha un responsabile.';

  @override
  String get tskSwipeToClaim => 'Scorri a sinistra per prenderlo.';

  @override
  String get tskNothingDone => 'Oggi ancora niente di fatto.';

  @override
  String get tskAll => 'Tutti';

  @override
  String get tskMine => 'Miei';

  @override
  String get tskAllDoneToday => 'Oggi è tutto fatto';

  @override
  String get tskNextBelow => 'Il prossimo, qui sotto.';

  @override
  String get tskNothingLeft => 'Non resta niente da fare.';

  @override
  String get tskScoreboard => 'Classifica';

  @override
  String get tskPointsPerPerson => 'Punti per persona';

  @override
  String get tskNoPoints => 'Ancora nessun punto';

  @override
  String get tskNoPointsHint => 'Completa i compiti per accumulare punti.';

  @override
  String get tskSomeDays => 'Alcuni giorni';

  @override
  String get tskOnce => 'Una volta';

  @override
  String get tskNothingToday => 'Niente per oggi';

  @override
  String get tskAllDone => 'Tutto fatto';

  @override
  String tskLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ne restano $count',
      one: 'Ne resta 1',
    );
    return '$_temp0';
  }

  @override
  String tskOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in ritardo',
      one: '1 in ritardo',
    );
    return '$_temp0';
  }

  @override
  String tskMarkDone(String title) {
    return 'Segna $title come fatto';
  }

  @override
  String tskClaim(String title) {
    return 'Prendo $title';
  }

  @override
  String get tskOverdue => 'In ritardo';

  @override
  String tskPts(int points) {
    return '$points pt';
  }

  @override
  String tskView(String view) {
    String _temp0 = intl.Intl.selectLogic(view, {
      'pending': 'Da fare',
      'pool': 'Non assegnate',
      'other': 'Fatti',
    });
    return '$_temp0';
  }

  @override
  String get tskOtherDay => 'Un altro giorno';

  @override
  String get tskEdit => 'Modifica compito';

  @override
  String get tskNameHint => 'Nome del compito';

  @override
  String get tskOrTypeAnother => 'O scrivine un altro';

  @override
  String get tskWhen => 'Quando';

  @override
  String get tomorrow => 'Domani';

  @override
  String get tskNoDate => 'Senza data';

  @override
  String get tskRepeats => 'Si ripete';

  @override
  String get tskWho => 'Chi';

  @override
  String get tskMe => 'Io';

  @override
  String get tskAddPersonHint =>
      'Per assegnarlo a qualcuno, aggiungi quella persona in Casa (anche senza account).';

  @override
  String get tskDetails => 'Dettagli';

  @override
  String get tskNoTime => 'Senza ora';

  @override
  String get tskRemoveTime => 'Togli ora';

  @override
  String tskFreeAt(String time) {
    return 'Libero alle $time';
  }

  @override
  String get tskNotes => 'Note';

  @override
  String get tskPoints => 'Punti';

  @override
  String get tskAdd => 'Aggiungi compito';

  @override
  String get arcTitle => 'Aggiungi ricetta';

  @override
  String get arcLinkTitle => 'Incolla un link video';

  @override
  String get arcLinkSub => 'Da TikTok o YouTube, o il testo di Instagram';

  @override
  String get arcNameTitle => 'Scrivi il nome';

  @override
  String get arcNameSub => 'Si completa con ingredienti, passaggi e macro';

  @override
  String get arcIdeasTitle => 'Idee per te';

  @override
  String get arcIdeasSub => 'In base a supermercato, obiettivo e budget';

  @override
  String get arcManualTitle => 'A mano';

  @override
  String get arcManualSub => 'Compila tu ogni campo';

  @override
  String get arcCodeTitle => 'Con un codice';

  @override
  String get arcCodeSub => 'Salva una ricetta condivisa con te';

  @override
  String get arcCodeDialog => 'Codice della ricetta';

  @override
  String get search => 'Cerca';

  @override
  String get arcNoCode => 'Nessuna ricetta con questo codice';

  @override
  String arcIngredientsAsk(int count) {
    return '$count ingredienti. La salvi nelle tue ricette?';
  }

  @override
  String get arcSaved => 'Ricetta salvata';

  @override
  String get nutLoadError => 'Impossibile caricare il profilo';

  @override
  String get nutSaved => 'Profilo salvato';

  @override
  String get nutSaveError => 'Errore nel salvataggio';

  @override
  String get nutBirthDate => 'Data di nascita';

  @override
  String get nutTitle => 'Il mio profilo nutrizionale';

  @override
  String get nutDiary => 'Diario delle calorie';

  @override
  String get nutWizard => 'Configura passo dopo passo';

  @override
  String get nutWizardSub =>
      'Un assistente ti fa qualche domanda e calcola il tuo obiettivo.';

  @override
  String get nutHowCook => 'Come cucini?';

  @override
  String get nutDaily => 'Giorno per giorno';

  @override
  String get nutDailySub => 'Cucino ogni giorno';

  @override
  String get nutBatch => 'Cucinare in anticipo';

  @override
  String get nutBatchSub => 'Cucino una volta per più giorni';

  @override
  String get nutAmounts => 'Quantità';

  @override
  String get nutPractical => 'Pratiche';

  @override
  String get nutPracticalSub => 'Formati del supermercato';

  @override
  String get nutExact => 'Esatte';

  @override
  String get nutExactSub => 'Al grammo';

  @override
  String get nutSex => 'Sesso';

  @override
  String get nutFemale => 'Donna';

  @override
  String get nutMale => 'Uomo';

  @override
  String get nutSelect => 'Seleziona…';

  @override
  String nutAge(int age) {
    return '($age anni)';
  }

  @override
  String get nutHeight => 'Altezza (cm)';

  @override
  String get nutWeight => 'Peso (kg)';

  @override
  String get nutActivityLevel => 'Livello di attività';

  @override
  String get nutGoalLabel => 'Obiettivo';

  @override
  String nutActivity(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'sedentary': 'Sedentario (poco o nessun esercizio)',
      'light': 'Leggero (1-3 giorni/settimana)',
      'moderate': 'Moderato (3-5 giorni/settimana)',
      'active': 'Attivo (6-7 giorni/settimana)',
      'other': 'Molto attivo (esercizio intenso o lavoro fisico)',
    });
    return '$_temp0';
  }

  @override
  String nutGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Perdere peso',
      'gain': 'Aumentare di peso',
      'other': 'Mantenere il peso',
    });
    return '$_temp0';
  }

  @override
  String get nutSplit => 'Calorie per pasto';

  @override
  String nutTotal(int pct) {
    return 'Totale: $pct%';
  }

  @override
  String get nutSplitHint =>
      'Metti 0% ai pasti che salti. Il totale dovrebbe essere 100%.';

  @override
  String get nutAtHome => 'Pasti a casa';

  @override
  String get nutAtHomeHint =>
      'Segna i giorni in cui fai ogni pasto a casa. Se mangi fuori (es. al lavoro), togli quel giorno e non verrà contato.';

  @override
  String get nutShare => 'Condividi il mio profilo con la casa';

  @override
  String get nutShareSub => 'Se disattivato, il tuo profilo è privato.';

  @override
  String get nutSave => 'Salva profilo';

  @override
  String get nutIncomplete =>
      'Completa sesso, data di nascita, altezza e peso per calcolare calorie e macro giornalieri.';

  @override
  String get nutDailyTarget => 'Il tuo obiettivo giornaliero (circa)';

  @override
  String nutKcalDay(int kcal) {
    return '$kcal kcal / giorno';
  }

  @override
  String nutPerMeal(int kcal, int meals) {
    return '≈ $kcal kcal per pasto ($meals pasti)';
  }

  @override
  String get ecoBudgetTitle => 'Budget mensile';

  @override
  String ecoAmount(String symbol) {
    return 'Importo ($symbol)';
  }

  @override
  String get ecoDeleteTicket => 'Eliminare lo scontrino?';

  @override
  String get ecoDeleteTicketSub => 'Non conterà più nelle tue spese.';

  @override
  String ecoRedeemed(String title) {
    return 'Hai riscattato \"$title\"';
  }

  @override
  String get ecoRedeemFail =>
      'Impossibile riscattare. Forse non hai abbastanza punti.';

  @override
  String get ecoNewReward => 'Nuova ricompensa';

  @override
  String get ecoRewardTitle => 'Titolo';

  @override
  String get ecoRewardDesc => 'Descrizione (facoltativa)';

  @override
  String get ecoRewardCost => 'Costo in punti';

  @override
  String get ecoTitle => 'Spese e scontrini';

  @override
  String get ecoStats => 'Statistiche della spesa';

  @override
  String get ecoScan => 'Scansiona scontrino';

  @override
  String ecoTicketsOf(String month) {
    return 'Scontrini di $month';
  }

  @override
  String get ecoPointsBalance => 'Bilancia dei punti';

  @override
  String get ecoPointsBalanceSub =>
      'Saldo di ogni membro per riscattare ricompense.';

  @override
  String get ecoNoPoints => 'Ancora nessun punto da distribuire';

  @override
  String get ecoNoPointsSub =>
      'Completate i compiti di casa per riempire la bilancia.';

  @override
  String get ecoRewards => 'Ricompense';

  @override
  String ecoBalance(int points) {
    return 'Il tuo saldo: $points pt';
  }

  @override
  String get ecoRedeem => 'Riscatta';

  @override
  String get ecoNoRewards => 'Ancora nessuna ricompensa';

  @override
  String get ecoNoRewardsSub =>
      'Crea la prima con il pulsante \"Nuova ricompensa\".';

  @override
  String get ecoTotalSpent => 'Spesa totale registrata';

  @override
  String ecoTicketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scontrini in totale',
      one: '1 scontrino in totale',
    );
    return '$_temp0';
  }

  @override
  String get ecoThisMonth => 'Questo mese';

  @override
  String ecoBudget(String amount) {
    return 'Budget: $amount';
  }

  @override
  String get ecoSetBudget => 'Imposta budget';

  @override
  String ecoOver(String amount) {
    return 'Hai superato il budget di $amount';
  }

  @override
  String ecoLeft(String amount) {
    return 'Ti restano $amount';
  }

  @override
  String get ecoLastMonths => 'Spesa degli ultimi mesi';

  @override
  String ecoBudgetPerMonth(String amount) {
    return 'Budget: $amount al mese';
  }

  @override
  String get ecoBudgetShort => 'Budget';

  @override
  String get ecoNoTrend =>
      'Ancora nessuna spesa negli ultimi mesi.\nScansiona scontrini per vedere qui il tuo andamento.';

  @override
  String get ecoTicket => 'Scontrino';

  @override
  String get ecoNoTickets =>
      'Ancora nessuno scontrino questo mese.\nScansiona il primo.';

  @override
  String get stOthers => 'Altri';

  @override
  String get stNoCategory => 'Senza categoria';

  @override
  String get stThisWeek => 'Questa';

  @override
  String get stTitle => 'I tuoi dati';

  @override
  String get stSpendByMonth => 'Spesa per mese';

  @override
  String get stForecastFooter => 'In chiaro, quanto manca alla previsione';

  @override
  String get stNoSpend =>
      'Scansiona uno scontrino per vedere la spesa mese per mese.';

  @override
  String get stWhereSpend => 'In cosa spendi questo mese';

  @override
  String get stNoTicketsMonth => 'Ancora nessuno scontrino questo mese.';

  @override
  String get stTopProducts => 'Cosa compri di più';

  @override
  String get stTopProductsFooter =>
      'Volte nei tuoi scontrini degli ultimi 3 mesi';

  @override
  String get stTopProductsEmpty => 'Comparirà quando scansionerai scontrini.';

  @override
  String get stPantry => 'La tua dispensa';

  @override
  String get stMealsHome => 'Pasti a casa';

  @override
  String get stPerWeek => 'Per settimana';

  @override
  String stMealsOut(int count) {
    return 'Per settimana · $count fuori casa';
  }

  @override
  String get stMealsEmpty =>
      'Pianifica i pasti per vedere quanti ne fate a casa.';

  @override
  String get stTasksDone => 'Compiti fatti';

  @override
  String get stTasksFooter =>
      'Per settimana e chi ne ha fatti di più questo mese';

  @override
  String get stTasksEmpty => 'I compiti completati appariranno qui.';

  @override
  String get stSoFar => 'Speso finora questo mese';

  @override
  String get stForecast => 'Previsione: ';

  @override
  String stMoreThanAvg(int pct) {
    return ', il $pct% in più della tua media';
  }

  @override
  String stLessThanAvg(int pct) {
    return ', il $pct% in meno della tua media';
  }

  @override
  String get stTickets => 'Scontrini';

  @override
  String get stExpired => 'Scaduto';

  @override
  String get stExpiringSoon => 'Scade presto';

  @override
  String get stFresh => 'Ok';

  @override
  String stOverForecast(String amount) {
    return 'Di questo passo supererai il budget di $amount';
  }

  @override
  String stForecastTip(String amount) {
    return 'Previsione $amount';
  }

  @override
  String get pwPickOption => 'Scegli un\'opzione per continuare.';

  @override
  String get pwPickBirth => 'Seleziona la tua data di nascita.';

  @override
  String get pwBadHeight => 'Inserisci un\'altezza valida in centimetri.';

  @override
  String get pwBadWeight => 'Inserisci un peso valido in chili.';

  @override
  String get pwCompleteStep => 'Completa questo passaggio per continuare.';

  @override
  String get pwStart => 'Inizia a usare PrezHome';

  @override
  String get pwSeeGoal => 'Vedi il mio obiettivo';

  @override
  String get pwFinish => 'Fine';

  @override
  String get pwIntroTitle => 'Conosciamoci';

  @override
  String get pwIntroSub =>
      'Qualche domanda veloce per adattare PrezHome a te. Puoi cambiarlo quando vuoi.';

  @override
  String get pwTrackKcal => 'Voglio contare le calorie';

  @override
  String get pwTrackKcalSub => 'I pasti del piano si registrano da soli dopo.';

  @override
  String get pwOnlyHome => 'Solo organizzare la casa';

  @override
  String get pwOnlyHomeSub => 'Senza peso né misure.';

  @override
  String get pwSex => 'Il tuo sesso';

  @override
  String get pwSexSub =>
      'Lo usiamo per calcolare il tuo metabolismo con più precisione.';

  @override
  String get pwPickDate => 'Seleziona data';

  @override
  String get pwBirthTitle => 'Quando sei nato/a?';

  @override
  String get pwBirthSub => 'L\'età ci aiuta a calcolare meglio le calorie.';

  @override
  String pwAgeYears(int age) {
    return '$age anni';
  }

  @override
  String get pwHeightTitle => 'Quanto sei alto/a?';

  @override
  String get pwHeightSub => 'Indica la tua altezza in centimetri.';

  @override
  String get pwWeightTitle => 'Quanto pesi?';

  @override
  String get pwWeightSub => 'Indica il tuo peso attuale in chili.';

  @override
  String get pwActivityTitle => 'Il tuo livello di attività';

  @override
  String get pwActivitySub =>
      'Scegli l\'opzione che descrive meglio la tua settimana.';

  @override
  String get pwGoalTitle => 'Qual è il tuo obiettivo?';

  @override
  String get pwGoalSub => 'Adatteremo le calorie a ciò che vuoi ottenere.';

  @override
  String pwGoalDesc(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Deficit leggero per perdere peso poco a poco.',
      'gain': 'Surplus leggero per aumentare massa in modo sano.',
      'other': 'Mantenere il peso attuale e stare bene.',
    });
    return '$_temp0';
  }

  @override
  String get pwDietTitle => 'Come ti alimenti?';

  @override
  String get pwDietSub => 'Le ricette si adatteranno alla tua dieta.';

  @override
  String pwDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegetariana': 'Vegetariana',
      'vegana': 'Vegana',
      'pescetariana': 'Pescetariana',
      'baja_carbo': 'Low carb',
      'sin_gluten': 'Senza glutine',
      'other': 'Di tutto',
    });
    return '$_temp0';
  }

  @override
  String get pwAllergiesTitle => 'Allergie o intolleranze';

  @override
  String get pwOptional => 'Facoltativo.';

  @override
  String pwAllergy(String allergy) {
    String _temp0 = intl.Intl.selectLogic(allergy, {
      'frutossecos': 'frutta secca',
      'lactosa': 'lattosio',
      'gluten': 'glutine (celiachia)',
      'huevo': 'uovo',
      'marisco': 'frutti di mare',
      'soja': 'soia',
      'other': 'pesce',
    });
    return '$_temp0';
  }

  @override
  String get pwCuisinesTitle => 'Cosa ti piace mangiare?';

  @override
  String get pwCuisinesSub => 'Scegli quelle che vuoi.';

  @override
  String pwCuisine(String cuisine) {
    String _temp0 = intl.Intl.selectLogic(cuisine, {
      'casera': 'Casalinga',
      'mediterranea': 'Mediterranea',
      'ligera': 'Leggera',
      'rapida': 'Veloce e semplice',
      'italiana': 'Italiana',
      'asiatica': 'Asiatica',
      'mexicana': 'Messicana',
      'other': 'Da tutto il mondo',
    });
    return '$_temp0';
  }

  @override
  String get pwAppliancesTitle => 'Cosa hai in cucina?';

  @override
  String get pwAppliancesSub => 'Il piano userà solo ricette che puoi fare.';

  @override
  String appliance(String appliance) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Forno',
      'stovetop': 'Padella',
      'pot': 'Pentola',
      'airfryer': 'Friggitrice ad aria',
      'microwave': 'Microonde',
      'blender': 'Frullatore',
      'other': 'Nessuno',
    });
    return '$_temp0';
  }

  @override
  String get pwDislikedTitle => 'Ingredienti che non ti piacciono';

  @override
  String get pwDislikedSub => 'Separati da virgole. Facoltativo.';

  @override
  String get pwDislikedHint => 'cipolla, coriandolo...';

  @override
  String get pwCookTimeTitle => 'Quanto tempo vuoi cucinare?';

  @override
  String get pwCookTimeSub =>
      'Così adatto le ricette al tuo ritmo. Puoi lasciarlo vuoto.';

  @override
  String pwCookTime(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Veloce (meno di 20 min)',
      'elaborado': 'Elaborato (mi piace cucinare)',
      'other': 'Normale',
    });
    return '$_temp0';
  }

  @override
  String pwCookTimeDesc(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Piatti pronti in poco tempo.',
      'elaborado': 'Mi piace cucinare con calma.',
      'other': 'Un equilibrio tra veloce ed elaborato.',
    });
    return '$_temp0';
  }

  @override
  String get pwCookStyleTitle => 'Come preferisci cucinare?';

  @override
  String get pwChangeAnytime => 'Puoi cambiarlo quando vuoi.';

  @override
  String cookStyle(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'In anticipo',
      'mixed': 'Misto',
      'other': 'Giornaliero',
    });
    return '$_temp0';
  }

  @override
  String cookStyleSub(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Cucino in blocco per più giorni',
      'mixed': 'Alterno cucina in blocco e del giorno',
      'other': 'Cucino ogni giorno al momento',
    });
    return '$_temp0';
  }

  @override
  String get pwModulesTitle => 'Cosa vuoi attivare?';

  @override
  String get pwModulesSub => 'Ciò che disattivi non verrà mostrato.';

  @override
  String homeModule(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Modalità punti',
      'tasks': 'Compiti',
      'other': 'Cucina in anticipo',
    });
    return '$_temp0';
  }

  @override
  String homeModuleDesc(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Guadagna punti e ricompense per i tuoi compiti.',
      'tasks': 'Organizza i compiti di casa.',
      'other': 'Cucina in blocco e pianifica le preparazioni.',
    });
    return '$_temp0';
  }

  @override
  String get pwAllSet => 'Tutto pronto';

  @override
  String get pwAllSetSub =>
      'Ricette, piano e spesa si adattano a ciò che hai detto.';

  @override
  String get pwDailyGoal => 'Il tuo obiettivo giornaliero';

  @override
  String get pwKcalDay => 'kcal / giorno';

  @override
  String get pwEstimate =>
      'È una stima per iniziare. I pasti del piano si registreranno da soli nel diario dopo.';

  @override
  String get phCantAnalyze => 'Impossibile analizzare il pasto';

  @override
  String phAnalyzeError(String error) {
    return 'Errore nell\'analisi della foto: $error';
  }

  @override
  String get phAnalyzeFail => 'Errore nell\'analisi della foto';

  @override
  String get phAddOne => 'Aggiungi almeno un alimento con nome.';

  @override
  String get phTitle => 'Registra con foto';

  @override
  String get phLooking => 'Guardo il piatto…';

  @override
  String get phStartTitle => 'Fai una foto al tuo piatto';

  @override
  String get phStartSub =>
      'Calcoliamo alimenti e calorie. Potrai correggere prima di salvare.';

  @override
  String get takePhoto => 'Scatta foto';

  @override
  String get phReview => 'Controlla e correggi ciò che è stato rilevato';

  @override
  String get phApprox => 'Le calorie sono approssimative.';

  @override
  String get phMealType => 'Pasto (facoltativo)';

  @override
  String get phNoType => 'Nessuno';

  @override
  String get day => 'Giorno';

  @override
  String get phNothing => 'Nessun alimento riconosciuto. Aggiungili a mano.';

  @override
  String phFoods(int count) {
    return 'Alimenti ($count)';
  }

  @override
  String get phAddFood => 'Aggiungi alimento';

  @override
  String get phFood => 'Alimento';

  @override
  String get phGrams => 'g (circa)';

  @override
  String get phP => 'P (g)';

  @override
  String get phC => 'C (g)';

  @override
  String get phF => 'G (g)';

  @override
  String get total => 'Totale';

  @override
  String kcalAmount(int kcal) {
    return '$kcal kcal';
  }

  @override
  String get phSave => 'Salva nel diario';

  @override
  String get stkOpenError => 'Impossibile aprire lo scontrino';

  @override
  String get stkReadError => 'Impossibile leggere lo scontrino';

  @override
  String get stkSlow =>
      'Lo scontrino ci sta mettendo troppo. Riprova o con una foto più nitida.';

  @override
  String get stkScanError => 'Errore di scansione';

  @override
  String get stkPantryError =>
      'Scontrino salvato, ma non è stato possibile aggiornare la dispensa';

  @override
  String stkCrossed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti spuntati dalla lista',
      one: '1 prodotto spuntato dalla lista',
    );
    return '$_temp0';
  }

  @override
  String get stkEdit => 'Modifica scontrino';

  @override
  String get stkReading => 'Leggo lo scontrino…';

  @override
  String get stkStartTitle => 'Scansiona lo scontrino della spesa';

  @override
  String get stkStartSub =>
      'Estraiamo prodotti e prezzi. Potrai controllare dopo.';

  @override
  String get stkReview => 'Controlla e correggi se serve';

  @override
  String get stkRemember =>
      'Le tue correzioni verranno ricordate la prossima volta.';

  @override
  String get stkStore => 'Negozio';

  @override
  String get date => 'Data';

  @override
  String get stkAddPantry => 'Aggiungi alla dispensa';

  @override
  String get stkAddPantrySub => 'Ogni prodotto va al suo posto';

  @override
  String stkProducts(int count) {
    return 'Prodotti ($count)';
  }

  @override
  String stkRaw(String name) {
    return 'Scontrino: \"$name\"';
  }

  @override
  String get category => 'Categoria';

  @override
  String get stkQty => 'Q.tà';

  @override
  String get stkSave => 'Salva scontrino';

  @override
  String foodCategory(String cat) {
    String _temp0 = intl.Intl.selectLogic(cat, {
      'verdura': 'Verdure',
      'fruta': 'Frutta',
      'carne': 'Carne',
      'pescado': 'Pesce',
      'lacteos': 'Latticini',
      'preparados': 'Piatti pronti',
      'panaderia': 'Panetteria',
      'cereales': 'Pasta, riso e legumi',
      'conservas': 'Conserve',
      'congelados': 'Surgelati',
      'dulces': 'Dolci e snack',
      'bebidas': 'Bevande',
      'especias': 'Spezie e condimenti',
      'higiene': 'Igiene',
      'limpieza': 'Pulizia',
      'hogar': 'Casa',
      'other': 'Altro',
    });
    return '$_temp0';
  }

  @override
  String get cookMode => 'Modalità cucina';

  @override
  String get bpMeanwhile => 'Nel frattempo';

  @override
  String bpTapers(String title) {
    return 'Contenitori · $title';
  }

  @override
  String get bpBatchCook => 'Cucina in blocco';

  @override
  String get bpStart => 'Inizia passo dopo passo';

  @override
  String bpHeroTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ricette in una volta',
      one: '1 ricetta in una volta',
    );
    return '$_temp0';
  }

  @override
  String bpSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passi',
      one: '1 passo',
    );
    return '$_temp0';
  }

  @override
  String get bpStepsTitle => 'Come andrà';

  @override
  String get bpCooking => 'Cosa cucinerai';

  @override
  String get cmTimer => 'Timer';

  @override
  String cmIngredientsReady(int done, int total) {
    return '$done di $total pronti';
  }

  @override
  String get bpEmpty => 'Niente da cucinare adesso';

  @override
  String get bpEmptySub =>
      'Quando avrai ricette pianificate, qui ti preparerò un piano per fare tutto in una volta.';

  @override
  String get bpNeed => 'Cosa ti serve';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get ready => 'Pronto';

  @override
  String get pause => 'Pausa';

  @override
  String get start => 'Avvia';

  @override
  String get reset => 'Azzera';

  @override
  String cmStep(int n) {
    return 'Passo $n';
  }

  @override
  String get cmTime => 'Tempo scaduto';

  @override
  String get cmSeeStep => 'Vedi passo';

  @override
  String get ok => 'Ok';

  @override
  String get cmMicPermission =>
      'Per usare la voce, consenti il microfono nelle Impostazioni.';

  @override
  String get ingredients => 'Ingredienti';

  @override
  String get cmExit => 'Esci dalla modalità cucina';

  @override
  String get cmHandsFreeOff => 'Disattiva vivavoce';

  @override
  String get cmHandsFree => 'Vivavoce';

  @override
  String get cmVoiceHint =>
      'Di\' «avanti», «ripeti», «quanto sale?» o «timer 10 minuti»';

  @override
  String get cmStop => 'Ferma';

  @override
  String cmStepOf(int n, int total) {
    return 'Passo $n di $total';
  }

  @override
  String get cmTimerRunning => 'Timer in corso';

  @override
  String get cmThen => 'Poi';

  @override
  String get cmBeforeStart => 'Prima di iniziare';

  @override
  String get cmPrepTitle => 'Tieni a portata di mano gli ingredienti';

  @override
  String get cmLetsGo => 'Inizia a cucinare';

  @override
  String get cmAllSteps => 'Tutti i passi';

  @override
  String get shopSugDue => 'Da ricomprare';

  @override
  String get shopSugOut => 'Manca in casa';

  @override
  String get shopOutAtHome => 'Finito in casa';

  @override
  String get shopGridView => 'Vista a griglia';

  @override
  String get shopGridHint => 'Foto grandi, due per riga';

  @override
  String get shopShowSuggestions => 'Mostra suggerimenti';

  @override
  String get shopSuggestionsHint => 'Cosa ricomprare e cosa è finito in casa';

  @override
  String get shopShowPrices => 'Mostra prezzi';

  @override
  String shopEveryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ogni $n giorni',
      one: 'Ogni giorno',
    );
    return '$_temp0';
  }

  @override
  String get slNewList => 'Nuova lista';

  @override
  String get slMyLists => 'Le mie liste';

  @override
  String get slActive => 'Attiva';

  @override
  String get slNewCat => 'Nuova categoria';

  @override
  String get slRenameCat => 'Rinomina categoria';

  @override
  String get slCategories => 'Categorie';

  @override
  String get slAddCat => 'Aggiungi categoria';

  @override
  String get slNoCats =>
      'Ancora nessuna categoria. Aggiungi la prima con il pulsante qui sotto.';

  @override
  String get rename => 'Rinomina';

  @override
  String ppDayMeals(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasti',
      one: '1 pasto',
    );
    return '$day, $_temp0';
  }

  @override
  String ppFastTime(String time) {
    return '$time · Digiuno';
  }

  @override
  String get ppEatOut => '· Fuori';

  @override
  String mealAdd(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Aggiungi colazione',
      'lunch': 'Aggiungi pranzo',
      'snack': 'Aggiungi merenda',
      'dinner': 'Aggiungi cena',
      'dessert': 'Aggiungi dolce',
      'other': 'Aggiungi pasto',
    });
    return '$_temp0';
  }

  @override
  String get ppFromFreezer => 'Dal congelatore';

  @override
  String ppServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porz.',
      one: '1 porzione',
    );
    return '$_temp0';
  }

  @override
  String get ppFresh => 'Appena fatto';

  @override
  String ppFridge(String days) {
    return 'Frigo · $days';
  }

  @override
  String ppFreezer(String days) {
    return 'Congelatore · $days';
  }

  @override
  String get ppTapersAuto =>
      'I contenitori si aggiungono da soli in La mia cucina';

  @override
  String drGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Perdere grasso',
      'gain': 'Aumentare muscoli',
      'protein': 'Ricco di proteine',
      'other': 'Mantenere',
    });
    return '$_temp0';
  }

  @override
  String drDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'veg': 'Vegetariana',
      'vegan': 'Vegana',
      'quick': 'Veloce',
      'lowcarb': 'Pochi carboidrati',
      'other': 'Nessuna restrizione',
    });
    return '$_temp0';
  }

  @override
  String drFreeOf(String allergen) {
    String _temp0 = intl.Intl.selectLogic(allergen, {
      'gluten': 'Senza glutine (celiachia)',
      'lactosa': 'Senza lattosio',
      'huevo': 'Senza uova',
      'marisco': 'Senza frutti di mare',
      'soja': 'Senza soia',
      'other': 'Senza frutta secca',
    });
    return '$_temp0';
  }

  @override
  String get drAnyType => 'Qualsiasi';

  @override
  String get drNoIdeas => 'Nessuna idea ricevuta';

  @override
  String get drSaved => 'Salvata nelle tue ricette';

  @override
  String get drSearchSuper => 'Cerca supermercato...';

  @override
  String get drNoSuper => 'Non troviamo quel supermercato.';

  @override
  String get drTitlePantry => 'Cosa cucino con questo?';

  @override
  String get drTitle => 'Idee personalizzate';

  @override
  String get drNewIdeas => 'Nuove idee';

  @override
  String get drWithPantry => 'Con quello che ho';

  @override
  String get drPantryLoading => 'Guardiamo la tua dispensa…';

  @override
  String get drPantryEmpty =>
      'La tua dispensa è vuota: aggiungi quello che hai in casa per ricevere idee.';

  @override
  String drPantryUse(int count) {
    return 'Useremo $count alimenti della tua dispensa, iniziando da quelli che scadono prima.';
  }

  @override
  String get drCraving => 'Cosa ti va?';

  @override
  String get drSupers => 'Supermercati';

  @override
  String get drSupersHint =>
      'Facoltativo. Se non ne scegli nessuno, le ricette vanno bene per qualsiasi supermercato.';

  @override
  String get drGoalTitle => 'Obiettivo';

  @override
  String get drDietTitle => 'Dieta';

  @override
  String drDietLocked(String diet) {
    return 'Usiamo la dieta del tuo profilo: $diet';
  }

  @override
  String get drAllergyTitle => 'Intolleranze e allergie';

  @override
  String get drAllergyHint => 'Non compariranno mai nelle ricette.';

  @override
  String get drAppliances => 'Elettrodomestici';

  @override
  String get drMaxCost => 'Costo massimo per porzione';

  @override
  String get drMaxCostHint => 'Facoltativo, es. 2,50';

  @override
  String get drSearching => 'Cerco idee…';

  @override
  String get drSeeIdeas => 'Vedi idee';

  @override
  String drAddedToShop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti aggiunti alla spesa',
      one: 'Aggiunto alla lista della spesa',
    );
    return '$_temp0';
  }

  @override
  String get drAddFail =>
      'Impossibile aggiungere alla spesa. Controlla la connessione e riprova.';

  @override
  String drProteinShort(String grams) {
    return 'P: ${grams}g';
  }

  @override
  String get drCostTip =>
      'Indicativo: prezzi dei tuoi scontrini o, altrimenti, prezzi medi del supermercato.';

  @override
  String drPerServing(String price) {
    return '≈ $price/porzione';
  }

  @override
  String get drHave => 'Hai:';

  @override
  String get drMissing => 'Ti manca:';

  @override
  String get drAddedShort => 'Aggiunto alla spesa';

  @override
  String get drAddMissing => 'Aggiungi ciò che manca';

  @override
  String get drSavedShort => 'Salvata';

  @override
  String get drSaveToRecipes => 'Salva nelle mie ricette';

  @override
  String taskKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bano': 'Bagno',
      'ropa': 'Bucato',
      'compra': 'Spesa',
      'basura': 'Spazzatura',
      'platos': 'Piatti',
      'limpieza': 'Pulizie',
      'plantas': 'Piante',
      'cama': 'Letto',
      'mascota': 'Animale',
      'cocinar': 'Cucinare',
      'pagos': 'Pagamenti',
      'mantenimiento': 'Manutenzione',
      'other': 'Attività',
    });
    return '$_temp0';
  }

  @override
  String taskPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'dishes': 'Lavare i piatti',
      'vacuum': 'Passare l\'aspirapolvere',
      'bathroom': 'Pulire il bagno',
      'laundry': 'Fare il bucato',
      'trash': 'Portare fuori la spazzatura',
      'shopping': 'Fare la spesa',
      'plants': 'Annaffiare le piante',
      'other': 'Cambiare le lenzuola',
    });
    return '$_temp0';
  }

  @override
  String get recQuick => 'Veloci';

  @override
  String get recLight => 'Leggere';

  @override
  String get recFreezer => 'Congelabili';

  @override
  String get recSearchHint => 'Cerca per nome o ingrediente';

  @override
  String get recSort => 'Ordina';

  @override
  String get recSortRecent => 'Più recenti';

  @override
  String get recSortAz => 'Dalla A alla Z';

  @override
  String get recSortFastest => 'Più veloci prima';

  @override
  String get recSortLightest => 'Meno calorie prima';

  @override
  String get recClearFilters => 'Togli filtri';

  @override
  String get recMore => 'Altro';

  @override
  String get recLess => 'Meno';

  @override
  String get planBusyAware => 'Organizza secondo il mio calendario';

  @override
  String get planBusyAwareHint =>
      'Nei giorni pieni ricette veloci o dal congelatore, si cucina nel giorno più libero e le attività senza orario vanno in un momento libero. Si applica quando fai il piano.';

  @override
  String get planBusyDay => 'Giornata piena';

  @override
  String get nutAlternate => 'A giorni alterni';

  @override
  String get nutAlternateSub =>
      'Cucino di più e il giorno dopo mangio gli avanzi';

  @override
  String get planHowYouCook => 'Come cucini';

  @override
  String get planModeDaily => 'Ogni giorno';

  @override
  String get planModeAlternate => 'Ogni 2 giorni';

  @override
  String get planModeBatch => 'In lotto';

  @override
  String get planLeftoverMeals => 'Cosa si ripete il giorno dopo';

  @override
  String get planLeftover => 'Avanzi di ieri';

  @override
  String get planOldTapersTitle => 'Contenitori del piano precedente';

  @override
  String planOldTapersBody(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ci sono $count contenitori',
      one: 'c\'è 1 contenitore',
    );
    return 'In frigo $_temp0 che il nuovo piano non usa più: $names. Li togli da La mia cucina?';
  }

  @override
  String get planOldTapersKeep => 'Lasciali';

  @override
  String get hhCreateError => 'Impossibile creare la casa';

  @override
  String get hhJoinTitle => 'Unisciti a una casa';

  @override
  String get hhInviteCode => 'Codice di invito';

  @override
  String get hhJoin => 'Unisciti';

  @override
  String get hhCodeFormat => 'Il codice ha 8 lettere e numeri';

  @override
  String get hhCodeInvalid => 'Codice non valido o scaduto';

  @override
  String get hhCodeCreateError => 'Impossibile creare il codice';

  @override
  String get hhThisMember => 'questo membro';

  @override
  String hhRemoveMemberTitle(String name) {
    return 'Togliere $name dalla casa?';
  }

  @override
  String get hhRemoveMemberBody =>
      'Non vedrà più la spesa, la dispensa e il piano.';

  @override
  String get hhRemoveError => 'Impossibile togliere';

  @override
  String get hhAddGuestTitle => 'Aggiungi persona senza account';

  @override
  String get hhAddGuestBody =>
      'Per qualcuno di casa che non usa l\'app. Potrai assegnargli compiti e segnare quelli che fa.';

  @override
  String get hhAddError => 'Impossibile aggiungere';

  @override
  String hhRemoveGuestTitle(String name) {
    return 'Togliere $name?';
  }

  @override
  String get hhRemoveGuestBody =>
      'I suoi punti verranno cancellati e i suoi compiti resteranno senza assegnatario.';

  @override
  String get hhLeaveTitle => 'Uscire dalla casa?';

  @override
  String get hhLeaveBody =>
      'Non vedrai più i suoi dati. Per tornare ti servirà un nuovo codice.';

  @override
  String get hhLeave => 'Esci';

  @override
  String get hhLeaveError => 'Impossibile uscire dalla casa';

  @override
  String get hhNameTitle => 'Nome della casa';

  @override
  String get hhRenameError => 'Impossibile rinominare';

  @override
  String get hhDeleteAccountTitle => 'Eliminare il tuo account?';

  @override
  String get hhDeleteAccountBody =>
      'Verranno cancellati il tuo account e i tuoi dati. Se sei l\'unica persona della casa, anche la casa. Non si può annullare.';

  @override
  String get hhDeleteConfirm => 'Elimina';

  @override
  String get hhDeleteAccountError => 'Impossibile eliminare l\'account';

  @override
  String get hhDeleteAccount => 'Elimina il mio account';

  @override
  String get hhMyHome => 'La mia casa';

  @override
  String get hhSignOut => 'Esci';

  @override
  String get hhNoHome => 'Non fai ancora parte di nessuna casa.';

  @override
  String get hhCreateHome => 'Crea una nuova casa';

  @override
  String get hhJoinExisting => 'Unisciti a una casa esistente';

  @override
  String get hhRename => 'Rinomina casa';

  @override
  String hhPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Una casa di $count persone.',
      one: 'La tua casa, per ora solo per te.',
    );
    return '$_temp0';
  }

  @override
  String hhMembers(int count) {
    return 'Membri ($count)';
  }

  @override
  String get hhAdmin => 'Amministratore';

  @override
  String get hhRemoveFromHome => 'Togli dalla casa';

  @override
  String get hhYou => 'Tu';

  @override
  String get hhNoAccount => 'Senza account';

  @override
  String get hhLeaveHome => 'Esci dalla casa';

  @override
  String get hhSettings => 'Casa e impostazioni';

  @override
  String get modeTitle => 'Come usi PrezHome';

  @override
  String get modeHint => 'Scegli cosa vuoi vedere. Puoi cambiarlo quando vuoi.';

  @override
  String get modeCustomHint =>
      'L\'hai impostato a modo tuo. Scegli una modalità per tornare a una di queste.';

  @override
  String get modeEssential => 'Essenziale';

  @override
  String get modeEssentialSub => 'Spesa, dispensa e cosa mangiare';

  @override
  String get modeKitchen => 'Cucina';

  @override
  String get modeKitchenSub => 'L\'essenziale, più cucina in batch e calorie';

  @override
  String get modeComplete => 'Completo';

  @override
  String get modeCompleteSub => 'Tutto: faccende a turno, punti e cucina';

  @override
  String get hhAppearance => 'Aspetto';

  @override
  String get hhPhoneAlerts => 'Avvisi sul telefono';

  @override
  String get hhYourData => 'I tuoi dati';

  @override
  String get hhYourDataSub => 'Grafici di spesa, acquisti, cucina e compiti';

  @override
  String get hhExpenses => 'Spese e scontrini';

  @override
  String get hhExpensesSub => 'Budget, scontrini scansionati e spesa mensile';

  @override
  String get hhYourPlan => 'Il tuo piano';

  @override
  String get hhYourPlanSub => 'Utilizzi rimasti questo mese';

  @override
  String get hhNutrition => 'Il mio profilo nutrizionale';

  @override
  String get hhNutritionSub => 'Obiettivo calorico, preferenze e assistente';

  @override
  String get hhInvite => 'Invita qualcuno';

  @override
  String get hhCreateCode => 'Crea codice';

  @override
  String get hhCopy => 'Copia';

  @override
  String get hhCodeCopied => 'Codice copiato';

  @override
  String hhValidUntil(String date) {
    return 'Valido fino al $date';
  }

  @override
  String get hhNewCode => 'Nuovo codice';

  @override
  String get hhChoose => 'Scegli';

  @override
  String get hhSupersHint =>
      'Le ricette si adatteranno a ciò che c\'è nei tuoi supermercati. Facoltativo.';

  @override
  String get hhNoSuper => 'Nessun supermercato scelto.';

  @override
  String get hhCountryError => 'Impossibile cambiare paese';

  @override
  String get hhWhereShop => 'Dove fate la spesa?';

  @override
  String get hhPickMany => 'Puoi sceglierne più di uno. Facoltativo.';

  @override
  String get hhSaveError => 'Impossibile salvare';

  @override
  String themeMode(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'claro': 'Chiaro',
      'oscuro': 'Scuro',
      'other': 'Sistema',
    });
    return '$_temp0';
  }

  @override
  String get bcNotFound =>
      'Non conosco questo codice. Cercalo nel supermercato o scrivilo: la prossima volta lo riconoscerò.';

  @override
  String get bcTitle => 'Scansiona codice';

  @override
  String get bcSearching => 'Cerco il prodotto…';

  @override
  String get bcNoPermission =>
      'Mi serve il permesso della fotocamera per scansionare. Puoi darlo nelle impostazioni del telefono.';

  @override
  String get bcCameraError =>
      'Impossibile aprire la fotocamera. Puoi aggiungere il prodotto a mano dalla dispensa.';

  @override
  String planFeature(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'scan_ticket': 'Scansiona scontrini',
      'recipes': 'Idee e ricette',
      'meal_photo': 'Foto del piatto e del frigo',
      'other': 'Ricette da un link',
    });
    return '$_temp0';
  }

  @override
  String puPlanName(String plan) {
    String _temp0 = intl.Intl.selectLogic(plan, {
      'pro': 'Piano Pro',
      'other': 'Piano gratuito',
    });
    return '$_temp0';
  }

  @override
  String get puExplain =>
      'Dispensa, spesa, compiti e piano non hanno limiti. Ecco cosa ti resta questo mese; si rinnova il giorno 1. Se qualcosa fallisce, non conta.';

  @override
  String get puGoPro => 'Passa a Pro';

  @override
  String puLeft(int left, int limit) {
    return 'Ti restano $left di $limit';
  }

  @override
  String get psTitle => 'Statistiche della spesa';

  @override
  String get psMostBought => 'Ciò che compri di più';

  @override
  String get psMostSpent => 'Dove spendi di più';

  @override
  String get psPriciest => 'I più cari (per unità)';

  @override
  String get psHistory => 'Il tuo storico della spesa';

  @override
  String psTotal(String amount) {
    return 'Spesa totale registrata: $amount';
  }

  @override
  String get psNoPrices => 'Non ci sono ancora abbastanza dati sui prezzi.';

  @override
  String get psEmptyTitle => 'Ancora nessuna statistica';

  @override
  String get psEmptyBody =>
      'Scansiona gli scontrini e qui vedrai cosa compri di più, dove spendi di più e i prodotti più cari.';

  @override
  String get meals => 'Pasti';

  @override
  String get mcNoHome => 'Non fai parte di nessuna casa.';

  @override
  String mcPrep(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'compra': 'Spesa',
      'cocina': 'Cucinare',
      'other': 'Tirare fuori',
    });
    return '$_temp0';
  }

  @override
  String get mcPlanIt => 'Pianifica';

  @override
  String get mcSeeInPlan => 'Vedi nel piano';

  @override
  String get mcNothing => 'Niente in programma questo giorno.';

  @override
  String get tasks => 'Compiti';

  @override
  String proPeriod(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'annual': 'All\'anno',
      'sixMonth': 'Ogni 6 mesi',
      'threeMonth': 'Ogni 3 mesi',
      'twoMonth': 'Ogni 2 mesi',
      'monthly': 'Al mese',
      'weekly': 'A settimana',
      'lifetime': 'Per sempre',
      'other': 'Pro',
    });
    return '$_temp0';
  }

  @override
  String get proAlready => 'Hai già Pro';

  @override
  String get proMoreUses => 'Più utilizzi ogni mese';

  @override
  String get proRestSame =>
      'Il resto resta uguale: senza limiti e per tutta la casa.';

  @override
  String get proFree => 'Gratis';

  @override
  String get proSoon => 'Pro sarà disponibile molto presto.';

  @override
  String get proNothingToRestore => 'Nessun acquisto da ripristinare.';

  @override
  String get proRestore => 'Ripristina acquisti';

  @override
  String get proRenews =>
      'Si rinnova da solo. Puoi annullare quando vuoi dallo store.';

  @override
  String get proTerms => 'Condizioni';

  @override
  String get proPrivacy => 'Privacy';

  @override
  String get aiSaveError => 'Errore nel salvataggio';

  @override
  String get aiStoreProduct => 'Prodotto del supermercato';

  @override
  String get aiRemoveProduct => 'Togli prodotto';

  @override
  String get aiEditTitle => 'Modifica prodotto';

  @override
  String get aiAddTitle => 'Aggiungi alla dispensa';

  @override
  String get aiChangePhoto => 'Cambia foto';

  @override
  String get aiProductType => 'Tipo di prodotto';

  @override
  String get aiWhatIsIt => 'Che cos\'è?';

  @override
  String aiDishKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'ingredient': 'Ingrediente da cucinare',
      'base': 'Base già pronta',
      'other': 'Piatto pronto',
    });
    return '$_temp0';
  }

  @override
  String get aiSearchStore => 'Cerca nel supermercato';

  @override
  String get aiSearchStoreLong => 'Cerca il prodotto del supermercato con foto';

  @override
  String get aiQuickAdd => 'Aggiungi i soliti con un tocco';

  @override
  String get aiLocation => 'Posizione';

  @override
  String get aiCategory => 'Categoria';

  @override
  String get aiQuantity => 'Quantità';

  @override
  String get aiUnit => 'Unità';

  @override
  String get aiServings => 'Porzioni (facoltativo)';

  @override
  String get aiFrozenDate => 'Data di congelamento';

  @override
  String get aiFrozenOn => 'Congelato il (facoltativo)';

  @override
  String get aiWillEstimate => 'Calcoleremo quanto dura in freezer.';

  @override
  String aiBestBefore(String date) {
    return 'Da consumarsi preferibilmente entro il $date (circa).';
  }

  @override
  String get aiExpiryDate => 'Data di scadenza';

  @override
  String get aiExpires => 'Scade il';

  @override
  String get aiExpiresApprox => 'Scade il (circa)';

  @override
  String get aiNotToList => 'Non aggiungere alla spesa';

  @override
  String get aiStaplesSub => 'Basi che hai sempre';

  @override
  String get aiSaveChanges => 'Salva modifiche';

  @override
  String get aiSaveNew => 'Salva in dispensa';

  @override
  String get kzMyKitchen => 'La mia cucina';

  @override
  String kzSoonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scadono presto',
      one: '1 scade presto',
    );
    return '$_temp0';
  }

  @override
  String kzExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scaduti',
      one: '1 scaduto',
    );
    return '$_temp0';
  }

  @override
  String get kzEmpty => 'Vuota';

  @override
  String get kzAllGood => 'In ordine';

  @override
  String get phStore => 'Scegli prodotto del supermercato';

  @override
  String get phCamera => 'Scatta una foto';

  @override
  String get phGallery => 'Scegli dalla galleria';

  @override
  String get phError => 'Impossibile cambiare la foto';

  @override
  String get psStoreTitle => 'Prodotti del supermercato';

  @override
  String psStoreTitleOf(String store) {
    return 'Prodotti di $store';
  }

  @override
  String get psHint => 'Latte, yogurt greco, detersivo…';

  @override
  String get psTypeHint => 'Scrivi un prodotto e tocca cerca.';

  @override
  String get psThrottled => 'Troppe ricerche di fila. Riprova tra un minuto.';

  @override
  String get psOffline => 'Nessuna connessione. Puoi aggiungerlo comunque.';

  @override
  String get psDown =>
      'La ricerca prodotti non risponde. Riprova più tardi o aggiungilo comunque.';

  @override
  String get psNotInStore =>
      'Non è nel supermercato. Puoi aggiungerlo comunque.';

  @override
  String psNoResultsIn(String store) {
    return 'Nessun risultato in $store. Questi sono di altri supermercati.';
  }

  @override
  String psNotYet(String store) {
    return 'Non abbiamo ancora i prodotti di $store. Questi sono di altri supermercati.';
  }

  @override
  String get psOffData => 'Dati di Open Food Facts.';

  @override
  String psMemberPrice(String price) {
    return '$price con Lidl Plus';
  }

  @override
  String psPriceFrom(String date) {
    return 'dal $date';
  }

  @override
  String psAddAsIs(String q) {
    return 'Aggiungi \"$q\" senza scegliere un prodotto';
  }

  @override
  String get offlineExplain =>
      'Spesa e dispensa funzionano; si invierà tutto al ritorno della rete.';

  @override
  String get offlineNow => 'Al momento sei offline';

  @override
  String streakMilestone(int days) {
    return '$days giorni di fila!';
  }

  @override
  String streakMilestoneSub(int next) {
    return 'Traguardo raggiunto. Prossimo: $next giorni.';
  }

  @override
  String streakDoneSub(int next) {
    return 'Oggi conta già. Prossimo traguardo: $next giorni.';
  }

  @override
  String get streakKeepSub =>
      'Spunta un compito o annota un pasto per continuare.';

  @override
  String get streakStart => 'Inizia la tua serie';

  @override
  String get streakStartSub => 'Spunta un compito o annota un pasto oggi.';

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni di fila',
      one: '1 giorno di fila',
    );
    return '$_temp0';
  }

  @override
  String get syncSaved =>
      'Salvato. Si sincronizzerà quando torna la connessione.';

  @override
  String get fzTitle => 'Metti porzioni in freezer?';

  @override
  String get fzSave => 'Metti in freezer';

  @override
  String get notNow => 'Non ora';

  @override
  String get fastIn => 'A digiuno';

  @override
  String get fastCanEat => 'Puoi mangiare';

  @override
  String fastLeft(String left, String time) {
    return 'Mancano $left · Mangi alle $time';
  }

  @override
  String fastUntil(String time) {
    return 'Fino alle $time';
  }

  @override
  String get shWeekReady =>
      'La tua settimana è pronta: pranzi, cene e lista della spesa';

  @override
  String get comingSoon => 'Prossimamente';

  @override
  String psSummary(int distinct, int lines) {
    return '$distinct prodotti diversi · $lines acquisti';
  }

  @override
  String get errNoConnection =>
      'Sembra che non ci sia connessione. Riprova tra un momento.';

  @override
  String get errBadLogin => 'Email o password non corretti.';

  @override
  String get errConfirmEmail =>
      'Conferma la tua email (controlla la posta in arrivo) e riprova.';

  @override
  String get errSession => 'La sessione è scaduta. Accedi di nuovo.';

  @override
  String get errPermission => 'Non hai il permesso di farlo in questa casa.';

  @override
  String get errRateLimit => 'Troppe richieste di fila. Riprova tra poco.';

  @override
  String get errExists => 'Esiste già.';

  @override
  String get errUpload =>
      'Impossibile caricare l\'immagine. Provane una più piccola.';

  @override
  String get errGeneric => 'Qualcosa è andato storto. Riprova.';

  @override
  String get errBadQuantity => 'Inserisci una quantità valida.';

  @override
  String get errRecipeComplete => 'Impossibile completare la ricetta';

  @override
  String get errRecipeImport =>
      'Non sono riuscito a importare la ricetta da quel link';

  @override
  String get someone => 'Qualcuno';

  @override
  String get reward => 'Premio';

  @override
  String remKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tasks': 'Compiti con orario',
      'notes': 'Note con promemoria',
      'kitchen': 'Congelatore e cucina',
      'expiry': 'Prodotti in scadenza',
      'other': 'Settimana della casa',
    });
    return '$_temp0';
  }

  @override
  String remTaskOne(String title) {
    return 'Tocca a: $title';
  }

  @override
  String remTaskMany(int count) {
    return '$count compiti da fare';
  }

  @override
  String get remTaskOneBody =>
      'Quando hai finito, spuntalo per guadagnare punti.';

  @override
  String remTaskManyBody(String list) {
    return '$list. Spuntali alla fine per guadagnare punti.';
  }

  @override
  String remExpiryOne(String name) {
    return 'Scade domani: $name';
  }

  @override
  String remExpiryMany(int count) {
    return 'Domani scadono $count prodotti';
  }

  @override
  String get remExpiryBody => 'Cucinalo oggi o congela ciò che non userai.';

  @override
  String remStreakMilestone(int days) {
    return 'Oggi arrivi a $days giorni';
  }

  @override
  String get remStreakMilestoneBody =>
      'Spunta un compito o annota un pasto e festeggia.';

  @override
  String remStreakDays(int days) {
    return '$days giorni con la casa in ordine';
  }

  @override
  String get remStreakDaysBody =>
      'Spunta un compito o annota un pasto per non perdere la serie.';

  @override
  String get remHowIsHome => 'Come va la casa oggi?';

  @override
  String get remHowIsHomeBody =>
      'Basta un gesto per aggiungere un giorno alla serie.';

  @override
  String get remStreakAlive => 'La tua serie è ancora viva';

  @override
  String get remStreakAliveBody =>
      'Annota cosa hai mangiato o spunta un compito prima di dormire.';

  @override
  String listAnd(String head, String last) {
    return '$head e $last';
  }

  @override
  String listMore(String items, int count) {
    return '$items e altri $count';
  }

  @override
  String get planMovedLater => 'Lo lascio per un altro momento';

  @override
  String get planTheDish => 'il piatto';

  @override
  String planMovedTo(String recipe, String day) {
    return '$recipe spostato a $day';
  }

  @override
  String weekday(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'lunedì',
      '2': 'martedì',
      '3': 'mercoledì',
      '4': 'giovedì',
      '5': 'venerdì',
      '6': 'sabato',
      'other': 'domenica',
    });
    return '$_temp0';
  }

  @override
  String weekdayShortName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'lun',
      '2': 'mar',
      '3': 'mer',
      '4': 'gio',
      '5': 'ven',
      '6': 'sab',
      'other': 'dom',
    });
    return '$_temp0';
  }

  @override
  String get prepShopTitle => 'Fare la spesa';

  @override
  String prepShopLine(String day) {
    return 'Per cucinare in blocco $day';
  }

  @override
  String get prepCookTitle => 'Cucinare in blocco';

  @override
  String get prepAutoTapers =>
      'I contenitori si aggiungono da soli a La mia cucina';

  @override
  String get prepThawTitle => 'Dal freezer al frigo';

  @override
  String prepThawLine(String recipe, int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contenitori',
      one: '1 contenitore',
    );
    return '$recipe: $_temp0 per $day';
  }

  @override
  String get taperFresh => 'appena fatto';

  @override
  String taperFridge(String days) {
    return 'frigo per $days';
  }

  @override
  String taperFreezer(String days) {
    return 'freezer per $days';
  }

  @override
  String stepPrepare(String recipe) {
    return 'Preparare $recipe';
  }

  @override
  String stepUseAppliance(String appliance, String recipes) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Accendi il forno',
      'stovetop': 'Accendi i fornelli',
      'pot': 'Accendi la pentola',
      'airfryer': 'Accendi la friggitrice ad aria',
      'microwave': 'Accendi il microonde',
      'blender': 'Accendi il frullatore',
      'other': 'Usa $appliance',
    });
    return '$_temp0 per $recipes';
  }

  @override
  String comidasTab(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'plan': 'Piano',
      'recipes': 'Ricette',
      'other': 'Diario',
    });
    return '$_temp0';
  }

  @override
  String bannerExpiring(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In scadenza',
    );
    return '$_temp0';
  }

  @override
  String get bannerIdeas => 'Idee';

  @override
  String get bannerHide => 'Nascondi fino a domani';

  @override
  String get loading => 'Caricamento';

  @override
  String get mascot => 'Mascotte';

  @override
  String voiceStep(int n) {
    return 'Passo $n.';
  }

  @override
  String voiceTime(String what) {
    return 'Tempo scaduto. $what.';
  }

  @override
  String get voiceLastStep => 'È l\'ultimo passo.';

  @override
  String get voiceNoTime => 'Questo passo non ha un tempo.';

  @override
  String voiceTimer(int minutes) {
    return 'Timer di $minutes minuti.';
  }

  @override
  String get voiceNoTimers => 'Nessun timer.';

  @override
  String get voiceStopped => 'Fermato.';

  @override
  String get voiceNoIngredients => 'Nessuna lista di ingredienti.';

  @override
  String unitOne(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'pezzo',
      'diente': 'spicchio',
      'loncha': 'fetta',
      'lata': 'lattina',
      'bote': 'barattolo',
      'bolsa': 'sacchetto',
      'comida': 'pasto',
      'cucharada': 'cucchiaio',
      'cucharadita': 'cucchiaino',
      'pizca': 'pizzico',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitMany(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'pezzi',
      'diente': 'spicchi',
      'loncha': 'fette',
      'lata': 'lattine',
      'bote': 'barattoli',
      'bolsa': 'sacchetti',
      'comida': 'pasti',
      'cucharada': 'cucchiai',
      'cucharadita': 'cucchiaini',
      'pizca': 'pizzichi',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitShort(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'pz',
      'cucharada': 'cucch.',
      'cucharadita': 'cucchiaino',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitToTaste(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'a_ojo': 'a occhio',
      'other': 'q.b.',
    });
    return '$_temp0';
  }

  @override
  String aiItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'hogar': 'Casa/Pulizia',
      'other': 'Cibo',
    });
    return '$_temp0';
  }

  @override
  String aiKindShort(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'prep': 'Preparato',
      'dish': 'Piatto pronto',
      'other': 'Ingrediente',
    });
    return '$_temp0';
  }

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get hhSettingsSub => 'Modalità d\'uso, aspetto, avvisi e paese';

  @override
  String get hhCustomizeHomeSub => 'Schede e scorciatoie di Oggi';

  @override
  String get tskWeekShare => 'Divisione della settimana';

  @override
  String get tskWeekShareEmpty =>
      'Nessuno ha ancora fatto faccende questa settimana.';

  @override
  String get tskYourTurn => 'Tocca a te';

  @override
  String get tskYouShort => 'Tu';

  @override
  String get shopInStore => 'Modalità negozio';

  @override
  String shopInStoreAt(String store) {
    return 'Sei da $store';
  }

  @override
  String get planCookNow => 'Da cucinare';

  @override
  String get planEaten => 'Mangiato';

  @override
  String get rdToShopping => 'Alla spesa';

  @override
  String get rdInList => 'In lista';

  @override
  String get shopCompare => 'Confronta supermercati';

  @override
  String get shopCompareTitle => 'Dove costa meno?';

  @override
  String get shopCompareCheapest => 'Il più economico';

  @override
  String shopCompareFound(int found, int total) {
    return '$found di $total prodotti';
  }

  @override
  String shopCompareCommon(int count) {
    return 'Confronto sui $count prodotti presenti ovunque';
  }

  @override
  String get shopComparePartial => 'Pochi prodotti';

  @override
  String get shopComparePartialWhy =>
      'Il loro sito non mostra quasi prezzi. Scansiona uno scontrino di lì per vedere i tuoi.';

  @override
  String get shopCompareFromTickets => 'Prezzo da scontrini';

  @override
  String get shopCompareSetMain => 'Compra qui';

  @override
  String get shopCompareIsMain => 'Il tuo supermercato';

  @override
  String get shopCompareNote =>
      'Prezzi dal sito di ogni supermercato (aggiornati ogni lunedì) e dagli scontrini scansionati. In negozio possono cambiare.';

  @override
  String get shopCompareEmpty =>
      'Non abbiamo trovato i tuoi prodotti in nessun supermercato.';

  @override
  String get shopCompareError => 'Impossibile confrontare.';

  @override
  String get shopCompareRetry => 'Riprova';

  @override
  String shopCompareMissing(String names) {
    return 'Non trovati: $names';
  }

  @override
  String get shopCompareOneStore => '1 negozio';

  @override
  String get shopCompareTwoStores => 'Dividi in 2';

  @override
  String shopCompareSplitSave(String amount) {
    return 'Risparmi ≈ $amount';
  }

  @override
  String get shopCompareSplitSame => 'Stesso prezzo in 1 o 2 negozi';

  @override
  String shopCompareSplitCombined(String total) {
    return 'Totale dei 2: ≈ $total';
  }

  @override
  String get shopCompareSplitOnlyHere => 'Solo qui';

  @override
  String shopCompareMissingOne(String name) {
    return 'manca $name';
  }

  @override
  String shopCompareMissingMany(int count) {
    return 'ne mancano $count';
  }

  @override
  String get shopCompareNotHere => 'Nessun dato';

  @override
  String get shopCompareNotCounted => 'fuori dal totale';

  @override
  String shopCompareSplitMissing(String names) {
    return 'Restano in questa lista: $names';
  }

  @override
  String get shopCompareSplitBtn => 'Dividi in 2 liste';

  @override
  String shopCompareSplitDone(
    String storeA,
    int countA,
    String storeB,
    int countB,
  ) {
    return 'Lista divisa: $storeA ($countA) e $storeB ($countB)';
  }

  @override
  String get shopCompareScopeNearby => 'Vicino a te';

  @override
  String get shopCompareScopeMine => 'I tuoi negozi';

  @override
  String get shopCompareScopeAll => 'Tutti';

  @override
  String get shopCompareLocating => 'Cerco i supermercati nella tua zona…';

  @override
  String shopCompareNearbyCount(int count) {
    return '$count supermercati in zona';
  }

  @override
  String get shopCompareChangePlace => 'Cambia zona';

  @override
  String get shopCompareUseGps => 'Usa la mia posizione';

  @override
  String get shopComparePlaceHint => 'Città o CAP (es. Milano)';

  @override
  String get shopCompareSearch => 'Cerca';

  @override
  String get shopCompareLocationDenied =>
      'Nessun accesso alla posizione. Scrivi una città o un CAP:';

  @override
  String get shopComparePlaceNotFound =>
      'Zona non trovata. Prova con un\'altra città o CAP.';

  @override
  String shopCompareNearbyNoCatalog(String names) {
    return 'Anche vicino (senza catalogo online): $names. Scansiona uno scontrino per includere i prezzi.';
  }

  @override
  String shopCompareNearbyEmpty(String place) {
    return 'A $place non abbiamo ancora prezzi per confrontare questa lista.';
  }

  @override
  String get shopCompareShowAll => 'Vedi tutti i negozi';

  @override
  String get hhDetectNearby => 'Rileva nella mia zona';

  @override
  String hhDetectedIn(String place) {
    return 'Trovati a $place';
  }

  @override
  String get tskCatchUp => 'Mettermi in pari';

  @override
  String get tskCatchUpExplain =>
      'Le faccende ripetute passano alla prossima volta e quelle singole a oggi. Non vengono segnate come fatte e non danno punti.';

  @override
  String get tskCaughtUp => 'Fatto, sei in pari';

  @override
  String get captureTitle => 'Annota';

  @override
  String get captureToShopping => 'Spesa';

  @override
  String get captureToPantry => 'In casa';

  @override
  String get captureToTask => 'Faccenda';

  @override
  String get captureHintShopping => 'Latte, pane e uova';

  @override
  String get captureHintPantry => 'Quello che hai appena comprato';

  @override
  String get captureHintTask => 'Chiamare l\'idraulico';

  @override
  String get captureSave => 'Annota';

  @override
  String captureDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count annotati',
      one: 'Annotato',
    );
    return '$_temp0';
  }

  @override
  String get onbFoodTitle => 'C\'è qualcosa che in casa non si può mangiare?';

  @override
  String get onbFoodHint =>
      'Il piano dei pasti non lo proporrà mai. Puoi cambiarlo nel tuo profilo.';

  @override
  String get onbFoodNone => 'Mangiamo di tutto';

  @override
  String get onbFoodAllergies => 'Allergie o intolleranze';

  @override
  String get onbFoodDiet => 'Dieta';

  @override
  String get onbFoodVeg => 'Vegetariana';

  @override
  String get onbFoodVegan => 'Vegana';

  @override
  String rdAllergyWarn(String allergen) {
    return 'Contiene $allergen e qualcuno in casa non può mangiarlo.';
  }

  @override
  String rdDietWarn(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegana': 'vegana',
      'pescetariana': 'pescetariana',
      'other': 'vegetariana',
    });
    return 'Non va bene per la dieta di casa ($_temp0).';
  }

  @override
  String remDefrostOne(String name) {
    return 'Togli $name dal congelatore';
  }

  @override
  String remDefrostMany(int count) {
    return 'Togli $count piatti dal congelatore';
  }

  @override
  String get remDefrostBody => 'Mettilo in frigo stasera e domani sarà pronto.';

  @override
  String get remBatchTomorrow => 'Domani si cucina in batch';

  @override
  String remBatchTomorrowBody(int servings) {
    return '$servings porzioni. Controlla di avere tutto prima di dormire.';
  }

  @override
  String get shopShareList => 'Invia la lista';

  @override
  String shopShareTitle(String name) {
    return 'Lista della spesa: $name';
  }

  @override
  String get shopShareFooter => 'Fatta con PrezHome';

  @override
  String get shopShareCopied => 'Lista copiata: incollala dove vuoi';

  @override
  String get hhSendInvite => 'Invia invito';

  @override
  String hhInviteMessage(String code) {
    return 'Unisciti alla nostra casa su PrezHome! Così condividiamo il piano dei pasti, la lista della spesa e le faccende.\n\n1. Installa PrezHome e crea il tuo account.\n2. Copia questo messaggio e tocca \"Sono stato invitato in una casa\": il codice si inserisce da solo.\n\nCodice: $code';
  }

  @override
  String homeDefrostTomorrow(String names) {
    return 'Per domani, togli dal congelatore: $names';
  }

  @override
  String get homeDefrostTomorrowSub => 'In frigo stasera e domani sarà pronto';

  @override
  String homeOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faccende in ritardo',
      one: '1 faccenda in ritardo',
    );
    return '$_temp0';
  }

  @override
  String get homeOverdueSub =>
      'Quelle ricorrenti passano alla prossima volta e quelle singole a oggi';

  @override
  String homeTomorrowTag(String meal) {
    return 'Domani · $meal';
  }

  @override
  String get homeYouHaveAll => 'Hai tutto in casa';

  @override
  String homePutFor(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'lunch': 'Per pranzo oggi',
      'other': 'Per cena oggi',
    });
    return '$_temp0';
  }

  @override
  String get homeNextWeekEmpty => 'La prossima settimana è vuota';

  @override
  String get homeNextWeekSub =>
      'La preparo con ciò che vi è piaciuto di più e ti lascio la lista pronta.';

  @override
  String get homeNextWeekGo => 'Prepararla';

  @override
  String get winsTitle => 'Il tuo mese a casa';

  @override
  String get winsRescued => 'usati prima della scadenza';

  @override
  String get winsThrown => 'buttati via';

  @override
  String get winsMeals => 'pasti a casa';

  @override
  String get winsTasks => 'faccende fatte';

  @override
  String winsThrownLess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti buttati in meno del mese scorso',
      one: '1 prodotto buttato in meno del mese scorso',
    );
    return '$_temp0';
  }

  @override
  String get winsEmpty =>
      'Quando userai dispensa, piano e faccende, qui vedrai com\'è andato il mese.';

  @override
  String get proHeadline => 'Più aiuto per ciò che ti ruba più tempo';

  @override
  String get proHeadlineSub =>
      'Legge più scontrini, ricava più ricette da link e foto e propone più idee ogni mese. Un abbonamento vale per tutta la casa.';

  @override
  String pantryShelf(String shelf) {
    String _temp0 = intl.Intl.selectLogic(shelf, {
      'preparados': 'Piatti e preparati',
      'verduraFruta': 'Frutta e verdura',
      'carnePescado': 'Carne e pesce',
      'lacteos': 'Latticini e uova',
      'bebidas': 'Bevande',
      'panCereales': 'Pane, pasta e riso',
      'conservas': 'Conserve',
      'dulces': 'Dolci e snack',
      'otros': 'Altro',
      'other': '$shelf',
    });
    return '$_temp0';
  }

  @override
  String homeDoneOf(int done, int total) {
    return '$done di $total fatto';
  }

  @override
  String get shopPackSizeEdit => 'Contenuto di ogni confezione…';

  @override
  String shopPackSizeTitle(String name) {
    return 'Quanto contiene ogni confezione di $name?';
  }

  @override
  String get shopPackSizeHint =>
      'Per esempio, 570 g, o 2 pz in una confezione da 2 tortini. La lista conterà confezioni intere e la dispensa sottrarrà solo quello che usa ogni ricetta.';

  @override
  String get shopLeaveStore => 'Esci dalla modalità negozio';

  @override
  String shopAllBoughtAsk(int count) {
    return 'Segnare tutti i $count prodotti come comprati?';
  }

  @override
  String get shopAllBoughtAskHint => 'Passeranno al carrello.';

  @override
  String get panLevelHalf => 'A metà';

  @override
  String get panLevelLow => 'Sta finendo';

  @override
  String get planShowWeek => 'Vedi la settimana';

  @override
  String get planShowDay => 'Vedi il giorno';

  @override
  String get compraSubList => 'Lista';

  @override
  String get compraSubHome => 'In casa';

  @override
  String get shopSaveToHome => 'Salva in casa';

  @override
  String shopSaveToHomeCount(int count) {
    return 'Salva in casa ($count)';
  }

  @override
  String get stkAlreadyInPantryNotice =>
      'Hai già salvato questa spesa in casa di recente. Di default salveremo solo i prezzi per evitare duplicati.';

  @override
  String get panSearchHint => 'Cerca in casa…';

  @override
  String get panSearchEmpty => 'Non trovo nulla con questo nome.';

  @override
  String get panUseSoonTitle => 'Da usare presto';

  @override
  String get panOpenedBadge => 'Aperto';

  @override
  String panPackLabel(String size) {
    return 'Confezione $size';
  }

  @override
  String get panMoveZone => 'Sposta zona';

  @override
  String panMovedTo(String zone) {
    return 'Spostato in $zone';
  }

  @override
  String get panThawToFridge => 'In frigo';

  @override
  String get captureVoiceTooltip => 'Detta a voce';

  @override
  String get captureVoiceListening => 'In ascolto…';

  @override
  String get captureBarcode => 'Codice a barre';

  @override
  String get captureTicket => 'Scontrino';

  @override
  String get captureRecipe => 'Ricetta';

  @override
  String get captureMeal => 'Cosa ho mangiato';

  @override
  String get mealQuickTitle => 'Segna cosa ho mangiato';

  @override
  String get mealQuickHint => 'Un biscotto, 2 fette di pane con olio…';

  @override
  String get mealQuickSave => 'Segna';

  @override
  String get mealQuickPhoto => 'Con una foto';

  @override
  String get mealQuickRepeat => 'Il solito';

  @override
  String mealQuickDone(String name, String kcal) {
    return 'Segnato: $name · $kcal kcal';
  }

  @override
  String mealQuickDoneNoKcal(String name) {
    return 'Segnato: $name. Non sono riuscita a calcolare le calorie; aggiungile dal diario.';
  }

  @override
  String get mealQuickError => 'Non è stato possibile segnarlo. Riprova.';

  @override
  String get onbCountryLabel => 'Paese';

  @override
  String get onbPickCountry => 'Scegli il tuo paese';

  @override
  String get onbSummaryTitle => 'Ecco la tua casa';

  @override
  String get recFilterReady => 'Con quello che ho';

  @override
  String recPantryReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puoi preparare $count tue ricette proprio ora',
      one: 'Puoi preparare 1 tua ricetta proprio ora',
    );
    return '$_temp0';
  }

  @override
  String get rdCookedIt => 'L\'ho cucinato';

  @override
  String get rdCookedShort => 'Fatto';

  @override
  String get pcTitle => 'Buon appetito!';

  @override
  String get pcDeductTitle => 'Scala da A casa';

  @override
  String pcDeductSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verranno aggiornati $count ingredienti',
      one: 'Verrà aggiornato 1 ingrediente',
    );
    return '$_temp0';
  }

  @override
  String get pcNoIngredients => 'Nessun ingrediente da scalare in A casa.';

  @override
  String get pcAddFromPantry => 'Aggiungi qualcosa dalla dispensa';

  @override
  String get pcEditHint =>
      'Tocca le quantità se hai usato altro: l\'app lo imparerà.';

  @override
  String get pcLearnNote =>
      'Fatto. La prossima volta che cucini questa ricetta farò così.';

  @override
  String get pcNotUsed => 'Non usato';

  @override
  String get pcPickTitle => 'Cos\'altro hai usato?';

  @override
  String get pcSearchPantry => 'Cerca nella dispensa';

  @override
  String pcMoreItems(int count) {
    return 'e altri $count';
  }

  @override
  String get pcLeftoversTitle => 'Avanza qualcosa?';

  @override
  String get pcLeftoversHint => 'Salvalo come piatto pronto in A casa';

  @override
  String get pcFridgeLabel => 'Frigo (vaschetta)';

  @override
  String get pcFridgeHint => 'Dura ~3 giorni';

  @override
  String get pcFreezerLabel => 'Freezer';

  @override
  String get pcFreezerGreat => 'Si congela benissimo';

  @override
  String get pcFreezerHint => 'Pronto per un altro giorno';

  @override
  String pcServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porzioni',
      one: '1 porzione',
      zero: '0',
    );
    return '$_temp0';
  }

  @override
  String get pcConfirm => 'Salva in A casa';

  @override
  String get pcJustClose => 'Fatto';

  @override
  String pcSummaryDeducted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredienti scalati',
      one: '1 ingrediente scalato',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFridge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porzioni in frigo',
      one: '1 porzione in frigo',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFreezer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porzioni in freezer',
      one: '1 porzione in freezer',
    );
    return '$_temp0';
  }

  @override
  String get pcUndone => 'Modifiche annullate';

  @override
  String get arImportFromPhoto => 'Carica screenshot o foto';

  @override
  String get arImportPhotoHint =>
      'Se la ricetta appare solo nel video o su carta, carica uno screenshot.';

  @override
  String get hhPacks => 'Confezioni abituali';

  @override
  String get hhPacksSub =>
      'Quanto contiene ogni confezione che compri sempre uguale: ceci 570 g, latte 1 L. La spesa conta confezioni intere e A casa toglie quanto usa ogni ricetta.';

  @override
  String get packsEmpty =>
      'Nessuna confezione salvata. Aggiungi quelle che compri sempre della stessa misura.';

  @override
  String get packsAdd => 'Aggiungi confezione';

  @override
  String get packsNameHint => 'Prodotto (es. ceci)';

  @override
  String get hhLearned => 'Cosa ha imparato l\'app';

  @override
  String get hhLearnedShort => 'Confezioni per negozio e cosa usi cucinando';

  @override
  String get hhLearnedSub =>
      'Cosa ha imparato l\'app da come fai la spesa e cucini. Tocca per cambiarlo, o cancellalo e l\'app lo ricalcolerà da sola.';

  @override
  String get learnedWhichStore => 'In quale supermercato?';

  @override
  String get learnedAnyStore => 'In qualsiasi supermercato';

  @override
  String get learnedCooking => 'Cucinando';

  @override
  String get learnedCookingSub =>
      'Quello che hai corretto in «Scala da A casa». Si usa ogni volta che cucini quella ricetta, anche quando il piano scala.';

  @override
  String learnedPerRecipe(String amount) {
    return '$amount per ricetta';
  }

  @override
  String get learnedCounting => 'Come lo conti';

  @override
  String get learnedCountingSub =>
      'Quello che hai scelto in «Contare in» nella lista della spesa.';

  @override
  String get learnedZones => 'Dove lo tieni';

  @override
  String get learnedZonesSub =>
      'I prodotti che hai spostato. La prossima volta andranno lì (vaschette e piatti non contano).';

  @override
  String get learnedExpiry => 'Quanto ti durano';

  @override
  String get learnedExpirySub =>
      'Quanto durano i prodotti quando hai corretto la data, contando da quando entrano in casa.';

  @override
  String learnedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get learnedEmpty =>
      'Non ha ancora imparato niente. Quando cambi una confezione nella spesa o correggi cosa esce dalla dispensa dopo aver cucinato, apparirà qui.';

  @override
  String packsForStore(String store) {
    return 'Da $store';
  }

  @override
  String get hhPacksShort => 'Ceci 570 g, latte 1 L…';

  @override
  String get captureToNote => 'Nota';

  @override
  String get captureHintNote => 'Quello che ti viene in mente';

  @override
  String get inboxTitle => 'Da sistemare';

  @override
  String get inboxHint =>
      'Quello che hai annotato con +. Toccalo per mandarlo alla spesa, farne un compito o ricevere un promemoria.';

  @override
  String get inboxEmptyTitle => 'Niente da sistemare';

  @override
  String get inboxEmptyHint =>
      'Annota qualsiasi cosa con + e decidi dopo cos\'è.';

  @override
  String get inboxToShopping => 'Alla spesa';

  @override
  String get inboxToTask => 'Farne un compito';

  @override
  String get inboxRemind => 'Ricordamelo…';

  @override
  String get inboxDone => 'Fatto (elimina)';

  @override
  String get inboxToShoppingDone => 'Aggiunto alla spesa';

  @override
  String get inboxToTaskDone => 'Ora è un compito';

  @override
  String inboxPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cose da sistemare',
      one: '1 cosa da sistemare',
    );
    return '$_temp0';
  }

  @override
  String get inboxPendingSub => 'Quello che hai annotato con +';

  @override
  String get remNoteBody => 'L\'avevi annotato per adesso.';

  @override
  String planEveryMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Ogni $months mesi',
      one: 'Ogni mese',
    );
    return '$_temp0';
  }

  @override
  String planEveryYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Ogni $years anni',
      one: 'Ogni anno',
    );
    return '$_temp0';
  }

  @override
  String maintPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'fridge': 'Pulire il frigo',
      'washer': 'Pulire la lavatrice',
      'filters': 'Pulire i filtri',
      'oven': 'Pulire il forno',
      'mattress': 'Girare il materasso',
      'curtains': 'Lavare le tende',
      'boiler': 'Revisione caldaia',
      'other': 'Revisione auto',
    });
    return '$_temp0';
  }

  @override
  String get tskMaintTitle => 'Manutenzione della casa';

  @override
  String get tskMaintHint =>
      'Ciò che torna ogni pochi mesi. Te lo ricordiamo quando è il momento.';

  @override
  String get tskMaintSuggest => 'Aggiungi con un tocco';

  @override
  String tskMaintNext(String date) {
    return 'Previsto il $date';
  }

  @override
  String get tskMaintAsk => 'Quando l\'hai fatto l\'ultima volta?';

  @override
  String get tskMaintDueNow => 'È il momento';

  @override
  String get tskMaintDueNowSub => 'Apparirà oggi tra le tue attività';

  @override
  String get tskMaintRecent => 'L\'ho fatto da poco';

  @override
  String tskMaintRecentSub(String when) {
    return 'Torna il $when';
  }

  @override
  String get tskMaintAdded => 'Aggiunta alla manutenzione';

  @override
  String get tskMaintHide => 'Nascondi suggerimenti';

  @override
  String tskMaintMore(int count) {
    return 'Vedi altri $count';
  }

  @override
  String get pcDiaryTitle => 'Segna nel mio diario';

  @override
  String pcDiarySub(int kcal) {
    return '1 porzione · $kcal kcal, nel pasto di adesso';
  }

  @override
  String get pcDiaryOnly => 'Segna nel diario';

  @override
  String get pcSummaryDiary => 'Segnato nel tuo diario';

  @override
  String get hhLookTitle => 'Stile';

  @override
  String hhLookName(String look) {
    String _temp0 = intl.Intl.selectLogic(look, {
      'calida': 'Cucina calda',
      'other': 'Classico',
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
      other: '$n porzioni',
      one: '1 porzione',
    );
    return '$_temp0';
  }

  @override
  String get warmCookNow => 'Cucina ora';

  @override
  String get warmSeePlan => 'Vedi il piano';

  @override
  String get warmToBuy => 'Da comprare';

  @override
  String get warmUseUp => 'Da consumare';

  @override
  String get warmTasks => 'Compiti in sospeso';

  @override
  String warmDoneToday(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fatti oggi',
      one: '1 fatto oggi',
    );
    return '$_temp0';
  }

  @override
  String get warmNothingPlanned => 'Ancora niente';

  @override
  String get gsTitle => 'Cerca';

  @override
  String get gsHint => 'Ricette, prodotti, compiti…';

  @override
  String get gsTip =>
      'Cerca nella lista, in quello che hai in casa, nelle ricette e nei compiti.';

  @override
  String get gsClear => 'Cancella';

  @override
  String gsSection(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'shopping': 'Nella lista',
      'pantry': 'In casa',
      'recipe': 'Ricette',
      'other': 'Compiti',
    });
    return '$_temp0';
  }

  @override
  String gsNothing(String q) {
    return 'Niente per «$q».';
  }

  @override
  String gsAddToList(String q) {
    return 'Aggiungi «$q» alla lista';
  }

  @override
  String gsAdded(String q) {
    return '«$q» è nella lista';
  }

  @override
  String get gsAddFailed => 'Impossibile aggiungere. Riprova.';

  @override
  String get gsBought => 'nel carrello';

  @override
  String wToBuy(int n) {
    return '$n da comprare';
  }

  @override
  String wTasks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n compiti in sospeso',
      one: '1 compito in sospeso',
    );
    return '$_temp0';
  }

  @override
  String get wsTitle => 'La tua settimana in casa';

  @override
  String get wsClose => 'Chiudi il riepilogo';

  @override
  String get wsMeals => 'pasti a casa';

  @override
  String get wsSpent => 'in scontrini';

  @override
  String get wsRescued => 'usato in tempo';

  @override
  String get wsTasks => 'compiti fatti';

  @override
  String wsThrownLess(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cose buttate in meno della settimana scorsa.',
      one: '1 cosa buttata in meno della settimana scorsa.',
    );
    return '$_temp0';
  }

  @override
  String get wsNothingThrown => 'Questa settimana non si è buttato niente.';

  @override
  String wsThrown(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sono state buttate $n cose.',
      one: 'È stata buttata 1 cosa.',
    );
    return '$_temp0';
  }

  @override
  String get colTitle => 'La mia collezione';

  @override
  String colIntro(int won, int total) {
    return 'Ne hai $won su $total. Ogni settimana della casa completa (6 giorni su 7 in ordine) vi avvicina a una nuova illustrazione.';
  }

  @override
  String colWon(int n) {
    return 'Vinta con $n settimane complete';
  }

  @override
  String colLocked(int n, int left) {
    return 'Con $n settimane complete. Ne mancano $left.';
  }

  @override
  String colDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n settimane',
      one: '1 settimana',
    );
    return '$_temp0';
  }

  @override
  String get colWonShort => 'Vinta';

  @override
  String colMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Mancano $n settimane',
      one: 'Manca 1 settimana',
    );
    return '$_temp0';
  }

  @override
  String get wtTitle => 'Il tuo peso';

  @override
  String get wtEmpty => 'Annotalo ogni tanto e vedrai come cambia.';

  @override
  String wtChange(String kg) {
    return '$kg kg in un mese';
  }

  @override
  String get wtAdd => 'Annota';

  @override
  String get wtDialogTitle => 'Il tuo peso di oggi';

  @override
  String get wtInvalid => 'Scrivi un peso tra 20 e 400 kg';

  @override
  String planKcalOf(int kcal, int target) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return '$kcalString di $targetString kcal';
  }

  @override
  String get planKcalHint =>
      'Calorie di una porzione di quanto pianificato, rispetto al tuo obiettivo giornaliero';

  @override
  String get sxTitle => 'Spese condivise';

  @override
  String get sxTile => 'Spese condivise';

  @override
  String get sxTileSub => 'Chi ha pagato cosa e chi deve a chi';

  @override
  String get sxYou => 'Tu';

  @override
  String get sxAdd => 'Aggiungi spesa';

  @override
  String get sxEmpty =>
      'Segnate qui quello che ognuno paga per la casa e l\'app vi dice come pareggiare.';

  @override
  String get sxPending => 'Da saldare';

  @override
  String get sxEven => 'Siete pari';

  @override
  String get sxToSettle => 'Per essere pari';

  @override
  String sxTotal(String total, int n) {
    return '$total diviso in parti uguali tra $n persone';
  }

  @override
  String sxOwes(String from, String amount, String to) {
    return '$from dà $amount a $to';
  }

  @override
  String get sxSettle => 'Salda i conti';

  @override
  String get sxSettleTitle => 'Saldare i conti?';

  @override
  String get sxSettleBody =>
      'Fate i pagamenti qui sopra. Tutte le spese in sospeso risulteranno saldate.';

  @override
  String sxPaidBy(String name, String date) {
    return 'Pagato da $name · $date';
  }

  @override
  String get sxDelete => 'Elimina spesa';

  @override
  String get sxAmount => 'Importo';

  @override
  String get sxAmountInvalid => 'Scrivi un importo maggiore di 0';

  @override
  String get sxConcept => 'Descrizione';

  @override
  String get sxConceptHint => 'Spesa, luce, internet…';

  @override
  String get sxDefaultConcept => 'Spesa di casa';

  @override
  String get sxWhoPaid => 'Chi ha pagato?';

  @override
  String get pushChannel => 'Avvisi di casa';

  @override
  String get pushShoppingTitle => 'Va a fare la spesa';

  @override
  String pushShoppingBody(String who) {
    return '$who va al supermercato. Manca qualcosa? Aggiungilo alla lista.';
  }

  @override
  String get pushTaskTitle => 'Hai una nuova faccenda';

  @override
  String pushTaskBody(String who, String task) {
    return '$who ti ha assegnato: $task';
  }

  @override
  String get pushShopAction => 'Avvisa casa che vai a fare la spesa';

  @override
  String get pushShopSent =>
      'Avvisati. Quello che aggiungono comparirà nella lista.';

  @override
  String get pushShopNobody =>
      'Nessun altro in casa ha ancora attivato gli avvisi.';

  @override
  String get pushNotReady => 'Gli avvisi non sono ancora attivi.';

  @override
  String get pushShopFailed => 'Non è stato possibile avvisare. Riprova.';

  @override
  String get kindReady => 'Piatto pronto';

  @override
  String get kindFromFreezer => 'Dal congelatore';

  @override
  String get kindNoCook => 'Senza cucinare';

  @override
  String get kindSeeRecipe => 'Vedi ricetta';

  @override
  String get kindNow => 'Ora';

  @override
  String get kindDone => 'Fatto';

  @override
  String get kindNoCookSwitch => 'Non serve cucinare';

  @override
  String get kindNoCookSwitchSub =>
      'Come un caffè o uno yogurt: non compare in modalità cucina né nel batch cooking.';

  @override
  String get ncAction => 'Oggi non mi va';

  @override
  String get ncTitle => 'Cosa ti va allora?';

  @override
  String get ncBody =>
      'Ecco cosa hai già pronto. La ricetta di oggi passa al primo giorno libero della settimana.';

  @override
  String get ncDishes => 'Già pronto in casa';

  @override
  String get ncFrozen => 'Nel congelatore, da scongelare';

  @override
  String get ncFridge => 'In frigo';

  @override
  String get ncReady => 'I tuoi piatti pronti';

  @override
  String get ncAtHome => 'Ce l\'hai in casa';

  @override
  String get ncNotAtHome => 'Non ne è rimasto';

  @override
  String get ncQuick => 'Qualcosa di veloce';

  @override
  String get ncNothing =>
      'Niente avanzi, piatti pronti o ricette veloci. I piatti pronti salvati nel piano compariranno qui.';

  @override
  String get ncOut => 'Oggi mangiamo fuori';

  @override
  String get ncDoneNoMove => 'Fatto, oggi niente fornelli.';

  @override
  String ncDoneMoved(String title, String day) {
    return 'Fatto. $title passa a $day.';
  }

  @override
  String get recUsual => 'Le solite';

  @override
  String get apTitle => 'Metti nel piano';

  @override
  String get apDay => 'Giorno';

  @override
  String get apMeal => 'Pasto';

  @override
  String get apToday => 'Oggi';

  @override
  String get apTomorrow => 'Domani';

  @override
  String get apAdd => 'Aggiungi al piano';

  @override
  String apDone(String meal, String day) {
    return 'Aggiunta a $meal di $day.';
  }

  @override
  String get recReadyMeals => 'I tuoi piatti pronti';

  @override
  String get recReadyRemove => 'Togli dai tuoi piatti pronti';

  @override
  String get rlTitle => 'Li salvo tra i tuoi piatti pronti?';

  @override
  String get rlBody =>
      'Questi li hai comprati già pronti. Se li salvi, te li proporrò nei giorni in cui non hai voglia di cucinare.';

  @override
  String get rlYes => 'Salva';

  @override
  String get rlNo => 'Non ora';

  @override
  String get pgStepRecipes => 'Guardo le tue ricette e cosa c\'è in casa…';

  @override
  String get pgStepWeek => 'Distribuisco i pasti della settimana…';

  @override
  String get pgStepShopping => 'Preparo la lista della spesa…';

  @override
  String pgEmpty(int count, String meals) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasti sono rimasti vuoti',
      one: '1 pasto è rimasto vuoto',
    );
    return '$_temp0 perché mancano ricette per: $meals.';
  }

  @override
  String get pgEmptyAction => 'Idee';

  @override
  String warmOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in ritardo',
      one: '1 in ritardo',
    );
    return '$_temp0';
  }

  @override
  String get hiTitle => 'Scheda della casa';

  @override
  String get hiTile => 'Scheda della casa';

  @override
  String get hiTileSub => 'Wi-Fi, contatti utili e garanzie';

  @override
  String get hiIntro =>
      'Ciò che tutti in casa devono avere a portata di mano. Lo vede tutta la casa.';

  @override
  String get hiWifi => 'Wi-Fi';

  @override
  String get hiContacts => 'Contatti';

  @override
  String get hiAppliances => 'Elettrodomestici';

  @override
  String get hiNotes => 'Note';

  @override
  String get hiAdd => 'Aggiungi';

  @override
  String get hiEdit => 'Modifica';

  @override
  String get hiDelete => 'Elimina';

  @override
  String get hiSave => 'Salva';

  @override
  String get hiDeleted => 'Eliminato';

  @override
  String get hiCopied => 'Copiato';

  @override
  String get hiCopy => 'Copia';

  @override
  String get hiCopyKey => 'Copia password';

  @override
  String get hiShareWifi => 'Condividi il Wi-Fi con un ospite';

  @override
  String get hiCall => 'Chiama';

  @override
  String get hiWifiNetwork => 'Rete';

  @override
  String get hiWifiKey => 'Password';

  @override
  String get hiFieldWho => 'Chi (padrone di casa, idraulico…)';

  @override
  String get hiFieldAppliance => 'Elettrodomestico';

  @override
  String get hiFieldTitle => 'Titolo';

  @override
  String get hiFieldModel => 'Marca, modello o dov’è lo scontrino';

  @override
  String get hiFieldNote => 'Nota';

  @override
  String get hiFieldPhone => 'Telefono';

  @override
  String get hiFieldWarranty => 'Garanzia fino al…';

  @override
  String hiWarrantyUntil(String date) {
    return 'Garanzia fino al $date';
  }

  @override
  String hiWarrantyExpired(String date) {
    return 'Garanzia scaduta il $date';
  }

  @override
  String get hiSugWifi => 'Wi-Fi di casa';

  @override
  String get hiSugLandlord => 'Padrone di casa';

  @override
  String get hiSugPlumber => 'Idraulico';

  @override
  String get hiSugInsurance => 'Assicurazione casa';

  @override
  String get hiSugBuilding => 'Amministratore';

  @override
  String get hiSugWasher => 'Lavatrice';

  @override
  String get hiSugFridge => 'Frigorifero';

  @override
  String get hiSugBoiler => 'Caldaia';

  @override
  String get hiSugBins => 'Giorni della raccolta rifiuti';

  @override
  String get dxTile => 'Scarica i miei dati';

  @override
  String get dxTileSub => 'Ricette, dispensa, piano, spesa e altro in un file';

  @override
  String get dxWorking => 'Preparo i tuoi dati…';

  @override
  String get dxError => 'Impossibile scaricare i tuoi dati';

  @override
  String get fsFacts => 'Curiosità';

  @override
  String get stTabMoney => 'Soldi';

  @override
  String get stTabKitchen => 'Cucina';

  @override
  String get fsSecMoney => 'Soldi e spesa';

  @override
  String get fsSecKitchen => 'Cucina e dispensa';

  @override
  String get fsSecHome => 'Casa';

  @override
  String get fsSecYou => 'Tu';

  @override
  String get fsSecYouNote => 'Lo vedi solo tu';

  @override
  String get fsFactBoughtCaption => 'Comprati questo mese';

  @override
  String fsFactStoreShare(int count) {
    return '$count scontrini su 10';
  }

  @override
  String get fsFactShopDay => 'Il tuo giorno della spesa';

  @override
  String fsFactRecord(String place) {
    return 'Scontrino record · $place';
  }

  @override
  String fsFactTopRecipe(int count) {
    return 'Il piatto più mangiato · $count volte';
  }

  @override
  String get fsFactRescued => 'Salvati prima della scadenza questo mese';

  @override
  String fsFactStreak(int best) {
    return 'Giorni di fila · il tuo record: $best';
  }

  @override
  String fsDayPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Di mattina',
      'afternoon': 'Di pomeriggio',
      'other': 'Di sera',
    });
    return '$_temp0';
  }

  @override
  String fsFactDayPart(int count) {
    return '$count faccende su 10';
  }

  @override
  String get fsFactDistinct => 'Prodotti diversi in 6 mesi';

  @override
  String get fsFactKcal => 'Kcal al giorno in media';

  @override
  String fsFactWeight(String date) {
    return 'Dal $date';
  }

  @override
  String get fsByStore => 'Per supermercato';

  @override
  String fsByStoreFooter(String avg, int count) {
    return 'Scontrino medio $avg · $count scontrini in 6 mesi';
  }

  @override
  String get fsShopDays => 'Che giorno fai la spesa';

  @override
  String get fsShopDaysFooter => 'Scontrini per giorno della settimana, 6 mesi';

  @override
  String get fsPrices => 'Prezzi che cambiano';

  @override
  String get fsPricesFooter => 'Stesso negozio, dal primo all’ultimo acquisto';

  @override
  String fsPriceSince(String before, String now, String date) {
    return '$before → $now · dal $date';
  }

  @override
  String get fsCheaper => 'Dove costa meno';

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
  String get fsCheaperFooter => 'Ultimo prezzo in ogni negozio';

  @override
  String get fsBoughtMonth => 'Comprato finora questo mese';

  @override
  String get fsBoughtFooter => 'Unità nei tuoi scontrini';

  @override
  String get fsTopRecipes => 'Cosa mangiate di più';

  @override
  String fsTopRecipesFooter(int now, int before) {
    return 'Piatti diversi: $now questo mese, $before il mese scorso';
  }

  @override
  String get fsTopRecipesEmpty =>
      'Pianifica i pasti per vedere i vostri piatti forti.';

  @override
  String get fsWaste => 'Recuperato e buttato';

  @override
  String get fsRescued => 'Recuperato';

  @override
  String get fsThrown => 'Buttato';

  @override
  String fsMostThrown(String list) {
    return 'Si butta di più: $list';
  }

  @override
  String get fsWasteFooter => 'Recuperato: usato quando stava per scadere';

  @override
  String get fsTaskTop => 'Le faccende più fatte';

  @override
  String get fsTaskTopFooter => 'Volte negli ultimi 3 mesi';

  @override
  String get fsTaskWhen => 'Quando si fanno le faccende';

  @override
  String get fsMorning => 'Mattina';

  @override
  String get fsAfternoon => 'Pomeriggio';

  @override
  String get fsNight => 'Sera';

  @override
  String fsTaskWhenFooter(String day) {
    return 'Il giorno più attivo: $day';
  }

  @override
  String get fsActivity => 'La tua attività';

  @override
  String get fsActivityFooter =>
      'Faccende fatte e pasti annotati, 12 settimane';

  @override
  String fsActivityA11y(int days, int weeks) {
    return '$days giorni attivi in $weeks settimane';
  }

  @override
  String get fsStreakNow => 'Serie';

  @override
  String get fsStreakBest => 'Serie migliore';

  @override
  String get fsDaysActive => 'Giorni attivi';

  @override
  String fsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get fsKcal => 'Le tue calorie';

  @override
  String get fsKcalFooter => 'Ultimi 30 giorni';

  @override
  String get fsKcalAvg => 'Media';

  @override
  String get fsKcalLogged => 'Annotati';

  @override
  String get fsKcalOnTarget => 'In obiettivo';

  @override
  String get fsGoal => 'Obiettivo';

  @override
  String fsMacros(int p, int c, int f) {
    return 'Proteine $p % · Carboidrati $c % · Grassi $f %';
  }

  @override
  String fsTopFoods(String list) {
    return 'Annoti di più: $list';
  }

  @override
  String get fsWeight => 'Il tuo peso';

  @override
  String fsWeightChange(String change, String date) {
    return '$change dal $date';
  }

  @override
  String get tskSplitTitle => 'Divisione della settimana';

  @override
  String get tskSplitBalanced => 'Equilibrato';

  @override
  String get tskSplitUneven => 'Un po\' squilibrato';

  @override
  String tskSplitCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count compiti',
      one: '1 compito',
    );
    return '$name · $_temp0';
  }

  @override
  String tskDoneOf(int done, int total) {
    return '$done su $total fatti';
  }

  @override
  String tskMaintInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tra $days giorni',
      one: 'Tocca domani',
      zero: 'Tocca oggi',
    );
    return '$_temp0';
  }

  @override
  String get warmInList => 'in lista';

  @override
  String get warmAllDone => 'tutto fatto';

  @override
  String get warmTapToPlan => 'Tocca per pianificare';

  @override
  String get hhOwnStores => 'I tuoi negozi di quartiere';

  @override
  String get hhOwnStoresHint =>
      'Fruttivendolo, macellaio, mercato… Se scansioni lo scontrino di un nuovo negozio, si aggiunge da solo.';

  @override
  String get hhOwnStoreName => 'Nome (es. Ortofrutta Maria)';

  @override
  String get hhOwnStoreAdd => 'Aggiungi';

  @override
  String get lsTitle => 'Scheda del negozio';

  @override
  String get lsAddress => 'Indirizzo';

  @override
  String get lsFindAddress => 'Cerca indirizzo';

  @override
  String get lsHere => 'Sono qui';

  @override
  String get lsOpenMaps => 'Apri in Maps';

  @override
  String get lsPhoto => 'Foto del negozio';

  @override
  String get lsPhotoAdd => 'Aggiungi foto';

  @override
  String get lsPhotoChange => 'Cambia foto';

  @override
  String get lsPhotoRemove => 'Rimuovi foto';

  @override
  String get lsShared => 'Mostralo a chi cerca negozi in zona';

  @override
  String get lsSharedHint =>
      'Si vedono solo il nome e dov\'è, mai chi l\'ha aggiunto. Se condividi i prezzi, i suoi scontrini aiutano gli altri (sempre in forma anonima).';

  @override
  String get lsOnMap => 'Sulla mappa';

  @override
  String get lsNoPlace => 'Ancora nessuna posizione';

  @override
  String get lsNotFound => 'Non troviamo questo indirizzo';

  @override
  String get lsRemove => 'Togli negozio';

  @override
  String stkNewStore(String name) {
    return '«$name» aggiunto ai tuoi negozi';
  }

  @override
  String get hhSharePrices => 'Condividi i prezzi dei miei scontrini';

  @override
  String get hhSharePricesHint =>
      'Aiuta tutti ad avere prezzi aggiornati, anche dei negozi di quartiere. È anonimo: si usa solo la media quando 3 o più case comprano la stessa cosa.';

  @override
  String get stEditName => 'Cambia il tuo nome';

  @override
  String get stNameHint => 'Così ti vedranno in casa';

  @override
  String get stNameSaved => 'Nome salvato';

  @override
  String get stSecApp => 'L’app';

  @override
  String get stSecAlerts => 'Notifiche';

  @override
  String get stSecHome => 'La tua casa';

  @override
  String get stSecData => 'I tuoi dati';

  @override
  String get stSecAccount => 'Account';

  @override
  String get stSecHelp => 'Aiuto';

  @override
  String get stLanguage => 'Lingua';

  @override
  String get stLanguageAuto => 'Quella del telefono';

  @override
  String get stSupport => 'Scrivi al supporto';

  @override
  String get stSupportSub => 'Dubbi, errori o idee';

  @override
  String get stPersonalTitle => 'La tua alimentazione';

  @override
  String get stPrivacy => 'Privacy';

  @override
  String get stPrivacySub => 'Quali dati salva l’app e perché';

  @override
  String get stTerms => 'Condizioni d’uso';

  @override
  String get stTermsSub => 'Le regole per usare PrezHome e Pro';

  @override
  String stkCartLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti del carrello non sono nello scontrino',
      one: '1 prodotto del carrello non è nello scontrino',
    );
    return '$_temp0';
  }

  @override
  String get stkCartLeftHint => 'Forse ci sono con un altro nome.';

  @override
  String get stkCartLeftDrop => 'Già nello scontrino';

  @override
  String get stkCartLeftSave => 'Salvali anche';

  @override
  String get stkCartLeftKeep => 'Lasciali';

  @override
  String get hwTitle => 'Settimana della casa';

  @override
  String hwDaysDone(int n) {
    return '$n su 7';
  }

  @override
  String get hwTodayDone => 'Oggi conta. Con 6 giorni la settimana è completa.';

  @override
  String get hwTodayPending => 'Spunta un\'attività o annota un pasto oggi.';

  @override
  String get hwComplete => 'Settimana completa! Guarda la tua collezione.';

  @override
  String get aisleFruitVeg => 'Frutta e verdura';

  @override
  String get aisleMeatFish => 'Carne e pesce';

  @override
  String get aisleDairy => 'Latticini';

  @override
  String get aisleReady => 'Piatti pronti';

  @override
  String get aisleBakery => 'Panetteria';

  @override
  String get aisleFrozen => 'Surgelati';

  @override
  String get aisleTins => 'Conserve';

  @override
  String get aislePastaCereal => 'Pasta e cereali';

  @override
  String get aisleSweets => 'Dolci e snack';

  @override
  String get aisleDrinks => 'Bevande';

  @override
  String get aisleHygiene => 'Igiene';

  @override
  String get aisleCleaning => 'Pulizia e casa';

  @override
  String get aisleSpices => 'Condimenti';

  @override
  String get aisleOther => 'Senza categoria';

  @override
  String zoneItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti',
      one: '1 prodotto',
    );
    return '$_temp0';
  }

  @override
  String get bpToFreezer => 'In freezer';

  @override
  String get bpToFridge => 'In frigo';

  @override
  String get bpSameDay => 'Lo prepari il giorno stesso';

  @override
  String get bpTodayShort => 'oggi';

  @override
  String bpFreshLine(String days, int minutes) {
    return '$days · $minutes min';
  }

  @override
  String get keepFreezer => 'Freezer';

  @override
  String get keepFridge => 'Frigo';

  @override
  String get keepFresh => 'Al momento';

  @override
  String get keepCardTitle => 'Per cucinare in anticipo';

  @override
  String get keepChange => 'Cambia';

  @override
  String get keepSheetTitle => 'Dove va ogni parte';

  @override
  String get keepSheetHint =>
      'Quello che scegli qui viene usato per organizzare i contenitori.';

  @override
  String keepFreezesBetter(String part) {
    return '$part (migliora)';
  }

  @override
  String keepFridgeOnly(String part, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    return '$part ($_temp0)';
  }

  @override
  String keepFreshPart(String part, int minutes) {
    return '$part ($minutes min)';
  }

  @override
  String get keepTipPotato =>
      'Le patate diventano farinose in freezer: aggiungile quando riscaldi.';

  @override
  String get keepTipBoiledEgg =>
      'L\'uovo sodo diventa gommoso: aggiungilo al momento di servire.';

  @override
  String get keepTipCreamSauce =>
      'La panna o lo yogurt possono separarsi: mescola mentre riscaldi.';

  @override
  String get keepTipMayo => 'Con la maionese non si congela.';

  @override
  String get keepTipCrispy =>
      'Il fritto perde la croccantezza: friggilo il giorno stesso.';

  @override
  String get keepTipRawVeg =>
      'Ciò che è crudo, il giorno stesso perché resti fresco.';

  @override
  String get keepTipPasta => 'Cuoci la pasta mentre si scalda il resto.';

  @override
  String get keepTipRice =>
      'Il riso cotto dura un giorno in frigo: fallo mentre si scalda il resto.';

  @override
  String get kindFromTaper => 'Dal contenitore';

  @override
  String homeMakeFresh(String part, int minutes) {
    return 'Prepara $part ($minutes min)';
  }

  @override
  String thawRateLine(String name) {
    return '$name scongelato: com\'era?';
  }

  @override
  String thawRateTitle(String name) {
    return '$name: com\'era?';
  }

  @override
  String get thawRateHint =>
      'Veniva dal freezer. Con la tua risposta, la prossima volta lo mettiamo dove rende meglio.';

  @override
  String get thawRateGood => 'Buono, come appena fatto';

  @override
  String get thawRateBad => 'Così così, meglio non congelarlo';

  @override
  String thawRateSaved(String name) {
    return 'Fatto: $name andrà in frigo.';
  }

  @override
  String get planStarterRecipes => 'Inizia con ricette casalinghe';

  @override
  String get shopPlanEmpty =>
      'Il piano non ha pasti per i prossimi giorni. Crealo in Pasti e la lista della spesa si riempie da sola.';

  @override
  String stkFromList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dalla tua lista: $count prodotti',
      one: 'Dalla tua lista: 1 prodotto',
    );
    return '$_temp0';
  }

  @override
  String get stkFromListHint =>
      'Vengono spuntati dalla lista quando salvi. Togli la spunta a ciò che vuoi tenere.';

  @override
  String stkFromListLeft(String qty) {
    return 'Restano $qty nella lista';
  }

  @override
  String get stkPackSize => 'Formato';

  @override
  String get stkPackSizeHint =>
      'Es.: 500 g o 1,5 L. Lo ricorderò la prossima volta';

  @override
  String get rdAddIngredients => 'Aggiungi ingredienti';

  @override
  String get hhSecHouse => 'La casa';

  @override
  String get hhSecNumbers => 'Soldi e numeri';

  @override
  String get hhSecPrices => 'Prezzi';

  @override
  String get stSecForYou => 'Per te';

  @override
  String get stSecLook => 'Aspetto';

  @override
  String get cmDoneTitle => 'A tavola!';

  @override
  String cmDoneSub(int steps, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps passi',
      one: '1 passo',
    );
    return '$_temp0 in $minutes min';
  }

  @override
  String get cmDoneSave => 'Annota e aggiorna la dispensa';

  @override
  String get cmDoneLater => 'Non ora';

  @override
  String get cmFinish => 'Fine';

  @override
  String get swSaveWeek => 'Salva questa settimana';

  @override
  String get swSavedWeeks => 'Settimane salvate';

  @override
  String swDefaultName(String date) {
    return 'Settimana del $date';
  }

  @override
  String get swNameHint => 'Es.: Settimana invernale';

  @override
  String swSaved(String name) {
    return '«$name» salvata. La trovi in ⋯ > Settimane salvate.';
  }

  @override
  String get swEmpty =>
      'Nessuna ancora. Quando una settimana ti piace: ⋯ > Salva questa settimana.';

  @override
  String get swPickHint =>
      'Toccane una per metterla in questa settimana. Poi cambia a mano quello che vuoi.';

  @override
  String swMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasti',
      one: '1 pasto',
    );
    return '$_temp0';
  }

  @override
  String swApplyTitle(String name) {
    return 'Usa «$name»';
  }

  @override
  String get swApplyHint =>
      'Questa settimana ha già dei pasti. Riempire solo i vuoti o sostituirla tutta? I pasti ripetuti restano.';

  @override
  String get swFillEmpty => 'Solo i vuoti';

  @override
  String get swReplace => 'Sostituisci';

  @override
  String get swNothingToAdd => 'Non c\'erano posti liberi in quella settimana.';

  @override
  String get phPortion => 'Quanto ne hai mangiato?';

  @override
  String recAutoName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'winter': 'Invernali',
      'summer': 'Estive',
      'spoon': 'Zuppe e stufati',
      'beef': 'Con manzo',
      'chicken': 'Con pollo',
      'pork': 'Con maiale',
      'fish': 'Pesce e frutti di mare',
      'legumes': 'Legumi',
      'pasta': 'Pasta',
      'rice': 'Risi',
      'oven': 'Al forno',
      'airfryer': 'Friggitrice ad aria',
      'other': 'Altre',
    });
    return '$_temp0';
  }

  @override
  String get recAutoTag => 'Automatica';

  @override
  String get recYourBook => 'Il tuo ricettario';

  @override
  String get recViewList => 'Elenco';

  @override
  String get recViewPhotos => 'Foto';

  @override
  String get recSortUsual => 'Le più fatte';

  @override
  String get recFilterTitle => 'Filtra ricette';

  @override
  String get recFilterDone => 'Fatto';

  @override
  String get recOrganize => 'Organizza';

  @override
  String get recOrganizeTitle => 'Organizza ricettario';

  @override
  String get recOrganizeHint =>
      'Trascina per riordinare e nascondi ciò che non usi. Vale per tutta la casa.';

  @override
  String get recOrganizeAutoHint =>
      'Le sezioni automatiche si riempiono da sole. Per scegliere tu, rendila tua dal suo menu.';

  @override
  String recSecOwnSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ricette',
      one: '1 ricetta',
    );
    return '$_temp0 · tua';
  }

  @override
  String recSecAutoSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ricette',
      one: '1 ricetta',
    );
    return 'Automatica · $_temp0';
  }

  @override
  String get recSecOutOfSeason => 'Automatica · fuori stagione';

  @override
  String recSuggestText(int count, String name) {
    return 'Hai $count ricette che rientrano in «$name». Le raccogliamo in una tua sezione?';
  }

  @override
  String get recSuggestCreate => 'Crea sezione';

  @override
  String get recSuggestLater => 'Non ora';

  @override
  String get recNewSection => 'Nuova sezione';

  @override
  String get recSectionNameHint => 'Ricette della nonna, Stufati…';

  @override
  String get recSectionName => 'Nome della sezione';

  @override
  String get recSaveIn => 'Salva in…';

  @override
  String get recSaveInHint => 'Può stare in più sezioni insieme.';

  @override
  String get recSaveInNone =>
      'Non hai ancora sezioni tue. Crea la prima, per esempio «Ricette della nonna».';

  @override
  String recAlsoAuto(String names) {
    return 'Compare già in: $names.';
  }

  @override
  String get recDone => 'Fatto';

  @override
  String get recSecRename => 'Rinomina';

  @override
  String get recSecAddRecipes => 'Aggiungi ricette';

  @override
  String get recSecPlan => 'Pianifica con queste';

  @override
  String get recSecMakeOwn => 'Rendila mia';

  @override
  String get recSecHide => 'Nascondi sezione';

  @override
  String get recSecDelete => 'Elimina sezione';

  @override
  String recSecDeleteConfirm(String name) {
    return 'Eliminare la sezione «$name»? Le ricette restano.';
  }

  @override
  String recSecRemoveFrom(String name) {
    return 'Togli da «$name»';
  }

  @override
  String get recSecEmpty =>
      'Ancora nessuna ricetta. Aggiungile qui o da ogni ricetta con «Salva in…».';

  @override
  String recPickTitle(String name) {
    return 'Aggiungi a «$name»';
  }

  @override
  String recPickSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salva $count ricette',
      one: 'Salva 1 ricetta',
      zero: 'Salva',
    );
    return '$_temp0';
  }

  @override
  String recPlanFocusTitle(String name) {
    return 'Rifare il piano dando priorità a «$name»?';
  }

  @override
  String get recPlanFocusBody =>
      'Scegli per quanto tempo e il piano usa soprattutto queste ricette. Le altre riempiono i buchi.';

  @override
  String get recPlanFocusGo => 'Scegli le date';

  @override
  String planFocusOn(String name) {
    return 'Con priorità a «$name»';
  }

  @override
  String get recShowSection => 'Mostra';

  @override
  String get recHideSection => 'Nascondi';

  @override
  String get recSecMenu => 'Opzioni sezione';

  @override
  String get ppTitle => 'Foto del frigo';

  @override
  String get ppMenu => 'Foto del frigo o della dispensa';

  @override
  String get ppMenuHint => 'Controlli prima di salvare';

  @override
  String get ppStartTitle => 'Fai una foto al frigo o alla dispensa';

  @override
  String get ppStartSub =>
      'Esce un elenco di ciò che si vede. Scegli cosa salvare, quanti e dove.';

  @override
  String get ppLooking => 'Guardo cosa c’è…';

  @override
  String get ppCantRead => 'Impossibile leggere la foto';

  @override
  String get ppSaveError => 'Impossibile salvare';

  @override
  String get ppReview => 'Controlla cosa si vede';

  @override
  String get ppReviewSub =>
      'Può mancare qualcosa o esserci un nome sbagliato, e le date sono indicative.';

  @override
  String get ppPlace => 'La foto è di';

  @override
  String get ppNothing => 'Nessun prodotto riconosciuto. Aggiungili a mano.';

  @override
  String get ppAddRow => 'Aggiungi prodotto';

  @override
  String get ppChangeZone => 'Cambia dove si conserva';

  @override
  String get ppChangeDate => 'Cambia la data';

  @override
  String get ppNoDate => 'Senza data';

  @override
  String get ppHave => 'Già in casa';

  @override
  String get ppName => 'Prodotto';

  @override
  String get ppLess => 'Uno in meno';

  @override
  String get ppMore => 'Uno in più';

  @override
  String ppExpires(String date) {
    return 'fino al $date';
  }

  @override
  String ppBestBefore(String date) {
    return 'congelato, fino al $date';
  }

  @override
  String ppSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salva $count prodotti in casa',
      one: 'Salva 1 prodotto in casa',
    );
    return '$_temp0';
  }

  @override
  String ppAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti salvati',
      one: '1 prodotto salvato',
    );
    return '$_temp0';
  }

  @override
  String get bwMenu => 'Settimana equilibrata su misura';

  @override
  String get bwTitle => 'Settimana equilibrata';

  @override
  String get bwExplain =>
      'Preparo questa settimana con ricette nuove pensate per chi vive in casa: età, obiettivo, calorie, allergie e ciò che non piace. Legumi, pesce e uova distribuiti e verdura ogni giorno.\n\nSostituisce i pasti di questa settimana (quelli ripetuti restano) e rifà la lista della spesa. Usa 1 settimana su misura del mese.';

  @override
  String get bwGo => 'Preparala';

  @override
  String get bwWorking =>
      'Preparo una settimana equilibrata… ci vuole fino a un minuto.';

  @override
  String bwDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasti nella tua settimana',
      one: '1 pasto nella tua settimana',
    );
    return '$_temp0';
  }

  @override
  String get bwDoneHint =>
      'Sono ricette nuove: non compaiono in Ricette finché non le tieni dalla ricetta stessa. Cambia a mano il pasto che vuoi.';

  @override
  String get bwTrialHint =>
      'Ricetta nuova della tua settimana equilibrata. La tieni?';

  @override
  String get bwKeep => 'Tieni';

  @override
  String get bwKept => 'Salvata nelle tue ricette';

  @override
  String get phEditFood => 'Correggi alimento';

  @override
  String get phLess => '10 g in meno';

  @override
  String get phMore => '10 g in più';

  @override
  String get onbMe => 'Tu';

  @override
  String onbMeNamed(String name) {
    return '$name (tu)';
  }

  @override
  String get onbMeHint => 'Tocca per inserire il tuo nome';

  @override
  String get onbAddPerson => 'Aggiungi qualcuno';

  @override
  String get onbPersonName => 'Nome';

  @override
  String get onbYourName => 'Il tuo nome';

  @override
  String get onbRemovePerson => 'Togli';

  @override
  String get onbBornIn => 'Quando è nato/a?';

  @override
  String ageGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Neonato (meno di 3 anni)',
      'child': 'Bambino/a (3-12)',
      'teen': 'Adolescente',
      'other': 'Adulto',
    });
    return '$_temp0';
  }

  @override
  String ageGroupShort(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Neonato',
      'child': 'Bambino/a',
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
      other: '$count mesi',
      one: '1 mese',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anni',
      one: '1 anno',
    );
    return '$_temp0';
  }

  @override
  String get onbYou => 'Tu';

  @override
  String get onbNewPerson => 'Qualcun altro in casa';

  @override
  String get onbAgeTitle => 'Età';

  @override
  String ageGroupRange(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Fino a 3 anni',
      'child': 'Da 3 a 12',
      'teen': 'Da 12 a 17',
      'other': '18 o più',
    });
    return '$_temp0';
  }

  @override
  String get onbCookTimeTitle => 'In settimana, per cucinare avete';

  @override
  String get onbAppliancesTitle => 'In cucina c\'è';

  @override
  String get onbSummaryEditHint => 'Tocca una riga per cambiarla.';

  @override
  String get onbSumGoalsNone => 'Un po\' di tutto';

  @override
  String get onbSumGoalsSub => 'Quello che vuoi toglierti dalla testa';

  @override
  String get onbSumBasicKitchen => 'Fornello e pentola';

  @override
  String get onbSumFoodSub => 'Quello che non si mangia in casa';

  @override
  String get onbSumNoStores => 'Nessun supermercato scelto';

  @override
  String get fsTitle => 'Primi passi';

  @override
  String get fsSubtitle => 'Quanto basta perché l\'app ti sia utile da oggi.';

  @override
  String fsProgress(int done, int total) {
    return '$done di $total';
  }

  @override
  String get fsHide => 'Nascondi';

  @override
  String get fsPlan => 'Guarda la tua settimana di pasti';

  @override
  String get fsPlanSub => 'Cambia quello che non ti va.';

  @override
  String get fsList => 'Controlla la lista della spesa';

  @override
  String get fsListSub => 'Nasce dal piano. Togli quello che hai già.';

  @override
  String get fsPantry => 'Guarda cosa hai in casa';

  @override
  String get fsPantrySub => 'Segna cosa c\'è e non lo comprerai due volte.';

  @override
  String get fsInvite => 'Invita chi vive con te';

  @override
  String get fsInviteSub => 'Condividerete piano, lista e faccende.';

  @override
  String get hintComidas =>
      'Ecco la tua settimana. Tocca un pasto per cambiarlo o vedere la ricetta.';

  @override
  String get hintCompra =>
      'Ciò che spunti va nel carrello. A casa, «Salva in casa» e passa a In casa.';

  @override
  String get hintTareas =>
      'Tocca una faccenda per segnarla fatta. Quelle ricorrenti tornano da sole.';

  @override
  String get hintOk => 'Capito';

  @override
  String get tourSkip => 'Salta';

  @override
  String get tourNext => 'Avanti';

  @override
  String get tourBack => 'Indietro';

  @override
  String get tourDone => 'Inizia';

  @override
  String get tourHoyTitle => 'Oggi';

  @override
  String get tourHoyBody =>
      'La tua giornata a colpo d\'occhio: cosa si mangia, cosa c\'è da fare e cosa scade presto.';

  @override
  String get tourComidaTitle => 'Pasti';

  @override
  String get tourComidaBody =>
      'La tua settimana di pasti. Tocca un pasto per cambiarlo, vedere la ricetta o cucinarlo passo passo.';

  @override
  String get tourListaTitle => 'Lista della spesa';

  @override
  String get tourListaBody =>
      'Si riempie dal piano. Ciò che spunti va nel carrello e, salvando, passa a In casa.';

  @override
  String get tourEnCasaTitle => 'In casa';

  @override
  String get tourEnCasaBody =>
      'Quello che hai, per zone, e quando scade, per non comprarlo due volte.';

  @override
  String get tourTareasTitle => 'Casa';

  @override
  String get tourTareasBody =>
      'Le faccende e tutto ciò che riguarda la casa: animali, bollette, piante o l\'auto. Ciò che si ripete torna da solo.';

  @override
  String get tourMasTitle => 'Il pulsante +';

  @override
  String get tourMasBody =>
      'Per annotare qualsiasi cosa da ogni schermata: qualcosa che manca, una faccenda, lo scontrino o la foto di un piatto.';

  @override
  String get tourCasaTitle => 'E quando vuoi, di più';

  @override
  String tourCasaBody(
    String home,
    String extras,
    String settings,
    String help,
  ) {
    return 'Animali, bollette, piante o l\'auto si attivano in $home > $extras. Questo tour è in $settings > $help.';
  }

  @override
  String get stTour => 'Guarda il tour dell\'app';

  @override
  String get stTourSub => 'Un giro veloce di ogni scheda';

  @override
  String get pqTitle => 'Piccoli';

  @override
  String get pqAgeTitle => 'Attenzione alla sua età';

  @override
  String get pqDoctor =>
      'Guida generale basata su AEP e AESAN. Per qualsiasi dubbio, chiedi al pediatra.';

  @override
  String pqRule(String rule) {
    String _temp0 = intl.Intl.selectLogic(rule, {
      'milkOnly':
          'Fino ai 6 mesi, solo latte (materno o formulato). Il pediatra ti dirà quando iniziare il resto.',
      'honey': 'Niente miele prima dell\'anno.',
      'saltSugar': 'Niente sale né zucchero aggiunti prima dell\'anno.',
      'cowMilk': 'Il latte vaccino non ancora come bevanda (fino all\'anno).',
      'leafy': 'Niente spinaci né bietole prima dell\'anno.',
      'bigFish':
          'Niente pesce spada, squalo, tonno rosso né luccio fino ai 3 anni.',
      'bigFishLimit':
          'Pesce spada, squalo, tonno rosso o luccio: al massimo 50 g a settimana fino ai 12 anni.',
      'nuts':
          'Frutta secca solo macinata o in crema, mai intera, fino ai 5 anni.',
      'other':
          'Uva, pomodorini e olive sempre tagliati in quattro per il lungo.',
    });
    return '$_temp0';
  }

  @override
  String get pqFoodsTitle => 'Alimenti nuovi';

  @override
  String pqTriedCount(int n, int total) {
    return '$n di $total provati';
  }

  @override
  String get pqFoodsHint =>
      'Tocca ciò che ha già provato e vedrai subito cosa manca.';

  @override
  String pqFoodGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'allergen': 'Allergeni',
      'veg': 'Verdure',
      'fruit': 'Frutta',
      'other': 'E inoltre',
    });
    return '$_temp0';
  }

  @override
  String get pqAllergenHint =>
      'Uno alla volta, con qualche giorno tra uno nuovo e il successivo.';

  @override
  String pqFood(String food) {
    String _temp0 = intl.Intl.selectLogic(food, {
      'egg': 'Uovo',
      'fish': 'Pesce bianco',
      'gluten': 'Glutine (pane, pasta)',
      'dairy': 'Yogurt bianco',
      'peanut': 'Crema di arachidi',
      'nuts': 'Frutta secca macinata',
      'soy': 'Soia',
      'sesame': 'Sesamo (tahini)',
      'zucchini': 'Zucchina',
      'carrot': 'Carota',
      'pumpkin': 'Zucca',
      'broccoli': 'Broccoli',
      'potato': 'Patata',
      'greenBeans': 'Fagiolini',
      'banana': 'Banana',
      'pear': 'Pera',
      'apple': 'Mela',
      'avocado': 'Avocado',
      'orange': 'Arancia',
      'strawberry': 'Fragole',
      'chicken': 'Pollo',
      'beef': 'Manzo',
      'lentils': 'Lenticchie',
      'chickpeas': 'Ceci',
      'rice': 'Riso',
      'other': 'Avena',
    });
    return '$_temp0';
  }

  @override
  String get pqBabyTitle => 'Cose del bebè';

  @override
  String get pqBabyHint =>
      'Quello che finisce senza avvisare. Un tocco e va in lista.';

  @override
  String pqBabyItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'diapers': 'Pannolini',
      'wipes': 'Salviette',
      'formula': 'Latte artificiale',
      'other': 'Crema per il cambio',
    });
    return '$_temp0';
  }

  @override
  String get pqAddToList => 'In lista';

  @override
  String get pqInList => 'In lista';

  @override
  String pqAdded(String name) {
    return '$name aggiunto alla lista';
  }

  @override
  String get pqOpen => 'Apri Piccoli';

  @override
  String get stDrawings => 'Disegni nelle schermate di ogni giorno';

  @override
  String get stDrawingsSub =>
      'Il gatto e i disegni (Oggi, Pasti, Spesa, Casa). Senza, più sobria.';

  @override
  String homeDayRing(int done, int total) {
    return 'Oggi hai fatto $done attività su $total';
  }

  @override
  String get homeDayRingToday => 'oggi';

  @override
  String get onbStyleTitle => 'Come la vuoi vedere?';

  @override
  String get onbStyleDrawings => 'Con disegni';

  @override
  String get onbStyleDrawingsSub => 'Oggi e spesa, illustrati';

  @override
  String get onbStyleSober => 'Sobria';

  @override
  String get onbStyleSoberSub => 'Pulita, solo l\'essenziale';

  @override
  String get onbStyleHint => 'Puoi cambiarlo quando vuoi in Impostazioni.';

  @override
  String get dlyTitle => 'Quello di ogni giorno';

  @override
  String get dlyTileSub =>
      'Quello che prepari o prendete ogni giorno: kefir, pane, caffè…';

  @override
  String get dlyEmpty =>
      'Segna quello che prepari o prendete ogni giorno. L\'app gestisce tutto da sola: lo scala da In casa, lo segna nel diario e ti avvisa nella spesa prima che finisca.';

  @override
  String get dlyAdd => 'Aggiungi';

  @override
  String get dlyNew => 'Nuovo';

  @override
  String get dlyName => 'Che cos\'è';

  @override
  String get dlyNameHint => 'Kefir, pane, caffè…';

  @override
  String get dlyMade => 'Lo faccio io';

  @override
  String get dlyBought => 'Lo compro';

  @override
  String get dlyRecipe => 'Ricetta';

  @override
  String get dlyRecipeNone => 'Senza ricetta';

  @override
  String get dlyRecipeHint =>
      'Quando lo segni come fatto, scala i suoi ingredienti da In casa';

  @override
  String get dlySearchRecipe => 'Cerca ricetta';

  @override
  String get dlyEvery => 'Ogni quanto lo prepari';

  @override
  String dlyEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count giorni',
      one: 'Ogni giorno',
    );
    return '$_temp0';
  }

  @override
  String get dlyLess => 'Meno';

  @override
  String get dlyMore => 'Più';

  @override
  String get dlyBatch => 'Quanto ne esce ogni volta';

  @override
  String get dlyUnit => 'Come lo conti';

  @override
  String get dlyPortion => 'Quanto ne prende a persona al giorno';

  @override
  String get dlyWho => 'Chi lo prende';

  @override
  String get dlyMeal => 'Quando';

  @override
  String get dlyMe => 'Io';

  @override
  String get dlyDiary => 'Segnarlo nel mio diario';

  @override
  String get dlyDiarySub => 'Ogni giorno, al suo orario';

  @override
  String get dlyKcal => 'A porzione';

  @override
  String get dlyActive => 'Attivo';

  @override
  String get dlyActiveSub => 'Disattivalo se smetti per un periodo';

  @override
  String get dlyPaused => 'In pausa';

  @override
  String dlyEach(String qty) {
    return '$qty ciascuno';
  }

  @override
  String dlyPeople(int count) {
    return '$count persone';
  }

  @override
  String dlyDeleteQ(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get dlyDone => 'Fatto';

  @override
  String get dlyDue => 'Da preparare oggi';

  @override
  String get dlyMadeToday => 'Fatto oggi';

  @override
  String dlyNext(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tra $count giorni',
      one: 'Tocca domani',
    );
    return '$_temp0';
  }

  @override
  String dlyMadeSnack(String name) {
    return '$name: fatto';
  }

  @override
  String dlyUsed(String list) {
    return 'Usato: $list';
  }

  @override
  String dlyToFridge(String qty) {
    return '$qty in frigo';
  }

  @override
  String dlyShopFor(String name) {
    return 'Per preparare $name';
  }

  @override
  String get dlyShopDaily => 'Lo prendete ogni giorno';

  @override
  String get dlyFromRecipe => 'Lo preparo ogni giorno';

  @override
  String get xtTile => 'Altro per la casa';

  @override
  String get xtTileSub => 'Animali, bollette e viaggi';

  @override
  String get xtTileAll => 'Scegli quali sezioni mostrare';

  @override
  String get xtSheetTitle => 'Cos\'altro c\'è in casa tua?';

  @override
  String get xtSheetSub =>
      'Attiva solo ciò che usi. Disattivarlo non cancella nulla.';

  @override
  String get xtPets => 'Animali';

  @override
  String get xtPetsSub => 'Cibo, veterinario e vaccini';

  @override
  String get xtBills => 'Bollette e contratti';

  @override
  String get xtBillsSub => 'Luce, acqua, assicurazioni e rinnovi';

  @override
  String get xtTodayLabel => 'Per la casa';

  @override
  String xtTodayMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in più',
      one: '1 in più',
    );
    return '$_temp0';
  }

  @override
  String get xtDueToday => 'Oggi';

  @override
  String get xtDueTomorrow => 'Domani';

  @override
  String xtDueIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tra $count giorni',
      one: 'Domani',
    );
    return '$_temp0';
  }

  @override
  String xtFoodLow(String pet) {
    return 'Cibo di $pet';
  }

  @override
  String petKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'dog': 'Cane',
      'cat': 'Gatto',
      'bird': 'Uccello',
      'fish': 'Pesci',
      'rodent': 'Roditore',
      'other': 'Altro',
    });
    return '$_temp0';
  }

  @override
  String get petAdd => 'Aggiungi animale';

  @override
  String petDeleteQ(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get petDeleteBody => 'Verranno eliminate anche le sue cure.';

  @override
  String get petEmptyTitle => 'Chi altro vive in casa?';

  @override
  String get petEmptyMsg =>
      'Segna il suo cibo, il veterinario e i vaccini. Ti avvisiamo quando è il momento.';

  @override
  String get petName => 'Nome';

  @override
  String get petBirth => 'Data di nascita (facoltativo)';

  @override
  String get petFood => 'Il suo cibo';

  @override
  String get petFoodHint => 'Crocchette, scatolette, lettiera…';

  @override
  String get petFoodDays => 'Quanti giorni dura una confezione?';

  @override
  String petFoodRunsOut(String date) {
    return 'Finisce verso il $date';
  }

  @override
  String get petFoodOut => 'Sta per finire';

  @override
  String get petToShopping => 'Alla spesa';

  @override
  String petAddedToShopping(String food) {
    return '$food, aggiunto alla lista della spesa';
  }

  @override
  String get petAddFood => 'Il suo cibo';

  @override
  String get petAddVet => 'Veterinario';

  @override
  String get petVet => 'Veterinario';

  @override
  String get petVetName => 'Clinica o veterinario';

  @override
  String get petCall => 'Chiama';

  @override
  String get petCareAdd => 'Cura';

  @override
  String careAddFor(String name) {
    return 'Cosa tocca a $name?';
  }

  @override
  String get careHint => 'Inserisci le date indicate dal tuo veterinario.';

  @override
  String get careWhat => 'Cosa tocca';

  @override
  String get careRhythm => 'Si ripete';

  @override
  String get careOnce => 'Una volta';

  @override
  String get careYear => 'Ogni anno';

  @override
  String careEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count mesi',
      one: 'Ogni mese',
    );
    return '$_temp0';
  }

  @override
  String get careNextPick => 'Quando tocca?';

  @override
  String careNextOn(String date) {
    return 'Tocca il $date';
  }

  @override
  String careDueOn(String date) {
    return 'Tocca il $date';
  }

  @override
  String careOverdue(String date) {
    return 'Toccava il $date';
  }

  @override
  String get careDone => 'Fatto';

  @override
  String careDoneSnack(String title, String date) {
    return '$title, fatto. La prossima volta il $date';
  }

  @override
  String careDoneOnce(String title) {
    return '$title, fatto';
  }

  @override
  String get careRabies => 'Vaccino antirabbico';

  @override
  String get careVaccineDog => 'Vaccino polivalente';

  @override
  String get careVaccineCat => 'Vaccino trivalente';

  @override
  String get careDewormIn => 'Sverminazione';

  @override
  String get careDewormOut => 'Pipetta o collare';

  @override
  String get careCheckup => 'Controllo dal veterinario';

  @override
  String get careGrooming => 'Toelettatura';

  @override
  String billKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'power': 'Luce',
      'water': 'Acqua',
      'gas': 'Gas',
      'internet': 'Internet',
      'mobile': 'Cellulare',
      'home_insurance': 'Assicurazione casa',
      'car_insurance': 'Assicurazione auto',
      'health_insurance': 'Assicurazione sanitaria',
      'life_insurance': 'Assicurazione sulla vita',
      'rent': 'Affitto',
      'mortgage': 'Mutuo',
      'subscription': 'Abbonamento',
      'other': 'Altro',
    });
    return '$_temp0';
  }

  @override
  String get billOther => 'Altro';

  @override
  String get billChangeKind => 'Cambia tipo';

  @override
  String get billCompany => 'Fornitore';

  @override
  String get billAmount => 'Importo (€)';

  @override
  String billEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count mesi',
      one: 'Al mese',
    );
    return '$_temp0';
  }

  @override
  String get billYear => 'All\'anno';

  @override
  String get billRenewPick => 'Data di rinnovo (facoltativo)';

  @override
  String billRenews(String date) {
    return 'Si rinnova il $date';
  }

  @override
  String billRenewsSoon(String date) {
    return 'Si rinnova il $date: valuta se ti conviene';
  }

  @override
  String get billNotice => 'Avvisami prima';

  @override
  String billNoticeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get billPhone => 'Numero assistenza clienti';

  @override
  String get billRef => 'N. contratto o codice cliente';

  @override
  String get billCopyRef => 'Copia n. contratto';

  @override
  String get billMonthly => 'Spese fisse al mese';

  @override
  String billYearly(String amount) {
    return 'Circa $amount all\'anno';
  }

  @override
  String get billEmptyTitle => 'Ciò che paghi, a portata di mano';

  @override
  String get billEmptyMsg =>
      'Segna ogni bolletta e quando si rinnova. Ti avvisiamo prima così puoi valutare se ti conviene continuare.';

  @override
  String billDeleteQ(String name) {
    return 'Eliminare $name?';
  }

  @override
  String remCare(String title, String pet) {
    return '$title di $pet: tocca oggi';
  }

  @override
  String get remCareBody =>
      'Quando l\'hai fatto, segnalo e ti avvisiamo la prossima volta.';

  @override
  String remFood(String pet) {
    return 'A $pet rimane poco cibo';
  }

  @override
  String remFoodBody(String food) {
    return 'Aggiungilo alla spesa: $food.';
  }

  @override
  String remRenewal(String what, String date) {
    return '$what si rinnova il $date';
  }

  @override
  String get remRenewalBody =>
      'È un buon momento per vedere se ti conviene restare o cambiare.';

  @override
  String get onbPetsTitle => 'Ci sono animali in casa';

  @override
  String get onbPetsHint => 'Ti ricordiamo cibo, veterinario e cure.';

  @override
  String get xtTrips => 'Andiamo in viaggio';

  @override
  String get xtTripsSub => 'Metti in pausa il piano e prepara la casa';

  @override
  String get awWhen => 'Quando partite?';

  @override
  String get awEmptyTitle => 'Partite per qualche giorno?';

  @override
  String get awEmptyMsg =>
      'Inserisci le date: il piano non aggiungerà pasti in quei giorni, ti diremo cosa scade prima del ritorno e avrai la lista per chiudere casa.';

  @override
  String awLeaveIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Partite tra $count giorni',
      one: 'Partite domani',
    );
    return '$_temp0';
  }

  @override
  String get awLeaveTomorrow => 'Partite domani';

  @override
  String get awLeaveToday => 'Partite oggi';

  @override
  String awAwayUntil(String date) {
    return 'In viaggio fino al $date';
  }

  @override
  String awRange(String from, String until, int nights) {
    return 'Dal $from al $until · $nights giorni';
  }

  @override
  String get awWhatChanges =>
      'In quei giorni il piano non mette pasti e non ci sono avvisi su cucina o scadenze.';

  @override
  String get awChangeDates => 'Cambia date';

  @override
  String get awCancel => 'Non partiamo più';

  @override
  String get awCancelQ => 'Togliere il viaggio?';

  @override
  String get awCancelBody => 'Il piano tornerà a includere quei giorni.';

  @override
  String get awBeforeLeaving => 'Da consumare o congelare prima di partire';

  @override
  String get awNothingExpires => 'Nulla scade prima del vostro ritorno.';

  @override
  String awExpiresOn(String date) {
    return 'Scade il $date';
  }

  @override
  String get awToFreezer => 'In freezer';

  @override
  String awFrozen(String name) {
    return '$name, spostato in freezer';
  }

  @override
  String get awCloseHouse => 'Per chiudere casa';

  @override
  String awChecklistCount(int done, int total) {
    return '$done di $total fatti';
  }

  @override
  String get awAddItem => 'Aggiungi alla lista';

  @override
  String get awPaused => 'Piano e avvisi in pausa';

  @override
  String awChk(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'fridge': 'Consumare o congelare ciò che scade',
      'trash': 'Portare fuori la spazzatura',
      'plants': 'Annaffiare le piante o chiedere a qualcuno di farlo',
      'pets': 'Chi si occupa degli animali',
      'windows': 'Chiudere finestre e abbassare le tapparelle',
      'plugs': 'Staccare le spine che non servono',
      'heating': 'Spegnere riscaldamento o aria condizionata',
      'water': 'Chiudere i rubinetti di acqua e gas',
      'keys': 'Lasciare le chiavi a una persona fidata',
      'other': 'Altro',
    });
    return '$_temp0';
  }

  @override
  String get remTripTomorrow => 'Domani partite';

  @override
  String get remTripTomorrowBody => 'Controlla la lista per chiudere casa.';

  @override
  String get remTripBack => 'Oggi tornate a casa';

  @override
  String get remTripBackBody =>
      'Guarda cosa c\'è in casa e fai la spesa per il rientro.';

  @override
  String get xtGuests => 'Ospiti';

  @override
  String get xtGuestsSub => 'Menù per tutti, spesa e compiti';

  @override
  String get xtPlants => 'Piante';

  @override
  String get xtPlantsSub => 'Annaffiatura e concime in Compiti';

  @override
  String get xtCar => 'Auto';

  @override
  String get xtCarSub => 'Revisione, tagliando, gomme e bollo';

  @override
  String carEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count anni',
      one: 'Ogni anno',
    );
    return '$_temp0';
  }

  @override
  String carDeleteQ(String name) {
    return 'Togliere $name?';
  }

  @override
  String get carDeleteBody =>
      'Verranno eliminati anche i suoi controlli. L\'assicurazione resta in Bollette.';

  @override
  String carInsuranceRenews(String date) {
    return 'Assicurazione · si rinnova il $date';
  }

  @override
  String carCareKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'itv': 'Revisione',
      'service': 'Tagliando',
      'tyres': 'Cambio gomme',
      'tax': 'Bollo auto',
      'other': 'Altro',
    });
    return '$_temp0';
  }

  @override
  String get carCareOther => 'Altro';

  @override
  String get carAdd => 'Aggiungi auto';

  @override
  String get carEmptyTitle => 'Non dimenticare la revisione';

  @override
  String get carEmptyMsg =>
      'Segna l\'auto e ti avvisiamo per revisione, tagliando, gomme e bollo prima della scadenza.';

  @override
  String get carName => 'Come la chiamate';

  @override
  String get carNameHint => 'L\'auto, il furgone, la moto…';

  @override
  String get carPlate => 'Targa (facoltativo)';

  @override
  String carCareAddFor(String name) {
    return 'Qualcosa per $name';
  }

  @override
  String get carItvHint =>
      'Inserisci la data di scadenza. La prima è dopo 4 anni e poi ogni 2 (le regole variano in base al paese).';

  @override
  String get carCareHint =>
      'Imposta quando scade e ogni quanto si ripete. Ti avvisiamo quel giorno e in Oggi.';

  @override
  String get carAmount => 'Quanto costa di solito (€, facoltativo)';

  @override
  String plantMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e altre $count',
      one: 'e 1 altra',
    );
    return '$_temp0';
  }

  @override
  String get plantAnd => 'e';

  @override
  String plantWaterTask(String names) {
    return 'Annaffiare: $names';
  }

  @override
  String plantFeedTask(String names) {
    return 'Concimare: $names';
  }

  @override
  String plantWaterEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Annaffiatura ogni $count giorni',
      one: 'Annaffiatura ogni giorno',
    );
    return '$_temp0';
  }

  @override
  String plantFeedEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Concime ogni $count giorni',
      one: 'Concime ogni giorno',
    );
    return '$_temp0';
  }

  @override
  String plantEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count giorni',
      one: 'Ogni giorno',
    );
    return '$_temp0';
  }

  @override
  String get plantAdd => 'Aggiungi pianta';

  @override
  String get plantEmptyTitle => 'Che nessuna resti senz\'acqua';

  @override
  String get plantEmptyMsg =>
      'Segna le tue piante e ogni quanto vanno annaffiate. I compiti di annaffiatura e concimazione appaiono da soli in Compiti.';

  @override
  String get plantTasksTitle => 'In Compiti';

  @override
  String get plantTasksHint =>
      'Le piante che si annaffiano con lo stesso ritmo vanno in un solo compito.';

  @override
  String get plantPresetHint =>
      'Scegli che pianta è e impostiamo l\'annaffiatura abituale. Puoi cambiarla.';

  @override
  String plantKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'pothos': 'Pothos',
      'monstera': 'Monstera',
      'ficus': 'Ficus',
      'calathea': 'Calatea',
      'orchid': 'Orchidea',
      'snake': 'Sansevieria',
      'succulent': 'Succulenta',
      'cactus': 'Cactus',
      'herbs': 'Aromatiche',
      'other': 'Altra',
    });
    return '$_temp0';
  }

  @override
  String get plantName => 'Nome';

  @override
  String get plantRoom => 'Dove si trova (facoltativo)';

  @override
  String get plantRoomHint => 'Soggiorno, terrazzo…';

  @override
  String get plantWater => 'Annaffiatura';

  @override
  String get plantFeed => 'Concime';

  @override
  String get plantNoFeed => 'Senza concime';

  @override
  String get plantTaskNote =>
      'In inverno di solito chiedono meno acqua: cambialo quando vuoi.';

  @override
  String guSavedSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menù nel piano per $count',
      one: 'Menù nel piano per 1',
    );
    return '$_temp0';
  }

  @override
  String get guToShopping => 'Ciò che manca, alla spesa';

  @override
  String get guNothingMissing => 'Hai tutto in casa o già nella lista';

  @override
  String guAddedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti alla spesa',
      one: '1 prodotto alla spesa',
    );
    return '$_temp0';
  }

  @override
  String guDeleteQ(String title) {
    return 'Annullare «$title»?';
  }

  @override
  String get guDeleteBody =>
      'I suoi piatti vengono tolti dal piano, insieme ai compiti non ancora fatti.';

  @override
  String guMeal(String meal) {
    String _temp0 = intl.Intl.selectLogic(meal, {
      'breakfast': 'Colazione',
      'lunch': 'Pranzo',
      'dinner': 'Cena',
      'snack': 'Merenda',
      'other': 'Pasto',
    });
    return '$_temp0';
  }

  @override
  String guPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get guCancel => 'Annulla';

  @override
  String get guNoMenu => 'Ancora nessun menù';

  @override
  String guTasksDone(int done, int total) {
    return '$done su $total compiti fatti';
  }

  @override
  String get guAddMenu => 'Imposta il menù';

  @override
  String get guAdd => 'Arrivano ospiti';

  @override
  String get guEmptyTitle => 'Viene gente a mangiare?';

  @override
  String get guEmptyMsg =>
      'Indica quando e quanti siete, scegli il menù e lo mettiamo nel piano, con ciò che manca per la spesa e i compiti prima e dopo.';

  @override
  String get guAddDish => 'Aggiungi un piatto';

  @override
  String guDefaultTitle(String meal) {
    return '$meal con ospiti';
  }

  @override
  String guTask(String key, String event) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Pulire casa per $event',
      'drinks': 'Comprare bevande e ghiaccio per $event',
      'table': 'Apparecchiare la tavola per $event',
      'cook': 'Cucinare per $event',
      'dishes': 'Sparecchiare e lavare i piatti dopo $event',
      'leftovers': 'Conservare gli avanzi di $event',
      'other': '$event',
    });
    return '$_temp0';
  }

  @override
  String guTaskChip(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Pulire il giorno prima',
      'drinks': 'Bevande e ghiaccio',
      'table': 'Apparecchiare',
      'cook': 'Cucinare',
      'dishes': 'Sparecchiare e lavare',
      'leftovers': 'Conservare gli avanzi',
      'other': 'Altro',
    });
    return '$_temp0';
  }

  @override
  String get guTitle => 'Che cos\'è';

  @override
  String get guTitleHint => 'Cena con i cugini, compleanno di Leo…';

  @override
  String get guHowMany => 'Quanti siete';

  @override
  String get guHowManyHint => 'Compresi quelli di casa';

  @override
  String get guLess => 'Uno in meno';

  @override
  String get guMore => 'Uno in più';

  @override
  String get guMenu => 'Menù';

  @override
  String guMenuHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Va nel piano di quel giorno per $count persone.',
      one: 'Va nel piano di quel giorno per 1 persona.',
    );
    return '$_temp0';
  }

  @override
  String get guTasks => 'Compiti';

  @override
  String get guTasksHint =>
      'Vengono aggiunti in Compiti il giorno giusto: la vigilia, il giorno stesso o il giorno dopo.';

  @override
  String xtGuestsDue(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '1 persona',
    );
    return '$title · $_temp0';
  }

  @override
  String get remCarBody =>
      'Segnalo come fatto in Auto e ti avvisiamo la prossima volta.';

  @override
  String remCarSoon(String title, String car) {
    return 'Tra una settimana: $title ($car)';
  }

  @override
  String get remCarSoonBody => 'Buon momento per prendere appuntamento.';

  @override
  String remGuests(String title) {
    return 'Domani: $title';
  }

  @override
  String remGuestsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Per $count. Controlla menù, spesa e compiti.',
      one: 'Per 1. Controlla menù, spesa e compiti.',
    );
    return '$_temp0';
  }

  @override
  String get medTitle => 'Armadietto dei medicinali';

  @override
  String get medExtraSub => 'Medicinali, scadenze e avvisi di assunzione';

  @override
  String get medZoneSub => 'Medicinali e cerotti';

  @override
  String get medNoDateHint =>
      'Segna la data sulla confezione per ricevere un avviso prima che scada';

  @override
  String medRemoved(String name) {
    return '$name, tolto dall\'armadietto';
  }

  @override
  String medLeft(String n) {
    return 'Ne restano $n';
  }

  @override
  String get medNoneLeft => 'Esaurito';

  @override
  String medRunningLow(String name) {
    return 'Sta finendo: $name';
  }

  @override
  String medAddedToShopping(String name) {
    return '$name, nella lista (Farmacia)';
  }

  @override
  String get medReminderOn => 'Avviso salvato. Lo vedi solo tu';

  @override
  String get medReminderOff => 'Avviso tolto';

  @override
  String medExpired(String month) {
    return 'Scaduto a $month';
  }

  @override
  String medExpires(String month) {
    return 'Scade $month';
  }

  @override
  String get medNoDate => 'Senza data';

  @override
  String medReminderTip(String times) {
    return 'Avviso alle $times';
  }

  @override
  String get medActions => 'Opzioni';

  @override
  String get medTakeOne => 'Usa una';

  @override
  String get medRemind => 'Avviso di assunzione';

  @override
  String get medRemindEdit => 'Cambia l\'avviso';

  @override
  String get medAdd => 'Aggiungi medicinale';

  @override
  String get medEmptyTitle => 'L\'armadietto dei medicinali, a mano';

  @override
  String get medEmptyMsg =>
      'Segna ciò che hai in casa per essere avvisato prima che scada o finisca.';

  @override
  String get medAll => 'Tutto';

  @override
  String get medForAll => 'Per tutti';

  @override
  String get medExpiredNote =>
      'I medicinali scaduti vanno portati in farmacia: li raccolgono lì.';

  @override
  String get medNoAdvice =>
      'L\'app non dà consigli medici. Segui sempre le indicazioni del tuo medico o farmacista.';

  @override
  String medCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medicinali',
      one: '1 medicinale',
    );
    return '$_temp0';
  }

  @override
  String medCountExpired(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scaduti',
      one: '1 scaduto',
    );
    return '$_temp0';
  }

  @override
  String medCountSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scadono presto',
      one: '1 scade presto',
    );
    return '$_temp0';
  }

  @override
  String medCountLow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stanno finendo',
      one: '1 sta finendo',
    );
    return '$_temp0';
  }

  @override
  String get medAllGood => 'Tutto valido';

  @override
  String get medName => 'Nome';

  @override
  String medForm(String form) {
    String _temp0 = intl.Intl.selectLogic(form, {
      'pills': 'Compresse',
      'syrup': 'Sciroppo',
      'sachets': 'Bustine',
      'drops': 'Gocce',
      'cream': 'Crema',
      'spray': 'Spray',
      'inhaler': 'Inalatore',
      'firstaid': 'Medicazioni',
      'other': 'Altro',
    });
    return '$_temp0';
  }

  @override
  String get medPickExpiry => 'Data di scadenza';

  @override
  String get medFor => 'Per chi';

  @override
  String get medHowMany => 'Quanto ne resta';

  @override
  String get medUnitsLeft => 'Ne restano';

  @override
  String get medPackUnits => 'Una confezione contiene';

  @override
  String get medLowAt => 'Avvisa quando ne restano';

  @override
  String get medNotes => 'Note';

  @override
  String get medExpiryTitle => 'Scade';

  @override
  String get medExpiryHint => 'Sulla confezione è indicato come SCAD o EXP';

  @override
  String get medRemindTitle => 'Avviso di assunzione';

  @override
  String get medRemindPrivate => 'Lo vedi solo tu';

  @override
  String get medRemindTimes => 'A che ora';

  @override
  String get medRemindAddTime => 'Aggiungi orario';

  @override
  String get medDose => 'Cosa prendi (facoltativo)';

  @override
  String get medRemindNoEnd => 'Senza data di fine';

  @override
  String medRemindUntil(String date) {
    return 'Fino al $date';
  }

  @override
  String get medRemindRemove => 'Togli l\'avviso';

  @override
  String medNotifTitle(String name) {
    return 'È ora: $name';
  }

  @override
  String get medNotifBody => 'Il tuo avviso di assunzione';

  @override
  String medToCabinet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articoli da farmacia nell\'armadietto',
      one: '1 articolo da farmacia nell\'armadietto',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoCamera => 'Foto della confezione';

  @override
  String get medPhotoCameraSub => 'Legge nome, contenuto e scadenza';

  @override
  String get medPhotoGallery => 'Scegli una foto';

  @override
  String get medWriteIt => 'Scrivilo';

  @override
  String get medPhotoNone => 'Non si legge nessun medicinale nella foto';

  @override
  String get medPhotoReading => 'Leggo la confezione…';

  @override
  String medPhotoSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count salvati nell\'armadietto',
      one: '1 salvato nell\'armadietto',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoReview => 'Controlla ciò che è stato letto';

  @override
  String get medPhotoReviewSub =>
      'Toccane uno per correggerlo prima di salvare.';

  @override
  String medPhotoSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salva $count',
      one: 'Salva 1',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoAdds => 'Ce l\'hai già: si somma';

  @override
  String medPhotoBox(String n) {
    return 'Contiene $n';
  }

  @override
  String get medPhotoNoDate => 'Senza data: controlla sulla confezione';

  @override
  String get homeNumbersTitle => 'I tuoi numeri';

  @override
  String get homeNumbersSub => 'La settimana di casa, calorie e spesa';

  @override
  String get shopSyncPlan => 'Aggiorna dal piano';

  @override
  String get casaAddMore => 'Aggiungi altro';

  @override
  String get casaYourHome => 'La tua casa';

  @override
  String get casaToDo => 'Da fare';

  @override
  String get planChipAi => 'Con IA';

  @override
  String get planChipMonth => 'Mese';

  @override
  String get planChipSaved => 'Le mie settimane';

  @override
  String get frzTitle => 'Il mio freezer';

  @override
  String frzReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porzioni pronte',
      one: '1 porzione pronta',
    );
    return '$_temp0';
  }

  @override
  String frzLegendDishes(int count) {
    return '$count in piatti';
  }

  @override
  String frzLegendKits(int count) {
    return '$count in buste';
  }

  @override
  String frzLegendCombos(int count) {
    return '$count da comporre';
  }

  @override
  String get frzEmptyTitle => 'Il freezer dalla tua parte';

  @override
  String get frzEmptyMsg =>
      'Tieni in ordine piatti pronti, marinature da cuocere e ingredienti tritati come cipolla o soffritto.';

  @override
  String get frzSessionTitle => 'Sessione di preparazione';

  @override
  String get frzSessionHint => 'Pensata sul tuo tempo e su ciò che manca';

  @override
  String get frzWeek => 'Da tirare fuori questa settimana';

  @override
  String get frzThawNight => 'In frigo la sera prima';

  @override
  String get frzCombos => 'Componi una schiscetta';

  @override
  String get frzCombosHint => 'con quello che hai';

  @override
  String frzComboCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Basta per $count schiscette',
      one: 'Basta per 1 schiscetta',
    );
    return '$_temp0';
  }

  @override
  String get frzComboOwn => 'Componine un\'altra';

  @override
  String get frzUseSoon => 'Da usare prima';

  @override
  String frzSince(String date) {
    return 'Dal $date';
  }

  @override
  String get frzToPlan => 'Al piano';

  @override
  String get frzDishes => 'Piatti pronti';

  @override
  String get frzKits => 'Buste da cucinare';

  @override
  String get frzPieces => 'Da combinare';

  @override
  String frzRole(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'kit': 'Busta da cucinare',
      'wrapped': 'Avvolto, uno a uno',
      'base': 'Base',
      'protein': 'Proteina',
      'sauce': 'Salsa',
      'veg': 'Verdura',
      'chopped': 'Verdura tritata',
      'other': 'Piatto pronto',
    });
    return '$_temp0';
  }

  @override
  String frzBags(int bags, int portions) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags buste',
      one: '1 busta',
    );
    return '$_temp0 · $portions porzioni';
  }

  @override
  String frzPortions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porzioni',
      one: '1 porzione',
    );
    return '$_temp0';
  }

  @override
  String frzOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'E $count prodotti comprati in più, in A casa',
      one: 'E 1 prodotto comprato in più, in A casa',
    );
    return '$_temp0';
  }

  @override
  String frzEntrySub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porzioni pronte',
      one: '1 porzione pronta',
      zero: 'Piatti, marinature e ingredienti',
    );
    return '$_temp0';
  }

  @override
  String get frzComboSub =>
      'Scegline uno per tipo. Tutto viene dal tuo freezer.';

  @override
  String get frzComboNone => 'Senza';

  @override
  String get frzComboNeed =>
      'Per comporre una schiscetta servono una base (riso, pasta) e una proteina nel freezer.';

  @override
  String get frzComboNow => 'Per adesso';

  @override
  String get frzComboFridge => 'In frigo per domani';

  @override
  String get frzComboDoneNow => 'Fatto: scalato dal freezer';

  @override
  String get frzComboDoneFridge => 'Schiscetta in frigo per domani';

  @override
  String frzComboFacts(int kcal, int protein) {
    return '$kcal kcal · $protein g di proteine';
  }

  @override
  String get frzComboMicro => 'Circa 5 min di microonde';

  @override
  String get frzAnd => 'e';

  @override
  String frzSessionSub(int minutes) {
    return 'Circa $minutes min';
  }

  @override
  String frzSessionSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasti risolti in settimana',
      one: '1 pasto risolto in settimana',
    );
    return '$_temp0';
  }

  @override
  String frzBestDay(String day) {
    return 'Meglio $day: è il tuo giorno più libero';
  }

  @override
  String get frzTime30 => '30 min';

  @override
  String get frzTime60 => '1 ora';

  @override
  String get frzTime120 => '2 ore';

  @override
  String get frzProcessor => 'Ho il tritatutto';

  @override
  String get frzOut => 'Cosa ottieni';

  @override
  String get frzOrder => 'In questo ordine';

  @override
  String frzStepCook(String title, int minutes) {
    return 'Metti a cuocere $title ($minutes min)';
  }

  @override
  String frzStepChop(String list) {
    return 'Trita tutto in una volta: $list';
  }

  @override
  String frzStepChopProc(String list) {
    return 'Trita tutto in una volta col tritatutto: $list';
  }

  @override
  String frzStepFill(String title, int bags) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: 'Riempi $bags buste',
      one: 'Riempi 1 busta',
    );
    return '$_temp0: $title';
  }

  @override
  String get frzStepCool =>
      'Lascia raffreddare, al massimo 1 ora fuori, e dividi in porzioni';

  @override
  String get frzStepLabel =>
      'Appiattisci le buste e in freezer: l\'app segna le date';

  @override
  String get frzNew => 'Nuova';

  @override
  String frzShopping(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alla spesa ($count)',
      one: 'Alla spesa (1)',
      zero: 'Hai tutto',
    );
    return '$_temp0';
  }

  @override
  String frzShoppingDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cose alla spesa',
      one: '1 cosa alla spesa',
    );
    return '$_temp0';
  }

  @override
  String get frzDone => 'Fatto, in freezer';

  @override
  String frzDoneMsg(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cose nuove nel freezer',
      one: '1 cosa nuova nel freezer',
    );
    return '$_temp0';
  }

  @override
  String get frzSessionEmpty =>
      'In quel tempo non ci sta niente. Prova con di più.';

  @override
  String frzOutKit(int bags, int per) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags buste',
      one: '1 busta',
    );
    String _temp1 = intl.Intl.pluralLogic(
      per,
      locale: localeName,
      other: '$per porzioni per busta',
      one: '1 porzione per busta',
    );
    return '$_temp0 · $_temp1 · da cuocere un altro giorno';
  }

  @override
  String get frzRemove => 'Togli';

  @override
  String get frzFill => 'Riempire le buste';

  @override
  String frzNoCookTime(int minutes) {
    return '$minutes min · senza cuocere';
  }

  @override
  String get frzLater => 'Il giorno giusto';

  @override
  String get frzToday => 'Oggi';

  @override
  String frzCookMinutes(int minutes) {
    return '$minutes min di cottura';
  }

  @override
  String get frzPrepare => 'Prepara e metti in freezer';

  @override
  String get frzPrepareTitle => 'Quante porzioni vanno in freezer?';

  @override
  String frzBagSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buste da $count porzioni',
      one: 'Buste da 1 porzione',
    );
    return '$_temp0';
  }

  @override
  String get frzPrepared => 'In freezer. Lo trovi in Il mio freezer.';

  @override
  String get frzEditorLabel => 'Per il freezer';

  @override
  String get frzEditorHint =>
      'Una busta si riempie a crudo e si cucina un altro giorno; un pezzo si combina nelle schiscette.';

  @override
  String get frzEditorNone => 'No';

  @override
  String get frzRecipesSection => 'Per il freezer';

  @override
  String get frzPieceHint => 'Diviso in porzioni per comporre schiscette';

  @override
  String get frzRestock => 'Il freezer si sta svuotando';

  @override
  String get frzActionPlan => 'Mettilo nel piano';

  @override
  String get frzActionRecipe => 'Vedi la ricetta';

  @override
  String get frzWrapped => 'Avvolti, uno a uno';

  @override
  String get frzNoThaw => 'In forno o al microonde, senza scongelare';

  @override
  String frzStepWrap(String title, int count) {
    return 'Avvolgi uno a uno nella pellicola o nell\'alluminio: $title ($count)';
  }

  @override
  String get frzWrappedHint => 'Uno a persona; si scalda senza scongelare';

  @override
  String frzUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pezzi',
      one: '1 pezzo',
    );
    return '$_temp0';
  }

  @override
  String get frzGroupReady => 'Piatti pronti';

  @override
  String get frzGroupReadyHint => 'Scalda e mangia';

  @override
  String get frzGroupSemi => 'Pronti da cuocere';

  @override
  String get frzGroupSemiHint => 'Marinature e buste a crudo';

  @override
  String get frzGroupIng => 'Ingredienti e basi';

  @override
  String get frzGroupIngHint => 'Cipolla tritata, soffritto, salse e basi';

  @override
  String get frzFilterAll => 'Tutto';

  @override
  String get frzOthersTitle => 'Altro nel freezer';

  @override
  String get frzOthersHint => 'Da In casa · tocca per ordinare';

  @override
  String get frzAdd => 'Aggiungi';

  @override
  String get frzAddTitle => 'Aggiungi al freezer';

  @override
  String get frzAddNameHint =>
      'Es. Lenticchie, pollo marinato, cipolla tritata…';

  @override
  String get frzAddSave => 'Salva nel freezer';

  @override
  String get frzAddSaved => 'Salvato ne Il mio freezer';

  @override
  String get frzActionUse => 'Usa 1';

  @override
  String get frzActionUsed => 'Scalato dal freezer';

  @override
  String get frzActionAddOne => 'Aggiungi 1 in più';

  @override
  String get frzActionMove => 'Tipo nel freezer';

  @override
  String get frzActionDelete => 'Rimuovi dal freezer';

  @override
  String get frzIdeasTitle => 'Idee da preparare';

  @override
  String get frzPickMore => 'Aggiungi un’altra idea';

  @override
  String get frzPickerTitle => 'Scegli cosa preparare';

  @override
  String get frzPreviewIngredients => 'Ingredienti';

  @override
  String get frzPreviewSteps => 'Come prepararlo';

  @override
  String get frzPreviewRecipeNote =>
      'Salvandola nel freezer verrà aggiunta anche alle tue ricette.';

  @override
  String get frzShoppingSheetTitle => 'Ingredienti mancanti';

  @override
  String frzShoppingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aggiungi $count alla spesa',
      one: 'Aggiungi 1 alla spesa',
    );
    return '$_temp0';
  }

  @override
  String get adTitle => 'Adatta ricetta';

  @override
  String get adEntryHint => 'Cambia ingredienti, dieta o piccante';

  @override
  String adEntryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Te ne mancano $count: sostituiscili con ciò che hai',
      one: 'Te ne manca 1: sostituiscilo con ciò che hai',
    );
    return '$_temp0';
  }

  @override
  String get adMissingTitle => 'Non ho';

  @override
  String get adMissingHint => 'Lo sostituisco con qualcosa che hai in casa.';

  @override
  String get adGoalsTitle => 'Rendila';

  @override
  String adGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'vegetarian': 'Vegetariana',
      'vegan': 'Vegana',
      'glutenFree': 'Senza glutine',
      'lactoseFree': 'Senza lattosio',
      'lighter': 'Più leggera',
      'moreProtein': 'Più proteine',
      'lessSpicy': 'Meno piccante',
      'quicker': 'Più veloce',
      'kids': 'Per i piccoli',
      'cheaper': 'Più economica',
      'other': 'Altro',
    });
    return '$_temp0';
  }

  @override
  String get adNote => 'Altro (facoltativo)';

  @override
  String get adGo => 'Adatta';

  @override
  String get adCost => 'Consuma 1 utilizzo del mese.';

  @override
  String get adWorking => 'Adatto la ricetta…';

  @override
  String get adResultTitle => 'Ecco il risultato';

  @override
  String get adIngredients => 'Vedi tutti gli ingredienti';

  @override
  String get adSaveNew => 'Salva come nuova ricetta';

  @override
  String get adReplace => 'Cambia questa ricetta';

  @override
  String get adReplaceTitle => 'Cambiare la ricetta?';

  @override
  String get adReplaceBody =>
      'La versione attuale andrà persa. Per tenerle entrambe, salvala come nuova ricetta.';

  @override
  String get adSavedNew => 'Salvata come nuova ricetta';

  @override
  String get adReplaced => 'Ricetta modificata';

  @override
  String get ptTitle => 'Settimane pronte';

  @override
  String get ptHint =>
      'Nuove ricette per chi vive in casa. Sostituisce i pasti di questa settimana (quelli ripetuti restano) e rifà la spesa. Consuma 1 utilizzo del mese.';

  @override
  String ptName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Equilibrata',
      'cheap': 'Economica',
      'quick': 'Veloce',
      'protein': 'Ricca di proteine',
      'veggie': 'Vegetariana',
      'light': 'Leggera',
      'noOven': 'Senza forno',
      'lunchbox': 'Per la schiscetta',
      'kids': 'Per i piccoli',
      'pantry': 'Con ciò che hai in casa',
      'other': 'Settimana',
    });
    return '$_temp0';
  }

  @override
  String ptBlurb(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Legumi, pesce e verdure ben distribuiti',
      'cheap': 'Di stagione e senza sprechi',
      'quick': 'Tutto in 30 minuti o meno',
      'protein': '30 g o più a piatto',
      'veggie': 'Senza carne né pesce',
      'light': 'Meno calorie e cene leggere',
      'noOven': 'Padella, pentola o microonde',
      'lunchbox': 'Pasti pratici da portare via',
      'kids': 'Piatti che piacciono ai bambini',
      'pantry': 'Usa ciò che hai e compra poco',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String ptWorking(String name) {
    return 'Preparo la settimana «$name»… ci vuole fino a un minuto.';
  }

  @override
  String roomName(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Cucina',
      'bathroom': 'Bagno',
      'bedroom': 'Camera da letto',
      'living': 'Soggiorno',
      'laundry': 'Lavanderia',
      'outside': 'Terrazzo e giardino',
      'other': 'Tutta la casa',
    });
    return '$_temp0';
  }

  @override
  String get roomSection => 'Per stanza';

  @override
  String get roomOther => 'Un\'altra stanza';

  @override
  String get roomPick => 'Quale stanza?';

  @override
  String roomDueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count per oggi',
      one: '1 per oggi',
    );
    return '$_temp0';
  }

  @override
  String roomDoneOf(int done, int total) {
    return '$done di $total oggi';
  }

  @override
  String get roomUpToDate => 'In pari';

  @override
  String roomOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in ritardo',
      one: '1 in ritardo',
    );
    return '$_temp0';
  }

  @override
  String get roomTasks => 'Compiti';

  @override
  String get roomNoTasks => 'Non ci sono ancora compiti qui.';

  @override
  String get roomNewTask => 'Nuovo compito qui';

  @override
  String repasoTitle(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Riordino della cucina',
      'bathroom': 'Riordino del bagno',
      'bedroom': 'Riordino della camera',
      'living': 'Riordino del soggiorno',
      'laundry': 'Riordino della lavanderia',
      'outside': 'Riordino del terrazzo',
      'other': 'Riordino della casa',
    });
    return '$_temp0';
  }

  @override
  String repasoSteps(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen':
          'Sgomberare il piano: piatti in lavastoviglie, ogni cosa al suo posto|Pulire il piano cottura|Passare un panno su piano di lavoro e tavolo|Svuotare e asciugare il lavandino|Portare fuori la spazzatura se è piena|Spazzare il pavimento',
      'bathroom':
          'Arieggiare|Riordinare: asciugamani al loro posto, vestiti nel cesto|Lavandino e rubinetto|Specchio|WC|Doccia o vasca: passare il tergivetro|Spazzare e lavare il pavimento',
      'bedroom':
          'Aprire le tende e arieggiare|Rifare il letto|Comodini: bicchieri in cucina, carte nel cestino, superficie pulita|Vestiti al loro posto: quelli sporchi nel cesto|Cassettiera: sgomberare e passare un panno|Spolverare',
      'living':
          'Arieggiare|Riordinare: ogni cosa al suo posto|Cuscini e coperte al loro posto|Tavolo: sgomberare e passare un panno|Spolverare|Passare l\'aspirapolvere',
      'laundry':
          'Avviare o stendere la lavatrice|Piegare e riporre i panni asciutti|Pulire il filtro dell\'asciugatrice|Sistemare i detersivi',
      'outside':
          'Riordinare|Annaffiare le piante|Pulire tavolo e sedie|Spazzare',
      'other': 'Arieggiare|Riordinare|Spolverare|Passare l\'aspirapolvere',
    });
    return '$_temp0';
  }

  @override
  String repasoInfo(int steps, int minutes) {
    return '$steps passi · circa $minutes min';
  }

  @override
  String get repasoStart => 'Inizia riordino';

  @override
  String get repasoAdd => 'Aggiungi riordino';

  @override
  String get repasoAddHint =>
      'Una breve lista per sistemarla in pochi minuti. Puoi cambiare i passi.';

  @override
  String repasoAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Riordino $days giorni fa',
      one: 'Riordino fatto ieri',
      zero: 'Riordino fatto oggi',
    );
    return '$_temp0';
  }

  @override
  String get repasoNever => 'Non ancora riordinato';

  @override
  String repasoLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ne restano $count',
      one: 'Ne resta 1',
      zero: 'Tutto fatto',
    );
    return '$_temp0';
  }

  @override
  String get repasoFinish => 'Termina riordino';

  @override
  String get repasoFinishEarly => 'Termina comunque';

  @override
  String get tskWhere => 'Dove?';

  @override
  String get tskSteps => 'Passi del riordino';

  @override
  String get tskStepsHint =>
      'Uno per riga. «Comodino: bicchieri in cucina» aggiunge dettagli.';

  @override
  String tskStepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passi',
      one: '1 passo',
    );
    return '$_temp0';
  }

  @override
  String get hiDocuments => 'Documenti';

  @override
  String get hiFieldDocument => 'Che documento è';

  @override
  String get hiFieldLocation => 'Dov\'è l\'originale';

  @override
  String get hiFieldBackup => 'Dov\'è la copia';

  @override
  String get hiFieldExpiry => 'Data di scadenza';

  @override
  String hiExpires(String date) {
    return 'Scade il $date';
  }

  @override
  String hiExpired(String date) {
    return 'Scaduto il $date';
  }

  @override
  String hiCopyAt(String where) {
    return 'Copia: $where';
  }

  @override
  String hiDocGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'identity': 'Identità',
      'health': 'Salute',
      'money': 'Soldi e assicurazioni',
      'home': 'Casa e auto',
      'other': 'Altri',
    });
    return '$_temp0';
  }

  @override
  String hiDocPreset(String doc) {
    String _temp0 = intl.Intl.selectLogic(doc, {
      'dni': 'Carta d\'identità',
      'passport': 'Passaporto',
      'license': 'Patente di guida',
      'health': 'Tessera sanitaria',
      'family': 'Stato di famiglia',
      'deeds': 'Rogito di casa',
      'car': 'Libretto di circolazione',
      'other': 'Documento',
    });
    return '$_temp0';
  }

  @override
  String docDueText(String title) {
    return '$title scade';
  }

  @override
  String remDoc(String title, String date) {
    return '$title scade il $date';
  }

  @override
  String get remDocBody => 'Prenota il rinnovo per tempo.';

  @override
  String kidSnackProduct(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'bocadillo': 'Pane per panini',
      'sandwich': 'Pancarré',
      'fruta': 'Frutta',
      'yogur': 'Yogurt da bere',
      'galletas': 'Biscotti',
      'york': 'Prosciutto cotto',
      'pavo': 'Petto di tacchino',
      'queso': 'Formaggio a fette',
      'serrano': 'Prosciutto crudo',
      'tortilla': 'Uova',
      'other': 'Chorizo',
    });
    return '$_temp0';
  }

  @override
  String kidSnackItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'bocadillo': 'Panino',
      'sandwich': 'Tramezzino',
      'fruta': 'Frutta',
      'yogur': 'Yogurt',
      'other': 'Biscotti',
    });
    return '$_temp0';
  }

  @override
  String kidFilling(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Prosciutto cotto',
      'pavo': 'Tacchino',
      'queso': 'Formaggio',
      'serrano': 'Prosciutto crudo',
      'tortilla': 'Frittata',
      'other': 'Chorizo',
    });
    return '$_temp0';
  }

  @override
  String kidSandwichItem(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Panini al prosciutto cotto',
      'pavo': 'Panini al tacchino',
      'queso': 'Panini al formaggio',
      'serrano': 'Panini al prosciutto crudo',
      'tortilla': 'Panini con frittata',
      'chorizo': 'Panini al chorizo',
      'other': 'Panini',
    });
    return '$_temp0';
  }

  @override
  String get kidSchoolTitle => 'Mensa';

  @override
  String kidHolidaysUntil(String date) {
    return 'In vacanza fino al $date';
  }

  @override
  String get kidHolidaysHint =>
      'Niente mensa, merenda né attività fino a quel giorno.';

  @override
  String get kidHolidaysEnd => 'Riprende la scuola';

  @override
  String get kidSnackTitle => 'Merenda per la scuola';

  @override
  String get kidSnackDays => 'Quali giorni';

  @override
  String get kidSnackWhat => 'Cosa porta';

  @override
  String get kidSnackFillings => 'Farcitura';

  @override
  String kidFrozenCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n panini congelati',
      one: '1 panino congelato',
      zero: 'Nessun panino congelato',
    );
    return '$_temp0';
  }

  @override
  String get kidFrozenAdd => 'Segna';

  @override
  String get kidFrozenHow =>
      'Avvolgili uno a uno, senza lattuga, pomodoro né maionese. Durano un mese. Tiralo fuori la mattina e per la ricreazione è pronto.';

  @override
  String get kidFrozenSave => 'Salva in freezer';

  @override
  String kidFrozenSaved(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n panini in freezer',
      one: '1 panino in freezer',
    );
    return '$_temp0';
  }

  @override
  String get kidHowMany => 'Quanti';

  @override
  String get kidActivitiesTitle => 'Attività extrascolastiche';

  @override
  String get kidActivitiesEmpty => 'Compaiono in Oggi il giorno giusto.';

  @override
  String get kidActivityAdd => 'Aggiungi attività';

  @override
  String get kidActivityName => 'Che cos\'è';

  @override
  String get kidActivityDays => 'Quali giorni';

  @override
  String get kidActivityTime => 'A che ora';

  @override
  String get kidActivityNoTime => 'Senza orario';

  @override
  String get kidActivityBring => 'Cosa c\'è da portare (facoltativo)';

  @override
  String kidActivityDelete(String name) {
    return 'Eliminare $name?';
  }

  @override
  String kidActivitySuggest(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'natacion': 'Nuoto',
      'futbol': 'Calcio',
      'ingles': 'Inglese',
      'musica': 'Musica',
      'baile': 'Danza',
      'other': 'Judo',
    });
    return '$_temp0';
  }

  @override
  String kidActivityLine(String name, String kid, String time) {
    return '$name di $kid alle $time';
  }

  @override
  String kidActivityLineNoTime(String name, String kid) {
    return 'Oggi $name di $kid';
  }

  @override
  String kidActivityBringLine(String what) {
    return 'Portare: $what';
  }

  @override
  String kidSandwichToday(String names) {
    return 'Togli dal freezer il panino di $names';
  }

  @override
  String kidSandwichTomorrow(String names) {
    return 'Domani: panino dal freezer per $names';
  }

  @override
  String get kidSandwichTaken => 'Tolto dal freezer';

  @override
  String kidSnackToday(String names, String what) {
    return 'Merenda di $names: $what';
  }

  @override
  String get kidPlanSnack => 'Merenda di scuola';

  @override
  String kidPlanCanteen(String names) {
    return 'Mensa: $names';
  }

  @override
  String remSandwich(String names) {
    return 'Togli il panino di $names';
  }

  @override
  String get remSandwichBody =>
      'Dal freezer allo zaino: per la ricreazione sarà pronto.';

  @override
  String remActivityBody(String what) {
    return 'Ricorda: $what';
  }

  @override
  String kidSnackWith(String item, String filling) {
    return '$item con $filling';
  }

  @override
  String get kidOther => 'Altro…';

  @override
  String get kidOtherSnack => 'Cos\'altro porta?';

  @override
  String get kidOtherFilling => 'Altra farcitura';

  @override
  String kidSandwichCustom(String filling) {
    return 'Panini con $filling';
  }

  @override
  String get kidFrozenSheetTitle => 'Panini congelati';

  @override
  String get kidWeekTitle => 'La sua settimana';

  @override
  String get kidWeekHint => 'Tocca un giorno per cambiarlo';

  @override
  String get kidAtHome => 'A casa';

  @override
  String get kidSnackShort => 'Merenda';

  @override
  String get kidSnackNone => 'Non porta merenda';

  @override
  String get kidTapToSet => 'Tocca per scegliere';

  @override
  String get kidSnackStop => 'Non porta nulla';

  @override
  String get kidHolidaysTitle => 'Vacanze';

  @override
  String get kidSchoolOn => 'C\'è scuola';

  @override
  String get kidHolidaysTap => 'Tocca se è in vacanza';

  @override
  String shopCartCount(int count) {
    return '$count nel carrello';
  }

  @override
  String get shopCompareShort => 'Confronta';

  @override
  String get tskStartTypical => 'Inizia con quelle di sempre';

  @override
  String get savedSharesTitle => 'Ricette che hai salvato';

  @override
  String get savedSharesHint =>
      'Le hai salvate da Condividi senza uscire dall\'app. Importale quando vuoi.';

  @override
  String get savedSharesLater => 'Più tardi';

  @override
  String get kidCanteenAsk => 'Mangia in mensa durante la settimana?';

  @override
  String get kidCanteenWeekdays => 'Sì, dal lunedì al venerdì';

  @override
  String get kidCanteenNever => 'No, a casa';

  @override
  String get shopRangeTitle => 'Per quanti giorni?';

  @override
  String get shopRangeHint =>
      'La lista porta ciò che servono i pasti del piano in quei giorni.';

  @override
  String get shopRangeTwo => 'Oggi e domani';

  @override
  String get shopRangeThree => 'I prossimi 3 giorni';

  @override
  String get shopRangeWeek => 'Tutta la settimana';

  @override
  String get avPhotoGallery => 'La tua foto';

  @override
  String get avPhotoCamera => 'Scatta foto';

  @override
  String get hiFieldOwner => 'Di chi è?';

  @override
  String get hiOwnerHome => 'Della casa';

  @override
  String hiOwnerOf(String name) {
    return 'Di $name';
  }

  @override
  String get billPayDay => 'Giorno di addebito';

  @override
  String get billPayDayNone => 'Nessun giorno fisso';

  @override
  String billPaysOn(int day) {
    return 'Addebitato il giorno $day';
  }

  @override
  String modPetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count animali',
      one: '1 animale',
    );
    return '$_temp0';
  }

  @override
  String get modPetsSub => 'Cibo, vaccini e veterinario, a portata di mano';

  @override
  String modCarsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count auto',
      one: '1 auto',
    );
    return '$_temp0';
  }

  @override
  String get modCarsSub =>
      'Revisione, assicurazione e tagliandi senza sorprese';

  @override
  String modGuestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasti con ospiti',
      one: '1 pasto con ospiti',
      zero: 'Niente in vista',
    );
    return '$_temp0';
  }

  @override
  String get modGuestsSub => 'Menù, spesa e faccende di ogni pasto';

  @override
  String modBillsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bollette e contratti',
      one: '1 bolletta o contratto',
    );
    return '$_temp0';
  }

  @override
  String get modBillsSub => 'Cosa paghi e quando si rinnova';

  @override
  String get warmNothingSoon => 'tutto in regola';

  @override
  String get casaAlsoForHome => 'Anche per la tua casa';

  @override
  String get casaTurnOn => 'Attiva';

  @override
  String get casaManage => 'Aggiungi o togli sezioni';

  @override
  String get loginCheckEmailTitle => 'Controlla la tua email';

  @override
  String loginCheckEmailBody(String email) {
    return 'Ti abbiamo inviato un link a $email. Aprilo da questo telefono ed entrerai subito.';
  }

  @override
  String get loginCheckEmailDone => 'L\'ho confermato';

  @override
  String get loginEmailResend => 'Invia di nuovo l\'email';

  @override
  String get loginEmailResent => 'Te l\'abbiamo inviata di nuovo.';

  @override
  String planPastEmpty(String meals) {
    return 'Passato senza annotare: $meals';
  }

  @override
  String get planPastEmptyAdd => 'Annota';

  @override
  String get planFillThisDay => 'Riempi questo giorno';

  @override
  String planFillDays(int count) {
    return 'Riempi questi $count giorni';
  }

  @override
  String tskSplitFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count compiti senza nessuno',
      one: '1 compito senza nessuno',
    );
    return '$_temp0';
  }

  @override
  String get tskSplitDo => 'Dividi';

  @override
  String tskSplitDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count compiti divisi in parti uguali',
      one: '1 compito diviso',
    );
    return '$_temp0';
  }

  @override
  String homeFreezeFirst(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Congelali ora: $names. Scadono prima del giorno nel piano',
      one: 'Congelalo ora: $names. Scade prima del giorno nel piano',
    );
    return '$_temp0';
  }

  @override
  String get homeFreezeFirstSub =>
      'Mettilo in freezer e tiralo fuori il giorno prima';

  @override
  String get homeJoinName => 'Il tuo nome';

  @override
  String get homeJoinNameNeeded =>
      'Dicci il tuo nome così in casa sanno chi sei';

  @override
  String get cmTimeUp => 'Tempo scaduto';

  @override
  String get cmResume => 'Continua a cucinare';

  @override
  String get cmLateAlarm => 'Con il telefono bloccato può suonare in ritardo.';

  @override
  String get cmAllow => 'Consenti';

  @override
  String get cmLess => 'Meno tempo';

  @override
  String get cmMore => 'Più tempo';

  @override
  String voiceLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Mancano $minutes minuti',
      one: 'Manca 1 minuto',
    );
    return '$_temp0.';
  }

  @override
  String get cmNextShort => 'Avanti';

  @override
  String cmSetTimer(int minutes) {
    return 'Imposta $minutes min';
  }

  @override
  String get homeCookedDone => 'Già cucinato';

  @override
  String get pcPlanDeducted =>
      'Il piano l’ha già scalato da A casa all’ora del pasto.';

  @override
  String get fsTasks => 'Metti le faccende di casa';

  @override
  String get fsTasksSub =>
      'Parti da quelle di sempre e togli quelle che non fate.';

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
