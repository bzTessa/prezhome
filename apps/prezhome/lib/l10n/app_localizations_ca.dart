// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String avTitle(String name) {
    return 'Tria el dibuix de $name';
  }

  @override
  String get avPick => 'Dibuix de perfil';

  @override
  String get avSub => 'Es veurà a les tasques, el repartiment i el marcador';

  @override
  String get avUseInitial => 'Inicial';

  @override
  String avChange(String name) {
    return 'Canvia el dibuix de $name';
  }

  @override
  String tabLabel(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'inicio': 'Avui',
      'comidas': 'Menjar',
      'compra': 'Compra',
      'despensa': 'Rebost',
      'tareas': 'Casa',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get country => 'País';

  @override
  String get countryHint => 'Moneda, supermercats i preus de referència';

  @override
  String get continueLabel => 'Continua';

  @override
  String get back => 'Enrere';

  @override
  String get oneMoment => 'Un moment…';

  @override
  String get retry => 'Torna-ho a provar';

  @override
  String get loginAccountCreated =>
      'Compte creat. Et donem la benvinguda a PrezHome';

  @override
  String get loginConfirmEmailSent =>
      'T’hem enviat un correu per confirmar el compte. Obre’l des d’aquest mòbil i entraràs sol.';

  @override
  String get loginAuthError => 'Error d’autenticació';

  @override
  String loginProviderError(String provider) {
    return 'No s’ha pogut iniciar amb $provider';
  }

  @override
  String get loginResetNeedsEmail =>
      'Escriu primer el teu correu i t’enviaré l’enllaç per restablir la contrasenya.';

  @override
  String get loginResetSent =>
      'T’he enviat un correu per restablir la contrasenya.';

  @override
  String get loginResetError => 'No s’ha pogut enviar el correu';

  @override
  String get loginWelcomeBack => 'Hola de nou';

  @override
  String get loginCreateAccount => 'Crea el teu compte';

  @override
  String get loginTagline => 'PrezHome, la teva llar organitzada';

  @override
  String loginContinueWith(String provider) {
    return 'Continua amb $provider';
  }

  @override
  String get loginOrEmail => 'o amb el teu correu';

  @override
  String get loginEmail => 'Correu electrònic';

  @override
  String get loginEmailInvalid => 'Introdueix un correu vàlid';

  @override
  String get loginPassword => 'Contrasenya';

  @override
  String get loginShowPassword => 'Mostra la contrasenya';

  @override
  String get loginHidePassword => 'Amaga la contrasenya';

  @override
  String get loginPasswordShort => 'Mínim 6 caràcters';

  @override
  String get loginForgot => 'Has oblidat la contrasenya?';

  @override
  String get loginSignIn => 'Entra';

  @override
  String get loginSignUp => 'Registra’m';

  @override
  String get loginNoAccount => 'No tens compte? Registra’t';

  @override
  String get loginHaveAccount => 'Ja tens compte? Inicia la sessió';

  @override
  String get homeCodeFormat =>
      'El codi té 8 lletres i números (per exemple ABCD-EFGH).';

  @override
  String get homeSetupError => 'No s’ha pogut configurar la llar';

  @override
  String get homeLastStep => 'Últim pas: la teva llar';

  @override
  String get homeCreateHint =>
      'Crea-la ara i, quan vulguis, convida qui visqui amb tu des d’Avui.';

  @override
  String get homeCreate => 'Crear la meva llar';

  @override
  String get homeInvited => 'M’han convidat a una llar';

  @override
  String get homeInviteCode => 'Codi d’invitació';

  @override
  String get homeJoin => 'Unir-me a una llar';

  @override
  String get sessionLoadError => 'No s’ha pogut carregar el teu perfil.';

  @override
  String get onbSectionHome => 'La teva llar';

  @override
  String get onbPeopleTitle => 'Qui viu a casa?';

  @override
  String get onbPeopleHint =>
      'També qui no farà servir l\'app. Així surten les racions, les tasques i l\'espai dels petits.';

  @override
  String get onbSectionGoals => 'El que t’ocupa';

  @override
  String get onbGoalsTitle => 'Què vols treure’t del cap?';

  @override
  String get onbGoalsHint =>
      'Tria tot el que vulguis. La resta quedarà amagat.';

  @override
  String get onbPickOne => 'Tria’n almenys una';

  @override
  String onbContinueCount(int count) {
    return 'Continua ($count)';
  }

  @override
  String get onbSectionKitchen => 'A la cuina';

  @override
  String get onbCookingTitle => 'Com cuineu?';

  @override
  String get onbCookingHint => 'Així sabem si organitzar tandes i congelador.';

  @override
  String get onbSectionShopping => 'La compra';

  @override
  String get onbShopTitle => 'On compres?';

  @override
  String get onbShopHint =>
      'El primer serà el teu súper principal: hi buscarem els productes de la teva llista de la compra.';

  @override
  String get onbSkipSeeHome => 'Salta i veure la meva llar';

  @override
  String get onbSeeHome => 'Veure la meva llar';

  @override
  String get onbSlogan => 'La casa en ordre, el cap tranquil.';

  @override
  String get onbStart => 'Comença';

  @override
  String get onbHaveAccount => 'Ja tinc compte';

  @override
  String get onbOneLess => 'Una menys';

  @override
  String get onbOneMore => 'Una més';

  @override
  String onbPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persones',
      one: 'Només jo',
    );
    return '$_temp0';
  }

  @override
  String get onbProfileBadge => 'El teu perfil de llar';

  @override
  String onbProfileName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo': 'En solitari',
      'duo': 'El duo',
      'tribu': 'La tribu',
      'other': 'La família',
    });
    return '$_temp0';
  }

  @override
  String onbProfileDescription(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo':
          'Tota la casa depèn de tu. PrezHome recorda què hi ha, què caduca i què toca, perquè tu no ho hagis de fer.',
      'duo':
          'Dues persones i una casa. PrezHome reparteix la càrrega a la vista, perquè ningú porti el compte de tot al cap.',
      'familia':
          'Cadascú amb els seus horaris, els seus gustos i les seves coses. PrezHome planifica àpats, compra i tasques pensant en tothom, i avisa cadascú del que li toca.',
      'other':
          'Moltes boques i moltes coses alhora. PrezHome planifica menjars, compra i tasques per a tothom, i avisa cadascú del que li toca.',
    });
    return '$_temp0';
  }

  @override
  String get onbLoadToday => 'Càrrega mental avui';

  @override
  String get onbLoadWithApp => 'Amb PrezHome';

  @override
  String onbLoad(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'pesada',
      'medium': 'mitjana',
      'other': 'lleugera',
    });
    return '$_temp0';
  }

  @override
  String get onbCreateAccount => 'Crear el meu compte';

  @override
  String onbFeature(String f) {
    String _temp0 = intl.Intl.selectLogic(f, {
      'compra': 'Llista de la compra',
      'comidas': 'Què mengem',
      'despensa': 'Rebost i caducitats',
      'tareas': 'La casa i les tasques',
      'other': 'Despesa de la casa',
    });
    return '$_temp0';
  }

  @override
  String goalLabel(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Què mengem',
      'compra': 'La compra',
      'despensa': 'El que hi ha a casa',
      'tareas': 'Tasques de la llar',
      'lote': 'Cuinar per lots',
      'other': 'La despesa de la casa',
    });
    return '$_temp0';
  }

  @override
  String goalHint(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Pla de menjars i receptes',
      'compra': 'Llista que s’escriu sola',
      'despensa': 'Rebost, nevera i caducitats',
      'tareas': 'Repartiment just i recordatoris',
      'lote': 'Carmanyoles i congelador organitzats',
      'other': 'Pressupost i tiquets',
    });
    return '$_temp0';
  }

  @override
  String cookingLabel(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Cada dia',
      'lote': 'Per lots',
      'mixto': 'Una mica de tot',
      'other': 'Gairebé mai',
    });
    return '$_temp0';
  }

  @override
  String cookingHint(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Cuino el que toca al moment',
      'lote': 'Preparo diversos dies d’una vegada',
      'mixto': 'Alguns dies per lots',
      'other': 'Fora de casa o alguna cosa ràpida',
    });
    return '$_temp0';
  }

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Bon dia',
      'afternoon': 'Bona tarda',
      'other': 'Bona nit',
    });
    return '$_temp0';
  }

  @override
  String get homeCustomize => 'Personalitza Avui';

  @override
  String get homeYourData => 'Les teves dades';

  @override
  String get homeYourHome => 'La teva llar';

  @override
  String homeTodayTag(String meal) {
    return 'Avui · $meal';
  }

  @override
  String mealType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Esmorzar',
      'lunch': 'Dinar',
      'snack': 'Berenar',
      'dinner': 'Sopar',
      'dessert': 'Postres',
      'drink': 'Beguda',
      'other': 'Menjar',
    });
    return '$_temp0';
  }

  @override
  String get homeEatingOut => 'Fora de casa';

  @override
  String get homeWhatToEat => 'Què mengem avui?';

  @override
  String get homeNothingPlanned => 'Encara no hi ha res planificat per a avui.';

  @override
  String get homePlan => 'Planifica';

  @override
  String get homeWithWhatIHave => 'Amb el que tinc';

  @override
  String get homeExpiring => 'Properes a caducar';

  @override
  String homeTasksToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tasques avui',
      one: 'Tasca avui',
    );
    return '$_temp0';
  }

  @override
  String get homeInShopping => 'A la compra';

  @override
  String get homeShortcuts => 'Dreceres';

  @override
  String get homeForToday => 'Per a avui';

  @override
  String get homeSeeAll => 'Veure-ho tot';

  @override
  String get homeYourDay => 'El teu dia';

  @override
  String get homeNextUp => 'El següent';

  @override
  String get homeNextDone => 'Fet';

  @override
  String get homeNextLater => 'Més tard';

  @override
  String get homeNextOpen => 'Veure';

  @override
  String homeDefrost(String names) {
    return 'Treu del congelador: $names';
  }

  @override
  String homeExpiringLine(String names) {
    return 'Caduca aviat: $names';
  }

  @override
  String homeExpiredLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productes caducats',
      one: '1 producte caducat',
    );
    return '$_temp0';
  }

  @override
  String homeExpiredShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caducats',
      one: '1 caducat',
    );
    return '$_temp0';
  }

  @override
  String homeMoreTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'i $count tasques més',
      one: 'i 1 tasca més',
    );
    return '$_temp0';
  }

  @override
  String homeShoppingLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productes a la llista de la compra',
      one: '1 producte a la llista de la compra',
    );
    return '$_temp0';
  }

  @override
  String get homeAllDone => 'La casa està al dia';

  @override
  String get homeAllDoneSub => 'No queda res pendent per a avui.';

  @override
  String homePoints(int points) {
    return '$points pts';
  }

  @override
  String homePointsSnack(int points) {
    return '+$points punts';
  }

  @override
  String get homeToday => 'Avui';

  @override
  String get homeTomorrow => 'Demà';

  @override
  String get homeCaloriesTitle => 'Calcula el teu objectiu de calories';

  @override
  String get homeCaloriesHint =>
      'Respon unes preguntes ràpides i adaptaré PrezHome a tu.';

  @override
  String homeOf(String total) {
    return 'de $total';
  }

  @override
  String get homeCaloriesToday => 'Calories d’avui';

  @override
  String homeKcal(int kcal) {
    return '$kcal kcal';
  }

  @override
  String homeKcalLeft(int kcal) {
    return 'Et queden $kcal kcal';
  }

  @override
  String homeKcalOver(int kcal) {
    return 'T’has passat $kcal kcal';
  }

  @override
  String get homeMonthSpend => 'Despesa del mes';

  @override
  String homeMoneyLeft(String amount) {
    return 'Et queden $amount';
  }

  @override
  String homeMoneyOver(String amount) {
    return 'T’has passat $amount del pressupost';
  }

  @override
  String get save => 'Desa';

  @override
  String get homeCardsSection => 'Targetes (arrossega per ordenar)';

  @override
  String get homeQuickSection => 'Accessos ràpids';

  @override
  String get homeQuickHint => 'Tria les dreceres que veuràs a dalt d’Avui.';

  @override
  String dashCard(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'meals': 'Menjars d’avui',
      'calories': 'Calories d’avui',
      'tasks': 'Tasques',
      'other': 'Despesa del mes',
    });
    return '$_temp0';
  }

  @override
  String quickAction(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'add_inventory': 'Afegeix al rebost',
      'scan_ticket': 'Escaneja tiquet',
      'shopping': 'Llista de la compra',
      'add_recipe': 'Nova recepta',
      'meal_plan': 'Pla setmanal',
      'other': 'Diari de calories',
    });
    return '$_temp0';
  }

  @override
  String get shopPickStore => 'Tria supermercat';

  @override
  String get shopStoreModeOn => 'Sóc a la botiga';

  @override
  String get shopStoreModeOff => 'Surt del mode botiga';

  @override
  String get shopAddFromPlan => 'Afegeix el del pla de la setmana';

  @override
  String get shopListOptions => 'Opcions de la llista';

  @override
  String get shopAllInCart => 'Tot al carro';

  @override
  String shopPending(int pending, int done) {
    return '$pending per comprar · $done al carro';
  }

  @override
  String shopUnpriced(int count) {
    return ' · $count sense preu';
  }

  @override
  String get shopAddProduct => 'Afegeix producte';

  @override
  String get shopSearchStore => 'Cerca al súper';

  @override
  String get shopAddDetailed => 'Afegeix amb detalls';

  @override
  String get moreOptions => 'Més opcions';

  @override
  String get less => 'Menys';

  @override
  String get more => 'Més';

  @override
  String shopAdded(String name) {
    return '$name, afegit';
  }

  @override
  String shopAdd(String name) {
    return 'Afegeix $name';
  }

  @override
  String get shopLiveOffline =>
      'Sense connexió en directe ara mateix; s’actualitzarà en tornar a carregar.';

  @override
  String get couldNotUpdate => 'No s’ha pogut actualitzar';

  @override
  String shopSavedToPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productes desats a casa',
      one: '1 producte desat a casa',
    );
    return '$_temp0';
  }

  @override
  String get shopRemoveFromList => 'Treu de la llista';

  @override
  String shopRemovedOne(String name) {
    return 'Tret \"$name\"';
  }

  @override
  String get couldNotChangePhoto => 'No s’ha pogut canviar la foto';

  @override
  String get shopAddToList => 'Afegeix a la llista';

  @override
  String get shopTypeFood => 'Menjar';

  @override
  String get shopTypeHome => 'Llar/Neteja';

  @override
  String get name => 'Nom';

  @override
  String get product => 'Producte';

  @override
  String get quantity => 'Quantitat';

  @override
  String get unit => 'Unitat';

  @override
  String get cancel => 'Cancel·la';

  @override
  String get add => 'Afegeix';

  @override
  String get nameEmpty => 'El nom no pot estar buit.';

  @override
  String get couldNotAdd => 'No s’ha pogut afegir';

  @override
  String get shopPlanAllAtHome => 'Ja tens a casa tot el del pla';

  @override
  String shopAddedFromPlan(int count) {
    return 'Afegits $count productes del pla';
  }

  @override
  String get shopListTitle => 'Llista de la compra';

  @override
  String get shopMainList => 'Llista principal';

  @override
  String get couldNotCreateList => 'No s’ha pogut crear la llista';

  @override
  String get shopRecipesUseStore =>
      'Els productes de la teva llista es cercaran en aquest súper. Les receptes serveixen per a qualsevol.';

  @override
  String get shopStoreSaveError =>
      'No s’ha pogut desar el supermercat. Torna-ho a provar.';

  @override
  String get shopGroupByAisle => 'Agrupa per passadís';

  @override
  String get shopGroupHint => 'Verdures, carn, neteja…';

  @override
  String get shopShowPhotos => 'Mostra fotos dels productes';

  @override
  String get shopShowIcons => 'Mostra dibuixos quan no hi ha foto';

  @override
  String get shopMyLists => 'Les meves llistes';

  @override
  String get categories => 'Categories';

  @override
  String get shopFinish => 'Acaba la compra';

  @override
  String shopFinishCount(int count) {
    return 'Acaba la compra ($count)';
  }

  @override
  String get shopScanTicket => 'Escaneja tiquet';

  @override
  String get shopAllBought => 'Tot al carro';

  @override
  String get shopToBuy => 'Per comprar';

  @override
  String get shopUsual => 'El de sempre';

  @override
  String get shopInCart => 'Al carro';

  @override
  String shopRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trets $count productes',
      one: 'Tret 1 producte',
    );
    return '$_temp0';
  }

  @override
  String get couldNotRemove => 'No s’ha pogut treure';

  @override
  String get undo => 'Desfés';

  @override
  String get couldNotUndo => 'No s’ha pogut desfer';

  @override
  String get shopToCart => 'Al carro';

  @override
  String get shopFromPlan => 'Del pla';

  @override
  String get shopCountIn => 'Comptar en';

  @override
  String get shopCountPack => 'Envasos del súper';

  @override
  String get shopCountPiece => 'Peces';

  @override
  String get shopCountWeight => 'Pes o volum';

  @override
  String get shopPackNotFound =>
      'No trobo l’envàs d’aquest producte al teu súper';

  @override
  String shopPackNeed(String need) {
    return 'per a $need';
  }

  @override
  String get changePhoto => 'Canvia la foto';

  @override
  String get shopEmptyTitle => 'La teva llista és buida';

  @override
  String get shopEmptyHint =>
      'Escriu a dalt el que necessites o porta el del pla.';

  @override
  String get shopFromPlanAction => 'Des del pla';

  @override
  String get shopDoneTitle => 'Compra completada';

  @override
  String get shopDoneHint => 'Ja tens tot el de la llista. Bona feina!';

  @override
  String panUsedInOne(String meal) {
    return 'Tret el que has fet servir a $meal';
  }

  @override
  String panUsedInMany(int count) {
    return 'Tret el que has fet servir en $count menjars del pla';
  }

  @override
  String get view => 'Veure';

  @override
  String get couldNotDelete => 'No s’ha pogut eliminar';

  @override
  String panNoLongerShop(String name) {
    return '$name ja no apareixerà a la compra.';
  }

  @override
  String panBackToShop(String name) {
    return '$name tornarà a aparèixer a la compra.';
  }

  @override
  String panCouldNotMarkOut(String name) {
    return 'No s’ha pogut marcar $name com a esgotat';
  }

  @override
  String panMarkedOut(String name) {
    return 'He marcat $name com a esgotat.';
  }

  @override
  String panOutNotAdded(String name) {
    return '$name s’ha esgotat, però no he pogut afegir-lo a la compra';
  }

  @override
  String panAlreadyInList(String name) {
    return '$name ja és a la teva llista de la compra.';
  }

  @override
  String panAddedToShop(String name) {
    return 'He afegit $name a la compra';
  }

  @override
  String get panAddManual => 'Afegeix a mà';

  @override
  String get panScanBarcode => 'Escaneja codi de barres';

  @override
  String get panFreezeDish => 'Plat cuinat al congelador';

  @override
  String get panFreezeDishHint => 'Tria la recepta i quantes racions';

  @override
  String get panSaveRecipeFirst => 'Primer desa alguna recepta.';

  @override
  String get panWhichDish => 'Quin plat congelaràs?';

  @override
  String get panHowManyServings => 'Quantes racions congeles?';

  @override
  String get panTitle => 'Rebost i nevera';

  @override
  String get panAddTooltip => 'Afegeix al rebost';

  @override
  String get panLoadError => 'No s’ha pogut carregar l’inventari';

  @override
  String get panEmptyTitle => 'El teu rebost és buit';

  @override
  String get panEmptyHint =>
      'Afegeix el que tens a casa o marca la compra i hi arribarà sol.';

  @override
  String get panAddProduct => 'Afegeix producte';

  @override
  String get panWhatToCook => 'Què cuino amb això?';

  @override
  String panReviewTitle(int position, int total) {
    return 'Repàs ràpid · $position de $total';
  }

  @override
  String panReviewAsk(String name) {
    return 'Encara és bo: $name?';
  }

  @override
  String panReviewExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dies',
      one: '1 dia',
    );
    return 'Va caducar fa $_temp0';
  }

  @override
  String get panReviewOk => 'Encara és bo';

  @override
  String get panReviewUsed => 'S’ha acabat';

  @override
  String get panReviewThrown => 'A les escombraries';

  @override
  String get panExpiringHeader => 'Caducats i a punt de caducar';

  @override
  String get panNothingHere => 'Aquí no hi ha res.';

  @override
  String kitchenZone(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'nevera': 'Nevera',
      'congelador': 'Congelador',
      'despensa': 'Rebost',
      'bebidas': 'Begudes',
      'especias': 'Condiments',
      'limpieza': 'Neteja',
      'hogar': 'Diversos',
      'other': '$zone',
    });
    return '$_temp0';
  }

  @override
  String get kitchenReview => 'Revisa';

  @override
  String expiryGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'expired': 'Caducat',
      'week': 'Aquesta setmana',
      'later': 'Més endavant',
      'other': 'Sense data',
    });
    return '$_temp0';
  }

  @override
  String panExpiredAgo(int days) {
    return 'Va caducar fa $days dies';
  }

  @override
  String get panExpiredYesterday => 'Va caducar ahir';

  @override
  String get panExpiresToday => 'Caduca avui';

  @override
  String get panExpiresTomorrow => 'Caduca demà';

  @override
  String panExpiresIn(int days) {
    return 'Caduca d’aquí a $days dies';
  }

  @override
  String panDays(int days) {
    return '$days dies';
  }

  @override
  String get panNotBought => 'No es compra';

  @override
  String get panConsumed => 'Consumit';

  @override
  String get panToShopping => 'A la compra';

  @override
  String panCouldNotAddToShop(String name) {
    return 'No he pogut afegir $name a la compra';
  }

  @override
  String panExpiredDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caducats eliminats',
      one: 'Caducat eliminat',
    );
    return '$_temp0';
  }

  @override
  String get panMyKitchen => 'La meva cuina';

  @override
  String get panUsedHistory => 'El que s’ha gastat';

  @override
  String get panNothingExpired => 'Res de caducat';

  @override
  String panDeleteExpired(int count) {
    return 'Elimina caducats ($count)';
  }

  @override
  String panEmptyZone(String where) {
    return 'Buida $where';
  }

  @override
  String panEmptyAsk(String where) {
    return 'Vols buidar $where?';
  }

  @override
  String panWillDelete(int count) {
    return 'S’eliminaran $count productes.';
  }

  @override
  String get panEmpty => 'Buida';

  @override
  String panDeleted(int count) {
    return '$count productes eliminats';
  }

  @override
  String get edit => 'Edita';

  @override
  String get panShopAgain => 'Torna a afegir a la compra';

  @override
  String get panDontShop => 'No afegir a la compra';

  @override
  String get panStapleHint => 'Per a bàsics que sempre tens';

  @override
  String get panWillAddToShop => 'L’afegiré a la compra';

  @override
  String get delete => 'Elimina';

  @override
  String panDeleteAsk(String name) {
    return 'Vols eliminar $name?';
  }

  @override
  String panConsumedOn(String name, String day) {
    return '$name, consumit $day';
  }

  @override
  String get todayLower => 'avui';

  @override
  String get yesterdayLower => 'ahir';

  @override
  String panOnDate(int day, int month) {
    return 'el $day/$month';
  }

  @override
  String get panWhen => 'Quan?';

  @override
  String get today => 'Avui';

  @override
  String get yesterday => 'Ahir';

  @override
  String get panOtherDay => 'Un altre dia';

  @override
  String get panWhichDay => 'Quin dia?';

  @override
  String get panHowMany => 'Quants?';

  @override
  String panAll(String qty) {
    return 'Tot ($qty)';
  }

  @override
  String get couldNotLoad => 'No s’ha pogut carregar';

  @override
  String get panNothingYet => 'Encara no hi ha res.';

  @override
  String get panWhenCooking => 'En cuinar';

  @override
  String get planHowLong => 'Per a quant de temps?';

  @override
  String get thisWeek => 'Aquesta setmana';

  @override
  String planWeeks(int count) {
    return '$count setmanes';
  }

  @override
  String get planMonth4 => 'Un mes (4 setmanes)';

  @override
  String get planPickDates => 'Tria dates';

  @override
  String get planDates => 'Dates del pla';

  @override
  String get planMaxTwoMonths => 'Com a màxim dos mesos d’una vegada.';

  @override
  String planCostEstimate(String amount) {
    return 'Aquest pla et costarà uns $amount en ingredients.';
  }

  @override
  String get planReadyAllHome =>
      'Pla llest. Ja tens a casa tot el que necessites';

  @override
  String planListReady(int count) {
    return 'Pla llest. Llista de la compra amb $count productes';
  }

  @override
  String get planBackInPlan => 'Torna a ser al pla';

  @override
  String planEntryTitle(String meal, String recipe) {
    return '$meal · $recipe';
  }

  @override
  String get planNoRecipe => 'Sense recepta';

  @override
  String get planChangeRecipe => 'Canvia la recepta';

  @override
  String get planWhoEats => 'Qui menja';

  @override
  String get planMarkHome => 'Marca a casa';

  @override
  String get planMarkOut => 'Marca com a fora';

  @override
  String get planStopRepeat => 'Deixa de repetir';

  @override
  String get planStopRepeatHint => 'Treu les properes vegades';

  @override
  String get planRepeat => 'Repeteix';

  @override
  String get planRepeatHint => 'Cada dia, cada setmana… o per sempre';

  @override
  String get planRemove => 'Treu del pla';

  @override
  String planRepeatTitle(String meal) {
    return 'Repeteix $meal';
  }

  @override
  String get planHowOften => 'Cada quant?';

  @override
  String planEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Cada $days dies',
      one: 'Cada dia',
    );
    return '$_temp0';
  }

  @override
  String planEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Cada $weeks setmanes',
      one: 'Cada setmana',
    );
    return '$_temp0';
  }

  @override
  String get planUntilWhen => 'Fins quan?';

  @override
  String get planForever => 'Per sempre';

  @override
  String planMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesos',
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String get planRepeatDone =>
      'Fet. Ho veuràs al pla les properes setmanes; si un dia ja té una altra cosa, es respecta.';

  @override
  String get planWhoAtHome => 'Qui menja a casa?';

  @override
  String get planCalendarPermission =>
      'Dona permís al calendari als ajustos del mòbil';

  @override
  String get planInFast => 'Cau al dejuni';

  @override
  String get planSettings => 'Ajustos del pla';

  @override
  String get planBatchCook => 'Cuino per tandes';

  @override
  String get planBatchCookHint => 'Dia de compra, de cuina i carmanyoles';

  @override
  String get planAddDish => 'Afegeix un altre plat';

  @override
  String get planAutoDessert => 'Postres automàtiques';

  @override
  String get planAutoDessertHint =>
      'El pla posa unes postres en aquests menjars';

  @override
  String get planBoughtReady => 'Comprat fet';

  @override
  String get planBoughtReadyHint => 'Un preparat del súper, sense cuinar';

  @override
  String get planYourReady => 'Els teus preparats';

  @override
  String get planReadySearch => 'Cerca al súper';

  @override
  String get planReadyEmpty =>
      'Encara no tens preparats de confiança. Cerca’ls al catàleg del súper.';

  @override
  String get planReadyMain => 'Plat';

  @override
  String get planReadyDessert => 'Postres';

  @override
  String get planReadyKcal => 'Calories per ració (opcional)';

  @override
  String get planReadyRemove => 'Treu dels teus preparats';

  @override
  String get planTimes => 'Hores';

  @override
  String get planFasting => 'Dejuni intermitent';

  @override
  String get no => 'No';

  @override
  String planEatWindow(String from, String to) {
    return 'Menges de $from a $to. Es mou amb l’hora del sopar.';
  }

  @override
  String get planCalendar => 'Calendari';

  @override
  String get planToCalendar => 'Passa al calendari';

  @override
  String get planCalendarLinked => 'Calendari connectat';

  @override
  String get planCalendarHint =>
      'Menjars i tasques amb hora, al calendari del mòbil (Google, Outlook…)';

  @override
  String get planCalendarUpdates => 'S’actualitza en obrir el pla';

  @override
  String get remove => 'Treu';

  @override
  String get planPickRecipe => 'Tria una recepta';

  @override
  String get planDayFull => 'Aquest dia ja té tots els menjars.';

  @override
  String get planWhichMeal => 'Quin menjar afegeixes?';

  @override
  String get planTitle => 'Pla setmanal';

  @override
  String get planNoHome => 'No pertanys a cap llar.';

  @override
  String get planMake => 'Fes el pla';

  @override
  String get planRemake => 'Refés el pla';

  @override
  String get planNeedRecipes => 'Afegeix algunes receptes primer';

  @override
  String get planNeedRecipesHint =>
      'El planificador reparteix les teves receptes per la setmana. Desa’n unes quantes a Receptes o comença amb unes de casolanes i et preparo la setmana i la compra.';

  @override
  String get planPrevWeek => 'Setmana anterior';

  @override
  String get planNextWeekLabel => 'La setmana vinent';

  @override
  String get planLastWeek => 'La setmana passada';

  @override
  String get planWeek => 'Setmana';

  @override
  String get planBackToToday => 'Torna a avui';

  @override
  String get planNextWeek => 'Setmana següent';

  @override
  String get planDay => 'Dia';

  @override
  String get planMonthCalendar => 'Calendari del mes';

  @override
  String get planNoPlanYet => 'Encara no hi ha pla per a aquesta setmana.';

  @override
  String get recipe => 'Recepta';

  @override
  String get planCookMode => 'Mode cuina';

  @override
  String get planCookWeek => 'Cuina la setmana d’una vegada';

  @override
  String get planBatch => 'Cuina per lots';

  @override
  String planCookDays(int days, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dies de cuina',
      one: '1 dia de cuina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: '$recipes receptes',
      one: '1 recepta',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get planBatchEmpty =>
      'Amb el pla fet et dic quan comprar, quan cuinar i què va a la nevera o al congelador.';

  @override
  String get planCookedToFreezer => 'Ja cuinat · al congelador';

  @override
  String planFrozen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plats desats al congelador.',
      one: 'Desat al congelador amb la seva foto.',
    );
    return '$_temp0';
  }

  @override
  String get planEnergyLow => 'Poca';

  @override
  String get planEnergyNormal => 'Normal';

  @override
  String get planEnergyHigh => 'Molta';

  @override
  String get planEnergyHint =>
      'Amb \"poca\" el pla tria receptes ràpides i tira del congelador i dels teus preparats.';

  @override
  String get planHowMuchCook => 'Quant cuinar';

  @override
  String planServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count racions',
      one: '1 ració',
    );
    return '$_temp0';
  }

  @override
  String get close => 'Tanca';

  @override
  String get planSearchRecipe => 'Cerca recepta...';

  @override
  String get planNoMatch => 'Cap recepta coincideix.';

  @override
  String get diaDeleteError => 'No s’ha pogut esborrar el menjar.';

  @override
  String get diaManual => 'A mà';

  @override
  String get diaManualHint => 'Escriu el nom i les calories';

  @override
  String get diaFromRecipe => 'Des d’una recepta';

  @override
  String get diaFromRecipeHint => 'Registra una recepta teva com a menjar';

  @override
  String get diaWithPhoto => 'Amb una foto';

  @override
  String get diaWithPhotoHint => 'Fes una foto al plat i calculem les calories';

  @override
  String get diaAddManual => 'Afegeix a mà';

  @override
  String get diaKcalField => 'Calories (kcal)';

  @override
  String get diaMealTypeOptional => 'Tipus de menjar (opcional)';

  @override
  String get diaNoType => 'Sense tipus';

  @override
  String get diaProteinG => 'Proteïna (g)';

  @override
  String get diaCarbsG => 'Carbohidrats (g)';

  @override
  String get diaFatG => 'Greix (g)';

  @override
  String get diaNeedNameKcal => 'Posa almenys un nom i les calories.';

  @override
  String get diaSaveError => 'No s’ha pogut desar el menjar.';

  @override
  String get diaRecipesLoadError => 'No s’han pogut carregar les receptes.';

  @override
  String get diaNoRecipes => 'Encara no tens receptes per registrar.';

  @override
  String diaKcalPerServing(int kcal) {
    return '$kcal kcal per ració';
  }

  @override
  String get diaNoKcal => 'Sense calories registrades';

  @override
  String get diaServings => 'Racions';

  @override
  String get diaServingsError => 'Posa un nombre de racions més gran que 0.';

  @override
  String get diaLog => 'Registra';

  @override
  String get diaRecipeLogError => 'No s’ha pogut registrar la recepta.';

  @override
  String get diaTitle => 'El meu diari';

  @override
  String get diaAddMeal => 'Afegeix menjar';

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Següent';

  @override
  String get diaDayCalories => 'Calories del dia';

  @override
  String diaOfTarget(int kcal) {
    return 'de $kcal kcal';
  }

  @override
  String get diaNoTarget =>
      'Completa el teu perfil per fixar un objectiu diari de calories i veure quant et queda cada dia.';

  @override
  String get diaCompleteProfile => 'Completa el meu perfil';

  @override
  String get diaOthers => 'Altres';

  @override
  String get diaMeal => 'Menjar';

  @override
  String get diaLast7 => 'Els teus darrers 7 dies';

  @override
  String diaTargetPerDay(int kcal) {
    return 'Objectiu: $kcal kcal al dia';
  }

  @override
  String get diaTarget => 'Objectiu';

  @override
  String get diaTodaySplit => 'Repartiment d’avui';

  @override
  String get diaNoMacros => 'Encara no hi ha macros registrats avui.';

  @override
  String get diaProtein => 'Proteïna';

  @override
  String get diaCarbs => 'Carbohidrats';

  @override
  String get diaFat => 'Greix';

  @override
  String get diaAteThePlan => 'Has menjat el del pla?';

  @override
  String diaAskLine(String day, String meal, String name, int kcal) {
    return '$day, $meal: $name · $kcal kcal';
  }

  @override
  String get yes => 'Sí';

  @override
  String get diaAnswerError => 'No s’ha pogut desar la resposta.';

  @override
  String get diaAskFirst => 'Pregunta’m abans d’apuntar el pla';

  @override
  String get diaAskOn => 'Et preguntem si has menjat cada menjar del pla.';

  @override
  String get diaAskOff =>
      'Els menjars del pla s’apunten sols quan passa la seva hora.';

  @override
  String get diaSettingError => 'No s’ha pogut desar l’ajust.';

  @override
  String get diaEmpty =>
      'Encara no has apuntat res aquest dia.\nAfegeix el teu primer menjar.';

  @override
  String get diaKcalLeft => 'kcal et queden avui';

  @override
  String get diaKcalLeftPast => 'kcal et van quedar';

  @override
  String get diaKcalOver => 'kcal de més';

  @override
  String get diaKcalLogged => 'kcal apuntades';

  @override
  String get diaKcalAverage => 'kcal de mitjana al dia';

  @override
  String get diaEatenToday => 'Avui has menjat';

  @override
  String get diaUsual => 'El de sempre';

  @override
  String get diaFewer => 'Menys racions';

  @override
  String get diaMore => 'Més racions';

  @override
  String get diaLogMeal => 'Apuntar menjar';

  @override
  String diaLogged(String name) {
    return 'Apuntat: $name';
  }

  @override
  String get diaMacrosAverage => 'De mitjana al dia';

  @override
  String get recUnfavorite => 'Treu de preferides';

  @override
  String get recFavorite => 'Marca com a preferida';

  @override
  String get recDelete => 'Elimina la recepta';

  @override
  String get recDeleteAsk => 'Vols eliminar la recepta?';

  @override
  String recRemoveAsk(String name) {
    return 'S’esborrarà \"$name\" i els seus ingredients.';
  }

  @override
  String recDeleted(String name) {
    return '\"$name\" eliminada.';
  }

  @override
  String get recTitle => 'Receptes';

  @override
  String get recNew => 'Nova recepta';

  @override
  String get recLoadError => 'No he pogut carregar les receptes';

  @override
  String get recEmptyTitle => 'Encara no hi ha receptes';

  @override
  String get recEmptyHint => 'Crea la primera o demana idees amb el que tens.';

  @override
  String get recIdeas => 'Idees amb el que tinc';

  @override
  String get recNoResults => 'Sense resultats';

  @override
  String recCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receptes',
      one: '1 recepta',
    );
    return '$_temp0';
  }

  @override
  String get recWhatToCook => 'Què cuino amb el que tinc?';

  @override
  String get recPantryIdeas => 'Idees amb el que hi ha al teu rebost';

  @override
  String get recAll => 'Totes';

  @override
  String get recFavorites => 'Preferides';

  @override
  String get recReadyNow => 'Les pots fer ara';

  @override
  String get recHaveAll => 'Ho tens tot';

  @override
  String get recMissingOne => 'En falta 1';

  @override
  String get recOther => 'Altres';

  @override
  String recSeeAll(int count) {
    return 'Veure les $count';
  }

  @override
  String get recNoFilter =>
      'No hi ha receptes amb aquest filtre.\nProva amb una altra categoria.';

  @override
  String get clear => 'Neteja';

  @override
  String recNoMatch(String query) {
    return 'No hi ha receptes que coincideixin amb\n\"$query\".';
  }

  @override
  String get rdPhoto => 'Foto de la recepta';

  @override
  String get rdAutoPhoto => 'Cerca una altra foto automàtica';

  @override
  String get rdAutoPhotoHint => 'Cerca una imatge nova pel nom';

  @override
  String get rdGallery => 'Tria de la galeria';

  @override
  String get rdAiPhoto => 'Crear foto del plat';

  @override
  String get rdAiPhotoHint =>
      'Crea una foto nova del plat. Gasta 1 foto del mes';

  @override
  String get rdAiPhotoWorking => 'Creant la foto del plat…';

  @override
  String get rdAiPhotoError => 'No s\'ha pogut crear la foto';

  @override
  String get rdNoBetterPhoto => 'No he trobat cap altra foto millor de moment';

  @override
  String get rdRemovePhoto => 'Treu la foto';

  @override
  String get rdRemovePhotoHint => 'Es veurà el dibuix del plat';

  @override
  String get rdUploadError => 'No s’ha pogut pujar la foto';

  @override
  String rdShareText(String title, String code) {
    return 'Et passo la meva recepta de $title a PrezHome. A l’app, ves a Receptes, toca Afegeix recepta i després Amb un codi: $code';
  }

  @override
  String get rdSavedFreezer => 'Desat al congelador.';

  @override
  String get couldNotSave => 'No s’ha pogut desar';

  @override
  String get rdVideoError => 'No s’ha pogut obrir l’enllaç del vídeo';

  @override
  String get rdWatchVideo => 'Veure vídeo';

  @override
  String get share => 'Comparteix';

  @override
  String get rdEdit => 'Edita la recepta';

  @override
  String get rdMinutes => 'Minuts';

  @override
  String get rdKcalServing => 'Kcal/ració';

  @override
  String get rdPerServingShort => 'per ració';

  @override
  String rdServingWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racions',
      one: 'Ració',
    );
    return '$_temp0';
  }

  @override
  String get rdFreezable => 'Congelable';

  @override
  String get rdIngredients => 'Ingredients';

  @override
  String get rdStepsWord => 'Passos';

  @override
  String rdSteps(int count) {
    return 'Passos ($count)';
  }

  @override
  String get rdNutrition => 'Nutrició';

  @override
  String get rdNoIngredients => 'Sense ingredients registrats.';

  @override
  String rdOriginal(String servings) {
    return 'Recepta original: $servings';
  }

  @override
  String rdForHome(String servings) {
    return 'Per a la teva llar avui: $servings';
  }

  @override
  String get rdHaveAll => 'Ho tens tot a casa';

  @override
  String rdHaveSome(int have, int total) {
    return 'Tens $have de $total a casa';
  }

  @override
  String rdMissing(int count) {
    return 'En falten $count';
  }

  @override
  String get rdCook => 'Cuina';

  @override
  String rdAddNToShop(int count) {
    return 'Afegeix $count a la compra';
  }

  @override
  String get rdAtHome => 'A casa';

  @override
  String get rdLacking => 'Falta';

  @override
  String get rdNoSteps =>
      'Aquesta recepta no té passos. Pots afegir-ne editant-la.';

  @override
  String get rdPerServingTitle => 'Per ració';

  @override
  String get rdNoNutrition => 'Sense dades de nutrició.';

  @override
  String rdPerServing(String amount) {
    return '$amount per ració';
  }

  @override
  String rdTotal(String amount) {
    return '≈ $amount en total';
  }

  @override
  String get rdApproxCost =>
      'Cost aproximat. Escaneja tiquets per afinar-lo amb els teus preus reals.';

  @override
  String get rdStartCooking => 'Comença a cuinar';

  @override
  String rdAddedMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afegits $count productes a la compra',
      one: 'Afegit a la llista de la compra',
    );
    return '$_temp0';
  }

  @override
  String get rdNeedProfile =>
      'Completa un perfil nutricional per veure quants grams i calories corresponen a cada persona.';

  @override
  String get rdMember => 'Membre';

  @override
  String get rdAdjustSplit =>
      'Ajusta el repartiment de calories per menjar al perfil per a aquest tipus de recepta.';

  @override
  String get rdByProfile => 'Segons el perfil de cadascú';

  @override
  String get rdByProfileHint =>
      'Quantitat i calories per persona per a aquest menjar.';

  @override
  String get arWriteName => 'Escriu el nom';

  @override
  String get arWriteNameHint => 'Escriu el nom o enganxa una recepta sencera…';

  @override
  String get arGenerate => 'Genera';

  @override
  String get arFilled => 'Recepta emplenada. Revisa-la abans de desar.';

  @override
  String get arFillError => 'No s’ha pogut completar la recepta';

  @override
  String get arImport => 'Importa recepta';

  @override
  String get arPasteRecipe => 'Enganxa la recepta';

  @override
  String get arOpenPost => 'Obre la publicació';

  @override
  String get arInstaHint =>
      'Instagram no deixa llegir aquesta publicació des de fora. Obre-la, copia la descripció i torna: s’enganxa sola.';

  @override
  String get arImportHint =>
      'Enganxa l’enllaç de TikTok, YouTube o una web, o el text de la recepta. A Instagram copia la descripció de la publicació i enganxa-la aquí.';

  @override
  String get arLinkOrText => 'Enllaç o text de la recepta';

  @override
  String get arRecipeText => 'Text de la recepta';

  @override
  String get paste => 'Enganxa';

  @override
  String get arImportBtn => 'Importa';

  @override
  String get arNeedLink => 'Enganxa un enllaç o el text complet de la recepta.';

  @override
  String get arImported => 'Recepta importada. Revisa-la abans de desar.';

  @override
  String get arImportLinkError =>
      'No he pogut importar la recepta d’aquest enllaç';

  @override
  String get arImportError => 'No s’ha pogut importar';

  @override
  String get arPickMealType => 'Tria almenys un tipus de menjar.';

  @override
  String get arVideoNotUrl =>
      'L’enllaç del vídeo no sembla una URL, però el desem igualment.';

  @override
  String get arRecalculated =>
      'Calories i macros recalculats amb els ingredients.';

  @override
  String arPhotoFailed(String error) {
    return 'Recepta desada, però no s’ha pogut pujar la foto: $error';
  }

  @override
  String get arSaveError => 'Error en desar';

  @override
  String get arReadingVideo => 'Llegint la recepta del vídeo…';

  @override
  String get arCompleting => 'Completant la recepta…';

  @override
  String get arAddPhoto => 'Afegeix foto (opcional)';

  @override
  String get arTitleField => 'Títol';

  @override
  String get arTitleRequired => 'Posa-hi un títol';

  @override
  String get arDescription => 'Descripció (opcional)';

  @override
  String get arVideoLink => 'Enllaç de vídeo (opcional)';

  @override
  String get arMealTypes => 'Tipus de menjar (en pots triar diversos)';

  @override
  String get arAuto => 'Auto';

  @override
  String get arServingsHelper => 'Per a quantes és';

  @override
  String get arGramsServing => 'Grams / ració';

  @override
  String get arNutritionTitle => 'Valors nutricionals (per ració)';

  @override
  String get arCooking => 'Cuina';

  @override
  String get arPrepMin => 'Preparació (min)';

  @override
  String get arCookMin => 'Cocció (min)';

  @override
  String get arAppliance => 'Aparell principal';

  @override
  String get arFreezable => 'És congelable';

  @override
  String get arAddIngredient => 'Afegeix ingredient';

  @override
  String get arStepsTitle => 'Passos de preparació';

  @override
  String get arStepsHint => 'Escriu els passos, un per línia…';

  @override
  String get arSaveChanges => 'Desa els canvis';

  @override
  String get arSaveRecipe => 'Desa la recepta';

  @override
  String get arIngredient => 'Ingredient';

  @override
  String get tskWhoDid => 'Qui ha fet la tasca?';

  @override
  String get tskTheHome => 'la llar';

  @override
  String tskPointsFor(int points, String who) {
    return '+$points punts per a $who';
  }

  @override
  String tskPointsForPantry(int points, String who, int count) {
    return '+$points punts per a $who. $count productes al rebost';
  }

  @override
  String tskYou(String name) {
    return '$name (tu)';
  }

  @override
  String get tskThisMember => 'aquest membre';

  @override
  String get tskResetPoints => 'Reinicia punts';

  @override
  String tskResetAsk(String name) {
    return 'Es posaran a 0 els punts de $name. Això no es pot desfer. Segur?';
  }

  @override
  String get tskReset => 'Reinicia';

  @override
  String tskResetDone(String name) {
    return 'Punts de $name reiniciats.';
  }

  @override
  String get tskDeleteTitle => 'Vols eliminar la tasca?';

  @override
  String tskDeleteAsk(String title) {
    return 'S’esborrarà \"$title\".';
  }

  @override
  String tskClaimed(String title) {
    return '\"$title\" és teva';
  }

  @override
  String get tskDone => 'Feta';

  @override
  String get tskToTomorrow => 'Passa a demà';

  @override
  String get tskToNextWeek => 'Passa a la setmana vinent';

  @override
  String get tskTitle => 'Tasques';

  @override
  String get tskEmptyTitle => 'Encara no hi ha tasques';

  @override
  String get tskEmptyHint => 'Afegeix-hi la primera.';

  @override
  String get tskNew => 'Nova tasca';

  @override
  String get tskAnyone => 'Qualsevol';

  @override
  String get tskRotates => 'Per torns';

  @override
  String get tskRotatesHint => 'En fer-la, li toca a la persona següent';

  @override
  String tskTurnOf(String name) {
    return 'Torn de $name';
  }

  @override
  String get tskForToday => 'Per a avui';

  @override
  String get tskUpcoming => 'Propers dies';

  @override
  String get tskPoolEmpty => 'Res a la borsa. Tot té amo.';

  @override
  String get tskSwipeToClaim => 'Llisca cap a l’esquerra per demanar-te-la.';

  @override
  String get tskNothingDone => 'Avui encara no hi ha res fet.';

  @override
  String get tskAll => 'Totes';

  @override
  String get tskMine => 'Meves';

  @override
  String get tskAllDoneToday => 'Avui està tot fet';

  @override
  String get tskNextBelow => 'El següent, a sota.';

  @override
  String get tskNothingLeft => 'No queda res pendent.';

  @override
  String get tskScoreboard => 'Marcador';

  @override
  String get tskPointsPerPerson => 'Punts per persona';

  @override
  String get tskNoPoints => 'Encara no hi ha punts';

  @override
  String get tskNoPointsHint => 'Completa tasques per anar sumant.';

  @override
  String get tskSomeDays => 'Alguns dies';

  @override
  String get tskOnce => 'Una vegada';

  @override
  String get tskNothingToday => 'Res per a avui';

  @override
  String get tskAllDone => 'Tot fet';

  @override
  String tskLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En queden $count',
      one: 'En queda 1',
    );
    return '$_temp0';
  }

  @override
  String tskOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count endarrerides',
      one: '1 endarrerida',
    );
    return '$_temp0';
  }

  @override
  String tskMarkDone(String title) {
    return 'Marca $title com a feta';
  }

  @override
  String tskClaim(String title) {
    return 'Demana’m $title';
  }

  @override
  String get tskOverdue => 'Endarrerida';

  @override
  String tskPts(int points) {
    return '$points pts';
  }

  @override
  String tskView(String view) {
    String _temp0 = intl.Intl.selectLogic(view, {
      'pending': 'Pendents',
      'pool': 'Sense assignar',
      'other': 'Fetes',
    });
    return '$_temp0';
  }

  @override
  String get tskOtherDay => 'Un altre dia';

  @override
  String get tskEdit => 'Edita la tasca';

  @override
  String get tskNameHint => 'Nom de la tasca';

  @override
  String get tskOrTypeAnother => 'O escriu-ne una altra';

  @override
  String get tskWhen => 'Quan';

  @override
  String get tomorrow => 'Demà';

  @override
  String get tskNoDate => 'Sense data';

  @override
  String get tskRepeats => 'Es repeteix';

  @override
  String get tskWho => 'Qui';

  @override
  String get tskMe => 'Jo';

  @override
  String get tskAddPersonHint =>
      'Per assignar-la a algú, afegeix aquesta persona a Llar (encara que no tingui compte).';

  @override
  String get tskDetails => 'Detalls';

  @override
  String get tskNoTime => 'Sense hora';

  @override
  String get tskRemoveTime => 'Treu l’hora';

  @override
  String tskFreeAt(String time) {
    return 'Lliure a les $time';
  }

  @override
  String get tskNotes => 'Notes';

  @override
  String get tskPoints => 'Punts';

  @override
  String get tskAdd => 'Afegeix tasca';

  @override
  String get arcTitle => 'Afegeix recepta';

  @override
  String get arcLinkTitle => 'Enganxa enllaç de vídeo';

  @override
  String get arcLinkSub => 'De TikTok o YouTube, o el text d’Instagram';

  @override
  String get arcNameTitle => 'Escriu el nom';

  @override
  String get arcNameSub => 'Es completa amb ingredients, passos i macros';

  @override
  String get arcIdeasTitle => 'Idees per a tu';

  @override
  String get arcIdeasSub => 'Segons el teu súper, objectiu i pressupost';

  @override
  String get arcManualTitle => 'A mà';

  @override
  String get arcManualSub => 'Omple tu cada camp';

  @override
  String get arcCodeTitle => 'Amb un codi';

  @override
  String get arcCodeSub => 'Desa una recepta que t’han compartit';

  @override
  String get arcCodeDialog => 'Codi de la recepta';

  @override
  String get search => 'Cerca';

  @override
  String get arcNoCode => 'No hi ha cap recepta amb aquest codi';

  @override
  String arcIngredientsAsk(int count) {
    return '$count ingredients. La deses a les teves receptes?';
  }

  @override
  String get arcSaved => 'Recepta desada';

  @override
  String get nutLoadError => 'Error en carregar el perfil';

  @override
  String get nutSaved => 'Perfil desat';

  @override
  String get nutSaveError => 'Error en desar';

  @override
  String get nutBirthDate => 'Data de naixement';

  @override
  String get nutTitle => 'El meu perfil nutricional';

  @override
  String get nutDiary => 'Diari de calories';

  @override
  String get nutWizard => 'Configura pas a pas';

  @override
  String get nutWizardSub =>
      'Un assistent et fa unes preguntes i calcula el teu objectiu.';

  @override
  String get nutHowCook => 'Com cuines?';

  @override
  String get nutDaily => 'Del dia';

  @override
  String get nutDailySub => 'Cuino cada dia';

  @override
  String get nutBatch => 'Cuinar per lots';

  @override
  String get nutBatchSub => 'Cuino d’una vegada per a diversos dies';

  @override
  String get nutAmounts => 'Quantitats';

  @override
  String get nutPractical => 'Pràctiques';

  @override
  String get nutPracticalSub => 'Formats de súper';

  @override
  String get nutExact => 'Exactes';

  @override
  String get nutExactSub => 'Al gram';

  @override
  String get nutSex => 'Sexe';

  @override
  String get nutFemale => 'Dona';

  @override
  String get nutMale => 'Home';

  @override
  String get nutSelect => 'Selecciona…';

  @override
  String nutAge(int age) {
    return '($age anys)';
  }

  @override
  String get nutHeight => 'Alçada (cm)';

  @override
  String get nutWeight => 'Pes (kg)';

  @override
  String get nutActivityLevel => 'Nivell d’activitat';

  @override
  String get nutGoalLabel => 'Objectiu';

  @override
  String nutActivity(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'sedentary': 'Sedentari (poc o gens d’exercici)',
      'light': 'Lleuger (1-3 dies/setmana)',
      'moderate': 'Moderat (3-5 dies/setmana)',
      'active': 'Actiu (6-7 dies/setmana)',
      'other': 'Molt actiu (exercici intens o feina física)',
    });
    return '$_temp0';
  }

  @override
  String nutGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Perdre pes',
      'gain': 'Guanyar pes',
      'other': 'Mantenir el pes',
    });
    return '$_temp0';
  }

  @override
  String get nutSplit => 'Repartiment de calories per menjar';

  @override
  String nutTotal(int pct) {
    return 'Total: $pct%';
  }

  @override
  String get nutSplitHint =>
      'Posa 0% als menjars que no fas. La suma hauria de ser 100%.';

  @override
  String get nutAtHome => 'Menjars a casa';

  @override
  String get nutAtHomeHint =>
      'Marca els dies que fas cada menjar a casa. Si menges fora (p. ex. a la feina), desmarca aquell dia i no es comptarà.';

  @override
  String get nutShare => 'Comparteix el meu perfil amb la llar';

  @override
  String get nutShareSub => 'Si està desactivat, el teu perfil és privat.';

  @override
  String get nutSave => 'Desa el perfil';

  @override
  String get nutIncomplete =>
      'Completa sexe, data de naixement, alçada i pes per calcular les teves calories i macros diaris.';

  @override
  String get nutDailyTarget => 'El teu objectiu diari (aprox.)';

  @override
  String nutKcalDay(int kcal) {
    return '$kcal kcal / dia';
  }

  @override
  String nutPerMeal(int kcal, int meals) {
    return '≈ $kcal kcal per menjar ($meals menjars)';
  }

  @override
  String get ecoBudgetTitle => 'Pressupost mensual';

  @override
  String ecoAmount(String symbol) {
    return 'Import ($symbol)';
  }

  @override
  String get ecoDeleteTicket => 'Vols eliminar el tiquet?';

  @override
  String get ecoDeleteTicketSub => 'Deixarà de comptar a les teves despeses.';

  @override
  String ecoRedeemed(String title) {
    return 'Has bescanviat \"$title\"';
  }

  @override
  String get ecoRedeemFail =>
      'No s’ha pogut bescanviar. Potser et falta saldo.';

  @override
  String get ecoNewReward => 'Nova recompensa';

  @override
  String get ecoRewardTitle => 'Títol';

  @override
  String get ecoRewardDesc => 'Descripció (opcional)';

  @override
  String get ecoRewardCost => 'Cost en punts';

  @override
  String get ecoTitle => 'Despeses i tiquets';

  @override
  String get ecoStats => 'Estadístiques de la compra';

  @override
  String get ecoScan => 'Escaneja tiquet';

  @override
  String ecoTicketsOf(String month) {
    return 'Tiquets de $month';
  }

  @override
  String get ecoPointsBalance => 'Balança de punts';

  @override
  String get ecoPointsBalanceSub =>
      'Saldo de cada membre per bescanviar recompenses.';

  @override
  String get ecoNoPoints => 'Encara no hi ha punts per repartir';

  @override
  String get ecoNoPointsSub =>
      'Completeu tasques de la llar per omplir la balança.';

  @override
  String get ecoRewards => 'Recompenses';

  @override
  String ecoBalance(int points) {
    return 'El teu saldo: $points pts';
  }

  @override
  String get ecoRedeem => 'Bescanvia';

  @override
  String get ecoNoRewards => 'Encara no hi ha recompenses';

  @override
  String get ecoNoRewardsSub =>
      'Crea la primera amb el botó \"Nova recompensa\".';

  @override
  String get ecoTotalSpent => 'Despesa total registrada';

  @override
  String ecoTicketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiquets en total',
      one: '1 tiquet en total',
    );
    return '$_temp0';
  }

  @override
  String get ecoThisMonth => 'Aquest mes';

  @override
  String ecoBudget(String amount) {
    return 'Pressupost: $amount';
  }

  @override
  String get ecoSetBudget => 'Fixa el pressupost';

  @override
  String ecoOver(String amount) {
    return 'T’has passat $amount del pressupost';
  }

  @override
  String ecoLeft(String amount) {
    return 'Et queden $amount';
  }

  @override
  String get ecoLastMonths => 'Despesa dels darrers mesos';

  @override
  String ecoBudgetPerMonth(String amount) {
    return 'Pressupost: $amount al mes';
  }

  @override
  String get ecoBudgetShort => 'Pressupost';

  @override
  String get ecoNoTrend =>
      'Encara no hi ha despesa registrada els darrers mesos.\nQuan escanegis tiquets hi veuràs la teva tendència.';

  @override
  String get ecoTicket => 'Tiquet';

  @override
  String get ecoNoTickets =>
      'Encara no hi ha tiquets aquest mes.\nEscaneja el primer.';

  @override
  String get stOthers => 'Altres';

  @override
  String get stNoCategory => 'Sense categoria';

  @override
  String get stThisWeek => 'Aquesta';

  @override
  String get stTitle => 'Les teves dades';

  @override
  String get stSpendByMonth => 'Despesa per mes';

  @override
  String get stForecastFooter => 'En clar, el que falta per a la previsió';

  @override
  String get stNoSpend =>
      'Escaneja un tiquet i veuràs la teva despesa mes a mes.';

  @override
  String get stWhereSpend => 'En què gastes aquest mes';

  @override
  String get stNoTicketsMonth => 'Encara no hi ha tiquets aquest mes.';

  @override
  String get stTopProducts => 'El que més compres';

  @override
  String get stTopProductsFooter =>
      'Vegades als teus tiquets dels darrers 3 mesos';

  @override
  String get stTopProductsEmpty => 'Sortirà quan escanegis tiquets.';

  @override
  String get stPantry => 'El teu rebost';

  @override
  String get stMealsHome => 'Menjars a casa';

  @override
  String get stPerWeek => 'Per setmana';

  @override
  String stMealsOut(int count) {
    return 'Per setmana · $count fora de casa';
  }

  @override
  String get stMealsEmpty => 'Planifica menjars i veuràs quants feu a casa.';

  @override
  String get stTasksDone => 'Tasques fetes';

  @override
  String get stTasksFooter => 'Per setmana i qui n’ha fet més aquest mes';

  @override
  String get stTasksEmpty => 'Quan completeu tasques apareixeran aquí.';

  @override
  String get stSoFar => 'Portes aquest mes';

  @override
  String get stForecast => 'Previsió: ';

  @override
  String stMoreThanAvg(int pct) {
    return ', un $pct % més que la teva mitjana';
  }

  @override
  String stLessThanAvg(int pct) {
    return ', un $pct % menys que la teva mitjana';
  }

  @override
  String get stTickets => 'Tiquets';

  @override
  String get stExpired => 'Caducat';

  @override
  String get stExpiringSoon => 'Caduca aviat';

  @override
  String get stFresh => 'Bé';

  @override
  String stOverForecast(String amount) {
    return 'Amb aquest ritme et passaràs $amount del pressupost';
  }

  @override
  String stForecastTip(String amount) {
    return 'Previsió $amount';
  }

  @override
  String get pwPickOption => 'Tria una opció per continuar.';

  @override
  String get pwPickBirth => 'Selecciona la teva data de naixement.';

  @override
  String get pwBadHeight => 'Escriu una alçada vàlida en centímetres.';

  @override
  String get pwBadWeight => 'Escriu un pes vàlid en quilos.';

  @override
  String get pwCompleteStep => 'Completa aquest pas per continuar.';

  @override
  String get pwStart => 'Comença a usar PrezHome';

  @override
  String get pwSeeGoal => 'Veure el meu objectiu';

  @override
  String get pwFinish => 'Acaba';

  @override
  String get pwIntroTitle => 'Anem a conèixer-te';

  @override
  String get pwIntroSub =>
      'Unes preguntes ràpides per adaptar PrezHome a tu. Ho pots canviar quan vulguis.';

  @override
  String get pwTrackKcal => 'Vull portar el compte de calories';

  @override
  String get pwTrackKcalSub =>
      'Els menjars del pla s’apunten sols quan passen.';

  @override
  String get pwOnlyHome => 'Només organitzar la casa';

  @override
  String get pwOnlyHomeSub => 'Sense pes ni mesures.';

  @override
  String get pwSex => 'El teu sexe';

  @override
  String get pwSexSub =>
      'Ho fem servir per calcular el teu metabolisme amb més precisió.';

  @override
  String get pwPickDate => 'Selecciona data';

  @override
  String get pwBirthTitle => 'Quan vas néixer?';

  @override
  String get pwBirthSub => 'L’edat ens ajuda a afinar el càlcul de calories.';

  @override
  String pwAgeYears(int age) {
    return '$age anys';
  }

  @override
  String get pwHeightTitle => 'Quant fas d’alçada?';

  @override
  String get pwHeightSub => 'Indica la teva alçada en centímetres.';

  @override
  String get pwWeightTitle => 'Quant peses?';

  @override
  String get pwWeightSub => 'Indica el teu pes actual en quilos.';

  @override
  String get pwActivityTitle => 'El teu nivell d’activitat';

  @override
  String get pwActivitySub =>
      'Tria l’opció que millor descrigui la teva setmana.';

  @override
  String get pwGoalTitle => 'Quin és el teu objectiu?';

  @override
  String get pwGoalSub =>
      'Ajustarem les teves calories segons el que vulguis aconseguir.';

  @override
  String pwGoalDesc(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Dèficit suau per baixar de pes a poc a poc.',
      'gain': 'Superàvit suau per guanyar massa de manera sana.',
      'other': 'Mantenir el teu pes actual i sentir-te bé.',
    });
    return '$_temp0';
  }

  @override
  String get pwDietTitle => 'Com t’alimentes?';

  @override
  String get pwDietSub => 'Les receptes s’adaptaran a la teva dieta.';

  @override
  String pwDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegetariana': 'Vegetariana',
      'vegana': 'Vegana',
      'pescetariana': 'Pescetariana',
      'baja_carbo': 'Baixa en carbohidrats',
      'sin_gluten': 'Sense gluten',
      'other': 'De tot',
    });
    return '$_temp0';
  }

  @override
  String get pwAllergiesTitle => 'Al·lèrgies o intoleràncies';

  @override
  String get pwOptional => 'Opcional.';

  @override
  String pwAllergy(String allergy) {
    String _temp0 = intl.Intl.selectLogic(allergy, {
      'frutossecos': 'fruita seca',
      'lactosa': 'lactosa',
      'gluten': 'gluten (celiaquia)',
      'huevo': 'ou',
      'marisco': 'marisc',
      'soja': 'soja',
      'other': 'peix',
    });
    return '$_temp0';
  }

  @override
  String get pwCuisinesTitle => 'Què t’agrada menjar?';

  @override
  String get pwCuisinesSub => 'Tria les que vulguis.';

  @override
  String pwCuisine(String cuisine) {
    String _temp0 = intl.Intl.selectLogic(cuisine, {
      'casera': 'Casolana de sempre',
      'mediterranea': 'Mediterrània',
      'ligera': 'Lleugera',
      'rapida': 'Ràpida i senzilla',
      'italiana': 'Italiana',
      'asiatica': 'Asiàtica',
      'mexicana': 'Mexicana',
      'other': 'De tot el món',
    });
    return '$_temp0';
  }

  @override
  String get pwAppliancesTitle => 'Què tens a la cuina?';

  @override
  String get pwAppliancesSub =>
      'El pla només farà servir receptes que puguis fer.';

  @override
  String appliance(String appliance) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Forn',
      'stovetop': 'Paella',
      'pot': 'Olla',
      'airfryer': 'Airfryer',
      'microwave': 'Microones',
      'blender': 'Batedora',
      'other': 'Cap',
    });
    return '$_temp0';
  }

  @override
  String get pwDislikedTitle => 'Ingredients que no t’agraden';

  @override
  String get pwDislikedSub => 'Separats per comes. Opcional.';

  @override
  String get pwDislikedHint => 'ceba, coriandre...';

  @override
  String get pwCookTimeTitle => 'Quant de temps vols cuinar?';

  @override
  String get pwCookTimeSub =>
      'Així ajusto les receptes al teu ritme. Pots deixar-ho sense triar.';

  @override
  String pwCookTime(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Ràpid (menys de 20 min)',
      'elaborado': 'Elaborat (m’agrada cuinar)',
      'other': 'Normal',
    });
    return '$_temp0';
  }

  @override
  String pwCookTimeDesc(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Plats resolts en poc temps.',
      'elaborado': 'Gaudeixo cuinant amb calma.',
      'other': 'Un equilibri entre ràpid i elaborat.',
    });
    return '$_temp0';
  }

  @override
  String get pwCookStyleTitle => 'Com prefereixes cuinar?';

  @override
  String get pwChangeAnytime => 'Ho pots canviar quan vulguis.';

  @override
  String cookStyle(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Per lots',
      'mixed': 'Mixt',
      'other': 'Diari',
    });
    return '$_temp0';
  }

  @override
  String cookStyleSub(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Cuino per tandes per a diversos dies',
      'mixed': 'Combino tandes i cuina del dia',
      'other': 'Cuino cada dia el que toca al moment',
    });
    return '$_temp0';
  }

  @override
  String get pwModulesTitle => 'Què vols activar?';

  @override
  String get pwModulesSub => 'El que apaguis no es mostrarà.';

  @override
  String homeModule(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Mode punts',
      'tasks': 'Tasques',
      'other': 'Cuina per lots',
    });
    return '$_temp0';
  }

  @override
  String homeModuleDesc(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Guanya punts i recompenses per les teves tasques.',
      'tasks': 'Organitza les tasques de la llar.',
      'other': 'Cuina per tandes i planifica preparacions.',
    });
    return '$_temp0';
  }

  @override
  String get pwAllSet => 'Tot a punt';

  @override
  String get pwAllSetSub =>
      'Receptes, pla i compra s’adapten al que has explicat.';

  @override
  String get pwDailyGoal => 'El teu objectiu diari';

  @override
  String get pwKcalDay => 'kcal / dia';

  @override
  String get pwEstimate =>
      'És una estimació per començar. Els menjars del pla s’apuntaran sols al teu diari quan passin.';

  @override
  String get phCantAnalyze => 'No s’ha pogut analitzar el menjar';

  @override
  String phAnalyzeError(String error) {
    return 'Error en analitzar la foto: $error';
  }

  @override
  String get phAnalyzeFail => 'Error en analitzar la foto';

  @override
  String get phAddOne => 'Afegeix almenys un aliment amb nom.';

  @override
  String get phTitle => 'Registra amb foto';

  @override
  String get phLooking => 'Mirant el plat…';

  @override
  String get phStartTitle => 'Fes una foto al teu plat';

  @override
  String get phStartSub =>
      'Calculem els aliments i les seves calories. Ho podràs corregir abans de desar.';

  @override
  String get takePhoto => 'Fes una foto';

  @override
  String get phReview => 'Revisa i corregeix el que s’ha detectat';

  @override
  String get phApprox => 'Les calories són aproximades.';

  @override
  String get phMealType => 'Tipus de menjar (opcional)';

  @override
  String get phNoType => 'Sense tipus';

  @override
  String get day => 'Dia';

  @override
  String get phNothing => 'No s’ha reconegut cap aliment. Afegeix-los a mà.';

  @override
  String phFoods(int count) {
    return 'Aliments ($count)';
  }

  @override
  String get phAddFood => 'Afegeix aliment';

  @override
  String get phFood => 'Aliment';

  @override
  String get phGrams => 'g (aprox)';

  @override
  String get phP => 'P (g)';

  @override
  String get phC => 'C (g)';

  @override
  String get phF => 'G (g)';

  @override
  String get total => 'Total';

  @override
  String kcalAmount(int kcal) {
    return '$kcal kcal';
  }

  @override
  String get phSave => 'Desa al diari';

  @override
  String get stkOpenError => 'No s’ha pogut obrir el tiquet';

  @override
  String get stkReadError => 'No s’ha pogut llegir el tiquet';

  @override
  String get stkSlow =>
      'El tiquet triga massa. Prova-ho una altra vegada o amb una foto més nítida.';

  @override
  String get stkScanError => 'Error en escanejar';

  @override
  String get stkPantryError =>
      'El tiquet s’ha desat, però no s’ha pogut actualitzar el rebost';

  @override
  String stkCrossed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productes marcats a la llista',
      one: '1 producte marcat a la llista',
    );
    return '$_temp0';
  }

  @override
  String get stkEdit => 'Edita el tiquet';

  @override
  String get stkReading => 'Llegint el tiquet…';

  @override
  String get stkStartTitle => 'Escaneja el tiquet de la compra';

  @override
  String get stkStartSub =>
      'Traiem els productes i els preus. Ho podràs revisar després.';

  @override
  String get stkReview => 'Revisa i corregeix el que calgui';

  @override
  String get stkRemember =>
      'Les teves correccions es recordaran per a la propera vegada.';

  @override
  String get stkStore => 'Botiga';

  @override
  String get date => 'Data';

  @override
  String get stkAddPantry => 'Afegeix al rebost';

  @override
  String get stkAddPantrySub => 'Cada producte va a la seva zona';

  @override
  String stkProducts(int count) {
    return 'Productes ($count)';
  }

  @override
  String stkRaw(String name) {
    return 'Tiquet: \"$name\"';
  }

  @override
  String get category => 'Categoria';

  @override
  String get stkQty => 'Quant.';

  @override
  String get stkSave => 'Desa el tiquet';

  @override
  String foodCategory(String cat) {
    String _temp0 = intl.Intl.selectLogic(cat, {
      'verdura': 'Verdures',
      'fruta': 'Fruites',
      'carne': 'Carn',
      'pescado': 'Peix',
      'lacteos': 'Làctics',
      'preparados': 'Plats preparats',
      'panaderia': 'Fleca',
      'cereales': 'Pasta, arròs i llegums',
      'conservas': 'Conserves',
      'congelados': 'Congelats',
      'dulces': 'Dolços i snacks',
      'bebidas': 'Begudes',
      'especias': 'Espècies i condiments',
      'higiene': 'Higiene',
      'limpieza': 'Neteja',
      'hogar': 'Llar',
      'other': 'Altres',
    });
    return '$_temp0';
  }

  @override
  String get cookMode => 'Mode cuina';

  @override
  String get bpMeanwhile => 'Mentrestant';

  @override
  String bpTapers(String title) {
    return 'Carmanyoles · $title';
  }

  @override
  String get bpBatchCook => 'Cuina per tandes';

  @override
  String get bpStart => 'Comença pas a pas';

  @override
  String bpHeroTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receptes d’una vegada',
      one: '1 recepta d’una vegada',
    );
    return '$_temp0';
  }

  @override
  String bpSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passos',
      one: '1 pas',
    );
    return '$_temp0';
  }

  @override
  String get bpStepsTitle => 'Així anirà la tanda';

  @override
  String get bpCooking => 'Què cuinaràs';

  @override
  String get cmTimer => 'Temporitzador';

  @override
  String cmIngredientsReady(int done, int total) {
    return '$done de $total a punt';
  }

  @override
  String get bpEmpty => 'No hi ha res per cuinar ara mateix';

  @override
  String get bpEmptySub =>
      'Quan tinguis receptes planificades, aquí et prepararé un pla de cuina per fer-ho tot d’una vegada.';

  @override
  String get bpNeed => 'El que necessites';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get ready => 'Llest';

  @override
  String get pause => 'Pausa';

  @override
  String get start => 'Inicia';

  @override
  String get reset => 'Reinicia';

  @override
  String cmStep(int n) {
    return 'Pas $n';
  }

  @override
  String get cmTime => 'Temps';

  @override
  String get cmSeeStep => 'Veure pas';

  @override
  String get ok => 'D’acord';

  @override
  String get cmMicPermission =>
      'Per fer servir la veu, permet el micròfon a Ajustos.';

  @override
  String get ingredients => 'Ingredients';

  @override
  String get cmExit => 'Surt del mode cuina';

  @override
  String get cmHandsFreeOff => 'Treu mans lliures';

  @override
  String get cmHandsFree => 'Mans lliures';

  @override
  String get cmVoiceHint =>
      'Digues «següent», «repeteix», «quanta sal?» o «temporitzador 10 minuts»';

  @override
  String get cmStop => 'Atura';

  @override
  String cmStepOf(int n, int total) {
    return 'Pas $n de $total';
  }

  @override
  String get cmTimerRunning => 'Temporitzador en marxa';

  @override
  String get cmThen => 'Després';

  @override
  String get cmBeforeStart => 'Abans de començar';

  @override
  String get cmPrepTitle => 'Tingues a mà els ingredients';

  @override
  String get cmLetsGo => 'Comença a cuinar';

  @override
  String get cmAllSteps => 'Tots els passos';

  @override
  String get shopSugDue => 'Et toca';

  @override
  String get shopSugOut => 'Et falta a casa';

  @override
  String get shopOutAtHome => 'Esgotat a casa';

  @override
  String get shopGridView => 'Veure en quadrícula';

  @override
  String get shopGridHint => 'Fotos grans, dues per fila';

  @override
  String get shopShowSuggestions => 'Mostra suggeriments';

  @override
  String get shopSuggestionsHint =>
      'El que et toca reposar i el que s’ha acabat a casa';

  @override
  String get shopShowPrices => 'Mostra preus';

  @override
  String shopEveryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Cada $n dies',
      one: 'Cada dia',
    );
    return '$_temp0';
  }

  @override
  String get slNewList => 'Nova llista';

  @override
  String get slMyLists => 'Les meves llistes';

  @override
  String get slActive => 'Activa';

  @override
  String get slNewCat => 'Nova categoria';

  @override
  String get slRenameCat => 'Reanomena categoria';

  @override
  String get slCategories => 'Categories';

  @override
  String get slAddCat => 'Afegeix categoria';

  @override
  String get slNoCats =>
      'Encara no hi ha categories. Afegeix la primera amb el botó de sota.';

  @override
  String get rename => 'Reanomena';

  @override
  String ppDayMeals(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menjars',
      one: '1 menjar',
    );
    return '$day, $_temp0';
  }

  @override
  String ppFastTime(String time) {
    return '$time · Dejuni';
  }

  @override
  String get ppEatOut => '· Fora';

  @override
  String mealAdd(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Afegeix esmorzar',
      'lunch': 'Afegeix dinar',
      'snack': 'Afegeix berenar',
      'dinner': 'Afegeix sopar',
      'dessert': 'Afegeix postres',
      'other': 'Afegeix menjar',
    });
    return '$_temp0';
  }

  @override
  String get ppFromFreezer => 'Del congelador';

  @override
  String ppServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rac.',
      one: '1 ració',
    );
    return '$_temp0';
  }

  @override
  String get ppFresh => 'Acabat de fer';

  @override
  String ppFridge(String days) {
    return 'Nevera · $days';
  }

  @override
  String ppFreezer(String days) {
    return 'Congelador · $days';
  }

  @override
  String get ppTapersAuto => 'Les carmanyoles s’apunten soles a La meva cuina';

  @override
  String drGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Perdre greix',
      'gain': 'Guanyar múscul',
      'protein': 'Alta en proteïna',
      'other': 'Mantenir',
    });
    return '$_temp0';
  }

  @override
  String drDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'veg': 'Vegetariana',
      'vegan': 'Vegana',
      'quick': 'Ràpida',
      'lowcarb': 'Baixa en carbohidrats',
      'other': 'Sense restricció',
    });
    return '$_temp0';
  }

  @override
  String drFreeOf(String allergen) {
    String _temp0 = intl.Intl.selectLogic(allergen, {
      'gluten': 'Sense gluten (celiaquia)',
      'lactosa': 'Sense lactosa',
      'huevo': 'Sense ou',
      'marisco': 'Sense marisc',
      'soja': 'Sense soja',
      'other': 'Sense fruita seca',
    });
    return '$_temp0';
  }

  @override
  String get drAnyType => 'Qualsevol';

  @override
  String get drNoIdeas => 'No s’han rebut idees';

  @override
  String get drSaved => 'Desada a les teves receptes';

  @override
  String get drSearchSuper => 'Cerca supermercat...';

  @override
  String get drNoSuper => 'No trobem aquest súper.';

  @override
  String get drTitlePantry => 'Què cuino amb això?';

  @override
  String get drTitle => 'Idees personalitzades';

  @override
  String get drNewIdeas => 'Idees noves';

  @override
  String get drWithPantry => 'Amb el que tinc';

  @override
  String get drPantryLoading => 'Mirant el teu rebost…';

  @override
  String get drPantryEmpty =>
      'El teu rebost és buit: afegeix el que tens a casa per rebre idees amb això.';

  @override
  String drPantryUse(int count) {
    return 'Farem servir $count aliments del teu rebost, començant pel que caduca abans.';
  }

  @override
  String get drCraving => 'Què et ve de gust?';

  @override
  String get drSupers => 'Supermercats';

  @override
  String get drSupersHint =>
      'Opcional. Si no en tries cap, les receptes valen per a qualsevol súper.';

  @override
  String get drGoalTitle => 'Objectiu';

  @override
  String get drDietTitle => 'Dieta';

  @override
  String drDietLocked(String diet) {
    return 'Fem servir la dieta del teu perfil: $diet';
  }

  @override
  String get drAllergyTitle => 'Intoleràncies i al·lèrgies';

  @override
  String get drAllergyHint => 'Mai sortiran a les receptes.';

  @override
  String get drAppliances => 'Electrodomèstics';

  @override
  String get drMaxCost => 'Cost màxim per ració';

  @override
  String get drMaxCostHint => 'Opcional, p. ex. 2,50';

  @override
  String get drSearching => 'Cercant idees…';

  @override
  String get drSeeIdeas => 'Veure idees';

  @override
  String drAddedToShop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afegits $count productes a la compra',
      one: 'Afegit a la llista de la compra',
    );
    return '$_temp0';
  }

  @override
  String get drAddFail =>
      'No s’ha pogut afegir a la compra. Revisa la connexió i torna-ho a provar.';

  @override
  String drProteinShort(String grams) {
    return 'P: ${grams}g';
  }

  @override
  String get drCostTip =>
      'Orientatiu: preus dels teus tiquets o, si no, preus mitjans de supermercat.';

  @override
  String drPerServing(String price) {
    return '≈ $price/ració';
  }

  @override
  String get drHave => 'Tens:';

  @override
  String get drMissing => 'Et falta:';

  @override
  String get drAddedShort => 'Afegit a la compra';

  @override
  String get drAddMissing => 'Afegeix el que falta';

  @override
  String get drSavedShort => 'Desada';

  @override
  String get drSaveToRecipes => 'Desa a les meves receptes';

  @override
  String taskKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bano': 'Bany',
      'ropa': 'Roba',
      'compra': 'Compra',
      'basura': 'Escombraries',
      'platos': 'Plats',
      'limpieza': 'Neteja',
      'plantas': 'Plantes',
      'cama': 'Llit',
      'mascota': 'Mascota',
      'cocinar': 'Cuinar',
      'pagos': 'Pagaments',
      'mantenimiento': 'Manteniment',
      'other': 'Tasca',
    });
    return '$_temp0';
  }

  @override
  String taskPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'dishes': 'Rentar els plats',
      'vacuum': 'Passar l’aspirador',
      'bathroom': 'Netejar el bany',
      'laundry': 'Posar rentadora',
      'trash': 'Treure les escombraries',
      'shopping': 'Fer la compra',
      'plants': 'Regar les plantes',
      'other': 'Canviar els llençols',
    });
    return '$_temp0';
  }

  @override
  String get recQuick => 'Ràpides';

  @override
  String get recLight => 'Lleugeres';

  @override
  String get recFreezer => 'Congelables';

  @override
  String get recSearchHint => 'Cerca per nom o ingredient';

  @override
  String get recSort => 'Ordena';

  @override
  String get recSortRecent => 'Més noves';

  @override
  String get recSortAz => 'De la A a la Z';

  @override
  String get recSortFastest => 'Més ràpides primer';

  @override
  String get recSortLightest => 'Menys calories primer';

  @override
  String get recClearFilters => 'Treu filtres';

  @override
  String get recMore => 'Més';

  @override
  String get recLess => 'Menys';

  @override
  String get planBusyAware => 'Organitza segons el meu calendari';

  @override
  String get planBusyAwareHint =>
      'Els dies carregats toquen receptes ràpides o del congelador, es cuina el dia més lliure i les tasques sense hora van a un forat. S’aplica en fer el pla.';

  @override
  String get planBusyDay => 'Dia carregat';

  @override
  String get nutAlternate => 'Cada dos dies';

  @override
  String get nutAlternateSub => 'Cuino de més i l’endemà ho menjo com a sobres';

  @override
  String get planHowYouCook => 'Com cuines';

  @override
  String get planModeDaily => 'Cada dia';

  @override
  String get planModeAlternate => 'Cada 2 dies';

  @override
  String get planModeBatch => 'Per lots';

  @override
  String get planLeftoverMeals => 'Què es repeteix l’endemà';

  @override
  String get planLeftover => 'Sobres d’ahir';

  @override
  String get planOldTapersTitle => 'Carmanyoles del pla anterior';

  @override
  String planOldTapersBody(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'queden $count carmanyoles',
      one: 'queda 1 carmanyola',
    );
    return 'A la nevera $_temp0 que el pla nou ja no fa servir: $names. Les treus de La meva cuina?';
  }

  @override
  String get planOldTapersKeep => 'Deixa-les';

  @override
  String get hhCreateError => 'No s’ha pogut crear la llar';

  @override
  String get hhJoinTitle => 'Unir-me a una llar';

  @override
  String get hhInviteCode => 'Codi d’invitació';

  @override
  String get hhJoin => 'Uneix-me';

  @override
  String get hhCodeFormat => 'El codi té 8 lletres i números';

  @override
  String get hhCodeInvalid => 'Codi no vàlid o caducat';

  @override
  String get hhCodeCreateError => 'No s’ha pogut crear el codi';

  @override
  String get hhThisMember => 'aquest membre';

  @override
  String hhRemoveMemberTitle(String name) {
    return 'Vols treure $name de la llar?';
  }

  @override
  String get hhRemoveMemberBody =>
      'Deixarà de veure la compra, el rebost i el pla.';

  @override
  String get hhRemoveError => 'No s’ha pogut treure';

  @override
  String get hhAddGuestTitle => 'Afegeix persona sense compte';

  @override
  String get hhAddGuestBody =>
      'Per a algú de casa que no fa servir l’app. Li podràs assignar tasques i apuntar les que faci.';

  @override
  String get hhAddError => 'No s’ha pogut afegir';

  @override
  String hhRemoveGuestTitle(String name) {
    return 'Vols treure $name?';
  }

  @override
  String get hhRemoveGuestBody =>
      'S’esborraran els seus punts i les seves tasques quedaran sense assignar.';

  @override
  String get hhLeaveTitle => 'Vols sortir de la llar?';

  @override
  String get hhLeaveBody =>
      'Deixaràs de veure les seves dades. Per tornar necessitaràs un codi nou.';

  @override
  String get hhLeave => 'Surt';

  @override
  String get hhLeaveError => 'No s’ha pogut sortir de la llar';

  @override
  String get hhNameTitle => 'Nom de la llar';

  @override
  String get hhRenameError => 'No s’ha pogut reanomenar';

  @override
  String get hhDeleteAccountTitle => 'Vols esborrar el teu compte?';

  @override
  String get hhDeleteAccountBody =>
      'S’esborren el teu compte i les teves dades. Si ets l’única persona de la llar, també tota la llar. No es pot desfer.';

  @override
  String get hhDeleteConfirm => 'Esborra';

  @override
  String get hhDeleteAccountError => 'No s’ha pogut esborrar el compte';

  @override
  String get hhDeleteAccount => 'Esborra el meu compte';

  @override
  String get hhMyHome => 'La meva llar';

  @override
  String get hhSignOut => 'Tanca la sessió';

  @override
  String get hhNoHome => 'Encara no pertanys a cap llar.';

  @override
  String get hhCreateHome => 'Crea una llar nova';

  @override
  String get hhJoinExisting => 'Unir-me a una llar existent';

  @override
  String get hhRename => 'Reanomena la llar';

  @override
  String hhPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Una llar de $count persones.',
      one: 'La teva llar, de moment per a tu.',
    );
    return '$_temp0';
  }

  @override
  String hhMembers(int count) {
    return 'Membres ($count)';
  }

  @override
  String get hhAdmin => 'Administrador';

  @override
  String get hhRemoveFromHome => 'Treu de la llar';

  @override
  String get hhYou => 'Tu';

  @override
  String get hhNoAccount => 'Sense compte';

  @override
  String get hhLeaveHome => 'Surt de la llar';

  @override
  String get hhSettings => 'Llar i ajustos';

  @override
  String get modeTitle => 'Com fas servir PrezHome';

  @override
  String get modeHint => 'Tria què vols veure. Ho pots canviar quan vulguis.';

  @override
  String get modeCustomHint =>
      'Ho has ajustat a la teva manera. Tria un mode per tornar a un d’aquests.';

  @override
  String get modeEssential => 'Essencial';

  @override
  String get modeEssentialSub => 'Compra, rebost i què menjar';

  @override
  String get modeKitchen => 'Cuina';

  @override
  String get modeKitchenSub => 'L’essencial, més cuina per lots i calories';

  @override
  String get modeComplete => 'Complet';

  @override
  String get modeCompleteSub => 'Tot: tasques per torns, punts i cuina';

  @override
  String get hhAppearance => 'Aparença';

  @override
  String get hhPhoneAlerts => 'Avisos al mòbil';

  @override
  String get hhYourData => 'Les teves dades';

  @override
  String get hhYourDataSub => 'Gràfiques de despesa, compra, cuina i tasques';

  @override
  String get hhExpenses => 'Despeses i tiquets';

  @override
  String get hhExpensesSub =>
      'Pressupost, tiquets escanejats i despesa per mes';

  @override
  String get hhYourPlan => 'El teu pla';

  @override
  String get hhYourPlanSub => 'Usos que et queden aquest mes';

  @override
  String get hhNutrition => 'El meu perfil nutricional';

  @override
  String get hhNutritionSub => 'Objectiu de calories, preferències i assistent';

  @override
  String get hhInvite => 'Convida algú';

  @override
  String get hhCreateCode => 'Crea codi';

  @override
  String get hhCopy => 'Copia';

  @override
  String get hhCodeCopied => 'Codi copiat';

  @override
  String hhValidUntil(String date) {
    return 'Val fins al $date';
  }

  @override
  String get hhNewCode => 'Codi nou';

  @override
  String get hhChoose => 'Tria';

  @override
  String get hhSupersHint =>
      'Les receptes s’adaptaran al que hi hagi als teus súpers. És opcional.';

  @override
  String get hhNoSuper => 'Cap supermercat triat.';

  @override
  String get hhCountryError => 'No s’ha pogut canviar el país';

  @override
  String get hhWhereShop => 'On compreu?';

  @override
  String get hhPickMany => 'En pots triar diversos. És opcional.';

  @override
  String get hhSaveError => 'No s’ha pogut desar';

  @override
  String themeMode(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'claro': 'Clar',
      'oscuro': 'Fosc',
      'other': 'Sistema',
    });
    return '$_temp0';
  }

  @override
  String get bcNotFound =>
      'No conec aquest codi. Cerca’l al súper o escriu-lo: la propera vegada el reconeixeré.';

  @override
  String get bcTitle => 'Escaneja codi';

  @override
  String get bcSearching => 'Cercant el producte…';

  @override
  String get bcNoPermission =>
      'Necessito permís per fer servir la càmera i poder escanejar el codi. El pots concedir als ajustos del telèfon.';

  @override
  String get bcCameraError =>
      'No he pogut obrir la càmera per escanejar. Pots afegir el producte a mà des de l’inventari.';

  @override
  String planFeature(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'scan_ticket': 'Escanejar tiquets',
      'recipes': 'Idees i receptes',
      'meal_photo': 'Fotos del plat i la nevera',
      'other': 'Receptes des d’un enllaç',
    });
    return '$_temp0';
  }

  @override
  String puPlanName(String plan) {
    String _temp0 = intl.Intl.selectLogic(plan, {
      'pro': 'Pla Pro',
      'other': 'Pla gratuït',
    });
    return '$_temp0';
  }

  @override
  String get puExplain =>
      'El rebost, la compra, les tasques i el pla no tenen límit. Això és el que et queda aquest mes; es renova el dia 1. Si alguna cosa falla, no compta.';

  @override
  String get puGoPro => 'Passa a Pro';

  @override
  String puLeft(int left, int limit) {
    return 'Et queden $left de $limit';
  }

  @override
  String get psTitle => 'Estadístiques de la compra';

  @override
  String get psMostBought => 'El que més compres';

  @override
  String get psMostSpent => 'En el que més gastes';

  @override
  String get psPriciest => 'Els més cars (per unitat)';

  @override
  String get psHistory => 'El teu historial de compra';

  @override
  String psTotal(String amount) {
    return 'Despesa total registrada: $amount';
  }

  @override
  String get psNoPrices => 'Encara no hi ha prou dades de preus.';

  @override
  String get psEmptyTitle => 'Encara no hi ha estadístiques';

  @override
  String get psEmptyBody =>
      'Escaneja tiquets de la compra i aquí veuràs el que més compres, en què gastes més i els productes més cars.';

  @override
  String get meals => 'Menjars';

  @override
  String get mcNoHome => 'No pertanys a cap llar.';

  @override
  String mcPrep(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'compra': 'Compra',
      'cocina': 'Cuinar',
      'other': 'Treure',
    });
    return '$_temp0';
  }

  @override
  String get mcPlanIt => 'Planifica';

  @override
  String get mcSeeInPlan => 'Veure al pla';

  @override
  String get mcNothing => 'Res planificat aquest dia.';

  @override
  String get tasks => 'Tasques';

  @override
  String proPeriod(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'annual': 'A l’any',
      'sixMonth': 'Cada 6 mesos',
      'threeMonth': 'Cada 3 mesos',
      'twoMonth': 'Cada 2 mesos',
      'monthly': 'Al mes',
      'weekly': 'A la setmana',
      'lifetime': 'Per sempre',
      'other': 'Pro',
    });
    return '$_temp0';
  }

  @override
  String get proAlready => 'Ja tens Pro';

  @override
  String get proMoreUses => 'Més usos cada mes';

  @override
  String get proRestSame =>
      'La resta continua igual: sense límit i per a tota la llar.';

  @override
  String get proFree => 'Gratuït';

  @override
  String get proSoon => 'Pro estarà disponible molt aviat.';

  @override
  String get proNothingToRestore => 'No hi ha compres per restaurar.';

  @override
  String get proRestore => 'Restaura compres';

  @override
  String get proRenews =>
      'Es renova sol. Pots cancel·lar quan vulguis des de la botiga.';

  @override
  String get proTerms => 'Condicions';

  @override
  String get proPrivacy => 'Privadesa';

  @override
  String get aiSaveError => 'Error en desar';

  @override
  String get aiStoreProduct => 'Producte del súper';

  @override
  String get aiRemoveProduct => 'Treu producte';

  @override
  String get aiEditTitle => 'Edita producte';

  @override
  String get aiAddTitle => 'Afegeix a l’inventari';

  @override
  String get aiChangePhoto => 'Canvia la foto';

  @override
  String get aiProductType => 'Tipus de producte';

  @override
  String get aiWhatIsIt => 'Què és?';

  @override
  String aiDishKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'ingredient': 'Ingredient per cuinar',
      'base': 'Base ja preparada',
      'other': 'Plat llest per menjar',
    });
    return '$_temp0';
  }

  @override
  String get aiSearchStore => 'Cerca al súper';

  @override
  String get aiSearchStoreLong => 'Cerca el producte del súper amb foto';

  @override
  String get aiQuickAdd => 'Afegeix els de sempre amb un toc';

  @override
  String get aiLocation => 'Ubicació';

  @override
  String get aiCategory => 'Categoria';

  @override
  String get aiQuantity => 'Quantitat';

  @override
  String get aiUnit => 'Unitat';

  @override
  String get aiServings => 'Racions que representa (opcional)';

  @override
  String get aiFrozenDate => 'Data de congelació';

  @override
  String get aiFrozenOn => 'Congelat el (opcional)';

  @override
  String get aiWillEstimate => 'Calcularem quant aguanta al congelador.';

  @override
  String aiBestBefore(String date) {
    return 'Consumir preferentment abans del $date (aprox.).';
  }

  @override
  String get aiExpiryDate => 'Data de caducitat';

  @override
  String get aiExpires => 'Caduca el';

  @override
  String get aiExpiresApprox => 'Caduca el (aprox.)';

  @override
  String get aiNotToList => 'No afegir a la compra';

  @override
  String get aiStaplesSub => 'Bàsics que sempre tens';

  @override
  String get aiSaveChanges => 'Desa els canvis';

  @override
  String get aiSaveNew => 'Desa a l’inventari';

  @override
  String get kzMyKitchen => 'La meva cuina';

  @override
  String kzSoonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caduquen aviat',
      one: '1 caduca aviat',
    );
    return '$_temp0';
  }

  @override
  String kzExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caducats',
      one: '1 caducat',
    );
    return '$_temp0';
  }

  @override
  String get kzEmpty => 'Buida';

  @override
  String get kzAllGood => 'Al dia';

  @override
  String get phStore => 'Tria producte del súper';

  @override
  String get phCamera => 'Fes una foto';

  @override
  String get phGallery => 'Tria de la galeria';

  @override
  String get phError => 'No s’ha pogut canviar la foto';

  @override
  String get psStoreTitle => 'Productes del súper';

  @override
  String psStoreTitleOf(String store) {
    return 'Productes de $store';
  }

  @override
  String get psHint => 'Llet, iogurt grec, detergent…';

  @override
  String get psTypeHint => 'Escriu un producte i prem cerca.';

  @override
  String get psThrottled =>
      'Massa cerques seguides. Prova-ho d’aquí a un minut.';

  @override
  String get psOffline =>
      'Sense connexió a internet. El pots afegir igualment.';

  @override
  String get psDown =>
      'El cercador de productes no respon ara. Prova-ho d’aquí a una estona o afegeix-lo igualment.';

  @override
  String get psNotInStore => 'No és al súper. El pots afegir igualment.';

  @override
  String psNoResultsIn(String store) {
    return 'Sense resultats a $store. Aquests són d’altres súpers.';
  }

  @override
  String psNotYet(String store) {
    return 'Encara no tenim els productes de $store. Aquests són d’altres súpers.';
  }

  @override
  String get psOffData => 'Dades d’Open Food Facts.';

  @override
  String psMemberPrice(String price) {
    return '$price amb Lidl Plus';
  }

  @override
  String psPriceFrom(String date) {
    return 'des del $date';
  }

  @override
  String psAddAsIs(String q) {
    return 'Afegeix \"$q\" sense triar producte';
  }

  @override
  String get offlineExplain =>
      'La compra i el rebost continuen funcionant; s’enviarà en tornar la connexió.';

  @override
  String get offlineNow => 'Sense connexió ara mateix';

  @override
  String streakMilestone(int days) {
    return '$days dies seguits!';
  }

  @override
  String streakMilestoneSub(int next) {
    return 'Fita aconseguida. Següent: $next dies.';
  }

  @override
  String streakDoneSub(int next) {
    return 'Avui ja compta. Propera fita: $next dies.';
  }

  @override
  String get streakKeepSub =>
      'Marca una tasca o apunta un menjar per continuar.';

  @override
  String get streakStart => 'Comença la teva ratxa';

  @override
  String get streakStartSub => 'Marca una tasca o apunta un menjar avui.';

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dies seguits',
      one: '1 dia seguit',
    );
    return '$_temp0';
  }

  @override
  String get syncSaved => 'Desat. Se sincronitzarà quan torni la connexió.';

  @override
  String get fzTitle => 'Deses racions al congelador?';

  @override
  String get fzSave => 'Desa al congelador';

  @override
  String get notNow => 'Ara no';

  @override
  String get fastIn => 'En dejuni';

  @override
  String get fastCanEat => 'Pots menjar';

  @override
  String fastLeft(String left, String time) {
    return 'Queden $left · Menges a les $time';
  }

  @override
  String fastUntil(String time) {
    return 'Fins a les $time';
  }

  @override
  String get shWeekReady =>
      'La teva setmana és a punt: dinars, sopars i llista de la compra';

  @override
  String get comingSoon => 'Properament';

  @override
  String psSummary(int distinct, int lines) {
    return '$distinct productes diferents · $lines compres';
  }

  @override
  String get errNoConnection =>
      'Sembla que no hi ha connexió. Torna-ho a provar d’aquí a un moment.';

  @override
  String get errBadLogin => 'El correu o la contrasenya no són correctes.';

  @override
  String get errConfirmEmail =>
      'Confirma el teu correu (revisa la safata d’entrada) i torna-ho a provar.';

  @override
  String get errSession =>
      'La teva sessió ha caducat. Torna a iniciar la sessió.';

  @override
  String get errPermission => 'No tens permís per fer això en aquesta llar.';

  @override
  String get errRateLimit =>
      'Massa peticions seguides. Prova-ho d’aquí a una estona.';

  @override
  String get errExists => 'Això ja existeix.';

  @override
  String get errUpload =>
      'No s’ha pogut pujar la imatge. Prova-ho amb una altra de més petita.';

  @override
  String get errGeneric => 'Alguna cosa ha fallat. Torna-ho a provar.';

  @override
  String get errBadQuantity => 'Introdueix una quantitat vàlida.';

  @override
  String get errRecipeComplete => 'No s’ha pogut completar la recepta';

  @override
  String get errRecipeImport =>
      'No he pogut importar la recepta d’aquest enllaç';

  @override
  String get someone => 'Algú';

  @override
  String get reward => 'Recompensa';

  @override
  String remKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tasks': 'Tasques amb hora',
      'notes': 'Apunts amb avís',
      'kitchen': 'Congelador i cuina',
      'expiry': 'Productes que caduquen',
      'other': 'Setmana de la casa',
    });
    return '$_temp0';
  }

  @override
  String remTaskOne(String title) {
    return 'Toca: $title';
  }

  @override
  String remTaskMany(int count) {
    return 'Toquen $count tasques';
  }

  @override
  String get remTaskOneBody => 'Quan l’acabis, marca-la per sumar punts.';

  @override
  String remTaskManyBody(String list) {
    return '$list. Marca-les en acabar per sumar punts.';
  }

  @override
  String remExpiryOne(String name) {
    return 'Demà caduca: $name';
  }

  @override
  String remExpiryMany(int count) {
    return 'Demà caduquen $count productes';
  }

  @override
  String get remExpiryBody =>
      'Cuina avui amb això o congela el que no facis servir.';

  @override
  String remStreakMilestone(int days) {
    return 'Avui arribes a $days dies';
  }

  @override
  String get remStreakMilestoneBody =>
      'Marca una tasca o apunta un menjar i ho celebres.';

  @override
  String remStreakDays(int days) {
    return 'Portes $days dies amb la casa al dia';
  }

  @override
  String get remStreakDaysBody =>
      'Marca una tasca o apunta un menjar per no perdre la ratxa.';

  @override
  String get remHowIsHome => 'Com va la casa avui?';

  @override
  String get remHowIsHomeBody =>
      'Un gest n’hi ha prou per sumar un dia més a la teva ratxa.';

  @override
  String get remStreakAlive => 'La teva ratxa continua viva';

  @override
  String get remStreakAliveBody =>
      'Apunta el que has menjat o marca una tasca abans d’anar a dormir.';

  @override
  String listAnd(String head, String last) {
    return '$head i $last';
  }

  @override
  String listMore(String items, int count) {
    return '$items i $count més';
  }

  @override
  String get planMovedLater => 'El deixo per a un altre moment';

  @override
  String get planTheDish => 'el plat';

  @override
  String planMovedTo(String recipe, String day) {
    return 'Mogut $recipe al $day';
  }

  @override
  String weekday(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'dilluns',
      '2': 'dimarts',
      '3': 'dimecres',
      '4': 'dijous',
      '5': 'divendres',
      '6': 'dissabte',
      'other': 'diumenge',
    });
    return '$_temp0';
  }

  @override
  String weekdayShortName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'dl.',
      '2': 'dt.',
      '3': 'dc.',
      '4': 'dj.',
      '5': 'dv.',
      '6': 'ds.',
      'other': 'dg.',
    });
    return '$_temp0';
  }

  @override
  String get prepShopTitle => 'Fer la compra';

  @override
  String prepShopLine(String day) {
    return 'Per cuinar per tandes el $day';
  }

  @override
  String get prepCookTitle => 'Cuinar per tandes';

  @override
  String get prepAutoTapers =>
      'Les carmanyoles s’apunten soles a La meva cuina';

  @override
  String get prepThawTitle => 'Del congelador a la nevera';

  @override
  String prepThawLine(String recipe, int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count carmanyoles',
      one: '1 carmanyola',
    );
    return '$recipe: $_temp0 per al $day';
  }

  @override
  String get taperFresh => 'acabat de fer';

  @override
  String taperFridge(String days) {
    return 'nevera per al $days';
  }

  @override
  String taperFreezer(String days) {
    return 'congelador per al $days';
  }

  @override
  String stepPrepare(String recipe) {
    return 'Preparar $recipe';
  }

  @override
  String stepUseAppliance(String appliance, String recipes) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Encén el forn',
      'stovetop': 'Encén els fogons',
      'pot': 'Encén l’olla',
      'airfryer': 'Encén la fregidora d’aire',
      'microwave': 'Encén el microones',
      'blender': 'Encén la batedora',
      'other': 'Fes servir $appliance',
    });
    return '$_temp0 per a $recipes';
  }

  @override
  String comidasTab(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'plan': 'Pla',
      'recipes': 'Receptes',
      'other': 'Diari',
    });
    return '$_temp0';
  }

  @override
  String bannerExpiring(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Caduquen aviat',
      one: 'Caduca aviat',
    );
    return '$_temp0';
  }

  @override
  String get bannerIdeas => 'Idees';

  @override
  String get bannerHide => 'Amaga fins demà';

  @override
  String get loading => 'Carregant';

  @override
  String get mascot => 'Mascota';

  @override
  String voiceStep(int n) {
    return 'Pas $n.';
  }

  @override
  String voiceTime(String what) {
    return 'Temps. $what.';
  }

  @override
  String get voiceLastStep => 'És l’últim pas.';

  @override
  String get voiceNoTime => 'Aquest pas no té temps.';

  @override
  String voiceTimer(int minutes) {
    return 'Temporitzador de $minutes minuts.';
  }

  @override
  String get voiceNoTimers => 'No hi ha temporitzadors.';

  @override
  String get voiceStopped => 'Aturat.';

  @override
  String get voiceNoIngredients => 'No hi ha llista d’ingredients.';

  @override
  String unitOne(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'unitat',
      'diente': 'gra',
      'loncha': 'llesca',
      'lata': 'llauna',
      'bote': 'pot',
      'bolsa': 'bossa',
      'comida': 'menjar',
      'cucharada': 'cullerada',
      'cucharadita': 'culleradeta',
      'pizca': 'pessic',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitMany(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'unitats',
      'diente': 'grans',
      'loncha': 'llesques',
      'lata': 'llaunes',
      'bote': 'pots',
      'bolsa': 'bosses',
      'comida': 'menjars',
      'cucharada': 'cullerades',
      'cucharadita': 'culleradetes',
      'pizca': 'pessics',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitShort(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'u.',
      'cucharada': 'cull.',
      'cucharadita': 'cdta.',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitToTaste(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'a_ojo': 'a ull',
      'other': 'al gust',
    });
    return '$_temp0';
  }

  @override
  String aiItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'hogar': 'Llar/Neteja',
      'other': 'Menjar',
    });
    return '$_temp0';
  }

  @override
  String aiKindShort(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'prep': 'Preparat',
      'dish': 'Plat llest',
      'other': 'Ingredient',
    });
    return '$_temp0';
  }

  @override
  String get settingsTitle => 'Ajustos';

  @override
  String get hhSettingsSub => 'Mode d’ús, aparença, avisos i país';

  @override
  String get hhCustomizeHomeSub => 'Targetes i dreceres que veus a Avui';

  @override
  String get tskWeekShare => 'Repartiment de la setmana';

  @override
  String get tskWeekShareEmpty =>
      'Encara ningú ha fet tasques aquesta setmana.';

  @override
  String get tskYourTurn => 'Et toca a tu';

  @override
  String get tskYouShort => 'Tu';

  @override
  String get shopInStore => 'Mode botiga';

  @override
  String shopInStoreAt(String store) {
    return 'Ets a $store';
  }

  @override
  String get planCookNow => 'Toca cuinar';

  @override
  String get planEaten => 'Menjat';

  @override
  String get rdToShopping => 'A la compra';

  @override
  String get rdInList => 'A la llista';

  @override
  String get shopCompare => 'Compara súpers';

  @override
  String get shopCompareTitle => 'On surt més barat?';

  @override
  String get shopCompareCheapest => 'El més barat';

  @override
  String shopCompareFound(int found, int total) {
    return '$found de $total productes';
  }

  @override
  String shopCompareCommon(int count) {
    return 'Comparat amb els $count productes que hi ha a tots';
  }

  @override
  String get shopComparePartial => 'Amb pocs productes';

  @override
  String get shopComparePartialWhy =>
      'La seva web gairebé no publica preus. Escaneja un tiquet d\'allà i hi sortiran els teus.';

  @override
  String get shopCompareFromTickets => 'Preu de tiquets';

  @override
  String get shopCompareSetMain => 'Compra aquí';

  @override
  String get shopCompareIsMain => 'El teu súper';

  @override
  String get shopCompareNote =>
      'Preus del web de cada súper (s’actualitzen cada dilluns) i de tiquets escanejats. A la botiga poden canviar.';

  @override
  String get shopCompareEmpty =>
      'No hem trobat els teus productes en cap súper.';

  @override
  String get shopCompareError => 'No s’ha pogut comparar.';

  @override
  String get shopCompareRetry => 'Torna-ho a provar';

  @override
  String shopCompareMissing(String names) {
    return 'Sense trobar: $names';
  }

  @override
  String get shopCompareOneStore => '1 súper';

  @override
  String get shopCompareTwoStores => 'Repartir en 2';

  @override
  String shopCompareSplitSave(String amount) {
    return 'Estalvies ≈ $amount';
  }

  @override
  String get shopCompareSplitSame => 'Mateix preu repartint o en 1 súper';

  @override
  String shopCompareSplitCombined(String total) {
    return 'Total entre els 2: ≈ $total';
  }

  @override
  String get shopCompareSplitOnlyHere => 'Només aquí';

  @override
  String shopCompareMissingOne(String name) {
    return 'falta $name';
  }

  @override
  String shopCompareMissingMany(int count) {
    return 'en falten $count';
  }

  @override
  String get shopCompareNotHere => 'Sense dades';

  @override
  String get shopCompareNotCounted => 'fora del total';

  @override
  String shopCompareSplitMissing(String names) {
    return 'Es queden en aquesta llista: $names';
  }

  @override
  String get shopCompareSplitBtn => 'Separa en 2 llistes';

  @override
  String shopCompareSplitDone(
    String storeA,
    int countA,
    String storeB,
    int countB,
  ) {
    return 'Llista separada: $storeA ($countA) i $storeB ($countB)';
  }

  @override
  String get shopCompareScopeNearby => 'A prop teu';

  @override
  String get shopCompareScopeMine => 'Els teus súpers';

  @override
  String get shopCompareScopeAll => 'Tots';

  @override
  String get shopCompareLocating => 'Cercant súpers a la teva zona…';

  @override
  String shopCompareNearbyCount(int count) {
    return '$count súpers a la zona';
  }

  @override
  String get shopCompareChangePlace => 'Canvia la zona';

  @override
  String get shopCompareUseGps => 'Fes servir la meva ubicació';

  @override
  String get shopComparePlaceHint => 'Ciutat o codi postal (ex. Barcelona)';

  @override
  String get shopCompareSearch => 'Cerca';

  @override
  String get shopCompareLocationDenied =>
      'Sense accés a la teva ubicació. Escriu una ciutat o codi postal:';

  @override
  String get shopComparePlaceNotFound =>
      'No trobem aquesta zona. Prova amb una altra ciutat o codi postal.';

  @override
  String shopCompareNearbyNoCatalog(String names) {
    return 'També a prop (sense catàleg en línia): $names. Escaneja un tiquet seu per incloure’n els preus.';
  }

  @override
  String shopCompareNearbyEmpty(String place) {
    return 'A $place encara no tenim catàleg amb preus per comparar aquesta llista.';
  }

  @override
  String get shopCompareShowAll => 'Veure tots els súpers';

  @override
  String get hhDetectNearby => 'Detecta per la meva zona';

  @override
  String hhDetectedIn(String place) {
    return 'Trobats a $place';
  }

  @override
  String get tskCatchUp => 'Posar-me al dia';

  @override
  String get tskCatchUpExplain =>
      'Les tasques que es repeteixen salten a la propera vegada i les puntuals passen a avui. No es marquen com a fetes ni sumen punts.';

  @override
  String get tskCaughtUp => 'Llest, estàs al dia';

  @override
  String get captureTitle => 'Apunta';

  @override
  String get captureToShopping => 'Compra';

  @override
  String get captureToPantry => 'A casa';

  @override
  String get captureToTask => 'Tasca';

  @override
  String get captureHintShopping => 'Llet, pa i ous';

  @override
  String get captureHintPantry => 'El que acabes de comprar';

  @override
  String get captureHintTask => 'Trucar al lampista';

  @override
  String get captureSave => 'Apunta';

  @override
  String captureDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apuntats',
      one: 'Apuntat',
    );
    return '$_temp0';
  }

  @override
  String get onbFoodTitle => 'Hi ha alguna cosa que no es pugui menjar a casa?';

  @override
  String get onbFoodHint =>
      'El pla de menjars mai ho proposarà. Ho pots canviar al teu perfil.';

  @override
  String get onbFoodNone => 'Mengem de tot';

  @override
  String get onbFoodAllergies => 'Al·lèrgies o intoleràncies';

  @override
  String get onbFoodDiet => 'Dieta';

  @override
  String get onbFoodVeg => 'Vegetariana';

  @override
  String get onbFoodVegan => 'Vegana';

  @override
  String rdAllergyWarn(String allergen) {
    return 'Porta $allergen i algú a casa no ho pot prendre.';
  }

  @override
  String rdDietWarn(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegana': 'vegana',
      'pescetariana': 'pescetariana',
      'other': 'vegetariana',
    });
    return 'No encaixa amb la dieta de casa ($_temp0).';
  }

  @override
  String remDefrostOne(String name) {
    return 'Treu $name del congelador';
  }

  @override
  String remDefrostMany(int count) {
    return 'Treu $count plats del congelador';
  }

  @override
  String get remDefrostBody =>
      'Deixa’l a la nevera aquesta nit i demà serà a punt.';

  @override
  String get remBatchTomorrow => 'Demà toca cuinar per lots';

  @override
  String remBatchTomorrowBody(int servings) {
    return '$servings racions. Mira si ho tens tot abans d’anar a dormir.';
  }

  @override
  String get shopShareList => 'Envia la llista';

  @override
  String shopShareTitle(String name) {
    return 'Llista de la compra: $name';
  }

  @override
  String get shopShareFooter => 'Feta amb PrezHome';

  @override
  String get shopShareCopied => 'Llista copiada: enganxa-la on vulguis';

  @override
  String get hhSendInvite => 'Envia invitació';

  @override
  String hhInviteMessage(String code) {
    return 'Uneix-te a casa nostra a PrezHome! Així compartim el pla de menjars, la llista de la compra i les tasques.\n\n1. Instal·la PrezHome i crea el teu compte.\n2. Copia aquest missatge i toca \"M’han convidat a una llar\": el codi es posarà sol.\n\nCodi: $code';
  }

  @override
  String homeDefrostTomorrow(String names) {
    return 'Per a demà, treu del congelador: $names';
  }

  @override
  String get homeDefrostTomorrowSub =>
      'A la nevera aquesta nit i demà serà a punt';

  @override
  String homeOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasques endarrerides',
      one: '1 tasca endarrerida',
    );
    return '$_temp0';
  }

  @override
  String get homeOverdueSub =>
      'Les que es repeteixen passen a la propera vegada i les puntuals, a avui';

  @override
  String homeTomorrowTag(String meal) {
    return 'Demà · $meal';
  }

  @override
  String get homeYouHaveAll => 'Ho tens tot a casa';

  @override
  String homePutFor(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'lunch': 'Per dinar avui',
      'other': 'Per sopar avui',
    });
    return '$_temp0';
  }

  @override
  String get homeNextWeekEmpty => 'La setmana vinent és buida';

  @override
  String get homeNextWeekSub =>
      'La preparo amb el que us ha agradat més i et deixo la llista feta.';

  @override
  String get homeNextWeekGo => 'Prepara-la';

  @override
  String get winsTitle => 'El teu mes a casa';

  @override
  String get winsRescued => 'aprofitats abans de caducar';

  @override
  String get winsThrown => 'a les escombraries';

  @override
  String get winsMeals => 'menjars a casa';

  @override
  String get winsTasks => 'tasques fetes';

  @override
  String winsThrownLess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productes menys a les escombraries que el mes passat',
      one: '1 producte menys a les escombraries que el mes passat',
    );
    return '$_temp0';
  }

  @override
  String get winsEmpty =>
      'Quan facis servir el rebost, el pla i les tasques, aquí veuràs el que portes aquest mes.';

  @override
  String get proHeadline => 'Més ajuda per al que més temps et treu';

  @override
  String get proHeadlineSub =>
      'Llegeix més tiquets, treu més receptes d’enllaços i fotos i et proposa més idees cada mes. Una subscripció val per a tota la llar.';

  @override
  String pantryShelf(String shelf) {
    String _temp0 = intl.Intl.selectLogic(shelf, {
      'preparados': 'Plats i preparats',
      'verduraFruta': 'Verdura i fruita',
      'carnePescado': 'Carn i peix',
      'lacteos': 'Làctics i ous',
      'bebidas': 'Begudes',
      'panCereales': 'Pa, pasta i arròs',
      'conservas': 'Conserves',
      'dulces': 'Dolços i picar',
      'otros': 'Altres',
      'other': '$shelf',
    });
    return '$_temp0';
  }

  @override
  String homeDoneOf(int done, int total) {
    return '$done de $total fet';
  }

  @override
  String get shopPackSizeEdit => 'El que porta cada envàs…';

  @override
  String shopPackSizeTitle(String name) {
    return 'Quant porta cada envàs de $name?';
  }

  @override
  String get shopPackSizeHint =>
      'Per exemple, 570 g, o 2 u en una caixa de 2 coulants. La compra comptarà envasos sencers i el rebost només restarà el que gasti cada recepta.';

  @override
  String get shopLeaveStore => 'Surt del mode botiga';

  @override
  String shopAllBoughtAsk(int count) {
    return 'Passar els $count productes al carro?';
  }

  @override
  String get shopAllBoughtAskHint =>
      'Després els deses a casa o escanejes el tiquet.';

  @override
  String get panLevelHalf => 'A mitges';

  @override
  String get panLevelLow => 'S’acaba';

  @override
  String get planShowWeek => 'Veure la setmana';

  @override
  String get planShowDay => 'Veure el dia';

  @override
  String get compraSubList => 'Llista';

  @override
  String get compraSubHome => 'A casa';

  @override
  String get shopSaveToHome => 'Desa a casa';

  @override
  String shopSaveToHomeCount(int count) {
    return 'Desa a casa ($count)';
  }

  @override
  String get stkAlreadyInPantryNotice =>
      'Ja has desat aquesta compra a casa fa poc. Per defecte només desarem els preus per no duplicar.';

  @override
  String get panSearchHint => 'Cerca a casa…';

  @override
  String get panSearchEmpty => 'No trobo res amb aquest nom.';

  @override
  String get panUseSoonTitle => 'Per gastar ja';

  @override
  String get panOpenedBadge => 'Obert';

  @override
  String panPackLabel(String size) {
    return 'Envàs $size';
  }

  @override
  String get panMoveZone => 'Mou de zona';

  @override
  String panMovedTo(String zone) {
    return 'Mogut a $zone';
  }

  @override
  String get panThawToFridge => 'A la nevera';

  @override
  String get captureVoiceTooltip => 'Dicta per veu';

  @override
  String get captureVoiceListening => 'Escoltant…';

  @override
  String get captureBarcode => 'Codi de barres';

  @override
  String get captureTicket => 'Tiquet';

  @override
  String get captureRecipe => 'Recepta';

  @override
  String get captureMeal => 'Què he menjat';

  @override
  String get mealQuickTitle => 'Apuntar què he menjat';

  @override
  String get mealQuickHint => 'Un polvoró, 2 torrades amb oli…';

  @override
  String get mealQuickSave => 'Apuntar';

  @override
  String get mealQuickPhoto => 'Amb una foto';

  @override
  String get mealQuickRepeat => 'El de sempre';

  @override
  String mealQuickDone(String name, String kcal) {
    return 'Apuntat: $name · $kcal kcal';
  }

  @override
  String mealQuickDoneNoKcal(String name) {
    return 'Apuntat: $name. No he pogut calcular les calories; posa-les des del diari.';
  }

  @override
  String get mealQuickError => 'No s\'ha pogut apuntar. Torna-ho a provar.';

  @override
  String get onbCountryLabel => 'País';

  @override
  String get onbPickCountry => 'Tria el teu país';

  @override
  String get onbSummaryTitle => 'Així queda casa teva';

  @override
  String get recFilterReady => 'Amb el que tinc';

  @override
  String recPantryReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receptes a punt per fer',
      one: '1 recepta a punt per fer',
    );
    return '$_temp0';
  }

  @override
  String get rdCookedIt => 'Ja l’he cuinat';

  @override
  String get rdCookedShort => 'Fet';

  @override
  String get pcTitle => 'Bon profit!';

  @override
  String get pcDeductTitle => 'Descomptar d’A casa';

  @override
  String pcDeductSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'S’actualitzaran $count ingredients',
      one: 'S’actualitzarà 1 ingredient',
    );
    return '$_temp0';
  }

  @override
  String get pcNoIngredients => 'No hi ha ingredients per descomptar d’A casa.';

  @override
  String get pcAddFromPantry => 'Afegeix alguna cosa del rebost';

  @override
  String get pcEditHint =>
      'Toca les quantitats si has gastat una altra cosa: l’app ho aprendrà.';

  @override
  String get pcLearnNote =>
      'Fet. La propera vegada que cuinis aquesta recepta ho faré així.';

  @override
  String get pcNotUsed => 'No es toca';

  @override
  String get pcPickTitle => 'Què més has fet servir?';

  @override
  String get pcSearchPantry => 'Cerca al rebost';

  @override
  String pcMoreItems(int count) {
    return 'i $count més';
  }

  @override
  String get pcLeftoversTitle => 'Sobren racions?';

  @override
  String get pcLeftoversHint => 'Desa-les com a plat llest a A casa';

  @override
  String get pcFridgeLabel => 'Nevera (carmanyola)';

  @override
  String get pcFridgeHint => 'Aguanta ~3 dies';

  @override
  String get pcFreezerLabel => 'Congelador';

  @override
  String get pcFreezerGreat => 'Es congela genial';

  @override
  String get pcFreezerHint => 'A punt per a un altre dia';

  @override
  String pcServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count racions',
      one: '1 ració',
      zero: '0',
    );
    return '$_temp0';
  }

  @override
  String get pcConfirm => 'Desa a A casa';

  @override
  String get pcJustClose => 'Llest';

  @override
  String pcSummaryDeducted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredients descomptats',
      one: '1 ingredient descomptat',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFridge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count racions a la nevera',
      one: '1 ració a la nevera',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFreezer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count racions al congelador',
      one: '1 ració al congelador',
    );
    return '$_temp0';
  }

  @override
  String get pcUndone => 'Canvis desfets';

  @override
  String get arImportFromPhoto => 'Puja captura o foto';

  @override
  String get arImportPhotoHint =>
      'Si la recepta només surt al vídeo o en paper, puja una captura.';

  @override
  String get hhPacks => 'Envasos habituals';

  @override
  String get hhPacksSub =>
      'El que porta cada envàs que compres sempre igual: cigrons 570 g, llet 1 L. La compra compta envasos sencers i A casa resta el que gasta cada recepta.';

  @override
  String get packsEmpty =>
      'Encara no hi ha envasos desats. Afegeix els que compres sempre de la mateixa mida.';

  @override
  String get packsAdd => 'Afegeix envàs';

  @override
  String get packsNameHint => 'Producte (p. ex. cigrons)';

  @override
  String get hhLearned => 'El que ha après l’app';

  @override
  String get hhLearnedShort => 'Envasos per súper i el que gastes en cuinar';

  @override
  String get hhLearnedSub =>
      'El que l’app ha après de com compres i cuines. Toca per canviar-ho, o esborra-ho i l’app ho tornarà a calcular sola.';

  @override
  String get learnedWhichStore => 'A quin súper?';

  @override
  String get learnedAnyStore => 'A qualsevol súper';

  @override
  String get learnedCooking => 'En cuinar';

  @override
  String get learnedCookingSub =>
      'El que has corregit a «Descomptar d’A casa». Es fa servir cada cop que cuines aquesta recepta, també en descomptar el pla.';

  @override
  String learnedPerRecipe(String amount) {
    return '$amount per recepta';
  }

  @override
  String get learnedCounting => 'Com ho comptes';

  @override
  String get learnedCountingSub =>
      'El que has triat a «Comptar en» de la llista de la compra.';

  @override
  String get learnedZones => 'On ho deses';

  @override
  String get learnedZonesSub =>
      'Els productes que has canviat de lloc. La propera vegada que entrin a casa aniran allà (les carmanyoles i els plats no compten).';

  @override
  String get learnedExpiry => 'Quant et duren';

  @override
  String get learnedExpirySub =>
      'El que duren els productes quan has corregit la seva data, comptant des que entren a casa.';

  @override
  String learnedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dies',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get learnedEmpty =>
      'Encara no ha après res. Quan canviïs un envàs a la compra o corregeixis el que surt del rebost en cuinar, apareixerà aquí.';

  @override
  String packsForStore(String store) {
    return 'A $store';
  }

  @override
  String get hhPacksShort => 'Cigrons 570 g, llet 1 L…';

  @override
  String get captureToNote => 'Nota';

  @override
  String get captureHintNote => 'El que tinguis al cap';

  @override
  String get inboxTitle => 'Per ordenar';

  @override
  String get inboxHint =>
      'El que has apuntat amb el +. Toca’l per passar-lo a la compra, fer-ne una tasca o que t’avisi.';

  @override
  String get inboxEmptyTitle => 'Res per ordenar';

  @override
  String get inboxEmptyHint =>
      'Apunta qualsevol cosa amb el + i decideix després què és.';

  @override
  String get inboxToShopping => 'A la compra';

  @override
  String get inboxToTask => 'Fes-ne una tasca';

  @override
  String get inboxRemind => 'Avisa’m…';

  @override
  String get inboxDone => 'Ja està (esborra)';

  @override
  String get inboxToShoppingDone => 'Passat a la compra';

  @override
  String get inboxToTaskDone => 'Ja és una tasca';

  @override
  String inboxPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coses per ordenar',
      one: '1 cosa per ordenar',
    );
    return '$_temp0';
  }

  @override
  String get inboxPendingSub => 'El que has apuntat amb el +';

  @override
  String get remNoteBody => 'Ho vas apuntar per a ara.';

  @override
  String planEveryMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Cada $months mesos',
      one: 'Cada mes',
    );
    return '$_temp0';
  }

  @override
  String planEveryYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Cada $years anys',
      one: 'Cada any',
    );
    return '$_temp0';
  }

  @override
  String maintPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'fridge': 'Netejar la nevera',
      'washer': 'Netejar la rentadora',
      'filters': 'Netejar els filtres',
      'oven': 'Netejar el forn',
      'mattress': 'Girar el matalàs',
      'curtains': 'Rentar les cortines',
      'boiler': 'Revisar la caldera',
      'other': 'Passar la ITV',
    });
    return '$_temp0';
  }

  @override
  String get tskMaintTitle => 'Manteniment de la casa';

  @override
  String get tskMaintHint =>
      'El que toca cada pocs mesos. Te’l recordem quan arribi.';

  @override
  String get tskMaintSuggest => 'Afegeix amb un toc';

  @override
  String tskMaintNext(String date) {
    return 'Toca el $date';
  }

  @override
  String get tskMaintAsk => 'Quan ho vas fer per última vegada?';

  @override
  String get tskMaintDueNow => 'Toca ja';

  @override
  String get tskMaintDueNowSub => 'Apareixerà avui a les teves tasques';

  @override
  String get tskMaintRecent => 'Ho vaig fer fa poc';

  @override
  String tskMaintRecentSub(String when) {
    return 'Tornarà el $when';
  }

  @override
  String get tskMaintAdded => 'Afegida a manteniment';

  @override
  String get tskMaintHide => 'Amaga suggeriments';

  @override
  String tskMaintMore(int count) {
    return 'Veure\'n $count més';
  }

  @override
  String get pcDiaryTitle => 'Apunta al meu diari';

  @override
  String pcDiarySub(int kcal) {
    return '1 ració · $kcal kcal, al menjar que toca ara';
  }

  @override
  String get pcDiaryOnly => 'Apunta al meu diari';

  @override
  String get pcSummaryDiary => 'Apuntat al teu diari';

  @override
  String get hhLookTitle => 'Estil';

  @override
  String hhLookName(String look) {
    String _temp0 = intl.Intl.selectLogic(look, {
      'calida': 'Cuina càlida',
      'other': 'Clàssic',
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
      other: '$n racions',
      one: '1 ració',
    );
    return '$_temp0';
  }

  @override
  String get warmCookNow => 'Cuina ara';

  @override
  String get warmSeePlan => 'Veure el pla';

  @override
  String get warmToBuy => 'Per comprar';

  @override
  String get warmUseUp => 'Gasta-ho ja';

  @override
  String get warmTasks => 'Tasques pendents';

  @override
  String warmDoneToday(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fetes avui',
      one: '1 feta avui',
    );
    return '$_temp0';
  }

  @override
  String get warmNothingPlanned => 'Sense pla encara';

  @override
  String get gsTitle => 'Cerca';

  @override
  String get gsHint => 'Receptes, productes, tasques…';

  @override
  String get gsTip =>
      'Cerca a la teva llista, en el que tens a casa, a les teves receptes i a les tasques.';

  @override
  String get gsClear => 'Esborra';

  @override
  String gsSection(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'shopping': 'A la llista',
      'pantry': 'A casa',
      'recipe': 'Receptes',
      'other': 'Tasques',
    });
    return '$_temp0';
  }

  @override
  String gsNothing(String q) {
    return 'No hi ha res amb «$q».';
  }

  @override
  String gsAddToList(String q) {
    return 'Afegeix «$q» a la llista';
  }

  @override
  String gsAdded(String q) {
    return '«$q» és a la llista';
  }

  @override
  String get gsAddFailed => 'No s’ha pogut afegir. Torna-ho a provar.';

  @override
  String get gsBought => 'al carro';

  @override
  String wToBuy(int n) {
    return '$n per comprar';
  }

  @override
  String wTasks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tasques pendents',
      one: '1 tasca pendent',
    );
    return '$_temp0';
  }

  @override
  String get wsTitle => 'La teva setmana a casa';

  @override
  String get wsClose => 'Tanca el resum';

  @override
  String get wsMeals => 'menjars a casa';

  @override
  String get wsSpent => 'en tiquets';

  @override
  String get wsRescued => 'aprofitat a temps';

  @override
  String get wsTasks => 'tasques fetes';

  @override
  String wsThrownLess(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Heu llençat $n coses menys que la setmana passada.',
      one: 'Heu llençat 1 cosa menys que la setmana passada.',
    );
    return '$_temp0';
  }

  @override
  String get wsNothingThrown => 'No s’ha llençat res aquesta setmana.';

  @override
  String wsThrown(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'S’han llençat $n coses.',
      one: 'S’ha llençat 1 cosa.',
    );
    return '$_temp0';
  }

  @override
  String get colTitle => 'La meva col·lecció';

  @override
  String colIntro(int won, int total) {
    return 'Tens $won de $total. Cada setmana de la casa completa (6 de 7 dies al dia) us apropa a una il·lustració nova.';
  }

  @override
  String colWon(int n) {
    return 'Guanyada amb $n setmanes completes';
  }

  @override
  String colLocked(int n, int left) {
    return 'Amb $n setmanes completes. Us en falten $left.';
  }

  @override
  String colDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n setmanes',
      one: '1 setmana',
    );
    return '$_temp0';
  }

  @override
  String get colWonShort => 'Guanyada';

  @override
  String colMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Falten $n setmanes',
      one: 'Falta 1 setmana',
    );
    return '$_temp0';
  }

  @override
  String get wtTitle => 'El teu pes';

  @override
  String get wtEmpty => 'Apunta’l de tant en tant i veuràs com canvia.';

  @override
  String wtChange(String kg) {
    return '$kg kg en un mes';
  }

  @override
  String get wtAdd => 'Apunta';

  @override
  String get wtDialogTitle => 'El teu pes d’avui';

  @override
  String get wtInvalid => 'Escriu un pes entre 20 i 400 kg';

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
      'Calories d’una ració del que has planificat, davant del teu objectiu diari';

  @override
  String get sxTitle => 'Despeses compartides';

  @override
  String get sxTile => 'Despeses compartides';

  @override
  String get sxTileSub => 'Qui ha pagat què i qui deu a qui';

  @override
  String get sxYou => 'Tu';

  @override
  String get sxAdd => 'Afegeix despesa';

  @override
  String get sxEmpty =>
      'Apunta aquí el que paga cadascú per a la casa i l’app us diu com quedar en pau.';

  @override
  String get sxPending => 'Sense saldar';

  @override
  String get sxEven => 'Esteu en pau';

  @override
  String get sxToSettle => 'Per quedar en pau';

  @override
  String sxTotal(String total, int n) {
    return '$total entre $n persones, a parts iguals';
  }

  @override
  String sxOwes(String from, String amount, String to) {
    return '$from li dona $amount a $to';
  }

  @override
  String get sxSettle => 'Salda comptes';

  @override
  String get sxSettleTitle => 'Saldar comptes?';

  @override
  String get sxSettleBody =>
      'Feu els pagaments de dalt. Totes les despeses pendents quedaran com a saldades.';

  @override
  String sxPaidBy(String name, String date) {
    return 'Va pagar $name · $date';
  }

  @override
  String get sxDelete => 'Esborra despesa';

  @override
  String get sxAmount => 'Import';

  @override
  String get sxAmountInvalid => 'Escriu un import més gran que 0';

  @override
  String get sxConcept => 'Concepte';

  @override
  String get sxConceptHint => 'Compra, llum, internet…';

  @override
  String get sxDefaultConcept => 'Despesa de casa';

  @override
  String get sxWhoPaid => 'Qui ha pagat?';

  @override
  String get pushChannel => 'Avisos de casa';

  @override
  String get pushShoppingTitle => 'Va a fer la compra';

  @override
  String pushShoppingBody(String who) {
    return '$who va al súper. Falta alguna cosa? Afegeix-la a la llista.';
  }

  @override
  String get pushTaskTitle => 'Tens una tasca nova';

  @override
  String pushTaskBody(String who, String task) {
    return '$who t’ha posat: $task';
  }

  @override
  String get pushShopAction => 'Avisa la casa que vas al súper';

  @override
  String get pushShopSent => 'Avisat. El que afegeixin sortirà a la llista.';

  @override
  String get pushShopNobody =>
      'Ningú més de casa té els avisos activats encara.';

  @override
  String get pushNotReady => 'Els avisos encara no estan activats.';

  @override
  String get pushShopFailed => 'No s’ha pogut avisar. Torna-ho a provar.';

  @override
  String get kindReady => 'Preparat del súper';

  @override
  String get kindFromFreezer => 'Del congelador';

  @override
  String get kindNoCook => 'Sense cuinar';

  @override
  String get kindSeeRecipe => 'Veure recepta';

  @override
  String get kindNow => 'Ara';

  @override
  String get kindDone => 'Fet';

  @override
  String get kindNoCookSwitch => 'No cal cuinar';

  @override
  String get kindNoCookSwitchSub =>
      'Com un cafè o un iogurt: no surt al mode cuina ni a la cuina per lots.';

  @override
  String get ncAction => 'Avui no em ve de gust';

  @override
  String get ncTitle => 'Què et ve de gust, doncs?';

  @override
  String get ncBody =>
      'Això és el que ja tens a punt. La recepta d’avui passa al següent dia lliure de la setmana.';

  @override
  String get ncDishes => 'Ja fet a casa';

  @override
  String get ncFrozen => 'Al congelador, cal descongelar-ho';

  @override
  String get ncFridge => 'A la nevera';

  @override
  String get ncReady => 'Els teus preparats';

  @override
  String get ncAtHome => 'El tens a casa';

  @override
  String get ncNotAtHome => 'No en queda a casa';

  @override
  String get ncQuick => 'Alguna cosa ràpida';

  @override
  String get ncNothing =>
      'No hi ha carmanyoles, preparats ni receptes ràpides. Els preparats del súper que desis al pla sortiran aquí.';

  @override
  String get ncOut => 'Avui mengem fora';

  @override
  String get ncDoneNoMove => 'Fet, avui no toca cuinar.';

  @override
  String ncDoneMoved(String title, String day) {
    return 'Fet. $title passa al $day.';
  }

  @override
  String get recUsual => 'Les de sempre';

  @override
  String get apTitle => 'Posa-ho al pla';

  @override
  String get apDay => 'Dia';

  @override
  String get apMeal => 'Menjar';

  @override
  String get apToday => 'Avui';

  @override
  String get apTomorrow => 'Demà';

  @override
  String get apAdd => 'Afegeix al pla';

  @override
  String apDone(String meal, String day) {
    return 'Posada a $meal del $day.';
  }

  @override
  String get recReadyMeals => 'Els teus preparats';

  @override
  String get recReadyRemove => 'Treu dels teus preparats';

  @override
  String get rlTitle => 'El desem als teus preparats?';

  @override
  String get rlBody =>
      'Això ho has comprat ja fet. Si el deses, te’l proposaré els dies que no vingui de gust cuinar.';

  @override
  String get rlYes => 'Desa';

  @override
  String get rlNo => 'Ara no';

  @override
  String get pgStepRecipes => 'Mirant les teves receptes i el que tens a casa…';

  @override
  String get pgStepWeek => 'Repartint els menjars de la setmana…';

  @override
  String get pgStepShopping => 'Preparant la llista de la compra…';

  @override
  String pgEmpty(int count, String meals) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menjars s’han quedat buits',
      one: '1 menjar s’ha quedat buit',
    );
    return '$_temp0 perquè falten receptes de $meals.';
  }

  @override
  String get pgEmptyAction => 'Idees';

  @override
  String warmOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count endarrerides',
      one: '1 endarrerida',
    );
    return '$_temp0';
  }

  @override
  String get hiTitle => 'Fitxa de la casa';

  @override
  String get hiTile => 'Fitxa de la casa';

  @override
  String get hiTileSub => 'Wifi, contactes útils i garanties';

  @override
  String get hiIntro =>
      'El que tothom a casa necessita tenir a mà. Ho veu tota la llar.';

  @override
  String get hiWifi => 'Wifi';

  @override
  String get hiContacts => 'Contactes';

  @override
  String get hiAppliances => 'Electrodomèstics';

  @override
  String get hiNotes => 'Notes';

  @override
  String get hiAdd => 'Afegeix';

  @override
  String get hiEdit => 'Edita';

  @override
  String get hiDelete => 'Esborra';

  @override
  String get hiSave => 'Desa';

  @override
  String get hiDeleted => 'Esborrat';

  @override
  String get hiCopied => 'Copiat';

  @override
  String get hiCopy => 'Copia';

  @override
  String get hiCopyKey => 'Copia la contrasenya';

  @override
  String get hiShareWifi => 'Passa el wifi a una visita';

  @override
  String get hiCall => 'Truca';

  @override
  String get hiWifiNetwork => 'Xarxa';

  @override
  String get hiWifiKey => 'Contrasenya';

  @override
  String get hiFieldWho => 'Qui (propietari, lampista…)';

  @override
  String get hiFieldAppliance => 'Electrodomèstic';

  @override
  String get hiFieldTitle => 'Títol';

  @override
  String get hiFieldModel => 'Marca, model o on és la factura';

  @override
  String get hiFieldNote => 'Nota';

  @override
  String get hiFieldPhone => 'Telèfon';

  @override
  String get hiFieldWarranty => 'Garantia fins a…';

  @override
  String hiWarrantyUntil(String date) {
    return 'Garantia fins al $date';
  }

  @override
  String hiWarrantyExpired(String date) {
    return 'La garantia va acabar el $date';
  }

  @override
  String get hiSugWifi => 'Wifi de casa';

  @override
  String get hiSugLandlord => 'Propietari';

  @override
  String get hiSugPlumber => 'Lampista';

  @override
  String get hiSugInsurance => 'Assegurança de la llar';

  @override
  String get hiSugBuilding => 'Comunitat';

  @override
  String get hiSugWasher => 'Rentadora';

  @override
  String get hiSugFridge => 'Nevera';

  @override
  String get hiSugBoiler => 'Caldera';

  @override
  String get hiSugBins => 'Dies d’escombraries i reciclatge';

  @override
  String get dxTile => 'Descarrega les meves dades';

  @override
  String get dxTileSub => 'Receptes, rebost, pla, compres i més en un fitxer';

  @override
  String get dxWorking => 'Preparant les teves dades…';

  @override
  String get dxError => 'No s’han pogut descarregar les teves dades';

  @override
  String get fsFacts => 'Dades curioses';

  @override
  String get stTabMoney => 'Diners';

  @override
  String get stTabKitchen => 'Cuina';

  @override
  String get fsSecMoney => 'Diners i compra';

  @override
  String get fsSecKitchen => 'Cuina i rebost';

  @override
  String get fsSecHome => 'Casa';

  @override
  String get fsSecYou => 'Tu';

  @override
  String get fsSecYouNote => 'Només ho veus tu';

  @override
  String get fsFactBoughtCaption => 'Comprats aquest mes';

  @override
  String fsFactStoreShare(int count) {
    return '$count de cada 10 tiquets';
  }

  @override
  String get fsFactShopDay => 'El teu dia d’anar a comprar';

  @override
  String fsFactRecord(String place) {
    return 'Tiquet rècord · $place';
  }

  @override
  String fsFactTopRecipe(int count) {
    return 'El que més mengeu · $count vegades';
  }

  @override
  String get fsFactRescued => 'Salvats de caducar aquest mes';

  @override
  String fsFactStreak(int best) {
    return 'Dies seguits · la teva millor ratxa: $best';
  }

  @override
  String fsDayPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'De matins',
      'afternoon': 'De tardes',
      'other': 'De nits',
    });
    return '$_temp0';
  }

  @override
  String fsFactDayPart(int count) {
    return '$count de cada 10 tasques';
  }

  @override
  String get fsFactDistinct => 'Productes diferents en 6 mesos';

  @override
  String get fsFactKcal => 'Kcal de mitjana al dia';

  @override
  String fsFactWeight(String date) {
    return 'Des del $date';
  }

  @override
  String get fsByStore => 'Per supermercat';

  @override
  String fsByStoreFooter(String avg, int count) {
    return 'Tiquet mitjà $avg · $count tiquets en 6 mesos';
  }

  @override
  String get fsShopDays => 'Quin dia compres';

  @override
  String get fsShopDaysFooter => 'Tiquets per dia de la setmana, 6 mesos';

  @override
  String get fsPrices => 'Preus que canvien';

  @override
  String get fsPricesFooter =>
      'Al mateix súper, de la primera a la darrera compra';

  @override
  String fsPriceSince(String before, String now, String date) {
    return '$before → $now · des de $date';
  }

  @override
  String get fsCheaper => 'On surt més barat';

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
  String get fsCheaperFooter => 'Últim preu a cada súper';

  @override
  String get fsBoughtMonth => 'Portes comprat aquest mes';

  @override
  String get fsBoughtFooter => 'Unitats als teus tiquets';

  @override
  String get fsTopRecipes => 'El que més mengeu';

  @override
  String fsTopRecipesFooter(int now, int before) {
    return 'Plats diferents: $now aquest mes, $before el passat';
  }

  @override
  String get fsTopRecipesEmpty =>
      'Planifica menjars i veuràs els vostres plats estrella.';

  @override
  String get fsWaste => 'Aprofitat i llençat';

  @override
  String get fsRescued => 'Aprofitat';

  @override
  String get fsThrown => 'Llençat';

  @override
  String fsMostThrown(String list) {
    return 'El que més es llença: $list';
  }

  @override
  String get fsWasteFooter => 'Aprofitat: gastat quan estava a punt de caducar';

  @override
  String get fsTaskTop => 'Les tasques que més es fan';

  @override
  String get fsTaskTopFooter => 'Vegades en els darrers 3 mesos';

  @override
  String get fsTaskWhen => 'Quan es fan les tasques';

  @override
  String get fsMorning => 'Matí';

  @override
  String get fsAfternoon => 'Tarda';

  @override
  String get fsNight => 'Nit';

  @override
  String fsTaskWhenFooter(String day) {
    return 'El dia que més es fa: $day';
  }

  @override
  String get fsActivity => 'La teva activitat';

  @override
  String get fsActivityFooter =>
      'Tasques fetes i menjars apuntats, 12 setmanes';

  @override
  String fsActivityA11y(int days, int weeks) {
    return '$days dies amb activitat en $weeks setmanes';
  }

  @override
  String get fsStreakNow => 'Ratxa';

  @override
  String get fsStreakBest => 'Millor ratxa';

  @override
  String get fsDaysActive => 'Dies actius';

  @override
  String fsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dies',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get fsKcal => 'Les teves calories';

  @override
  String get fsKcalFooter => 'Darrers 30 dies';

  @override
  String get fsKcalAvg => 'Mitjana';

  @override
  String get fsKcalLogged => 'Apuntats';

  @override
  String get fsKcalOnTarget => 'A l’objectiu';

  @override
  String get fsGoal => 'Objectiu';

  @override
  String fsMacros(int p, int c, int f) {
    return 'Proteïna $p % · Hidrats $c % · Greix $f %';
  }

  @override
  String fsTopFoods(String list) {
    return 'El que més apuntes: $list';
  }

  @override
  String get fsWeight => 'El teu pes';

  @override
  String fsWeightChange(String change, String date) {
    return '$change des del $date';
  }

  @override
  String get tskSplitTitle => 'Repartiment de la setmana';

  @override
  String get tskSplitBalanced => 'Equilibrat';

  @override
  String get tskSplitUneven => 'Una mica desigual';

  @override
  String tskSplitCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasques',
      one: '1 tasca',
    );
    return '$name · $_temp0';
  }

  @override
  String tskDoneOf(int done, int total) {
    return '$done de $total fetes';
  }

  @override
  String tskMaintInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Toca d’aquí a $days dies',
      one: 'Toca demà',
      zero: 'Toca avui',
    );
    return '$_temp0';
  }

  @override
  String get warmInList => 'a la llista';

  @override
  String get warmAllDone => 'tot al dia';

  @override
  String get warmTapToPlan => 'Toca per planificar';

  @override
  String get hhOwnStores => 'Les teves botigues de barri';

  @override
  String get hhOwnStoresHint =>
      'Verduleria, carnisseria, mercat… Si escanegis un tiquet d’una botiga nova, s’afegeix sola.';

  @override
  String get hhOwnStoreName => 'Nom (p. ex. Fruiteria Mari)';

  @override
  String get hhOwnStoreAdd => 'Afegeix';

  @override
  String get lsTitle => 'Fitxa de la botiga';

  @override
  String get lsAddress => 'Adreça';

  @override
  String get lsFindAddress => 'Cerca adreça';

  @override
  String get lsHere => 'Sóc aquí';

  @override
  String get lsOpenMaps => 'Veure a Maps';

  @override
  String get lsPhoto => 'Foto de la botiga';

  @override
  String get lsPhotoAdd => 'Afegeix foto';

  @override
  String get lsPhotoChange => 'Canvia la foto';

  @override
  String get lsPhotoRemove => 'Treu la foto';

  @override
  String get lsShared => 'Que surti a qui cerqui súpers a prop';

  @override
  String get lsSharedHint =>
      'Es veuen el nom i on és, mai qui l’ha afegida. Si comparteixes preus, els seus tiquets ajuden altres (sempre anònims).';

  @override
  String get lsOnMap => 'Al mapa';

  @override
  String get lsNoPlace => 'Encara sense ubicació';

  @override
  String get lsNotFound => 'No trobem aquesta adreça';

  @override
  String get lsRemove => 'Treu la botiga';

  @override
  String stkNewStore(String name) {
    return '«$name» afegida a les teves botigues';
  }

  @override
  String get hhSharePrices => 'Comparteix preus dels meus tiquets';

  @override
  String get hhSharePricesHint =>
      'Ajuda que tothom tingui preus al dia, també de botigues de barri. És anònim: només es fa servir la mitjana quan 3 o més cases compren el mateix.';

  @override
  String get stEditName => 'Canvia el teu nom';

  @override
  String get stNameHint => 'Així et veuran a casa';

  @override
  String get stNameSaved => 'Nom desat';

  @override
  String get stSecApp => 'L’app';

  @override
  String get stSecAlerts => 'Avisos';

  @override
  String get stSecHome => 'La teva casa';

  @override
  String get stSecData => 'Les teves dades';

  @override
  String get stSecAccount => 'Compte';

  @override
  String get stSecHelp => 'Ajuda';

  @override
  String get stLanguage => 'Idioma';

  @override
  String get stLanguageAuto => 'El del mòbil';

  @override
  String get stSupport => 'Escriu a suport';

  @override
  String get stSupportSub => 'Dubtes, errors o idees per a l’app';

  @override
  String get stPersonalTitle => 'La teva alimentació';

  @override
  String get stPrivacy => 'Privadesa';

  @override
  String get stPrivacySub => 'Quines dades desa l’app i per a què';

  @override
  String get stTerms => 'Condicions d’ús';

  @override
  String get stTermsSub => 'Les normes per fer servir PrezHome i Pro';

  @override
  String stkCartLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productes del carro no surten al tiquet',
      one: '1 producte del carro no surt al tiquet',
    );
    return '$_temp0';
  }

  @override
  String get stkCartLeftHint => 'Pot ser que vinguin amb un altre nom.';

  @override
  String get stkCartLeftDrop => 'Ja venien al tiquet';

  @override
  String get stkCartLeftSave => 'Desa’ls també';

  @override
  String get stkCartLeftKeep => 'Deixa’ls';

  @override
  String get hwTitle => 'Setmana de la casa';

  @override
  String hwDaysDone(int n) {
    return '$n de 7';
  }

  @override
  String get hwTodayDone => 'Avui ja compta. Amb 6 dies es completa.';

  @override
  String get hwTodayPending => 'Marca una tasca o apunta un menjar avui.';

  @override
  String get hwComplete => 'Setmana completa! Mira la teva col·lecció.';

  @override
  String get aisleFruitVeg => 'Fruites i verdures';

  @override
  String get aisleMeatFish => 'Carns i peixos';

  @override
  String get aisleDairy => 'Làctics';

  @override
  String get aisleReady => 'Plats preparats';

  @override
  String get aisleBakery => 'Fleca';

  @override
  String get aisleFrozen => 'Congelats';

  @override
  String get aisleTins => 'Conserves';

  @override
  String get aislePastaCereal => 'Pastes i cereals';

  @override
  String get aisleSweets => 'Dolços i snacks';

  @override
  String get aisleDrinks => 'Begudes';

  @override
  String get aisleHygiene => 'Higiene';

  @override
  String get aisleCleaning => 'Neteja i llar';

  @override
  String get aisleSpices => 'Condiments';

  @override
  String get aisleOther => 'Sense categoritzar';

  @override
  String zoneItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productes',
      one: '1 producte',
    );
    return '$_temp0';
  }

  @override
  String get bpToFreezer => 'Al congelador';

  @override
  String get bpToFridge => 'A la nevera';

  @override
  String get bpSameDay => 'Ho fas el mateix dia';

  @override
  String get bpTodayShort => 'avui';

  @override
  String bpFreshLine(String days, int minutes) {
    return '$days · $minutes min';
  }

  @override
  String get keepFreezer => 'Congelador';

  @override
  String get keepFridge => 'Nevera';

  @override
  String get keepFresh => 'Al moment';

  @override
  String get keepCardTitle => 'Per cuinar per lots';

  @override
  String get keepChange => 'Canvia';

  @override
  String get keepSheetTitle => 'On va cada part';

  @override
  String get keepSheetHint =>
      'El que triïs aquí es fa servir en repartir les carmanyoles.';

  @override
  String keepFreezesBetter(String part) {
    return '$part (millora)';
  }

  @override
  String keepFridgeOnly(String part, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dies',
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
      'La patata queda sorrenca en congelar: afegeix-la en escalfar.';

  @override
  String get keepTipBoiledEgg => 'L’ou dur es torna gomós: posa’l en servir.';

  @override
  String get keepTipCreamSauce =>
      'La nata o l’iogurt es poden tallar: remena en escalfar.';

  @override
  String get keepTipMayo => 'Amb maionesa no es congela.';

  @override
  String get keepTipCrispy =>
      'El fregit perd el cruixent: fregeix-lo el mateix dia.';

  @override
  String get keepTipRawVeg => 'El cru, el mateix dia perquè sigui fresc.';

  @override
  String get keepTipPasta => 'Courà la pasta mentre s’escalfa la resta.';

  @override
  String get keepTipRice =>
      'L’arròs cuit aguanta un dia a la nevera: fes-lo mentre s’escalfa la resta.';

  @override
  String get kindFromTaper => 'De la carmanyola';

  @override
  String homeMakeFresh(String part, int minutes) {
    return 'Fes $part ($minutes min)';
  }

  @override
  String thawRateLine(String name) {
    return '$name descongelat: com estava?';
  }

  @override
  String thawRateTitle(String name) {
    return '$name: com estava?';
  }

  @override
  String get thawRateHint =>
      'Era del congelador. Amb la teva resposta, la propera tanda ho desa on millor queda.';

  @override
  String get thawRateGood => 'Bé, com acabat de fer';

  @override
  String get thawRateBad => 'Regular, millor no congelar-ho';

  @override
  String thawRateSaved(String name) {
    return 'Fet: $name anirà a la nevera.';
  }

  @override
  String get planStarterRecipes => 'Comença amb receptes casolanes';

  @override
  String get shopPlanEmpty =>
      'El pla no té menjars per a aquests dies. Fes-lo a Menjar i la compra surt sola.';

  @override
  String stkFromList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De la teva llista: $count productes',
      one: 'De la teva llista: 1 producte',
    );
    return '$_temp0';
  }

  @override
  String get stkFromListHint =>
      'Es marquen a la llista en desar. Desmarca el que no vulguis marcar.';

  @override
  String stkFromListLeft(String qty) {
    return 'En queden $qty a la llista';
  }

  @override
  String get stkPackSize => 'Mida';

  @override
  String get stkPackSizeHint =>
      'Ex.: 500 g o 1,5 L. Ho recordaré la propera vegada';

  @override
  String get rdAddIngredients => 'Afegir ingredients';

  @override
  String get hhSecHouse => 'La casa';

  @override
  String get hhSecNumbers => 'Diners i números';

  @override
  String get hhSecPrices => 'Preus';

  @override
  String get stSecForYou => 'Per a tu';

  @override
  String get stSecLook => 'Com es veu';

  @override
  String get cmDoneTitle => 'A taula!';

  @override
  String cmDoneSub(int steps, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps passos',
      one: '1 pas',
    );
    return '$_temp0 en $minutes min';
  }

  @override
  String get cmDoneSave => 'Apuntar-ho i descomptar de casa';

  @override
  String get cmDoneLater => 'Ara no';

  @override
  String get cmFinish => 'Acabar';

  @override
  String get swSaveWeek => 'Desa aquesta setmana';

  @override
  String get swSavedWeeks => 'Setmanes desades';

  @override
  String swDefaultName(String date) {
    return 'Setmana del $date';
  }

  @override
  String get swNameHint => 'P. ex.: Setmana d\'hivern';

  @override
  String swSaved(String name) {
    return '«$name» desada. La tens a ⋯ > Setmanes desades.';
  }

  @override
  String get swEmpty =>
      'Encara no n\'has desat cap. Quan t\'agradi una setmana, ⋯ > Desa aquesta setmana.';

  @override
  String get swPickHint =>
      'Toca\'n una per posar-la en aquesta setmana. Després canvia a mà el que vulguis.';

  @override
  String swMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count àpats',
      one: '1 àpat',
    );
    return '$_temp0';
  }

  @override
  String swApplyTitle(String name) {
    return 'Posar «$name»';
  }

  @override
  String get swApplyHint =>
      'Aquesta setmana ja té àpats. Omples només els buits o la substitueixes sencera? Els àpats que es repeteixen es queden.';

  @override
  String get swFillEmpty => 'Només buits';

  @override
  String get swReplace => 'Substituir';

  @override
  String get swNothingToAdd => 'No hi havia buits lliures en aquesta setmana.';

  @override
  String get phPortion => 'Quant n\'has menjat?';

  @override
  String recAutoName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'winter': 'D\'hivern',
      'summer': 'D\'estiu',
      'spoon': 'De cullera',
      'beef': 'Amb vedella',
      'chicken': 'Amb pollastre',
      'pork': 'Amb porc',
      'fish': 'Peix i marisc',
      'legumes': 'Llegums',
      'pasta': 'Pasta',
      'rice': 'Arrossos',
      'oven': 'Al forn',
      'airfryer': 'A la fregidora d\'aire',
      'other': 'Altres',
    });
    return '$_temp0';
  }

  @override
  String get recAutoTag => 'Automàtica';

  @override
  String get recYourBook => 'El teu receptari';

  @override
  String get recViewList => 'Llista';

  @override
  String get recViewPhotos => 'Fotos';

  @override
  String get recSortUsual => 'Les que més feu';

  @override
  String get recFilterTitle => 'Filtrar receptes';

  @override
  String get recFilterDone => 'Fet';

  @override
  String get recOrganize => 'Organitzar';

  @override
  String get recOrganizeTitle => 'Organitzar receptari';

  @override
  String get recOrganizeHint =>
      'Arrossega per canviar l\'ordre i amaga el que no facis servir. És igual per a tota la casa.';

  @override
  String get recOrganizeAutoHint =>
      'Les automàtiques les omple l\'app sola. Per triar tu quines hi van, fes-la teva des del seu menú.';

  @override
  String recSecOwnSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receptes',
      one: '1 recepta',
    );
    return '$_temp0 · teva';
  }

  @override
  String recSecAutoSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receptes',
      one: '1 recepta',
    );
    return 'Automàtica · $_temp0';
  }

  @override
  String get recSecOutOfSeason => 'Automàtica · fora de temporada';

  @override
  String recSuggestText(int count, String name) {
    return 'Tens $count receptes que encaixen a «$name». Les ajuntem en una secció teva?';
  }

  @override
  String get recSuggestCreate => 'Crear secció';

  @override
  String get recSuggestLater => 'Ara no';

  @override
  String get recNewSection => 'Nova secció';

  @override
  String get recSectionNameHint => 'Receptes de l\'àvia, Guisats…';

  @override
  String get recSectionName => 'Nom de la secció';

  @override
  String get recSaveIn => 'Desar a…';

  @override
  String get recSaveInHint => 'Pot estar en diverses alhora.';

  @override
  String get recSaveInNone =>
      'Encara no tens seccions teves. Crea la primera, per exemple «Receptes de l\'àvia».';

  @override
  String recAlsoAuto(String names) {
    return 'Ja surt sola a: $names.';
  }

  @override
  String get recDone => 'Fet';

  @override
  String get recSecRename => 'Canviar el nom';

  @override
  String get recSecAddRecipes => 'Afegir receptes';

  @override
  String get recSecPlan => 'Planificar amb aquestes';

  @override
  String get recSecMakeOwn => 'Fer-la meva';

  @override
  String get recSecHide => 'Amagar la secció';

  @override
  String get recSecDelete => 'Esborrar la secció';

  @override
  String recSecDeleteConfirm(String name) {
    return 'Esborrar la secció «$name»? Les receptes no s\'esborren.';
  }

  @override
  String recSecRemoveFrom(String name) {
    return 'Treure de «$name»';
  }

  @override
  String get recSecEmpty =>
      'Encara no té receptes. Afegeix-les aquí o des de cada recepta amb «Desar a…».';

  @override
  String recPickTitle(String name) {
    return 'Afegir a «$name»';
  }

  @override
  String recPickSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Desar $count receptes',
      one: 'Desar 1 recepta',
      zero: 'Desar',
    );
    return '$_temp0';
  }

  @override
  String recPlanFocusTitle(String name) {
    return 'Refer el pla donant prioritat a «$name»?';
  }

  @override
  String get recPlanFocusBody =>
      'Tries per quant de temps i el pla tira sobretot d\'aquestes receptes. La resta omple els buits.';

  @override
  String get recPlanFocusGo => 'Triar dates';

  @override
  String planFocusOn(String name) {
    return 'Amb prioritat per a «$name»';
  }

  @override
  String get recShowSection => 'Mostrar';

  @override
  String get recHideSection => 'Amagar';

  @override
  String get recSecMenu => 'Opcions de la secció';

  @override
  String get ppTitle => 'Foto de la nevera';

  @override
  String get ppMenu => 'Foto de la nevera o el rebost';

  @override
  String get ppMenuHint => 'Ho revises abans de desar-ho';

  @override
  String get ppStartTitle => 'Fes una foto a la nevera o al rebost';

  @override
  String get ppStartSub =>
      'Sortirà una llista amb el que es veu. Tries què desar, quants i on.';

  @override
  String get ppLooking => 'Mirant què hi ha…';

  @override
  String get ppCantRead => 'No s’ha pogut llegir la foto';

  @override
  String get ppSaveError => 'No s’ha pogut desar';

  @override
  String get ppReview => 'Revisa el que es veu';

  @override
  String get ppReviewSub =>
      'Pot faltar alguna cosa o haver-hi un nom malament, i les dates són aproximades.';

  @override
  String get ppPlace => 'La foto és de';

  @override
  String get ppNothing => 'No s’ha reconegut cap producte. Afegeix-los a mà.';

  @override
  String get ppAddRow => 'Afegir producte';

  @override
  String get ppChangeZone => 'Canviar on es desa';

  @override
  String get ppChangeDate => 'Canviar la data';

  @override
  String get ppNoDate => 'Sense data';

  @override
  String get ppHave => 'Ja ho tens';

  @override
  String get ppName => 'Producte';

  @override
  String get ppLess => 'Un menys';

  @override
  String get ppMore => 'Un més';

  @override
  String ppExpires(String date) {
    return 'fins al $date';
  }

  @override
  String ppBestBefore(String date) {
    return 'congelat, fins al $date';
  }

  @override
  String ppSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Desar $count productes a casa',
      one: 'Desar 1 producte a casa',
    );
    return '$_temp0';
  }

  @override
  String ppAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productes desats a casa',
      one: '1 producte desat a casa',
    );
    return '$_temp0';
  }

  @override
  String get bwMenu => 'Setmana equilibrada a mida';

  @override
  String get bwTitle => 'Setmana equilibrada';

  @override
  String get bwExplain =>
      'Et preparo aquesta setmana amb receptes noves, pensades per a qui viu a casa: edat, objectiu, calories, al·lèrgies i el que no us agrada. Llegums, peix i ou repartits i verdura cada dia.\n\nSubstitueix els àpats d\'aquesta setmana (els que es repeteixen es queden) i refà la compra. Gasta 1 setmana a mida del mes.';

  @override
  String get bwGo => 'Prepara-la';

  @override
  String get bwWorking =>
      'Preparant una setmana equilibrada… triga fins a un minut.';

  @override
  String bwDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count àpats a la teva setmana',
      one: '1 àpat a la teva setmana',
    );
    return '$_temp0';
  }

  @override
  String get bwDoneHint =>
      'Són receptes noves: no surten a Receptes fins que les desis des de la mateixa recepta. Canvia a mà l\'àpat que vulguis.';

  @override
  String get bwTrialHint =>
      'Recepta nova de la teva setmana equilibrada. Te la quedes?';

  @override
  String get bwKeep => 'Desa';

  @override
  String get bwKept => 'Desada a les teves receptes';

  @override
  String get phEditFood => 'Corregir aliment';

  @override
  String get phLess => '10 g menys';

  @override
  String get phMore => '10 g més';

  @override
  String get onbMe => 'Tu';

  @override
  String onbMeNamed(String name) {
    return '$name (tu)';
  }

  @override
  String get onbMeHint => 'Toca per posar el teu nom';

  @override
  String get onbAddPerson => 'Afegir algú';

  @override
  String get onbPersonName => 'Nom';

  @override
  String get onbYourName => 'El teu nom';

  @override
  String get onbRemovePerson => 'Treure';

  @override
  String get onbBornIn => 'Quan va néixer?';

  @override
  String ageGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Nadó (menys de 3 anys)',
      'child': 'Nen o nena (3 a 12)',
      'teen': 'Adolescent',
      'other': 'Adult',
    });
    return '$_temp0';
  }

  @override
  String ageGroupShort(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Nadó',
      'child': 'Nen o nena',
      'teen': 'Adolescent',
      'other': 'Adult',
    });
    return '$_temp0';
  }

  @override
  String ageMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesos',
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anys',
      one: '1 any',
    );
    return '$_temp0';
  }

  @override
  String get onbYou => 'Tu';

  @override
  String get onbNewPerson => 'Algú més a casa';

  @override
  String get onbAgeTitle => 'Edat';

  @override
  String ageGroupRange(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Fins a 3 anys',
      'child': 'De 3 a 12',
      'teen': 'De 12 a 17',
      'other': '18 o més',
    });
    return '$_temp0';
  }

  @override
  String get onbCookTimeTitle => 'Entre setmana, per cuinar teniu';

  @override
  String get onbAppliancesTitle => 'A la cuina hi ha';

  @override
  String get onbSummaryEditHint => 'Toca qualsevol línia per canviar-la.';

  @override
  String get onbSumGoalsNone => 'Una mica de tot';

  @override
  String get onbSumGoalsSub => 'El que et vols treure del cap';

  @override
  String get onbSumBasicKitchen => 'Foc i olla';

  @override
  String get onbSumFoodSub => 'El que no es menja a casa';

  @override
  String get onbSumNoStores => 'Cap súper triat';

  @override
  String get fsTitle => 'Primers passos';

  @override
  String get fsSubtitle => 'El just perquè l\'app et serveixi des d\'avui.';

  @override
  String fsProgress(int done, int total) {
    return '$done de $total';
  }

  @override
  String get fsHide => 'Amagar';

  @override
  String get fsPlan => 'Mira la teva setmana d\'àpats';

  @override
  String get fsPlanSub => 'Canvia el que no et vingui de gust.';

  @override
  String get fsList => 'Repassa la llista de la compra';

  @override
  String get fsListSub => 'Surt sola del pla. Treu el que ja tinguis.';

  @override
  String get fsPantry => 'Mira què tens a casa';

  @override
  String get fsPantrySub =>
      'Apunta el que hi ha i no ho compraràs dues vegades.';

  @override
  String get fsInvite => 'Convida qui viu amb tu';

  @override
  String get fsInviteSub => 'Compartireu pla, llista i tasques.';

  @override
  String get hintComidas =>
      'Aquí tens la setmana. Toca un àpat per canviar-lo o veure la recepta.';

  @override
  String get hintCompra =>
      'El que ratlles va al carro. En tornar, «Desa a casa» i passa a A casa.';

  @override
  String get hintTareas =>
      'Toca una tasca per marcar-la feta. Les que es repeteixen tornen soles.';

  @override
  String get hintOk => 'Entesos';

  @override
  String get tourSkip => 'Salta';

  @override
  String get tourNext => 'Següent';

  @override
  String get tourBack => 'Enrere';

  @override
  String get tourDone => 'Comença';

  @override
  String get tourHoyTitle => 'Avui';

  @override
  String get tourHoyBody =>
      'El teu dia d\'un cop d\'ull: què es menja, què toca fer i què caduca aviat.';

  @override
  String get tourComidaTitle => 'Menjar';

  @override
  String get tourComidaBody =>
      'La teva setmana d\'àpats. Toca\'n un per canviar-lo, veure la recepta o cuinar-lo pas a pas.';

  @override
  String get tourListaTitle => 'Llista de la compra';

  @override
  String get tourListaBody =>
      'Surt sola del pla. El que marques va al carro i, en desar, passa a A casa.';

  @override
  String get tourEnCasaTitle => 'A casa';

  @override
  String get tourEnCasaBody =>
      'El que tens per zones i quan caduca, per no comprar-ho dues vegades.';

  @override
  String get tourTareasTitle => 'Casa';

  @override
  String get tourTareasBody =>
      'Les tasques i tot el de casa: mascotes, factures, plantes o el cotxe. El que es repeteix torna sol.';

  @override
  String get tourMasTitle => 'El botó +';

  @override
  String get tourMasBody =>
      'Per apuntar el que sigui des de qualsevol pantalla: alguna cosa que falta, una tasca, el tiquet o la foto d\'un plat.';

  @override
  String get tourCasaTitle => 'I quan vulguis, més';

  @override
  String tourCasaBody(
    String home,
    String extras,
    String settings,
    String help,
  ) {
    return 'Mascotes, factures, plantes o el cotxe s\'activen a $home > $extras. Aquest tour és a $settings > $help.';
  }

  @override
  String get stTour => 'Veure el tour de l\'app';

  @override
  String get stTourSub => 'Un repàs ràpid de cada pestanya';

  @override
  String get pqTitle => 'Petits';

  @override
  String get pqAgeTitle => 'Compte a la seva edat';

  @override
  String get pqDoctor =>
      'Guia general basada en l\'AEP i l\'AESAN. Davant qualsevol dubte, pregunta al seu pediatre.';

  @override
  String pqRule(String rule) {
    String _temp0 = intl.Intl.selectLogic(rule, {
      'milkOnly':
          'Fins als 6 mesos, només llet (materna o de fórmula). El pediatre et dirà quan començar amb la resta.',
      'honey': 'Res de mel abans de l\'any.',
      'saltSugar': 'Sense sal ni sucre afegits fins a l\'any.',
      'cowMilk': 'La llet de vaca, encara no com a beguda (fins a l\'any).',
      'leafy': 'Ni espinacs ni bledes abans de l\'any.',
      'bigFish':
          'Res de peix espasa, tauró, tonyina vermella ni lluç de riu fins als 3 anys.',
      'bigFishLimit':
          'Peix espasa, tauró, tonyina vermella o lluç de riu: com a màxim 50 g a la setmana fins als 12 anys.',
      'nuts':
          'Fruits secs només mòlts o en crema, mai sencers, fins als 5 anys.',
      'other':
          'Raïm, tomàquets cherry i olives, sempre tallats a quarts de llarg.',
    });
    return '$_temp0';
  }

  @override
  String get pqFoodsTitle => 'Aliments nous';

  @override
  String pqTriedCount(int n, int total) {
    return '$n de $total provats';
  }

  @override
  String get pqFoodsHint =>
      'Toca el que ja ha provat i veuràs d\'un cop d\'ull el que falta.';

  @override
  String pqFoodGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'allergen': 'Al·lèrgens',
      'veg': 'Verdures',
      'fruit': 'Fruites',
      'other': 'I a més',
    });
    return '$_temp0';
  }

  @override
  String get pqAllergenHint =>
      'D\'un en un, amb uns dies entre un de nou i el següent.';

  @override
  String pqFood(String food) {
    String _temp0 = intl.Intl.selectLogic(food, {
      'egg': 'Ou',
      'fish': 'Peix blanc',
      'gluten': 'Gluten (pa, pasta)',
      'dairy': 'Iogurt natural',
      'peanut': 'Crema de cacauet',
      'nuts': 'Fruits secs mòlts',
      'soy': 'Soja',
      'sesame': 'Sèsam (tahina)',
      'zucchini': 'Carbassó',
      'carrot': 'Pastanaga',
      'pumpkin': 'Carbassa',
      'broccoli': 'Bròquil',
      'potato': 'Patata',
      'greenBeans': 'Mongetes tendres',
      'banana': 'Plàtan',
      'pear': 'Pera',
      'apple': 'Poma',
      'avocado': 'Alvocat',
      'orange': 'Taronja',
      'strawberry': 'Maduixes',
      'chicken': 'Pollastre',
      'beef': 'Vedella',
      'lentils': 'Llenties',
      'chickpeas': 'Cigrons',
      'rice': 'Arròs',
      'other': 'Civada',
    });
    return '$_temp0';
  }

  @override
  String get pqBabyTitle => 'Coses del nadó';

  @override
  String get pqBabyHint =>
      'El que s\'acaba sense avisar. Un toc i va a la llista.';

  @override
  String pqBabyItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'diapers': 'Bolquers',
      'wipes': 'Tovalloletes',
      'formula': 'Llet de fórmula',
      'other': 'Crema del bolquer',
    });
    return '$_temp0';
  }

  @override
  String get pqAddToList => 'A la llista';

  @override
  String get pqInList => 'A la llista';

  @override
  String pqAdded(String name) {
    return '$name, a la llista';
  }

  @override
  String get pqOpen => 'Obrir Petits';

  @override
  String get stDrawings => 'Dibuixos al dia a dia';

  @override
  String get stDrawingsSub =>
      'El gat i els dibuixos (Avui, Menjar, Compra, Casa). Sense ells, més sòbria.';

  @override
  String homeDayRing(int done, int total) {
    return 'Avui portes $done de $total tasques';
  }

  @override
  String get homeDayRingToday => 'avui';

  @override
  String get onbStyleTitle => 'Com la vols veure?';

  @override
  String get onbStyleDrawings => 'Amb dibuixos';

  @override
  String get onbStyleDrawingsSub => 'Avui i la compra, il·lustrats';

  @override
  String get onbStyleSober => 'Sòbria';

  @override
  String get onbStyleSoberSub => 'Neta, només el just';

  @override
  String get onbStyleHint => 'Ho pots canviar quan vulguis a Ajustos.';

  @override
  String get dlyTitle => 'El de cada dia';

  @override
  String get dlyTileSub => 'El que fas o preneu cada dia: quefir, pa, cafè…';

  @override
  String get dlyEmpty =>
      'Apunta el que fas o preneu cada dia. L\'app ho porta sola: ho descompta d\'A casa, ho apunta al diari i t\'avisa a la compra abans que s\'acabi.';

  @override
  String get dlyAdd => 'Afegeix';

  @override
  String get dlyNew => 'Nou';

  @override
  String get dlyName => 'Què és';

  @override
  String get dlyNameHint => 'Quefir, pa, cafè…';

  @override
  String get dlyMade => 'Ho faig jo';

  @override
  String get dlyBought => 'Ho compro';

  @override
  String get dlyRecipe => 'Recepta';

  @override
  String get dlyRecipeNone => 'Sense recepta';

  @override
  String get dlyRecipeHint =>
      'En marcar-ho fet, gasta els seus ingredients d\'A casa';

  @override
  String get dlySearchRecipe => 'Cerca recepta';

  @override
  String get dlyEvery => 'Cada quant ho fas';

  @override
  String dlyEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count dies',
      one: 'Cada dia',
    );
    return '$_temp0';
  }

  @override
  String get dlyLess => 'Menys';

  @override
  String get dlyMore => 'Més';

  @override
  String get dlyBatch => 'Quant en surt cada vegada';

  @override
  String get dlyUnit => 'Com ho comptes';

  @override
  String get dlyPortion => 'Quant en pren cada persona al dia';

  @override
  String get dlyWho => 'Qui ho pren';

  @override
  String get dlyMeal => 'Quan';

  @override
  String get dlyMe => 'Jo';

  @override
  String get dlyDiary => 'Apuntar-ho al meu diari';

  @override
  String get dlyDiarySub => 'Cada dia, a la seva hora';

  @override
  String get dlyKcal => 'Per presa';

  @override
  String get dlyActive => 'Actiu';

  @override
  String get dlyActiveSub => 'Apaga-ho si ho deixes una temporada';

  @override
  String get dlyPaused => 'En pausa';

  @override
  String dlyEach(String qty) {
    return '$qty cadascú';
  }

  @override
  String dlyPeople(int count) {
    return '$count persones';
  }

  @override
  String dlyDeleteQ(String name) {
    return 'Vols eliminar $name?';
  }

  @override
  String get dlyDone => 'Fet';

  @override
  String get dlyDue => 'Toca fer-ho avui';

  @override
  String get dlyMadeToday => 'Fet avui';

  @override
  String dlyNext(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toca d\'aquí a $count dies',
      one: 'Toca demà',
    );
    return '$_temp0';
  }

  @override
  String dlyMadeSnack(String name) {
    return '$name: fet';
  }

  @override
  String dlyUsed(String list) {
    return 'Gastat: $list';
  }

  @override
  String dlyToFridge(String qty) {
    return '$qty a la nevera';
  }

  @override
  String dlyShopFor(String name) {
    return 'Per fer $name';
  }

  @override
  String get dlyShopDaily => 'En preneu cada dia';

  @override
  String get dlyFromRecipe => 'Ho faig cada dia';

  @override
  String get xtTile => 'Més coses de casa';

  @override
  String get xtTileSub => 'Mascotes, factures i viatges';

  @override
  String get xtTileAll => 'Tria quins apartats es veuen';

  @override
  String get xtSheetTitle => 'Què més hi ha a casa teva?';

  @override
  String get xtSheetSub =>
      'Activa només el que facis servir. Apagar-ho no esborra res.';

  @override
  String get xtPets => 'Mascotes';

  @override
  String get xtPetsSub => 'Menjar, veterinari i vacunes';

  @override
  String get xtBills => 'Factures i contractes';

  @override
  String get xtBillsSub => 'Llum, aigua, assegurances i renovacions';

  @override
  String get xtTodayLabel => 'Per a la casa';

  @override
  String xtTodayMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count més',
      one: '1 més',
    );
    return '$_temp0';
  }

  @override
  String get xtDueToday => 'Avui';

  @override
  String get xtDueTomorrow => 'Demà';

  @override
  String xtDueIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'D\'aquí a $count dies',
      one: 'Demà',
    );
    return '$_temp0';
  }

  @override
  String xtFoodLow(String pet) {
    return 'Menjar de $pet';
  }

  @override
  String petKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'dog': 'Gos',
      'cat': 'Gat',
      'bird': 'Ocell',
      'fish': 'Peixos',
      'rodent': 'Rosegador',
      'other': 'Altra',
    });
    return '$_temp0';
  }

  @override
  String get petAdd => 'Afegeix mascota';

  @override
  String petDeleteQ(String name) {
    return 'Vols eliminar $name?';
  }

  @override
  String get petDeleteBody => 'També s\'esborren les seves cures.';

  @override
  String get petEmptyTitle => 'Qui més viu a casa?';

  @override
  String get petEmptyMsg =>
      'Apunta el seu menjar, el veterinari i les vacunes. T\'avisem quan toqui.';

  @override
  String get petName => 'Nom';

  @override
  String get petBirth => 'Data de naixement (opcional)';

  @override
  String get petFood => 'El seu menjar';

  @override
  String get petFoodHint => 'Pinso, llaunes, sorra…';

  @override
  String get petFoodDays => 'Quants dies li dura un paquet?';

  @override
  String petFoodRunsOut(String date) {
    return 'S\'acaba cap al $date';
  }

  @override
  String get petFoodOut => 'S\'acaba ja';

  @override
  String get petToShopping => 'A la compra';

  @override
  String petAddedToShopping(String food) {
    return '$food, a la llista de la compra';
  }

  @override
  String get petAddFood => 'El seu menjar';

  @override
  String get petAddVet => 'Veterinari';

  @override
  String get petVet => 'Veterinari';

  @override
  String get petVetName => 'Clínica o veterinari';

  @override
  String get petCall => 'Truca';

  @override
  String get petCareAdd => 'Cura';

  @override
  String careAddFor(String name) {
    return 'Què li toca a $name?';
  }

  @override
  String get careHint => 'Posa les dates que et digui el veterinari.';

  @override
  String get careWhat => 'Què toca';

  @override
  String get careRhythm => 'Es repeteix';

  @override
  String get careOnce => 'Una vegada';

  @override
  String get careYear => 'Cada any';

  @override
  String careEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count mesos',
      one: 'Cada mes',
    );
    return '$_temp0';
  }

  @override
  String get careNextPick => 'Quan toca?';

  @override
  String careNextOn(String date) {
    return 'Toca el $date';
  }

  @override
  String careDueOn(String date) {
    return 'Toca el $date';
  }

  @override
  String careOverdue(String date) {
    return 'Tocava el $date';
  }

  @override
  String get careDone => 'Fet';

  @override
  String careDoneSnack(String title, String date) {
    return '$title, fet. La propera, el $date';
  }

  @override
  String careDoneOnce(String title) {
    return '$title, fet';
  }

  @override
  String get careRabies => 'Vacuna de la ràbia';

  @override
  String get careVaccineDog => 'Vacuna polivalent';

  @override
  String get careVaccineCat => 'Vacuna trivalent';

  @override
  String get careDewormIn => 'Desparasitació interna';

  @override
  String get careDewormOut => 'Pipeta o collar';

  @override
  String get careCheckup => 'Revisió al veterinari';

  @override
  String get careGrooming => 'Perruqueria';

  @override
  String billKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'power': 'Llum',
      'water': 'Aigua',
      'gas': 'Gas',
      'internet': 'Internet',
      'mobile': 'Mòbil',
      'home_insurance': 'Assegurança de la llar',
      'car_insurance': 'Assegurança del cotxe',
      'health_insurance': 'Assegurança de salut',
      'life_insurance': 'Assegurança de vida',
      'rent': 'Lloguer',
      'mortgage': 'Hipoteca',
      'subscription': 'Subscripció',
      'other': 'Altre',
    });
    return '$_temp0';
  }

  @override
  String get billOther => 'Altre';

  @override
  String get billChangeKind => 'Canvia el tipus';

  @override
  String get billCompany => 'Companyia';

  @override
  String get billAmount => 'Import (€)';

  @override
  String billEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count mesos',
      one: 'Al mes',
    );
    return '$_temp0';
  }

  @override
  String get billYear => 'A l\'any';

  @override
  String get billRenewPick => 'Data de renovació (opcional)';

  @override
  String billRenews(String date) {
    return 'Renova el $date';
  }

  @override
  String billRenewsSoon(String date) {
    return 'Renova el $date: mira si et convé';
  }

  @override
  String get billNotice => 'Avisa\'m abans';

  @override
  String billNoticeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dies',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get billPhone => 'Telèfon d\'atenció';

  @override
  String get billRef => 'Núm. de contracte o de client';

  @override
  String get billCopyRef => 'Copia núm. de contracte';

  @override
  String get billMonthly => 'Fixos al mes';

  @override
  String billYearly(String amount) {
    return 'Uns $amount a l\'any';
  }

  @override
  String get billEmptyTitle => 'El que pagues, a mà';

  @override
  String get billEmptyMsg =>
      'Apunta cada factura i quan renova. T\'avisem abans perquè miris si et convé continuar.';

  @override
  String billDeleteQ(String name) {
    return 'Vols eliminar $name?';
  }

  @override
  String remCare(String title, String pet) {
    return '$title de $pet: toca avui';
  }

  @override
  String get remCareBody =>
      'Quan estigui fet, marca-ho i t\'avisem la propera vegada.';

  @override
  String remFood(String pet) {
    return 'A $pet li queda poc menjar';
  }

  @override
  String remFoodBody(String food) {
    return 'Afegeix-lo a la compra: $food.';
  }

  @override
  String remRenewal(String what, String date) {
    return '$what renova el $date';
  }

  @override
  String get remRenewalBody =>
      'Bon moment per mirar si et convé continuar o canviar.';

  @override
  String get onbPetsTitle => 'Hi ha mascotes a casa';

  @override
  String get onbPetsHint => 'Et recordem el menjar, el veterinari i les cures.';

  @override
  String get xtTrips => 'Marxem de viatge';

  @override
  String get xtTripsSub => 'Pausa el pla i prepara la casa';

  @override
  String get awWhen => 'Quan marxeu?';

  @override
  String get awEmptyTitle => 'Marxeu uns dies?';

  @override
  String get awEmptyMsg =>
      'Posa les dates: el pla no posarà menjars aquests dies, et direm què caduca abans de tornar i tindràs la llista per tancar la casa.';

  @override
  String awLeaveIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Marxeu d\'aquí a $count dies',
      one: 'Marxeu demà',
    );
    return '$_temp0';
  }

  @override
  String get awLeaveTomorrow => 'Marxeu demà';

  @override
  String get awLeaveToday => 'Marxeu avui';

  @override
  String awAwayUntil(String date) {
    return 'De viatge fins al $date';
  }

  @override
  String awRange(String from, String until, int nights) {
    return 'Del $from al $until · $nights dies';
  }

  @override
  String get awWhatChanges =>
      'Aquests dies el pla no posa menjars i no hi ha avisos de cuina ni de caducitats.';

  @override
  String get awChangeDates => 'Canvia les dates';

  @override
  String get awCancel => 'Ja no marxem';

  @override
  String get awCancelQ => 'Vols treure el viatge?';

  @override
  String get awCancelBody => 'El pla torna a comptar amb aquests dies.';

  @override
  String get awBeforeLeaving => 'Gastar o congelar abans de marxar';

  @override
  String get awNothingExpires => 'Res no caduca abans de tornar.';

  @override
  String awExpiresOn(String date) {
    return 'Caduca el $date';
  }

  @override
  String get awToFreezer => 'Al congelador';

  @override
  String awFrozen(String name) {
    return '$name, al congelador';
  }

  @override
  String get awCloseHouse => 'Per tancar la casa';

  @override
  String awChecklistCount(int done, int total) {
    return 'Portes $done de $total';
  }

  @override
  String get awAddItem => 'Afegeix a la llista';

  @override
  String get awPaused => 'Pla i avisos en pausa';

  @override
  String awChk(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'fridge': 'Gastar o congelar el que caduca',
      'trash': 'Treure les escombraries',
      'plants': 'Regar les plantes o demanar que les reguin',
      'pets': 'Qui cuida les mascotes',
      'windows': 'Tancar finestres i abaixar persianes',
      'plugs': 'Desendollar el que no calgui',
      'heating': 'Apagar la calefacció o l\'aire',
      'water': 'Tancar la clau de l\'aigua i del gas',
      'keys': 'Deixar les claus a algú de confiança',
      'other': 'Una altra cosa',
    });
    return '$_temp0';
  }

  @override
  String get remTripTomorrow => 'Demà marxeu';

  @override
  String get remTripTomorrowBody => 'Repassa la llista per tancar la casa.';

  @override
  String get remTripBack => 'Avui torneu a casa';

  @override
  String get remTripBackBody =>
      'Mira què hi ha a casa i fes la compra de tornada.';

  @override
  String get xtGuests => 'Convidats';

  @override
  String get xtGuestsSub => 'Menú per a tothom, compra i tasques';

  @override
  String get xtPlants => 'Plantes';

  @override
  String get xtPlantsSub => 'Reg i adob a Casa';

  @override
  String get xtCar => 'Cotxe';

  @override
  String get xtCarSub => 'ITV, taller, rodes i impost';

  @override
  String carEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count anys',
      one: 'Cada any',
    );
    return '$_temp0';
  }

  @override
  String carDeleteQ(String name) {
    return 'Vols treure $name?';
  }

  @override
  String get carDeleteBody =>
      'També s\'esborren les seves revisions. L\'assegurança continua a Factures.';

  @override
  String carInsuranceRenews(String date) {
    return 'Assegurança · renova el $date';
  }

  @override
  String carCareKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'itv': 'ITV',
      'service': 'Revisió del taller',
      'tyres': 'Canviar rodes',
      'tax': 'Impost de circulació',
      'other': 'Una altra cosa',
    });
    return '$_temp0';
  }

  @override
  String get carCareOther => 'Una altra cosa';

  @override
  String get carAdd => 'Afegeix cotxe';

  @override
  String get carEmptyTitle => 'Que no se\'t passi la ITV';

  @override
  String get carEmptyMsg =>
      'Apunta el cotxe i t\'avisem de la ITV, el taller, les rodes i l\'impost abans que toquin.';

  @override
  String get carName => 'Com en dieu';

  @override
  String get carNameHint => 'El cotxe, la furgo, la moto…';

  @override
  String get carPlate => 'Matrícula (opcional)';

  @override
  String carCareAddFor(String name) {
    return 'Què li toca a $name?';
  }

  @override
  String get carItvHint =>
      'Posa la data de l\'adhesiu. Els primers 4 anys no en passa; després cada 2 anys i a partir dels 10, cada any.';

  @override
  String get carCareHint =>
      'Posa quan toca i cada quant. T\'avisem aquell dia i a Avui.';

  @override
  String get carAmount => 'El que sol costar (€, opcional)';

  @override
  String plantMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'i $count més',
      one: 'i 1 més',
    );
    return '$_temp0';
  }

  @override
  String get plantAnd => 'i';

  @override
  String plantWaterTask(String names) {
    return 'Regar: $names';
  }

  @override
  String plantFeedTask(String names) {
    return 'Adobar: $names';
  }

  @override
  String plantWaterEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reg cada $count dies',
      one: 'Reg cada dia',
    );
    return '$_temp0';
  }

  @override
  String plantFeedEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adob cada $count dies',
      one: 'Adob cada dia',
    );
    return '$_temp0';
  }

  @override
  String plantEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count dies',
      one: 'Cada dia',
    );
    return '$_temp0';
  }

  @override
  String get plantAdd => 'Afegeix planta';

  @override
  String get plantEmptyTitle => 'Que no en quedi cap sense regar';

  @override
  String get plantEmptyMsg =>
      'Apunta les teves plantes i cada quant es reguen. Les tasques de reg i adob apareixen soles a Casa.';

  @override
  String get plantTasksTitle => 'A Casa';

  @override
  String get plantTasksHint =>
      'Les plantes que es reguen igual van en una sola tasca.';

  @override
  String get plantPresetHint =>
      'Tria quina planta és i hi posem el seu reg habitual. Ho pots canviar.';

  @override
  String plantKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'pothos': 'Potos',
      'monstera': 'Monstera',
      'ficus': 'Ficus',
      'calathea': 'Calatea',
      'orchid': 'Orquídia',
      'snake': 'Sansevièria',
      'succulent': 'Suculenta',
      'cactus': 'Cactus',
      'herbs': 'Aromàtiques',
      'other': 'Altra',
    });
    return '$_temp0';
  }

  @override
  String get plantName => 'Nom';

  @override
  String get plantRoom => 'On és (opcional)';

  @override
  String get plantRoomHint => 'Sala d\'estar, terrassa…';

  @override
  String get plantWater => 'Reg';

  @override
  String get plantFeed => 'Adob';

  @override
  String get plantNoFeed => 'Sense adob';

  @override
  String get plantTaskNote =>
      'A l\'hivern solen demanar menys aigua: canvia-ho quan vulguis.';

  @override
  String guSavedSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menú al pla per a $count',
      one: 'Menú al pla per a 1',
    );
    return '$_temp0';
  }

  @override
  String get guToShopping => 'El que falta, a la compra';

  @override
  String get guNothingMissing => 'Ho tens tot a casa o ja a la llista';

  @override
  String guAddedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productes a la compra',
      one: '1 producte a la compra',
    );
    return '$_temp0';
  }

  @override
  String guDeleteQ(String title) {
    return 'Vols anul·lar «$title»?';
  }

  @override
  String get guDeleteBody =>
      'Es treuen els seus plats del pla i les tasques que no estiguin fetes.';

  @override
  String guMeal(String meal) {
    String _temp0 = intl.Intl.selectLogic(meal, {
      'breakfast': 'Esmorzar',
      'lunch': 'Dinar',
      'dinner': 'Sopar',
      'snack': 'Berenar',
      'other': 'Menjar',
    });
    return '$_temp0';
  }

  @override
  String guPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persones',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get guCancel => 'Anul·la';

  @override
  String get guNoMenu => 'Encara sense menú';

  @override
  String guTasksDone(int done, int total) {
    return '$done de $total tasques fetes';
  }

  @override
  String get guAddMenu => 'Posa el menú';

  @override
  String get guAdd => 'Venen convidats';

  @override
  String get guEmptyTitle => 'Ve gent a menjar?';

  @override
  String get guEmptyMsg =>
      'Digues quan i quants sou, tria el menú i te\'l deixem al pla, amb el que falta per a la compra i les tasques d\'abans i després.';

  @override
  String get guAddDish => 'Afegeix un plat';

  @override
  String guDefaultTitle(String meal) {
    return '$meal amb convidats';
  }

  @override
  String guTask(String key, String event) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Netejar la casa per a $event',
      'drinks': 'Comprar beguda i gel per a $event',
      'table': 'Parar taula per a $event',
      'cook': 'Cuinar per a $event',
      'dishes': 'Recollir i fregar després de $event',
      'leftovers': 'Desar les sobres de $event',
      'other': '$event',
    });
    return '$_temp0';
  }

  @override
  String guTaskChip(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Netejar el dia abans',
      'drinks': 'Beguda i gel',
      'table': 'Parar taula',
      'cook': 'Cuinar',
      'dishes': 'Recollir i fregar',
      'leftovers': 'Desar sobres',
      'other': 'Altra',
    });
    return '$_temp0';
  }

  @override
  String get guTitle => 'Què és';

  @override
  String get guTitleHint => 'Sopar amb els cosins, aniversari d\'en Leo…';

  @override
  String get guHowMany => 'Quants sou';

  @override
  String get guHowManyHint => 'Comptant els de casa';

  @override
  String get guLess => 'Un menys';

  @override
  String get guMore => 'Un més';

  @override
  String get guMenu => 'Menú';

  @override
  String guMenuHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Va al pla d\'aquell dia per a $count persones.',
      one: 'Va al pla d\'aquell dia per a 1 persona.',
    );
    return '$_temp0';
  }

  @override
  String get guTasks => 'Tasques';

  @override
  String get guTasksHint =>
      'S\'apunten a Casa el dia que toca: el dia abans, aquell dia o l\'endemà.';

  @override
  String xtGuestsDue(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persones',
      one: '1 persona',
    );
    return '$title · $_temp0';
  }

  @override
  String get remCarBody =>
      'Marca-ho fet a Cotxe i t\'avisem la propera vegada.';

  @override
  String remCarSoon(String title, String car) {
    return 'D\'aquí a una setmana: $title ($car)';
  }

  @override
  String get remCarSoonBody => 'Bon moment per demanar cita.';

  @override
  String remGuests(String title) {
    return 'Demà: $title';
  }

  @override
  String remGuestsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Per a $count. Mira el menú, la compra i les tasques.',
      one: 'Per a 1. Mira el menú, la compra i les tasques.',
    );
    return '$_temp0';
  }

  @override
  String get medTitle => 'Farmaciola';

  @override
  String get medExtraSub => 'Medicines, caducitat i avisos de presa';

  @override
  String get medZoneSub => 'Medicines i tiretes';

  @override
  String get medNoDateHint =>
      'Apunta la data de la caixa i t\'avisa abans que caduqui';

  @override
  String medRemoved(String name) {
    return '$name, fora de la farmaciola';
  }

  @override
  String medLeft(String n) {
    return 'En queden $n';
  }

  @override
  String get medNoneLeft => 'No en queda';

  @override
  String medRunningLow(String name) {
    return 'S\'acaba: $name';
  }

  @override
  String medAddedToShopping(String name) {
    return '$name, a la llista (Farmàcia)';
  }

  @override
  String get medReminderOn => 'Avís desat. Només el veus tu';

  @override
  String get medReminderOff => 'Avís tret';

  @override
  String medExpired(String month) {
    return 'Va caducar el $month';
  }

  @override
  String medExpires(String month) {
    return 'Caduca $month';
  }

  @override
  String get medNoDate => 'Sense data';

  @override
  String medReminderTip(String times) {
    return 'Avís a les $times';
  }

  @override
  String get medActions => 'Opcions';

  @override
  String get medTakeOne => 'Gastar-ne una';

  @override
  String get medRemind => 'Avís de presa';

  @override
  String get medRemindEdit => 'Canvia l\'avís';

  @override
  String get medAdd => 'Afegeix medicament';

  @override
  String get medEmptyTitle => 'La farmaciola, a mà';

  @override
  String get medEmptyMsg =>
      'Apunta el que tens a casa i t\'avisa abans que caduqui o s\'acabi.';

  @override
  String get medAll => 'Tot';

  @override
  String get medForAll => 'De tothom';

  @override
  String get medExpiredNote =>
      'El que ha caducat es porta a la farmàcia: allà ho recullen.';

  @override
  String get medNoAdvice =>
      'L\'app no dona consells mèdics. Segueix el que et diguin el teu metge o el teu farmacèutic.';

  @override
  String medCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medicaments',
      one: '1 medicament',
    );
    return '$_temp0';
  }

  @override
  String medCountExpired(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caducats',
      one: '1 caducat',
    );
    return '$_temp0';
  }

  @override
  String medCountSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caduquen aviat',
      one: '1 caduca aviat',
    );
    return '$_temp0';
  }

  @override
  String medCountLow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count s\'acaben',
      one: '1 s\'acaba',
    );
    return '$_temp0';
  }

  @override
  String get medAllGood => 'Tot en data';

  @override
  String get medName => 'Nom';

  @override
  String medForm(String form) {
    String _temp0 = intl.Intl.selectLogic(form, {
      'pills': 'Pastilles',
      'syrup': 'Xarop',
      'sachets': 'Sobres',
      'drops': 'Gotes',
      'cream': 'Crema',
      'spray': 'Esprai',
      'inhaler': 'Inhalador',
      'firstaid': 'Cures',
      'other': 'Altre',
    });
    return '$_temp0';
  }

  @override
  String get medPickExpiry => 'Data de caducitat';

  @override
  String get medFor => 'Per a qui';

  @override
  String get medHowMany => 'Quant en queda';

  @override
  String get medUnitsLeft => 'En queden';

  @override
  String get medPackUnits => 'Una caixa porta';

  @override
  String get medLowAt => 'Avisa quan en quedin';

  @override
  String get medNotes => 'Notes';

  @override
  String get medExpiryTitle => 'Caduca';

  @override
  String get medExpiryHint => 'Surt a la caixa com a CAD o EXP';

  @override
  String get medRemindTitle => 'Avís de presa';

  @override
  String get medRemindPrivate => 'Només ho veus tu';

  @override
  String get medRemindTimes => 'A quines hores';

  @override
  String get medRemindAddTime => 'Afegeix hora';

  @override
  String get medDose => 'Què prens (opcional)';

  @override
  String get medRemindNoEnd => 'Sense data de fi';

  @override
  String medRemindUntil(String date) {
    return 'Fins al $date';
  }

  @override
  String get medRemindRemove => 'Treu l\'avís';

  @override
  String medNotifTitle(String name) {
    return 'Toca: $name';
  }

  @override
  String get medNotifBody => 'El teu avís de presa';

  @override
  String medToCabinet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coses de farmàcia, a la farmaciola',
      one: '1 cosa de farmàcia, a la farmaciola',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoCamera => 'Foto de la caixa';

  @override
  String get medPhotoCameraSub => 'Llegeix el nom, el que porta i la caducitat';

  @override
  String get medPhotoGallery => 'Tria una foto';

  @override
  String get medWriteIt => 'Escriu-ho';

  @override
  String get medPhotoNone => 'No es llegeix cap medicament a la foto';

  @override
  String get medPhotoReading => 'Llegint la caixa…';

  @override
  String medPhotoSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count desats a la farmaciola',
      one: '1 desat a la farmaciola',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoReview => 'Revisa el que es llegeix';

  @override
  String get medPhotoReviewSub =>
      'Toca\'n un per corregir-lo abans de desar-lo.';

  @override
  String medPhotoSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Desa $count',
      one: 'Desa 1',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoAdds => 'Ja el tens: se suma';

  @override
  String medPhotoBox(String n) {
    return 'Porta $n';
  }

  @override
  String get medPhotoNoDate => 'Sense data: mira-la a la caixa';

  @override
  String get homeNumbersTitle => 'Els teus números';

  @override
  String get homeNumbersSub => 'La setmana de casa, calories i despesa';

  @override
  String get shopSyncPlan => 'Actualitzar amb el pla';

  @override
  String get casaAddMore => 'Afegir-ne més';

  @override
  String get casaYourHome => 'La teva casa';

  @override
  String get casaToDo => 'Per fer';

  @override
  String get planChipAi => 'Setmanes llestes';

  @override
  String get planChipMonth => 'Mes';

  @override
  String get planChipSaved => 'Les meves setmanes';

  @override
  String get frzTitle => 'El meu congelador';

  @override
  String frzReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count racions llestes',
      one: '1 ració llesta',
    );
    return '$_temp0';
  }

  @override
  String frzLegendDishes(int count) {
    return '$count de plats';
  }

  @override
  String frzLegendKits(int count) {
    return '$count en bosses';
  }

  @override
  String frzLegendCombos(int count) {
    return '$count per muntar';
  }

  @override
  String get frzEmptyTitle => 'El congelador, al teu favor';

  @override
  String get frzEmptyMsg =>
      'Guarda els plats preparats, marinats a punt per cuinar i ingredients picats com ceba o sofregit per tenir-ho tot a mà.';

  @override
  String get frzSessionTitle => 'Sessió de preparar';

  @override
  String get frzSessionHint =>
      'L\'app la prepara amb el teu temps i el que falta';

  @override
  String get frzWeek => 'Aquesta setmana treus';

  @override
  String get frzThawNight => 'A la nevera la nit abans';

  @override
  String get frzCombos => 'Munta una carmanyola';

  @override
  String get frzCombosHint => 'amb el que ja tens';

  @override
  String frzComboCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dona per a $count carmanyoles',
      one: 'Dona per a 1 carmanyola',
    );
    return '$_temp0';
  }

  @override
  String get frzComboOwn => 'Muntar-ne una altra';

  @override
  String get frzUseSoon => 'Gasta-ho abans';

  @override
  String frzSince(String date) {
    return 'Des del $date';
  }

  @override
  String get frzToPlan => 'Al pla';

  @override
  String get frzDishes => 'Plats llestos';

  @override
  String get frzKits => 'Bosses per cuinar';

  @override
  String get frzPieces => 'Per combinar';

  @override
  String frzRole(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'kit': 'Bossa per cuinar',
      'wrapped': 'Embolicat, un a un',
      'base': 'Base',
      'protein': 'Proteïna',
      'sauce': 'Salsa',
      'veg': 'Verdura',
      'chopped': 'Verdura tallada',
      'other': 'Plat llest',
    });
    return '$_temp0';
  }

  @override
  String frzBags(int bags, int portions) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags bosses',
      one: '1 bossa',
    );
    return '$_temp0 · $portions racions';
  }

  @override
  String frzPortions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count racions',
      one: '1 ració',
    );
    return '$_temp0';
  }

  @override
  String frzOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count productes comprats més, a A casa',
      one: 'I 1 producte comprat més, a A casa',
    );
    return '$_temp0';
  }

  @override
  String frzEntrySub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count racions llestes',
      one: '1 ració llesta',
      zero: 'Plats, marinats i ingredients',
    );
    return '$_temp0';
  }

  @override
  String get frzComboSub => 'Tria\'n una de cada. Tot surt del teu congelador.';

  @override
  String get frzComboNone => 'Sense';

  @override
  String get frzComboNeed =>
      'Per muntar una carmanyola cal una base (arròs, pasta) i una proteïna al congelador.';

  @override
  String get frzComboNow => 'Per ara';

  @override
  String get frzComboFridge => 'A la nevera per demà';

  @override
  String get frzComboDoneNow => 'Fet: descomptat del congelador';

  @override
  String get frzComboDoneFridge => 'Carmanyola a la nevera per demà';

  @override
  String frzComboFacts(int kcal, int protein) {
    return '$kcal kcal · $protein g de proteïna';
  }

  @override
  String get frzComboMicro => 'Uns 5 min de microones';

  @override
  String get frzAnd => 'i';

  @override
  String frzSessionSub(int minutes) {
    return 'Uns $minutes min';
  }

  @override
  String frzSessionSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count àpats resolts per entre setmana',
      one: '1 àpat resolt per entre setmana',
    );
    return '$_temp0';
  }

  @override
  String frzBestDay(String day) {
    return 'Millor el $day: és el teu dia més lliure';
  }

  @override
  String get frzTime30 => '30 min';

  @override
  String get frzTime60 => '1 hora';

  @override
  String get frzTime120 => '2 hores';

  @override
  String get frzProcessor => 'Tinc picadora';

  @override
  String get frzOut => 'Surt d\'aquí';

  @override
  String get frzOrder => 'En aquest ordre';

  @override
  String frzStepCook(String title, int minutes) {
    return 'Posa a coure $title ($minutes min)';
  }

  @override
  String frzStepChop(String list) {
    return 'Pica-ho tot d\'una vegada: $list';
  }

  @override
  String frzStepChopProc(String list) {
    return 'Tritura-ho tot d\'una vegada a la picadora: $list';
  }

  @override
  String frzStepFill(String title, int bags) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: 'Omple $bags bosses',
      one: 'Omple 1 bossa',
    );
    return '$_temp0: $title';
  }

  @override
  String get frzStepCool =>
      'Deixa refredar el que has cuinat, com a molt 1 hora fora, i reparteix-ho en racions';

  @override
  String get frzStepLabel =>
      'Aplana les bosses i al congelador: l\'app apunta les dates';

  @override
  String get frzNew => 'Nova';

  @override
  String frzShopping(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A la compra ($count)',
      one: 'A la compra (1)',
      zero: 'Tens de tot',
    );
    return '$_temp0';
  }

  @override
  String frzShoppingDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coses a la compra',
      one: '1 cosa a la compra',
    );
    return '$_temp0';
  }

  @override
  String get frzDone => 'Fet, al congelador';

  @override
  String frzDoneMsg(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coses noves al congelador',
      one: '1 cosa nova al congelador',
    );
    return '$_temp0';
  }

  @override
  String get frzSessionEmpty => 'En aquest temps no hi cap res. Prova amb més.';

  @override
  String frzOutKit(int bags, int per) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags bosses',
      one: '1 bossa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      per,
      locale: localeName,
      other: '$per racions per bossa',
      one: '1 ració per bossa',
    );
    return '$_temp0 · $_temp1 · es cuina un altre dia';
  }

  @override
  String get frzRemove => 'Treure';

  @override
  String get frzFill => 'Omplir les bosses';

  @override
  String frzNoCookTime(int minutes) {
    return '$minutes min · sense cuinar';
  }

  @override
  String get frzLater => 'El dia que toqui';

  @override
  String get frzToday => 'Avui';

  @override
  String frzCookMinutes(int minutes) {
    return '$minutes min al foc';
  }

  @override
  String get frzPrepare => 'Preparar i al congelador';

  @override
  String get frzPrepareTitle => 'Quantes racions van al congelador?';

  @override
  String frzBagSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bosses de $count racions',
      one: 'Bosses d\'1 ració',
    );
    return '$_temp0';
  }

  @override
  String get frzPrepared => 'Al congelador. Ho tens a El meu congelador.';

  @override
  String get frzEditorLabel => 'Per al congelador';

  @override
  String get frzEditorHint =>
      'Una bossa s\'omple en cru i es cuina un altre dia; una peça es combina en carmanyoles.';

  @override
  String get frzEditorNone => 'No';

  @override
  String get frzRecipesSection => 'Per al congelador';

  @override
  String get frzPieceHint => 'Es reparteix en racions per muntar carmanyoles';

  @override
  String get frzRestock => 'Et queda poc al congelador';

  @override
  String get frzActionPlan => 'Posar-ho al pla';

  @override
  String get frzActionRecipe => 'Veure la recepta';

  @override
  String get frzWrapped => 'Embolicats, un a un';

  @override
  String get frzNoThaw => 'Al forn o al microones, sense descongelar';

  @override
  String frzStepWrap(String title, int count) {
    return 'Embolica un a un amb film o paper d\'alumini: $title ($count)';
  }

  @override
  String get frzWrappedHint => 'Un per persona; s\'escalfa sense descongelar';

  @override
  String frzUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unitats',
      one: '1 unitat',
    );
    return '$_temp0';
  }

  @override
  String get frzGroupReady => 'Plats preparats';

  @override
  String get frzGroupReadyHint => 'Escalfar i menjar';

  @override
  String get frzGroupSemi => 'A punt per cuinar';

  @override
  String get frzGroupSemiHint => 'Marinats i bosses en cru';

  @override
  String get frzGroupIng => 'Ingredients i bases';

  @override
  String get frzGroupIngHint => 'Ceba picada, sofregit, salses i bases';

  @override
  String get frzFilterAll => 'Tot';

  @override
  String get frzOthersTitle => 'Altres al congelador';

  @override
  String get frzOthersHint => 'D’A casa · toca per ordenar';

  @override
  String get frzAdd => 'Afegir';

  @override
  String get frzAddTitle => 'Afegir al congelador';

  @override
  String get frzAddNameHint => 'Ex. Llenties, pollastre marinat, ceba picada…';

  @override
  String get frzAddSave => 'Desa al congelador';

  @override
  String get frzAddSaved => 'Desat a El meu congelador';

  @override
  String get frzActionUse => 'Fer-ne servir 1';

  @override
  String get frzActionUsed => 'Descomptat del congelador';

  @override
  String get frzActionAddOne => 'Afegir-ne 1 més';

  @override
  String get frzActionMove => 'Tipus al congelador';

  @override
  String get frzActionDelete => 'Treure del congelador';

  @override
  String get frzIdeasTitle => 'Idees per preparar';

  @override
  String get frzPickMore => 'Afegir una altra idea';

  @override
  String get frzPickerTitle => 'Tria què vols preparar';

  @override
  String get frzPreviewIngredients => 'Ingredients';

  @override
  String get frzPreviewSteps => 'Com preparar-ho';

  @override
  String get frzPreviewRecipeNote =>
      'En desar-ho al congelador s’afegirà també a les teves receptes.';

  @override
  String get frzShoppingSheetTitle => 'Ingredients que et falten';

  @override
  String frzShoppingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afegir $count a la compra',
      one: 'Afegir 1 a la compra',
    );
    return '$_temp0';
  }

  @override
  String get adTitle => 'Adaptar recepta';

  @override
  String get adEntryHint => 'Canvia ingredients, dieta o picant';

  @override
  String adEntryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Et falten $count: canvia\'ls pel que tens',
      one: 'Et falta 1: canvia\'l pel que tens',
    );
    return '$_temp0';
  }

  @override
  String get adMissingTitle => 'No tinc';

  @override
  String get adMissingHint => 'Ho canvio per alguna cosa que tinguis a casa.';

  @override
  String get adGoalsTitle => 'Fes-la';

  @override
  String adGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'vegetarian': 'Vegetariana',
      'vegan': 'Vegana',
      'glutenFree': 'Sense gluten',
      'lactoseFree': 'Sense lactosa',
      'lighter': 'Més lleugera',
      'moreProtein': 'Més proteïna',
      'lessSpicy': 'Menys picant',
      'quicker': 'Més ràpida',
      'kids': 'Per a petits',
      'cheaper': 'Més barata',
      'other': 'Altra',
    });
    return '$_temp0';
  }

  @override
  String get adNote => 'Una altra cosa (opcional)';

  @override
  String get adGo => 'Adapta';

  @override
  String get adCost => 'Gasta 1 ús del mes.';

  @override
  String get adWorking => 'Adaptant la recepta…';

  @override
  String get adResultTitle => 'Així queda';

  @override
  String get adIngredients => 'Veure tots els ingredients';

  @override
  String get adSaveNew => 'Desa com a recepta nova';

  @override
  String get adReplace => 'Canvia aquesta recepta';

  @override
  String get adReplaceTitle => 'Vols canviar la recepta?';

  @override
  String get adReplaceBody =>
      'La versió d\'ara es perd. Per conservar totes dues, desa-la com a recepta nova.';

  @override
  String get adSavedNew => 'Desada com a recepta nova';

  @override
  String get adReplaced => 'Recepta canviada';

  @override
  String get ptTitle => 'Setmanes llestes';

  @override
  String get ptHint =>
      'Receptes noves per a qui viu a casa. Canvia els menjars d\'aquesta setmana (els que es repeteixen es queden) i refà la compra. Gasta 1 ús del mes.';

  @override
  String ptName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Equilibrada',
      'cheap': 'Barata',
      'quick': 'Ràpida',
      'protein': 'Alta en proteïna',
      'veggie': 'Vegetariana',
      'light': 'Lleugera',
      'noOven': 'Sense forn',
      'lunchbox': 'Per a la carmanyola',
      'kids': 'Per a petits',
      'pantry': 'Amb el de casa',
      'other': 'Setmana',
    });
    return '$_temp0';
  }

  @override
  String ptBlurb(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Llegum, peix i verdura ben repartits',
      'cheap': 'De temporada i sense que sobri res',
      'quick': 'Tot en 30 minuts o menys',
      'protein': '30 g o més per plat',
      'veggie': 'Sense carn ni peix',
      'light': 'Menys calories i sopars suaus',
      'noOven': 'Paella, olla o microones',
      'lunchbox': 'Menjars que aguanten per emportar',
      'kids': 'Plats que agraden als nens',
      'pantry': 'Gasta el que tens i compra poc',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String ptWorking(String name) {
    return 'Preparant la setmana «$name»… triga fins a un minut.';
  }

  @override
  String roomName(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Cuina',
      'bathroom': 'Bany',
      'bedroom': 'Dormitori',
      'living': 'Sala d\'estar',
      'laundry': 'Safareig',
      'outside': 'Terrassa i jardí',
      'other': 'Tota la casa',
    });
    return '$_temp0';
  }

  @override
  String get roomSection => 'Per habitació';

  @override
  String get roomOther => 'Una altra habitació';

  @override
  String get roomPick => 'Quina habitació?';

  @override
  String roomDueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count per a avui',
      one: '1 per a avui',
    );
    return '$_temp0';
  }

  @override
  String roomDoneOf(int done, int total) {
    return '$done de $total avui';
  }

  @override
  String get roomUpToDate => 'Al dia';

  @override
  String roomOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count endarrerides',
      one: '1 endarrerida',
    );
    return '$_temp0';
  }

  @override
  String get roomTasks => 'Tasques';

  @override
  String get roomNoTasks => 'Encara no hi ha tasques aquí.';

  @override
  String get roomNewTask => 'Nova tasca aquí';

  @override
  String repasoTitle(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Repàs de la cuina',
      'bathroom': 'Repàs del bany',
      'bedroom': 'Repàs del dormitori',
      'living': 'Repàs de la sala d\'estar',
      'laundry': 'Repàs del safareig',
      'outside': 'Repàs de la terrassa',
      'other': 'Repàs de la casa',
    });
    return '$_temp0';
  }

  @override
  String repasoSteps(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen':
          'Recollir el taulell: plats al rentaplats, cada cosa al seu lloc|Netejar la vitro|Passar un drap al taulell i la taula|Buidar i eixugar l\'aigüera|Treure les escombraries si són plenes|Escombrar el terra',
      'bathroom':
          'Ventilar|Recollir: tovalloles al seu lloc, roba al cistell|Lavabo i aixeta|Mirall|Vàter|Dutxa o banyera: passar la rasqueta|Escombrar i fregar el terra',
      'bedroom':
          'Obrir cortines i ventilar|Fer el llit|Tauletes de nit: gots a la cuina, papers a les escombraries, superfície neta|Roba al seu lloc: la bruta al cistell|Còmoda: endreçar i passar un drap|Treure la pols',
      'living':
          'Ventilar|Recollir: cada cosa al seu lloc|Coixins i mantes al seu lloc|Taula: endreçar i passar un drap|Treure la pols|Aspirar',
      'laundry':
          'Posar o estendre la rentadora|Plegar i desar la roba seca|Netejar el filtre de l\'assecadora|Ordenar els productes',
      'outside':
          'Recollir|Regar les plantes|Netejar la taula i les cadires|Escombrar',
      'other': 'Ventilar|Recollir|Treure la pols|Aspirar',
    });
    return '$_temp0';
  }

  @override
  String repasoInfo(int steps, int minutes) {
    return '$steps passos · uns $minutes min';
  }

  @override
  String get repasoStart => 'Comença el repàs';

  @override
  String get repasoAdd => 'Afegeix repàs';

  @override
  String get repasoAddHint =>
      'Una llista curta per deixar-la llesta en uns minuts. Pots canviar els passos.';

  @override
  String repasoAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Repàs fa $days dies',
      one: 'Repàs fet ahir',
      zero: 'Repàs fet avui',
    );
    return '$_temp0';
  }

  @override
  String get repasoNever => 'Encara sense repassar';

  @override
  String repasoLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En queden $count',
      one: 'En queda 1',
      zero: 'Tot fet',
    );
    return '$_temp0';
  }

  @override
  String get repasoFinish => 'Acaba el repàs';

  @override
  String get repasoFinishEarly => 'Acaba encara que falti alguna cosa';

  @override
  String get tskWhere => 'On?';

  @override
  String get tskSteps => 'Passos del repàs';

  @override
  String get tskStepsHint =>
      'Un per línia. «Tauleta de nit: gots a la cuina» afegeix detall.';

  @override
  String tskStepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passos',
      one: '1 pas',
    );
    return '$_temp0';
  }

  @override
  String get hiDocuments => 'Papers';

  @override
  String get hiFieldDocument => 'Quin paper és';

  @override
  String get hiFieldLocation => 'On és l\'original';

  @override
  String get hiFieldBackup => 'On és la còpia';

  @override
  String get hiFieldExpiry => 'Data de caducitat';

  @override
  String hiExpires(String date) {
    return 'Caduca el $date';
  }

  @override
  String hiExpired(String date) {
    return 'Va caducar el $date';
  }

  @override
  String hiCopyAt(String where) {
    return 'Còpia: $where';
  }

  @override
  String hiDocGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'identity': 'Identitat',
      'health': 'Salut',
      'money': 'Diners i assegurances',
      'home': 'Casa i cotxe',
      'other': 'Altres',
    });
    return '$_temp0';
  }

  @override
  String hiDocPreset(String doc) {
    String _temp0 = intl.Intl.selectLogic(doc, {
      'dni': 'DNI',
      'passport': 'Passaport',
      'license': 'Carnet de conduir',
      'health': 'Targeta sanitària',
      'family': 'Llibre de família',
      'deeds': 'Escriptures de la casa',
      'car': 'Permís de circulació',
      'other': 'Paper',
    });
    return '$_temp0';
  }

  @override
  String docDueText(String title) {
    return '$title caduca';
  }

  @override
  String remDoc(String title, String date) {
    return '$title caduca el $date';
  }

  @override
  String get remDocBody => 'Demana cita per renovar-lo amb temps.';

  @override
  String kidSnackProduct(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'bocadillo': 'Pa d\'entrepà',
      'sandwich': 'Pa de motlle',
      'fruta': 'Fruita',
      'yogur': 'Iogurt líquid',
      'galletas': 'Galetes',
      'york': 'Pernil dolç',
      'pavo': 'Pit de gall dindi',
      'queso': 'Formatge a llesques',
      'serrano': 'Pernil salat',
      'tortilla': 'Ous',
      'other': 'Xoriço',
    });
    return '$_temp0';
  }

  @override
  String kidSnackItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'bocadillo': 'Entrepà',
      'sandwich': 'Sandvitx',
      'fruta': 'Fruita',
      'yogur': 'Iogurt',
      'other': 'Galetes',
    });
    return '$_temp0';
  }

  @override
  String kidFilling(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Pernil dolç',
      'pavo': 'Gall dindi',
      'queso': 'Formatge',
      'serrano': 'Pernil salat',
      'tortilla': 'Truita',
      'other': 'Xoriço',
    });
    return '$_temp0';
  }

  @override
  String kidSandwichItem(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Entrepans de pernil dolç',
      'pavo': 'Entrepans de gall dindi',
      'queso': 'Entrepans de formatge',
      'serrano': 'Entrepans de pernil salat',
      'tortilla': 'Entrepans de truita',
      'chorizo': 'Entrepans de xoriço',
      'other': 'Entrepans',
    });
    return '$_temp0';
  }

  @override
  String get kidSchoolTitle => 'Menjador';

  @override
  String kidHolidaysUntil(String date) {
    return 'De vacances fins al $date';
  }

  @override
  String get kidHolidaysHint =>
      'Sense menjador, esmorzar ni extraescolars fins aquell dia.';

  @override
  String get kidHolidaysEnd => 'Ja hi ha escola';

  @override
  String get kidSnackTitle => 'Esmorzar per a l\'escola';

  @override
  String get kidSnackDays => 'Quins dies';

  @override
  String get kidSnackWhat => 'Què s\'emporta';

  @override
  String get kidSnackFillings => 'Farciment';

  @override
  String kidFrozenCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrepans congelats',
      one: '1 entrepà congelat',
      zero: 'Cap entrepà congelat',
    );
    return '$_temp0';
  }

  @override
  String get kidFrozenAdd => 'Apunta';

  @override
  String get kidFrozenHow =>
      'Embolica\'ls un a un, sense enciam, tomàquet ni maionesa. Aguanten un mes. Treu-lo al matí i a l\'hora del pati serà a punt.';

  @override
  String get kidFrozenSave => 'Desa al congelador';

  @override
  String kidFrozenSaved(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrepans al congelador',
      one: '1 entrepà al congelador',
    );
    return '$_temp0';
  }

  @override
  String get kidHowMany => 'Quants';

  @override
  String get kidActivitiesTitle => 'Extraescolars';

  @override
  String get kidActivitiesEmpty => 'Surten a Avui el dia que toca.';

  @override
  String get kidActivityAdd => 'Afegeix extraescolar';

  @override
  String get kidActivityName => 'Què és';

  @override
  String get kidActivityDays => 'Quins dies';

  @override
  String get kidActivityTime => 'A quina hora';

  @override
  String get kidActivityNoTime => 'Sense hora';

  @override
  String get kidActivityBring => 'Què cal portar (opcional)';

  @override
  String kidActivityDelete(String name) {
    return 'Vols eliminar $name?';
  }

  @override
  String kidActivitySuggest(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'natacion': 'Natació',
      'futbol': 'Futbol',
      'ingles': 'Anglès',
      'musica': 'Música',
      'baile': 'Dansa',
      'other': 'Judo',
    });
    return '$_temp0';
  }

  @override
  String kidActivityLine(String name, String kid, String time) {
    return '$name de $kid a les $time';
  }

  @override
  String kidActivityLineNoTime(String name, String kid) {
    return 'Avui $name de $kid';
  }

  @override
  String kidActivityBringLine(String what) {
    return 'Portar: $what';
  }

  @override
  String kidSandwichToday(String names) {
    return 'Treu del congelador l\'entrepà de $names';
  }

  @override
  String kidSandwichTomorrow(String names) {
    return 'Demà: entrepà del congelador per a $names';
  }

  @override
  String get kidSandwichTaken => 'Tret del congelador';

  @override
  String kidSnackToday(String names, String what) {
    return 'Esmorzar de $names: $what';
  }

  @override
  String get kidPlanSnack => 'Esmorzar de l\'escola';

  @override
  String kidPlanCanteen(String names) {
    return 'Menjador: $names';
  }

  @override
  String remSandwich(String names) {
    return 'Treu l\'entrepà de $names';
  }

  @override
  String get remSandwichBody =>
      'Del congelador a la motxilla: a l\'hora del pati serà a punt.';

  @override
  String remActivityBody(String what) {
    return 'Recorda: $what';
  }

  @override
  String kidSnackWith(String item, String filling) {
    return '$item de $filling';
  }

  @override
  String get kidOther => 'Un altre…';

  @override
  String get kidOtherSnack => 'Què més s\'emporta?';

  @override
  String get kidOtherFilling => 'Un altre farciment';

  @override
  String kidSandwichCustom(String filling) {
    return 'Entrepans de $filling';
  }

  @override
  String get kidFrozenSheetTitle => 'Entrepans congelats';

  @override
  String get kidWeekTitle => 'La seva setmana';

  @override
  String get kidWeekHint => 'Toca un dia per canviar-lo';

  @override
  String get kidAtHome => 'A casa';

  @override
  String get kidSnackShort => 'Esmorzar';

  @override
  String get kidSnackNone => 'No s\'emporta esmorzar';

  @override
  String get kidTapToSet => 'Toca per triar';

  @override
  String get kidSnackStop => 'No s\'emporta res';

  @override
  String get kidHolidaysTitle => 'Vacances';

  @override
  String get kidSchoolOn => 'Hi ha escola';

  @override
  String get kidHolidaysTap => 'Toca si és de vacances';

  @override
  String shopCartCount(int count) {
    return '$count al carro';
  }

  @override
  String get shopCompareShort => 'Comparar';

  @override
  String get tskStartTypical => 'Comença amb les de sempre';

  @override
  String get savedSharesTitle => 'Receptes que vas desar';

  @override
  String get savedSharesHint =>
      'Les vas desar des de Compartir sense sortir de l\'app. Importa-les quan vulguis.';

  @override
  String get savedSharesLater => 'Després';

  @override
  String get kidCanteenAsk => 'Dina al menjador entre setmana?';

  @override
  String get kidCanteenWeekdays => 'Sí, de dilluns a divendres';

  @override
  String get kidCanteenNever => 'No, dina a casa';

  @override
  String get shopRangeTitle => 'Per a quants dies?';

  @override
  String get shopRangeHint =>
      'La llista porta el que demanen els àpats del pla en aquests dies.';

  @override
  String get shopRangeTwo => 'Avui i demà';

  @override
  String get shopRangeThree => 'Els propers 3 dies';

  @override
  String get shopRangeWeek => 'Tota la setmana';

  @override
  String get avPhotoGallery => 'La teva foto';

  @override
  String get avPhotoCamera => 'Fer foto';

  @override
  String get hiFieldOwner => 'De qui és?';

  @override
  String get hiOwnerHome => 'De la casa';

  @override
  String hiOwnerOf(String name) {
    return 'De $name';
  }

  @override
  String get billPayDay => 'Dia de cobrament';

  @override
  String get billPayDayNone => 'Sense dia fix';

  @override
  String billPaysOn(int day) {
    return 'Es cobra el dia $day';
  }

  @override
  String modPetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mascotes',
      one: '1 mascota',
    );
    return '$_temp0';
  }

  @override
  String get modPetsSub => 'Menjar, vacunes i veterinari, a mà';

  @override
  String modCarsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cotxes',
      one: '1 cotxe',
    );
    return '$_temp0';
  }

  @override
  String get modCarsSub => 'ITV, assegurança i revisions sense ensurts';

  @override
  String modGuestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count àpats amb convidats',
      one: '1 àpat amb convidats',
      zero: 'Res a la vista',
    );
    return '$_temp0';
  }

  @override
  String get modGuestsSub => 'Menú, compra i tasques de cada àpat';

  @override
  String modBillsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count factures i contractes',
      one: '1 factura o contracte',
    );
    return '$_temp0';
  }

  @override
  String get modBillsSub => 'El que pagues i quan es renova';

  @override
  String get warmNothingSoon => 'tot en data';

  @override
  String get casaAlsoForHome => 'Per a casa teva també';

  @override
  String get casaTurnOn => 'Activa';

  @override
  String get casaManage => 'Afegeix o treu apartats';

  @override
  String get loginCheckEmailTitle => 'Mira el correu';

  @override
  String loginCheckEmailBody(String email) {
    return 'T\'hem enviat un enllaç a $email. Obre\'l des d\'aquest mòbil i entraràs directament.';
  }

  @override
  String get loginCheckEmailDone => 'Ja l\'he confirmat';

  @override
  String get loginEmailResend => 'Torna a enviar el correu';

  @override
  String get loginEmailResent => 'Te l\'hem tornat a enviar.';

  @override
  String planPastEmpty(String meals) {
    return 'Ja ha passat sense apuntar: $meals';
  }

  @override
  String get planPastEmptyAdd => 'Apuntar';

  @override
  String get planFillThisDay => 'Omple aquest dia';

  @override
  String planFillDays(int count) {
    return 'Omple aquests $count dies';
  }

  @override
  String tskSplitFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasques sense ningú',
      one: '1 tasca sense ningú',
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
      other: '$count tasques repartides a parts iguals',
      one: '1 tasca repartida',
    );
    return '$_temp0';
  }

  @override
  String homeFreezeFirst(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Congela-ho ja: $names. Caduquen abans del dia del pla',
      one: 'Congela-ho ja: $names. Caduca abans del dia del pla',
    );
    return '$_temp0';
  }

  @override
  String get homeFreezeFirstSub =>
      'Passa-ho al congelador i treu-ho el dia abans';

  @override
  String get homeJoinName => 'El teu nom';

  @override
  String get homeJoinNameNeeded =>
      'Digues-nos el teu nom perquè a casa sàpiguen qui ets';

  @override
  String get cmTimeUp => 'S\'ha acabat el temps';

  @override
  String get cmResume => 'Continuar cuinant';

  @override
  String get cmLateAlarm => 'Amb el mòbil bloquejat pot sonar amb retard.';

  @override
  String get cmAllow => 'Permetre';

  @override
  String get cmLess => 'Menys temps';

  @override
  String get cmMore => 'Més temps';

  @override
  String voiceLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Queden $minutes minuts',
      one: 'Queda 1 minut',
    );
    return '$_temp0.';
  }

  @override
  String get cmNextShort => 'Següent';

  @override
  String cmSetTimer(int minutes) {
    return 'Posar $minutes min';
  }

  @override
  String get homeCookedDone => 'Ja està feta';

  @override
  String get pcPlanDeducted =>
      'El pla ja ho va descomptar d’A casa a la seva hora.';

  @override
  String get fsTasks => 'Posa les tasques de casa';

  @override
  String get fsTasksSub => 'Comença amb les de sempre i treu les que no feu.';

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
