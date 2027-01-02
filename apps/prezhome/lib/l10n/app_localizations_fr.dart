// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String avTitle(String name) {
    return 'Choisis le dessin de $name';
  }

  @override
  String get avPick => 'Dessin de profil';

  @override
  String get avSub =>
      'Visible dans les tâches, la répartition et le tableau des scores';

  @override
  String get avUseInitial => 'Initiale';

  @override
  String avChange(String name) {
    return 'Changer le dessin de $name';
  }

  @override
  String tabLabel(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'inicio': 'Aujourd\'hui',
      'comidas': 'Repas',
      'compra': 'Courses',
      'despensa': 'Garde-manger',
      'tareas': 'Maison',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get country => 'Pays';

  @override
  String get countryHint => 'Devise, supermarchés et prix de référence';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get back => 'Retour';

  @override
  String get oneMoment => 'Un instant…';

  @override
  String get retry => 'Réessayer';

  @override
  String get loginAccountCreated => 'Compte créé. Bienvenue sur PrezHome';

  @override
  String get loginConfirmEmailSent =>
      'Nous t\'avons envoyé un e-mail pour confirmer ton compte. Ouvre-le sur ce téléphone et tu seras connecté.';

  @override
  String get loginAuthError => 'Erreur de connexion';

  @override
  String loginProviderError(String provider) {
    return 'Impossible de se connecter avec $provider';
  }

  @override
  String get loginResetNeedsEmail =>
      'Saisis d\'abord ton e-mail et je t\'enverrai un lien pour réinitialiser ton mot de passe.';

  @override
  String get loginResetSent =>
      'Je t\'ai envoyé un e-mail pour réinitialiser ton mot de passe.';

  @override
  String get loginResetError => 'Impossible d\'envoyer l\'e-mail';

  @override
  String get loginWelcomeBack => 'Bon retour';

  @override
  String get loginCreateAccount => 'Crée ton compte';

  @override
  String get loginTagline => 'PrezHome, ta maison organisée';

  @override
  String loginContinueWith(String provider) {
    return 'Continuer avec $provider';
  }

  @override
  String get loginOrEmail => 'ou avec ton e-mail';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginEmailInvalid => 'Saisis un e-mail valide';

  @override
  String get loginPassword => 'Mot de passe';

  @override
  String get loginShowPassword => 'Afficher le mot de passe';

  @override
  String get loginHidePassword => 'Masquer le mot de passe';

  @override
  String get loginPasswordShort => '6 caractères minimum';

  @override
  String get loginForgot => 'Mot de passe oublié ?';

  @override
  String get loginSignIn => 'Se connecter';

  @override
  String get loginSignUp => 'M\'inscrire';

  @override
  String get loginNoAccount => 'Pas de compte ? Inscris-toi';

  @override
  String get loginHaveAccount => 'Déjà un compte ? Connecte-toi';

  @override
  String get homeCodeFormat =>
      'Le code contient 8 lettres et chiffres (par exemple ABCD-EFGH).';

  @override
  String get homeSetupError => 'Impossible de configurer le foyer';

  @override
  String get homeLastStep => 'Dernière étape : ton foyer';

  @override
  String get homeCreateHint =>
      'Crée-le maintenant et, quand tu veux, invite les personnes qui vivent avec toi depuis Aujourd\'hui.';

  @override
  String get homeCreate => 'Créer mon foyer';

  @override
  String get homeInvited => 'On m\'a invité dans un foyer';

  @override
  String get homeInviteCode => 'Code d\'invitation';

  @override
  String get homeJoin => 'Rejoindre un foyer';

  @override
  String get sessionLoadError => 'Impossible de charger ton profil.';

  @override
  String get onbSectionHome => 'Ton foyer';

  @override
  String get onbPeopleTitle => 'Qui vit à la maison ?';

  @override
  String get onbPeopleHint =>
      'Même ceux qui n\'utiliseront pas l\'appli. Cela règle les portions, les tâches et l\'espace des petits.';

  @override
  String get onbSectionGoals => 'Ce qui t\'occupe';

  @override
  String get onbGoalsTitle => 'Qu\'aimerais-tu te sortir de la tête ?';

  @override
  String get onbGoalsHint =>
      'Choisis tout ce que tu veux. Le reste sera masqué.';

  @override
  String get onbPickOne => 'Choisis-en au moins une';

  @override
  String onbContinueCount(int count) {
    return 'Continuer ($count)';
  }

  @override
  String get onbSectionKitchen => 'En cuisine';

  @override
  String get onbCookingTitle => 'Comment cuisinez-vous ?';

  @override
  String get onbCookingHint =>
      'Ainsi on sait s\'il faut organiser des fournées et le congélateur.';

  @override
  String get onbSectionShopping => 'Les courses';

  @override
  String get onbShopTitle => 'Où fais-tu tes courses ?';

  @override
  String get onbShopHint =>
      'Le premier sera ton supermarché principal : nous y chercherons les produits de ta liste de courses.';

  @override
  String get onbSkipSeeHome => 'Passer et voir mon foyer';

  @override
  String get onbSeeHome => 'Voir mon foyer';

  @override
  String get onbSlogan => 'Une maison en ordre, l\'esprit tranquille.';

  @override
  String get onbStart => 'Commencer';

  @override
  String get onbHaveAccount => 'J\'ai déjà un compte';

  @override
  String get onbOneLess => 'Une de moins';

  @override
  String get onbOneMore => 'Une de plus';

  @override
  String onbPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: 'Juste moi',
    );
    return '$_temp0';
  }

  @override
  String get onbProfileBadge => 'Ton profil de foyer';

  @override
  String onbProfileName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo': 'En solo',
      'duo': 'Le duo',
      'tribu': 'La tribu',
      'other': 'La famille',
    });
    return '$_temp0';
  }

  @override
  String onbProfileDescription(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo':
          'Toute la maison repose sur toi. PrezHome se souvient de ce qu\'il y a, de ce qui périme et de ce qu\'il faut faire, pour que tu n\'aies pas à le faire.',
      'duo':
          'Deux personnes, une maison. PrezHome répartit la charge de façon visible, pour que personne ne garde tout en tête.',
      'familia':
          'Chacun avec ses horaires, ses goûts et ses affaires. PrezHome planifie repas, courses et tâches en pensant à tous, et rappelle à chacun ce qui le concerne.',
      'other':
          'Beaucoup de bouches et beaucoup de choses à la fois. PrezHome planifie repas, courses et tâches pour tous, et rappelle à chacun ce qui le concerne.',
    });
    return '$_temp0';
  }

  @override
  String get onbLoadToday => 'Charge mentale aujourd\'hui';

  @override
  String get onbLoadWithApp => 'Avec PrezHome';

  @override
  String onbLoad(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'lourde',
      'medium': 'moyenne',
      'other': 'légère',
    });
    return '$_temp0';
  }

  @override
  String get onbCreateAccount => 'Créer mon compte';

  @override
  String onbFeature(String f) {
    String _temp0 = intl.Intl.selectLogic(f, {
      'compra': 'Liste de courses',
      'comidas': 'Ce qu\'on mange',
      'despensa': 'Placards et dates de péremption',
      'tareas': 'La maison et ses tâches',
      'other': 'Dépenses de la maison',
    });
    return '$_temp0';
  }

  @override
  String goalLabel(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Ce qu\'on mange',
      'compra': 'Les courses',
      'despensa': 'Ce qu\'il y a à la maison',
      'tareas': 'Tâches ménagères',
      'lote': 'Cuisiner en avance',
      'other': 'Dépenses de la maison',
    });
    return '$_temp0';
  }

  @override
  String goalHint(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Planning des repas et recettes',
      'compra': 'Une liste qui s\'écrit toute seule',
      'despensa': 'Placards, frigo et dates de péremption',
      'tareas': 'Répartition juste et rappels',
      'lote': 'Boîtes et congélateur organisés',
      'other': 'Budget et tickets',
    });
    return '$_temp0';
  }

  @override
  String cookingLabel(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Chaque jour',
      'lote': 'En avance',
      'mixto': 'Un peu des deux',
      'other': 'Presque jamais',
    });
    return '$_temp0';
  }

  @override
  String cookingHint(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Je cuisine sur le moment',
      'lote': 'Je prépare plusieurs jours d\'un coup',
      'mixto': 'Certains jours en avance',
      'other': 'Je mange dehors ou un truc rapide',
    });
    return '$_temp0';
  }

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Bonjour',
      'afternoon': 'Bon après-midi',
      'other': 'Bonsoir',
    });
    return '$_temp0';
  }

  @override
  String get homeCustomize => 'Personnaliser Aujourd\'hui';

  @override
  String get homeYourData => 'Tes données';

  @override
  String get homeYourHome => 'Ton foyer';

  @override
  String homeTodayTag(String meal) {
    return 'Aujourd\'hui · $meal';
  }

  @override
  String mealType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Petit-déjeuner',
      'lunch': 'Déjeuner',
      'snack': 'Goûter',
      'dinner': 'Dîner',
      'dessert': 'Dessert',
      'drink': 'Boisson',
      'other': 'Repas',
    });
    return '$_temp0';
  }

  @override
  String get homeEatingOut => 'À l\'extérieur';

  @override
  String get homeWhatToEat => 'Qu\'est-ce qu\'on mange aujourd\'hui ?';

  @override
  String get homeNothingPlanned =>
      'Rien n\'est encore prévu pour aujourd\'hui.';

  @override
  String get homePlan => 'Planifier';

  @override
  String get homeWithWhatIHave => 'Avec ce que j\'ai';

  @override
  String get homeExpiring => 'Bientôt périmé';

  @override
  String homeTasksToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tâches aujourd\'hui',
      one: 'Tâche aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get homeInShopping => 'Sur la liste';

  @override
  String get homeShortcuts => 'Raccourcis';

  @override
  String get homeForToday => 'Pour aujourd\'hui';

  @override
  String get homeSeeAll => 'Tout voir';

  @override
  String get homeYourDay => 'Votre journée';

  @override
  String get homeNextUp => 'Prochaine étape';

  @override
  String get homeNextDone => 'Fait';

  @override
  String get homeNextLater => 'Plus tard';

  @override
  String get homeNextOpen => 'Voir';

  @override
  String homeDefrost(String names) {
    return 'À sortir du congélateur : $names';
  }

  @override
  String homeExpiringLine(String names) {
    return 'Bientôt périmé : $names';
  }

  @override
  String homeExpiredLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits périmés',
      one: '1 produit périmé',
    );
    return '$_temp0';
  }

  @override
  String homeExpiredShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count périmés',
      one: '1 périmé',
    );
    return '$_temp0';
  }

  @override
  String homeMoreTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'et $count tâches de plus',
      one: 'et 1 tâche de plus',
    );
    return '$_temp0';
  }

  @override
  String homeShoppingLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits sur la liste de courses',
      one: '1 produit sur la liste de courses',
    );
    return '$_temp0';
  }

  @override
  String get homeAllDone => 'La maison est à jour';

  @override
  String get homeAllDoneSub => 'Il ne reste rien à faire aujourd\'hui.';

  @override
  String homePoints(int points) {
    return '$points pts';
  }

  @override
  String homePointsSnack(int points) {
    return '+$points points';
  }

  @override
  String get homeToday => 'Aujourd\'hui';

  @override
  String get homeTomorrow => 'Demain';

  @override
  String get homeCaloriesTitle => 'Calcule ton objectif de calories';

  @override
  String get homeCaloriesHint =>
      'Réponds à quelques questions rapides et j\'adapterai PrezHome pour toi.';

  @override
  String homeOf(String total) {
    return 'sur $total';
  }

  @override
  String get homeCaloriesToday => 'Calories du jour';

  @override
  String homeKcal(int kcal) {
    return '$kcal kcal';
  }

  @override
  String homeKcalLeft(int kcal) {
    return 'Il te reste $kcal kcal';
  }

  @override
  String homeKcalOver(int kcal) {
    return '$kcal kcal de trop';
  }

  @override
  String get homeMonthSpend => 'Dépenses du mois';

  @override
  String homeMoneyLeft(String amount) {
    return 'Il te reste $amount';
  }

  @override
  String homeMoneyOver(String amount) {
    return '$amount au-dessus du budget';
  }

  @override
  String get save => 'Enregistrer';

  @override
  String get homeCardsSection => 'Cartes (glisse pour réordonner)';

  @override
  String get homeQuickSection => 'Accès rapides';

  @override
  String get homeQuickHint =>
      'Choisis les raccourcis affichés en haut d\'Aujourd\'hui.';

  @override
  String dashCard(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'meals': 'Repas du jour',
      'calories': 'Calories du jour',
      'tasks': 'Tâches',
      'other': 'Dépenses du mois',
    });
    return '$_temp0';
  }

  @override
  String quickAction(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'add_inventory': 'Ajouter aux placards',
      'scan_ticket': 'Scanner un ticket',
      'shopping': 'Liste de courses',
      'add_recipe': 'Nouvelle recette',
      'meal_plan': 'Planning de la semaine',
      'other': 'Journal des calories',
    });
    return '$_temp0';
  }

  @override
  String get shopPickStore => 'Choisir un supermarché';

  @override
  String get shopStoreModeOn => 'Je suis au magasin';

  @override
  String get shopStoreModeOff => 'Quitter le mode magasin';

  @override
  String get shopAddFromPlan => 'Ajouter le planning de la semaine';

  @override
  String get shopListOptions => 'Options de la liste';

  @override
  String get shopAllInCart => 'Tout est dans le panier';

  @override
  String shopPending(int pending, int done) {
    return '$pending à acheter · $done dans le panier';
  }

  @override
  String shopUnpriced(int count) {
    return ' · $count sans prix';
  }

  @override
  String get shopAddProduct => 'Ajouter un produit';

  @override
  String get shopSearchStore => 'Chercher au supermarché';

  @override
  String get shopAddDetailed => 'Ajouter avec détails';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get less => 'Moins';

  @override
  String get more => 'Plus';

  @override
  String shopAdded(String name) {
    return '$name, ajouté';
  }

  @override
  String shopAdd(String name) {
    return 'Ajouter $name';
  }

  @override
  String get shopLiveOffline =>
      'Pas de connexion en direct pour l\'instant ; la liste se mettra à jour au rechargement.';

  @override
  String get couldNotUpdate => 'Impossible de mettre à jour';

  @override
  String shopSavedToPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits rangés à la maison',
      one: '1 produit rangé à la maison',
    );
    return '$_temp0';
  }

  @override
  String get shopRemoveFromList => 'Retirer de la liste';

  @override
  String shopRemovedOne(String name) {
    return '\"$name\" retiré';
  }

  @override
  String get couldNotChangePhoto => 'Impossible de changer la photo';

  @override
  String get shopAddToList => 'Ajouter à la liste';

  @override
  String get shopTypeFood => 'Alimentation';

  @override
  String get shopTypeHome => 'Maison/Ménage';

  @override
  String get name => 'Nom';

  @override
  String get product => 'Produit';

  @override
  String get quantity => 'Quantité';

  @override
  String get unit => 'Unité';

  @override
  String get cancel => 'Annuler';

  @override
  String get add => 'Ajouter';

  @override
  String get nameEmpty => 'Le nom ne peut pas être vide.';

  @override
  String get couldNotAdd => 'Impossible d\'ajouter';

  @override
  String get shopPlanAllAtHome =>
      'Tu as déjà à la maison tout ce qu\'il faut pour le planning';

  @override
  String shopAddedFromPlan(int count) {
    return '$count produits du planning ajoutés';
  }

  @override
  String get shopListTitle => 'Liste de courses';

  @override
  String get shopMainList => 'Liste principale';

  @override
  String get couldNotCreateList => 'Impossible de créer la liste';

  @override
  String get shopRecipesUseStore =>
      'Les produits de ta liste seront cherchés dans ce supermarché. Les recettes marchent partout.';

  @override
  String get shopStoreSaveError =>
      'Impossible d\'enregistrer le supermarché. Réessaie.';

  @override
  String get shopGroupByAisle => 'Grouper par rayon';

  @override
  String get shopGroupHint => 'Légumes, viande, ménage…';

  @override
  String get shopShowPhotos => 'Afficher les photos des produits';

  @override
  String get shopShowIcons =>
      'Afficher des dessins quand il n\'y a pas de photo';

  @override
  String get shopMyLists => 'Mes listes';

  @override
  String get categories => 'Catégories';

  @override
  String get shopFinish => 'Terminer les courses';

  @override
  String shopFinishCount(int count) {
    return 'Terminer les courses ($count)';
  }

  @override
  String get shopScanTicket => 'Scanner le ticket';

  @override
  String get shopAllBought => 'Tout au panier';

  @override
  String get shopToBuy => 'À acheter';

  @override
  String get shopUsual => 'L\'habituel';

  @override
  String get shopInCart => 'Dans le panier';

  @override
  String shopRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits retirés',
      one: '1 produit retiré',
    );
    return '$_temp0';
  }

  @override
  String get couldNotRemove => 'Impossible de retirer';

  @override
  String get undo => 'Annuler';

  @override
  String get couldNotUndo => 'Impossible d\'annuler';

  @override
  String get shopToCart => 'Au panier';

  @override
  String get shopFromPlan => 'Du planning';

  @override
  String get shopCountIn => 'Compter en';

  @override
  String get shopCountPack => 'Emballages du magasin';

  @override
  String get shopCountPiece => 'Pièces';

  @override
  String get shopCountWeight => 'Poids ou volume';

  @override
  String get shopPackNotFound => 'Emballage introuvable dans ton magasin';

  @override
  String shopPackNeed(String need) {
    return 'pour $need';
  }

  @override
  String get changePhoto => 'Changer la photo';

  @override
  String get shopEmptyTitle => 'Ta liste est vide';

  @override
  String get shopEmptyHint =>
      'Écris en haut ce dont tu as besoin ou importe le planning.';

  @override
  String get shopFromPlanAction => 'Depuis le planning';

  @override
  String get shopDoneTitle => 'Courses terminées';

  @override
  String get shopDoneHint => 'Tu as tout ce qui est sur la liste. Bien joué !';

  @override
  String panUsedInOne(String meal) {
    return 'Retiré ce que tu as utilisé pour $meal';
  }

  @override
  String panUsedInMany(int count) {
    return 'Retiré ce que tu as utilisé pour $count repas du planning';
  }

  @override
  String get view => 'Voir';

  @override
  String get couldNotDelete => 'Impossible de supprimer';

  @override
  String panNoLongerShop(String name) {
    return '$name n\'apparaîtra plus dans les courses.';
  }

  @override
  String panBackToShop(String name) {
    return '$name réapparaîtra dans les courses.';
  }

  @override
  String panCouldNotMarkOut(String name) {
    return 'Impossible de marquer $name comme épuisé';
  }

  @override
  String panMarkedOut(String name) {
    return 'J\'ai marqué $name comme épuisé.';
  }

  @override
  String panOutNotAdded(String name) {
    return '$name est épuisé, mais je n\'ai pas pu l\'ajouter aux courses';
  }

  @override
  String panAlreadyInList(String name) {
    return '$name est déjà sur ta liste de courses.';
  }

  @override
  String panAddedToShop(String name) {
    return 'J\'ai ajouté $name aux courses';
  }

  @override
  String get panAddManual => 'Ajouter à la main';

  @override
  String get panScanBarcode => 'Scanner le code-barres';

  @override
  String get panFreezeDish => 'Plat cuisiné au congélateur';

  @override
  String get panFreezeDishHint => 'Choisis la recette et le nombre de portions';

  @override
  String get panSaveRecipeFirst => 'Enregistre d\'abord une recette.';

  @override
  String get panWhichDish => 'Quel plat vas-tu congeler ?';

  @override
  String get panHowManyServings => 'Combien de portions congèles-tu ?';

  @override
  String get panTitle => 'Placards et frigo';

  @override
  String get panAddTooltip => 'Ajouter aux placards';

  @override
  String get panLoadError => 'Impossible de charger l\'inventaire';

  @override
  String get panEmptyTitle => 'Tes placards sont vides';

  @override
  String get panEmptyHint =>
      'Ajoute ce que tu as chez toi ou coche tes courses et ça arrivera tout seul.';

  @override
  String get panAddProduct => 'Ajouter un produit';

  @override
  String get panWhatToCook => 'Qu\'est-ce que je cuisine avec ça ?';

  @override
  String panReviewTitle(int position, int total) {
    return 'Vérification rapide · $position sur $total';
  }

  @override
  String panReviewAsk(String name) {
    return 'Encore bon : $name ?';
  }

  @override
  String panReviewExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return 'Périmé depuis $_temp0';
  }

  @override
  String get panReviewOk => 'Encore bon';

  @override
  String get panReviewUsed => 'Terminé';

  @override
  String get panReviewThrown => 'À la poubelle';

  @override
  String get panExpiringHeader => 'Périmés et bientôt périmés';

  @override
  String get panNothingHere => 'Rien ici.';

  @override
  String kitchenZone(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'nevera': 'Frigo',
      'congelador': 'Congélateur',
      'despensa': 'Placards',
      'bebidas': 'Boissons',
      'especias': 'Condiments',
      'limpieza': 'Ménage',
      'hogar': 'Divers',
      'other': '$zone',
    });
    return '$_temp0';
  }

  @override
  String get kitchenReview => 'À vérifier';

  @override
  String expiryGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'expired': 'Périmé',
      'week': 'Cette semaine',
      'later': 'Plus tard',
      'other': 'Sans date',
    });
    return '$_temp0';
  }

  @override
  String panExpiredAgo(int days) {
    return 'Périmé depuis $days jours';
  }

  @override
  String get panExpiredYesterday => 'Périmé hier';

  @override
  String get panExpiresToday => 'Périme aujourd\'hui';

  @override
  String get panExpiresTomorrow => 'Périme demain';

  @override
  String panExpiresIn(int days) {
    return 'Périme dans $days jours';
  }

  @override
  String panDays(int days) {
    return '$days jours';
  }

  @override
  String get panNotBought => 'Pas acheté';

  @override
  String get panConsumed => 'Consommé';

  @override
  String get panToShopping => 'Aux courses';

  @override
  String panCouldNotAddToShop(String name) {
    return 'Impossible d\'ajouter $name aux courses';
  }

  @override
  String panExpiredDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits périmés supprimés',
      one: 'Produit périmé supprimé',
    );
    return '$_temp0';
  }

  @override
  String get panMyKitchen => 'Ma cuisine';

  @override
  String get panUsedHistory => 'Ce qui a été consommé';

  @override
  String get panNothingExpired => 'Rien de périmé';

  @override
  String panDeleteExpired(int count) {
    return 'Supprimer les périmés ($count)';
  }

  @override
  String panEmptyZone(String where) {
    return 'Vider $where';
  }

  @override
  String panEmptyAsk(String where) {
    return 'Vider $where ?';
  }

  @override
  String panWillDelete(int count) {
    return '$count produits seront supprimés.';
  }

  @override
  String get panEmpty => 'Vider';

  @override
  String panDeleted(int count) {
    return '$count produits supprimés';
  }

  @override
  String get edit => 'Modifier';

  @override
  String get panShopAgain => 'Remettre dans les courses';

  @override
  String get panDontShop => 'Ne pas ajouter aux courses';

  @override
  String get panStapleHint => 'Pour les basiques que tu as toujours';

  @override
  String get panWillAddToShop => 'Je l\'ajouterai aux courses';

  @override
  String get delete => 'Supprimer';

  @override
  String panDeleteAsk(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String panConsumedOn(String name, String day) {
    return '$name, consommé $day';
  }

  @override
  String get todayLower => 'aujourd\'hui';

  @override
  String get yesterdayLower => 'hier';

  @override
  String panOnDate(int day, int month) {
    return 'le $day/$month';
  }

  @override
  String get panWhen => 'Quand ?';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get yesterday => 'Hier';

  @override
  String get panOtherDay => 'Un autre jour';

  @override
  String get panWhichDay => 'Quel jour ?';

  @override
  String get panHowMany => 'Combien ?';

  @override
  String panAll(String qty) {
    return 'Tout ($qty)';
  }

  @override
  String get couldNotLoad => 'Impossible de charger';

  @override
  String get panNothingYet => 'Rien pour l\'instant.';

  @override
  String get panWhenCooking => 'En cuisinant';

  @override
  String get planHowLong => 'Pour combien de temps ?';

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String planWeeks(int count) {
    return '$count semaines';
  }

  @override
  String get planMonth4 => 'Un mois (4 semaines)';

  @override
  String get planPickDates => 'Choisir les dates';

  @override
  String get planDates => 'Dates du planning';

  @override
  String get planMaxTwoMonths => 'Deux mois maximum à la fois.';

  @override
  String planCostEstimate(String amount) {
    return 'Ce plan te coûtera environ $amount en ingrédients.';
  }

  @override
  String get planReadyAllHome =>
      'Planning prêt. Tu as déjà tout ce qu\'il faut à la maison';

  @override
  String planListReady(int count) {
    return 'Planning prêt. Liste de courses avec $count produits';
  }

  @override
  String get planBackInPlan => 'C\'est de nouveau dans le planning';

  @override
  String planEntryTitle(String meal, String recipe) {
    return '$meal · $recipe';
  }

  @override
  String get planNoRecipe => 'Sans recette';

  @override
  String get planChangeRecipe => 'Changer de recette';

  @override
  String get planWhoEats => 'Qui mange';

  @override
  String get planMarkHome => 'Marquer à la maison';

  @override
  String get planMarkOut => 'Marquer comme dehors';

  @override
  String get planStopRepeat => 'Arrêter de répéter';

  @override
  String get planStopRepeatHint => 'Retire les prochaines fois';

  @override
  String get planRepeat => 'Répéter';

  @override
  String get planRepeatHint => 'Chaque jour, chaque semaine… ou pour toujours';

  @override
  String get planRemove => 'Retirer du planning';

  @override
  String planRepeatTitle(String meal) {
    return 'Répéter $meal';
  }

  @override
  String get planHowOften => 'À quelle fréquence ?';

  @override
  String planEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tous les $days jours',
      one: 'Chaque jour',
    );
    return '$_temp0';
  }

  @override
  String planEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Toutes les $weeks semaines',
      one: 'Chaque semaine',
    );
    return '$_temp0';
  }

  @override
  String get planUntilWhen => 'Jusqu\'à quand ?';

  @override
  String get planForever => 'Pour toujours';

  @override
  String planMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '1 mois',
    );
    return '$_temp0';
  }

  @override
  String get planRepeatDone =>
      'C\'est fait. Tu le verras dans le planning les prochaines semaines ; si un jour a déjà autre chose, on le garde.';

  @override
  String get planWhoAtHome => 'Qui mange à la maison ?';

  @override
  String get planCalendarPermission =>
      'Autorise l\'accès au calendrier dans les réglages du téléphone';

  @override
  String get planInFast => 'Tombe pendant le jeûne';

  @override
  String get planSettings => 'Réglages du planning';

  @override
  String get planBatchCook => 'Je cuisine en batch';

  @override
  String get planBatchCookHint => 'Jour de courses, de cuisine et boîtes';

  @override
  String get planAddDish => 'Ajouter un autre plat';

  @override
  String get planAutoDessert => 'Dessert automatique';

  @override
  String get planAutoDessertHint => 'Le plan ajoute un dessert à ces repas';

  @override
  String get planBoughtReady => 'Acheté tout prêt';

  @override
  String get planBoughtReadyHint =>
      'Un plat préparé du supermarché, sans cuisiner';

  @override
  String get planYourReady => 'Tes plats préparés';

  @override
  String get planReadySearch => 'Chercher au supermarché';

  @override
  String get planReadyEmpty =>
      'Tu n\'as pas encore de plats préparés de confiance. Cherche-les dans le catalogue du supermarché.';

  @override
  String get planReadyMain => 'Plat';

  @override
  String get planReadyDessert => 'Dessert';

  @override
  String get planReadyKcal => 'Calories par portion (facultatif)';

  @override
  String get planReadyRemove => 'Retirer de tes plats préparés';

  @override
  String get planTimes => 'Horaires';

  @override
  String get planFasting => 'Jeûne intermittent';

  @override
  String get no => 'Non';

  @override
  String planEatWindow(String from, String to) {
    return 'Tu manges de $from à $to. Ça suit l\'heure du dîner.';
  }

  @override
  String get planCalendar => 'Calendrier';

  @override
  String get planToCalendar => 'Envoyer au calendrier';

  @override
  String get planCalendarLinked => 'Calendrier connecté';

  @override
  String get planCalendarHint =>
      'Repas et tâches avec horaire, dans Google Agenda';

  @override
  String get planCalendarUpdates => 'Se met à jour à l\'ouverture du planning';

  @override
  String get remove => 'Retirer';

  @override
  String get planPickRecipe => 'Choisis une recette';

  @override
  String get planDayFull => 'Ce jour a déjà tous ses repas.';

  @override
  String get planWhichMeal => 'Quel repas ajoutes-tu ?';

  @override
  String get planTitle => 'Planning de la semaine';

  @override
  String get planNoHome => 'Tu ne fais partie d\'aucun foyer.';

  @override
  String get planMake => 'Faire le planning';

  @override
  String get planRemake => 'Refaire le planning';

  @override
  String get planNeedRecipes => 'Ajoute d\'abord quelques recettes';

  @override
  String get planNeedRecipesHint =>
      'Le planificateur répartit tes recettes sur la semaine. Enregistres-en quelques-unes dans Recettes, ou commence avec des recettes maison et je prépare la semaine et les courses.';

  @override
  String get planPrevWeek => 'Semaine précédente';

  @override
  String get planNextWeekLabel => 'La semaine prochaine';

  @override
  String get planLastWeek => 'La semaine dernière';

  @override
  String get planWeek => 'Semaine';

  @override
  String get planBackToToday => 'Revenir à aujourd\'hui';

  @override
  String get planNextWeek => 'Semaine suivante';

  @override
  String get planDay => 'Jour';

  @override
  String get planMonthCalendar => 'Calendrier du mois';

  @override
  String get planNoPlanYet => 'Pas encore de planning pour cette semaine.';

  @override
  String get recipe => 'Recette';

  @override
  String get planCookMode => 'Mode cuisine';

  @override
  String get planCookWeek => 'Cuisine la semaine d\'un coup';

  @override
  String get planBatch => 'Batch cooking';

  @override
  String planCookDays(int days, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours de cuisine',
      one: '1 jour de cuisine',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: '$recipes recettes',
      one: '1 recette',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get planBatchEmpty =>
      'Une fois le planning fait, je te dis quand faire les courses, quand cuisiner et ce qui va au frigo ou au congélateur.';

  @override
  String get planCookedToFreezer => 'Cuisiné · au congélateur';

  @override
  String planFrozen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plats rangés au congélateur.',
      one: 'Rangé au congélateur avec sa photo.',
    );
    return '$_temp0';
  }

  @override
  String get planEnergyLow => 'Peu';

  @override
  String get planEnergyNormal => 'Normal';

  @override
  String get planEnergyHigh => 'Beaucoup';

  @override
  String get planEnergyHint =>
      'Avec « peu », le plan choisit des recettes rapides et puise dans le congélateur et tes plats préparés.';

  @override
  String get planHowMuchCook => 'Combien cuisiner';

  @override
  String planServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count portions',
      one: '1 portion',
    );
    return '$_temp0';
  }

  @override
  String get close => 'Fermer';

  @override
  String get planSearchRecipe => 'Chercher une recette...';

  @override
  String get planNoMatch => 'Aucune recette correspondante.';

  @override
  String get diaDeleteError => 'Impossible de supprimer le repas.';

  @override
  String get diaManual => 'À la main';

  @override
  String get diaManualHint => 'Écris le nom et les calories';

  @override
  String get diaFromRecipe => 'Depuis une recette';

  @override
  String get diaFromRecipeHint => 'Enregistre une de tes recettes comme repas';

  @override
  String get diaWithPhoto => 'Avec une photo';

  @override
  String get diaWithPhotoHint =>
      'Prends le plat en photo et on calcule les calories';

  @override
  String get diaAddManual => 'Ajouter à la main';

  @override
  String get diaKcalField => 'Calories (kcal)';

  @override
  String get diaMealTypeOptional => 'Type de repas (facultatif)';

  @override
  String get diaNoType => 'Sans type';

  @override
  String get diaProteinG => 'Protéines (g)';

  @override
  String get diaCarbsG => 'Glucides (g)';

  @override
  String get diaFatG => 'Lipides (g)';

  @override
  String get diaNeedNameKcal => 'Indique au moins un nom et les calories.';

  @override
  String get diaSaveError => 'Impossible d\'enregistrer le repas.';

  @override
  String get diaRecipesLoadError => 'Impossible de charger les recettes.';

  @override
  String get diaNoRecipes => 'Tu n\'as pas encore de recettes à enregistrer.';

  @override
  String diaKcalPerServing(int kcal) {
    return '$kcal kcal par portion';
  }

  @override
  String get diaNoKcal => 'Pas de calories enregistrées';

  @override
  String get diaServings => 'Portions';

  @override
  String get diaServingsError => 'Indique un nombre de portions supérieur à 0.';

  @override
  String get diaLog => 'Enregistrer';

  @override
  String get diaRecipeLogError => 'Impossible d\'enregistrer la recette.';

  @override
  String get diaTitle => 'Mon journal';

  @override
  String get diaAddMeal => 'Ajouter un repas';

  @override
  String get previous => 'Précédent';

  @override
  String get next => 'Suivant';

  @override
  String get diaDayCalories => 'Calories du jour';

  @override
  String diaOfTarget(int kcal) {
    return 'sur $kcal kcal';
  }

  @override
  String get diaNoTarget =>
      'Complète ton profil pour fixer un objectif calorique quotidien et voir ce qu\'il te reste chaque jour.';

  @override
  String get diaCompleteProfile => 'Compléter mon profil';

  @override
  String get diaOthers => 'Autres';

  @override
  String get diaMeal => 'Repas';

  @override
  String get diaLast7 => 'Tes 7 derniers jours';

  @override
  String diaTargetPerDay(int kcal) {
    return 'Objectif : $kcal kcal par jour';
  }

  @override
  String get diaTarget => 'Objectif';

  @override
  String get diaTodaySplit => 'Répartition du jour';

  @override
  String get diaNoMacros => 'Pas encore de macros enregistrés aujourd\'hui.';

  @override
  String get diaProtein => 'Protéines';

  @override
  String get diaCarbs => 'Glucides';

  @override
  String get diaFat => 'Lipides';

  @override
  String get diaAteThePlan => 'As-tu mangé ce qui était prévu ?';

  @override
  String diaAskLine(String day, String meal, String name, int kcal) {
    return '$day, $meal : $name · $kcal kcal';
  }

  @override
  String get yes => 'Oui';

  @override
  String get diaAnswerError => 'Impossible d\'enregistrer la réponse.';

  @override
  String get diaAskFirst => 'Me demander avant d\'enregistrer le planning';

  @override
  String get diaAskOn =>
      'On te demande si tu as mangé chaque repas du planning.';

  @override
  String get diaAskOff =>
      'Les repas du planning s\'enregistrent tout seuls une fois l\'heure passée.';

  @override
  String get diaSettingError => 'Impossible d\'enregistrer le réglage.';

  @override
  String get diaEmpty =>
      'Tu n\'as encore rien noté ce jour-là.\nAjoute ton premier repas.';

  @override
  String get diaKcalLeft => 'kcal restantes aujourd\'hui';

  @override
  String get diaKcalLeftPast => 'kcal restaient';

  @override
  String get diaKcalOver => 'kcal en trop';

  @override
  String get diaKcalLogged => 'kcal notées';

  @override
  String get diaKcalAverage => 'kcal par jour en moyenne';

  @override
  String get diaEatenToday => 'Mangé aujourd\'hui';

  @override
  String get diaUsual => 'Tes habitudes';

  @override
  String get diaFewer => 'Moins de portions';

  @override
  String get diaMore => 'Plus de portions';

  @override
  String get diaLogMeal => 'Noter un repas';

  @override
  String diaLogged(String name) {
    return 'Noté : $name';
  }

  @override
  String get diaMacrosAverage => 'En moyenne par jour';

  @override
  String get recUnfavorite => 'Retirer des favoris';

  @override
  String get recFavorite => 'Marquer comme favorite';

  @override
  String get recDelete => 'Supprimer la recette';

  @override
  String get recDeleteAsk => 'Supprimer la recette ?';

  @override
  String recRemoveAsk(String name) {
    return '\"$name\" et ses ingrédients seront supprimés.';
  }

  @override
  String recDeleted(String name) {
    return '\"$name\" supprimée.';
  }

  @override
  String get recTitle => 'Recettes';

  @override
  String get recNew => 'Nouvelle recette';

  @override
  String get recLoadError => 'Je n\'ai pas pu charger les recettes';

  @override
  String get recEmptyTitle => 'Pas encore de recettes';

  @override
  String get recEmptyHint =>
      'Crée la première ou demande des idées avec ce que tu as.';

  @override
  String get recIdeas => 'Des idées avec ce que j\'ai';

  @override
  String get recNoResults => 'Aucun résultat';

  @override
  String recCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recettes',
      one: '1 recette',
    );
    return '$_temp0';
  }

  @override
  String get recWhatToCook => 'Qu\'est-ce que je cuisine avec ce que j\'ai ?';

  @override
  String get recPantryIdeas => 'Des idées avec ce qu\'il y a dans tes placards';

  @override
  String get recAll => 'Toutes';

  @override
  String get recFavorites => 'Favorites';

  @override
  String get recReadyNow => 'Prêtes à cuisiner';

  @override
  String get recHaveAll => 'Tout est là';

  @override
  String get recMissingOne => 'Il manque 1';

  @override
  String get recOther => 'Autres';

  @override
  String recSeeAll(int count) {
    return 'Voir les $count';
  }

  @override
  String get recNoFilter =>
      'Aucune recette avec ce filtre.\nEssaie une autre catégorie.';

  @override
  String get clear => 'Effacer';

  @override
  String recNoMatch(String query) {
    return 'Aucune recette ne correspond à\n« $query ».';
  }

  @override
  String get rdPhoto => 'Photo de la recette';

  @override
  String get rdAutoPhoto => 'Chercher une autre photo automatiquement';

  @override
  String get rdAutoPhotoHint => 'Cherche une nouvelle image par le nom';

  @override
  String get rdGallery => 'Choisir dans la galerie';

  @override
  String get rdAiPhoto => 'Créer photo du plat';

  @override
  String get rdAiPhotoHint =>
      'Crée une nouvelle photo du plat. Utilise 1 photo du mois';

  @override
  String get rdAiPhotoWorking => 'Création de la photo du plat…';

  @override
  String get rdAiPhotoError => 'Impossible de créer la photo';

  @override
  String get rdNoBetterPhoto =>
      'Je n\'ai pas trouvé de meilleure photo pour l\'instant';

  @override
  String get rdRemovePhoto => 'Retirer la photo';

  @override
  String get rdRemovePhotoHint => 'L\'illustration du plat s\'affichera';

  @override
  String get rdUploadError => 'Impossible d\'envoyer la photo';

  @override
  String rdShareText(String title, String code) {
    return 'Voici ma recette de $title sur PrezHome. Dans l\'appli, va dans Recettes, touche Ajouter une recette puis Avec un code : $code';
  }

  @override
  String get rdSavedFreezer => 'Rangé au congélateur.';

  @override
  String get couldNotSave => 'Impossible d\'enregistrer';

  @override
  String get rdVideoError => 'Impossible d\'ouvrir le lien de la vidéo';

  @override
  String get rdWatchVideo => 'Voir la vidéo';

  @override
  String get share => 'Partager';

  @override
  String get rdEdit => 'Modifier la recette';

  @override
  String get rdMinutes => 'Minutes';

  @override
  String get rdKcalServing => 'Kcal/portion';

  @override
  String get rdPerServingShort => 'par portion';

  @override
  String rdServingWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Portions',
      one: 'Portion',
    );
    return '$_temp0';
  }

  @override
  String get rdFreezable => 'Congelable';

  @override
  String get rdIngredients => 'Ingrédients';

  @override
  String get rdStepsWord => 'Étapes';

  @override
  String rdSteps(int count) {
    return 'Étapes ($count)';
  }

  @override
  String get rdNutrition => 'Nutrition';

  @override
  String get rdNoIngredients => 'Aucun ingrédient enregistré.';

  @override
  String rdOriginal(String servings) {
    return 'Recette d\'origine : $servings';
  }

  @override
  String rdForHome(String servings) {
    return 'Pour ton foyer aujourd\'hui : $servings';
  }

  @override
  String get rdHaveAll => 'Tu as tout à la maison';

  @override
  String rdHaveSome(int have, int total) {
    return 'Tu as $have sur $total à la maison';
  }

  @override
  String rdMissing(int count) {
    return 'Il en manque $count';
  }

  @override
  String get rdCook => 'Cuisiner';

  @override
  String rdAddNToShop(int count) {
    return 'Ajouter $count aux courses';
  }

  @override
  String get rdAtHome => 'À la maison';

  @override
  String get rdLacking => 'Manque';

  @override
  String get rdNoSteps =>
      'Cette recette n\'a pas d\'étapes. Tu peux les ajouter en la modifiant.';

  @override
  String get rdPerServingTitle => 'Par portion';

  @override
  String get rdNoNutrition => 'Pas de données nutritionnelles.';

  @override
  String rdPerServing(String amount) {
    return '$amount par portion';
  }

  @override
  String rdTotal(String amount) {
    return '≈ $amount au total';
  }

  @override
  String get rdApproxCost =>
      'Coût approximatif. Scanne tes tickets pour l\'affiner avec tes vrais prix.';

  @override
  String get rdStartCooking => 'Commencer à cuisiner';

  @override
  String rdAddedMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits ajoutés aux courses',
      one: 'Ajouté à la liste de courses',
    );
    return '$_temp0';
  }

  @override
  String get rdNeedProfile =>
      'Complète un profil nutritionnel pour voir combien de grammes et de calories revient à chaque personne.';

  @override
  String get rdMember => 'Membre';

  @override
  String get rdAdjustSplit =>
      'Ajuste la répartition des calories par repas dans le profil pour ce type de recette.';

  @override
  String get rdByProfile => 'Selon le profil de chacun';

  @override
  String get rdByProfileHint =>
      'Quantité et calories par personne pour ce repas.';

  @override
  String get arWriteName => 'Écris le nom';

  @override
  String get arWriteNameHint => 'Écris le nom ou colle une recette entière…';

  @override
  String get arGenerate => 'Générer';

  @override
  String get arFilled => 'Recette remplie. Vérifie-la avant d\'enregistrer.';

  @override
  String get arFillError => 'Impossible de compléter la recette';

  @override
  String get arImport => 'Importer une recette';

  @override
  String get arPasteRecipe => 'Colle la recette';

  @override
  String get arOpenPost => 'Ouvrir la publication';

  @override
  String get arInstaHint =>
      'Instagram ne laisse pas lire cette publication. Ouvre-la, copie la description et reviens : elle se colle toute seule.';

  @override
  String get arImportHint =>
      'Colle le lien TikTok, YouTube ou d\'un site, ou le texte de la recette. Sur Instagram, copie la description du post et colle-la ici.';

  @override
  String get arLinkOrText => 'Lien ou texte de la recette';

  @override
  String get arRecipeText => 'Texte de la recette';

  @override
  String get paste => 'Coller';

  @override
  String get arImportBtn => 'Importer';

  @override
  String get arNeedLink => 'Colle un lien ou le texte complet de la recette.';

  @override
  String get arImported => 'Recette importée. Vérifie-la avant d\'enregistrer.';

  @override
  String get arImportLinkError =>
      'Je n\'ai pas pu importer la recette depuis ce lien';

  @override
  String get arImportError => 'Impossible d\'importer';

  @override
  String get arPickMealType => 'Choisis au moins un type de repas.';

  @override
  String get arVideoNotUrl =>
      'Le lien vidéo ne ressemble pas à une URL, mais on l\'enregistre quand même.';

  @override
  String get arRecalculated =>
      'Calories et macros recalculées à partir des ingrédients.';

  @override
  String arPhotoFailed(String error) {
    return 'Recette enregistrée, mais la photo n\'a pas pu être envoyée : $error';
  }

  @override
  String get arSaveError => 'Erreur lors de l\'enregistrement';

  @override
  String get arReadingVideo => 'Lecture de la recette depuis la vidéo…';

  @override
  String get arCompleting => 'Recette en cours de complétion…';

  @override
  String get arAddPhoto => 'Ajouter une photo (facultatif)';

  @override
  String get arTitleField => 'Titre';

  @override
  String get arTitleRequired => 'Donne-lui un titre';

  @override
  String get arDescription => 'Description (facultatif)';

  @override
  String get arVideoLink => 'Lien vidéo (facultatif)';

  @override
  String get arMealTypes => 'Type de repas (plusieurs choix possibles)';

  @override
  String get arAuto => 'Auto';

  @override
  String get arServingsHelper => 'Pour combien';

  @override
  String get arGramsServing => 'Grammes / portion';

  @override
  String get arNutritionTitle => 'Valeurs nutritionnelles (par portion)';

  @override
  String get arCooking => 'Cuisine';

  @override
  String get arPrepMin => 'Préparation (min)';

  @override
  String get arCookMin => 'Cuisson (min)';

  @override
  String get arAppliance => 'Appareil principal';

  @override
  String get arFreezable => 'Se congèle';

  @override
  String get arAddIngredient => 'Ajouter un ingrédient';

  @override
  String get arStepsTitle => 'Étapes de préparation';

  @override
  String get arStepsHint => 'Écris les étapes, une par ligne…';

  @override
  String get arSaveChanges => 'Enregistrer les modifications';

  @override
  String get arSaveRecipe => 'Enregistrer la recette';

  @override
  String get arIngredient => 'Ingrédient';

  @override
  String get tskWhoDid => 'Qui a fait la tâche ?';

  @override
  String get tskTheHome => 'le foyer';

  @override
  String tskPointsFor(int points, String who) {
    return '+$points points pour $who';
  }

  @override
  String tskPointsForPantry(int points, String who, int count) {
    return '+$points points pour $who. $count produits dans les placards';
  }

  @override
  String tskYou(String name) {
    return '$name (toi)';
  }

  @override
  String get tskThisMember => 'ce membre';

  @override
  String get tskResetPoints => 'Réinitialiser les points';

  @override
  String tskResetAsk(String name) {
    return 'Les points de $name seront remis à 0. C\'est irréversible. Tu es sûr ?';
  }

  @override
  String get tskReset => 'Réinitialiser';

  @override
  String tskResetDone(String name) {
    return 'Points de $name réinitialisés.';
  }

  @override
  String get tskDeleteTitle => 'Supprimer la tâche ?';

  @override
  String tskDeleteAsk(String title) {
    return '\"$title\" sera supprimée.';
  }

  @override
  String tskClaimed(String title) {
    return '\"$title\" est à toi';
  }

  @override
  String get tskDone => 'Faite';

  @override
  String get tskToTomorrow => 'Reporter à demain';

  @override
  String get tskToNextWeek => 'Reporter à la semaine prochaine';

  @override
  String get tskTitle => 'Tâches';

  @override
  String get tskEmptyTitle => 'Pas encore de tâches';

  @override
  String get tskEmptyHint => 'Ajoute la première.';

  @override
  String get tskNew => 'Nouvelle tâche';

  @override
  String get tskAnyone => 'N\'importe qui';

  @override
  String get tskRotates => 'À tour de rôle';

  @override
  String get tskRotatesHint =>
      'Une fois faite, elle passe à la personne suivante';

  @override
  String tskTurnOf(String name) {
    return 'Au tour de $name';
  }

  @override
  String get tskForToday => 'Pour aujourd\'hui';

  @override
  String get tskUpcoming => 'Prochains jours';

  @override
  String get tskPoolEmpty => 'Rien dans le pot commun. Tout a un responsable.';

  @override
  String get tskSwipeToClaim => 'Glisse vers la gauche pour la prendre.';

  @override
  String get tskNothingDone => 'Rien de fait aujourd\'hui pour l\'instant.';

  @override
  String get tskAll => 'Toutes';

  @override
  String get tskMine => 'Les miennes';

  @override
  String get tskAllDoneToday => 'Tout est fait aujourd\'hui';

  @override
  String get tskNextBelow => 'La suite, plus bas.';

  @override
  String get tskNothingLeft => 'Plus rien en attente.';

  @override
  String get tskScoreboard => 'Tableau des scores';

  @override
  String get tskPointsPerPerson => 'Points par personne';

  @override
  String get tskNoPoints => 'Pas encore de points';

  @override
  String get tskNoPointsHint => 'Termine des tâches pour cumuler des points.';

  @override
  String get tskSomeDays => 'Certains jours';

  @override
  String get tskOnce => 'Une fois';

  @override
  String get tskNothingToday => 'Rien pour aujourd\'hui';

  @override
  String get tskAllDone => 'Tout est fait';

  @override
  String tskLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il en reste $count',
      one: 'Il en reste 1',
    );
    return '$_temp0';
  }

  @override
  String tskOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en retard',
      one: '1 en retard',
    );
    return '$_temp0';
  }

  @override
  String tskMarkDone(String title) {
    return 'Marquer $title comme faite';
  }

  @override
  String tskClaim(String title) {
    return 'Prendre $title';
  }

  @override
  String get tskOverdue => 'En retard';

  @override
  String tskPts(int points) {
    return '$points pts';
  }

  @override
  String tskView(String view) {
    String _temp0 = intl.Intl.selectLogic(view, {
      'pending': 'À faire',
      'pool': 'Non attribuées',
      'other': 'Faites',
    });
    return '$_temp0';
  }

  @override
  String get tskOtherDay => 'Un autre jour';

  @override
  String get tskEdit => 'Modifier la tâche';

  @override
  String get tskNameHint => 'Nom de la tâche';

  @override
  String get tskOrTypeAnother => 'Ou écris-en une autre';

  @override
  String get tskWhen => 'Quand';

  @override
  String get tomorrow => 'Demain';

  @override
  String get tskNoDate => 'Sans date';

  @override
  String get tskRepeats => 'Se répète';

  @override
  String get tskWho => 'Qui';

  @override
  String get tskMe => 'Moi';

  @override
  String get tskAddPersonHint =>
      'Pour l\'attribuer à quelqu\'un, ajoute cette personne dans Foyer (même sans compte).';

  @override
  String get tskDetails => 'Détails';

  @override
  String get tskNoTime => 'Sans heure';

  @override
  String get tskRemoveTime => 'Retirer l\'heure';

  @override
  String tskFreeAt(String time) {
    return 'Libre à $time';
  }

  @override
  String get tskNotes => 'Notes';

  @override
  String get tskPoints => 'Points';

  @override
  String get tskAdd => 'Ajouter la tâche';

  @override
  String get arcTitle => 'Ajouter une recette';

  @override
  String get arcLinkTitle => 'Coller un lien vidéo';

  @override
  String get arcLinkSub => 'De TikTok ou YouTube, ou le texte d\'Instagram';

  @override
  String get arcNameTitle => 'Écris le nom';

  @override
  String get arcNameSub => 'Complétée avec ingrédients, étapes et macros';

  @override
  String get arcIdeasTitle => 'Idées pour toi';

  @override
  String get arcIdeasSub => 'Selon ton supermarché, ton objectif et ton budget';

  @override
  String get arcManualTitle => 'À la main';

  @override
  String get arcManualSub => 'Remplis chaque champ toi-même';

  @override
  String get arcCodeTitle => 'Avec un code';

  @override
  String get arcCodeSub => 'Enregistre une recette partagée avec toi';

  @override
  String get arcCodeDialog => 'Code de la recette';

  @override
  String get search => 'Rechercher';

  @override
  String get arcNoCode => 'Aucune recette avec ce code';

  @override
  String arcIngredientsAsk(int count) {
    return '$count ingrédients. L\'enregistrer dans tes recettes ?';
  }

  @override
  String get arcSaved => 'Recette enregistrée';

  @override
  String get nutLoadError => 'Impossible de charger le profil';

  @override
  String get nutSaved => 'Profil enregistré';

  @override
  String get nutSaveError => 'Erreur d\'enregistrement';

  @override
  String get nutBirthDate => 'Date de naissance';

  @override
  String get nutTitle => 'Mon profil nutritionnel';

  @override
  String get nutDiary => 'Journal des calories';

  @override
  String get nutWizard => 'Configurer pas à pas';

  @override
  String get nutWizardSub =>
      'Un assistant te pose quelques questions et calcule ton objectif.';

  @override
  String get nutHowCook => 'Comment cuisines-tu ?';

  @override
  String get nutDaily => 'Au jour le jour';

  @override
  String get nutDailySub => 'Je cuisine chaque jour';

  @override
  String get nutBatch => 'Cuisine en lot';

  @override
  String get nutBatchSub => 'Je cuisine une fois pour plusieurs jours';

  @override
  String get nutAmounts => 'Quantités';

  @override
  String get nutPractical => 'Pratiques';

  @override
  String get nutPracticalSub => 'Formats du supermarché';

  @override
  String get nutExact => 'Exactes';

  @override
  String get nutExactSub => 'Au gramme près';

  @override
  String get nutSex => 'Sexe';

  @override
  String get nutFemale => 'Femme';

  @override
  String get nutMale => 'Homme';

  @override
  String get nutSelect => 'Choisir…';

  @override
  String nutAge(int age) {
    return '($age ans)';
  }

  @override
  String get nutHeight => 'Taille (cm)';

  @override
  String get nutWeight => 'Poids (kg)';

  @override
  String get nutActivityLevel => 'Niveau d\'activité';

  @override
  String get nutGoalLabel => 'Objectif';

  @override
  String nutActivity(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'sedentary': 'Sédentaire (peu ou pas d\'exercice)',
      'light': 'Léger (1-3 jours/semaine)',
      'moderate': 'Modéré (3-5 jours/semaine)',
      'active': 'Actif (6-7 jours/semaine)',
      'other': 'Très actif (sport intense ou travail physique)',
    });
    return '$_temp0';
  }

  @override
  String nutGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Perdre du poids',
      'gain': 'Prendre du poids',
      'other': 'Maintenir son poids',
    });
    return '$_temp0';
  }

  @override
  String get nutSplit => 'Répartition des calories par repas';

  @override
  String nutTotal(int pct) {
    return 'Total : $pct %';
  }

  @override
  String get nutSplitHint =>
      'Mets 0 % aux repas que tu ne prends pas. Le total doit faire 100 %.';

  @override
  String get nutAtHome => 'Repas à la maison';

  @override
  String get nutAtHomeHint =>
      'Coche les jours où tu prends chaque repas à la maison. Si tu manges dehors (au travail, par ex.), décoche ce jour et il ne comptera pas.';

  @override
  String get nutShare => 'Partager mon profil avec le foyer';

  @override
  String get nutShareSub => 'Si désactivé, ton profil est privé.';

  @override
  String get nutSave => 'Enregistrer le profil';

  @override
  String get nutIncomplete =>
      'Renseigne sexe, date de naissance, taille et poids pour calculer tes calories et macros du jour.';

  @override
  String get nutDailyTarget => 'Ton objectif quotidien (env.)';

  @override
  String nutKcalDay(int kcal) {
    return '$kcal kcal / jour';
  }

  @override
  String nutPerMeal(int kcal, int meals) {
    return '≈ $kcal kcal par repas ($meals repas)';
  }

  @override
  String get ecoBudgetTitle => 'Budget mensuel';

  @override
  String ecoAmount(String symbol) {
    return 'Montant ($symbol)';
  }

  @override
  String get ecoDeleteTicket => 'Supprimer le ticket ?';

  @override
  String get ecoDeleteTicketSub => 'Il ne comptera plus dans tes dépenses.';

  @override
  String ecoRedeemed(String title) {
    return 'Tu as échangé \"$title\"';
  }

  @override
  String get ecoRedeemFail =>
      'Échange impossible. Il te manque peut-être des points.';

  @override
  String get ecoNewReward => 'Nouvelle récompense';

  @override
  String get ecoRewardTitle => 'Titre';

  @override
  String get ecoRewardDesc => 'Description (facultatif)';

  @override
  String get ecoRewardCost => 'Coût en points';

  @override
  String get ecoTitle => 'Dépenses et tickets';

  @override
  String get ecoStats => 'Statistiques des courses';

  @override
  String get ecoScan => 'Scanner un ticket';

  @override
  String ecoTicketsOf(String month) {
    return 'Tickets de $month';
  }

  @override
  String get ecoPointsBalance => 'Balance des points';

  @override
  String get ecoPointsBalanceSub =>
      'Solde de chaque membre pour échanger des récompenses.';

  @override
  String get ecoNoPoints => 'Pas encore de points à répartir';

  @override
  String get ecoNoPointsSub =>
      'Faites des tâches du foyer pour remplir la balance.';

  @override
  String get ecoRewards => 'Récompenses';

  @override
  String ecoBalance(int points) {
    return 'Ton solde : $points pts';
  }

  @override
  String get ecoRedeem => 'Échanger';

  @override
  String get ecoNoRewards => 'Pas encore de récompenses';

  @override
  String get ecoNoRewardsSub =>
      'Crée la première avec le bouton \"Nouvelle récompense\".';

  @override
  String get ecoTotalSpent => 'Dépense totale enregistrée';

  @override
  String ecoTicketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tickets au total',
      one: '1 ticket au total',
    );
    return '$_temp0';
  }

  @override
  String get ecoThisMonth => 'Ce mois-ci';

  @override
  String ecoBudget(String amount) {
    return 'Budget : $amount';
  }

  @override
  String get ecoSetBudget => 'Fixer un budget';

  @override
  String ecoOver(String amount) {
    return 'Tu as dépassé le budget de $amount';
  }

  @override
  String ecoLeft(String amount) {
    return 'Il te reste $amount';
  }

  @override
  String get ecoLastMonths => 'Dépenses des derniers mois';

  @override
  String ecoBudgetPerMonth(String amount) {
    return 'Budget : $amount par mois';
  }

  @override
  String get ecoBudgetShort => 'Budget';

  @override
  String get ecoNoTrend =>
      'Aucune dépense enregistrée ces derniers mois.\nScanne des tickets pour voir ta tendance ici.';

  @override
  String get ecoTicket => 'Ticket';

  @override
  String get ecoNoTickets =>
      'Pas encore de tickets ce mois-ci.\nScanne le premier.';

  @override
  String get stOthers => 'Autres';

  @override
  String get stNoCategory => 'Sans catégorie';

  @override
  String get stThisWeek => 'Cette';

  @override
  String get stTitle => 'Tes données';

  @override
  String get stSpendByMonth => 'Dépenses par mois';

  @override
  String get stForecastFooter =>
      'En clair : ce qu\'il reste jusqu\'à la prévision';

  @override
  String get stNoSpend =>
      'Scanne un ticket pour voir tes dépenses mois par mois.';

  @override
  String get stWhereSpend => 'Où vont tes dépenses ce mois-ci';

  @override
  String get stNoTicketsMonth => 'Pas encore de tickets ce mois-ci.';

  @override
  String get stTopProducts => 'Ce que tu achètes le plus';

  @override
  String get stTopProductsFooter =>
      'Nombre de fois sur tes tickets des 3 derniers mois';

  @override
  String get stTopProductsEmpty => 'Apparaîtra quand tu scanneras des tickets.';

  @override
  String get stPantry => 'Tes placards';

  @override
  String get stMealsHome => 'Repas à la maison';

  @override
  String get stPerWeek => 'Par semaine';

  @override
  String stMealsOut(int count) {
    return 'Par semaine · $count hors de la maison';
  }

  @override
  String get stMealsEmpty =>
      'Planifie des repas pour voir combien vous en prenez à la maison.';

  @override
  String get stTasksDone => 'Tâches faites';

  @override
  String get stTasksFooter =>
      'Par semaine, et qui en a fait le plus ce mois-ci';

  @override
  String get stTasksEmpty => 'Les tâches terminées apparaîtront ici.';

  @override
  String get stSoFar => 'Dépensé ce mois-ci';

  @override
  String get stForecast => 'Prévision : ';

  @override
  String stMoreThanAvg(int pct) {
    return ', $pct % de plus que ta moyenne';
  }

  @override
  String stLessThanAvg(int pct) {
    return ', $pct % de moins que ta moyenne';
  }

  @override
  String get stTickets => 'Tickets';

  @override
  String get stExpired => 'Périmé';

  @override
  String get stExpiringSoon => 'Périme bientôt';

  @override
  String get stFresh => 'Ok';

  @override
  String stOverForecast(String amount) {
    return 'À ce rythme tu dépasseras le budget de $amount';
  }

  @override
  String stForecastTip(String amount) {
    return 'Prévision $amount';
  }

  @override
  String get pwPickOption => 'Choisis une option pour continuer.';

  @override
  String get pwPickBirth => 'Choisis ta date de naissance.';

  @override
  String get pwBadHeight => 'Saisis une taille valide en centimètres.';

  @override
  String get pwBadWeight => 'Saisis un poids valide en kilos.';

  @override
  String get pwCompleteStep => 'Termine cette étape pour continuer.';

  @override
  String get pwStart => 'Commencer à utiliser PrezHome';

  @override
  String get pwSeeGoal => 'Voir mon objectif';

  @override
  String get pwFinish => 'Terminer';

  @override
  String get pwIntroTitle => 'Faisons connaissance';

  @override
  String get pwIntroSub =>
      'Quelques questions rapides pour adapter PrezHome à toi. Tu peux le changer quand tu veux.';

  @override
  String get pwTrackKcal => 'Je veux suivre mes calories';

  @override
  String get pwTrackKcalSub =>
      'Les repas du plan s\'enregistrent tout seuls une fois passés.';

  @override
  String get pwOnlyHome => 'Juste organiser la maison';

  @override
  String get pwOnlyHomeSub => 'Sans poids ni mesures.';

  @override
  String get pwSex => 'Ton sexe';

  @override
  String get pwSexSub =>
      'On l\'utilise pour calculer ton métabolisme plus précisément.';

  @override
  String get pwPickDate => 'Choisir une date';

  @override
  String get pwBirthTitle => 'Quand es-tu né(e) ?';

  @override
  String get pwBirthSub => 'L\'âge nous aide à affiner le calcul des calories.';

  @override
  String pwAgeYears(int age) {
    return '$age ans';
  }

  @override
  String get pwHeightTitle => 'Quelle est ta taille ?';

  @override
  String get pwHeightSub => 'Indique ta taille en centimètres.';

  @override
  String get pwWeightTitle => 'Combien pèses-tu ?';

  @override
  String get pwWeightSub => 'Indique ton poids actuel en kilos.';

  @override
  String get pwActivityTitle => 'Ton niveau d\'activité';

  @override
  String get pwActivitySub =>
      'Choisis l\'option qui décrit le mieux ta semaine.';

  @override
  String get pwGoalTitle => 'Quel est ton objectif ?';

  @override
  String get pwGoalSub =>
      'On ajustera tes calories selon ce que tu veux atteindre.';

  @override
  String pwGoalDesc(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Léger déficit pour perdre du poids petit à petit.',
      'gain': 'Léger surplus pour prendre de la masse sainement.',
      'other': 'Garder ton poids actuel et te sentir bien.',
    });
    return '$_temp0';
  }

  @override
  String get pwDietTitle => 'Comment manges-tu ?';

  @override
  String get pwDietSub => 'Les recettes s\'adapteront à ton régime.';

  @override
  String pwDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegetariana': 'Végétarien',
      'vegana': 'Végan',
      'pescetariana': 'Pescétarien',
      'baja_carbo': 'Pauvre en glucides',
      'sin_gluten': 'Sans gluten',
      'other': 'De tout',
    });
    return '$_temp0';
  }

  @override
  String get pwAllergiesTitle => 'Allergies ou intolérances';

  @override
  String get pwOptional => 'Facultatif.';

  @override
  String pwAllergy(String allergy) {
    String _temp0 = intl.Intl.selectLogic(allergy, {
      'frutossecos': 'fruits à coque',
      'lactosa': 'lactose',
      'gluten': 'gluten (cœliaquie)',
      'huevo': 'œuf',
      'marisco': 'fruits de mer',
      'soja': 'soja',
      'other': 'poisson',
    });
    return '$_temp0';
  }

  @override
  String get pwCuisinesTitle => 'Qu\'aimes-tu manger ?';

  @override
  String get pwCuisinesSub => 'Choisis-en autant que tu veux.';

  @override
  String pwCuisine(String cuisine) {
    String _temp0 = intl.Intl.selectLogic(cuisine, {
      'casera': 'Cuisine maison',
      'mediterranea': 'Méditerranéenne',
      'ligera': 'Légère',
      'rapida': 'Rapide et simple',
      'italiana': 'Italienne',
      'asiatica': 'Asiatique',
      'mexicana': 'Mexicaine',
      'other': 'Du monde entier',
    });
    return '$_temp0';
  }

  @override
  String get pwAppliancesTitle => 'Qu\'as-tu dans ta cuisine ?';

  @override
  String get pwAppliancesSub =>
      'Le plan n\'utilisera que des recettes que tu peux faire.';

  @override
  String appliance(String appliance) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Four',
      'stovetop': 'Poêle',
      'pot': 'Casserole',
      'airfryer': 'Friteuse à air',
      'microwave': 'Micro-ondes',
      'blender': 'Mixeur',
      'other': 'Aucun',
    });
    return '$_temp0';
  }

  @override
  String get pwDislikedTitle => 'Ingrédients que tu n\'aimes pas';

  @override
  String get pwDislikedSub => 'Séparés par des virgules. Facultatif.';

  @override
  String get pwDislikedHint => 'oignon, coriandre...';

  @override
  String get pwCookTimeTitle => 'Combien de temps veux-tu cuisiner ?';

  @override
  String get pwCookTimeSub =>
      'Pour adapter les recettes à ton rythme. Tu peux ne rien choisir.';

  @override
  String pwCookTime(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Rapide (moins de 20 min)',
      'elaborado': 'Élaboré (j\'aime cuisiner)',
      'other': 'Normal',
    });
    return '$_temp0';
  }

  @override
  String pwCookTimeDesc(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Des plats prêts en peu de temps.',
      'elaborado': 'J\'aime cuisiner tranquillement.',
      'other': 'Un équilibre entre rapide et élaboré.',
    });
    return '$_temp0';
  }

  @override
  String get pwCookStyleTitle => 'Comment préfères-tu cuisiner ?';

  @override
  String get pwChangeAnytime => 'Tu peux le changer quand tu veux.';

  @override
  String cookStyle(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'En lot',
      'mixed': 'Mixte',
      'other': 'Au quotidien',
    });
    return '$_temp0';
  }

  @override
  String cookStyleSub(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Je cuisine en lots pour plusieurs jours',
      'mixed': 'Je combine lots et cuisine du jour',
      'other': 'Je cuisine chaque jour sur le moment',
    });
    return '$_temp0';
  }

  @override
  String get pwModulesTitle => 'Que veux-tu activer ?';

  @override
  String get pwModulesSub => 'Ce que tu désactives ne s\'affichera pas.';

  @override
  String homeModule(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Mode points',
      'tasks': 'Tâches',
      'other': 'Cuisine en lot',
    });
    return '$_temp0';
  }

  @override
  String homeModuleDesc(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Gagne des points et des récompenses pour tes tâches.',
      'tasks': 'Organise les tâches du foyer.',
      'other': 'Cuisine en lots et planifie tes préparations.',
    });
    return '$_temp0';
  }

  @override
  String get pwAllSet => 'Tout est prêt';

  @override
  String get pwAllSetSub =>
      'Recettes, plan et courses s\'adaptent à ce que tu as dit.';

  @override
  String get pwDailyGoal => 'Ton objectif quotidien';

  @override
  String get pwKcalDay => 'kcal / jour';

  @override
  String get pwEstimate =>
      'C\'est une estimation pour commencer. Les repas du plan s\'enregistreront seuls dans ton journal une fois passés.';

  @override
  String get phCantAnalyze => 'Impossible d\'analyser le repas';

  @override
  String phAnalyzeError(String error) {
    return 'Erreur d\'analyse de la photo : $error';
  }

  @override
  String get phAnalyzeFail => 'Erreur d\'analyse de la photo';

  @override
  String get phAddOne => 'Ajoute au moins un aliment avec un nom.';

  @override
  String get phTitle => 'Enregistrer avec une photo';

  @override
  String get phLooking => 'J\'examine l\'assiette…';

  @override
  String get phStartTitle => 'Prends ton assiette en photo';

  @override
  String get phStartSub =>
      'On calcule les aliments et leurs calories. Tu pourras corriger avant d\'enregistrer.';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get phReview => 'Vérifie et corrige ce qui a été détecté';

  @override
  String get phApprox => 'Les calories sont approximatives.';

  @override
  String get phMealType => 'Repas (facultatif)';

  @override
  String get phNoType => 'Aucun';

  @override
  String get day => 'Jour';

  @override
  String get phNothing => 'Aucun aliment reconnu. Ajoute-les à la main.';

  @override
  String phFoods(int count) {
    return 'Aliments ($count)';
  }

  @override
  String get phAddFood => 'Ajouter un aliment';

  @override
  String get phFood => 'Aliment';

  @override
  String get phGrams => 'g (env.)';

  @override
  String get phP => 'P (g)';

  @override
  String get phC => 'G (g)';

  @override
  String get phF => 'L (g)';

  @override
  String get total => 'Total';

  @override
  String kcalAmount(int kcal) {
    return '$kcal kcal';
  }

  @override
  String get phSave => 'Enregistrer dans le journal';

  @override
  String get stkOpenError => 'Impossible d\'ouvrir le ticket';

  @override
  String get stkReadError => 'Impossible de lire le ticket';

  @override
  String get stkSlow =>
      'Le ticket prend trop de temps. Réessaie ou avec une photo plus nette.';

  @override
  String get stkScanError => 'Erreur de scan';

  @override
  String get stkPantryError =>
      'Ticket enregistré, mais impossible de mettre à jour les placards';

  @override
  String stkCrossed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits cochés sur la liste',
      one: '1 produit coché sur la liste',
    );
    return '$_temp0';
  }

  @override
  String get stkEdit => 'Modifier le ticket';

  @override
  String get stkReading => 'Lecture du ticket…';

  @override
  String get stkStartTitle => 'Scanne le ticket de courses';

  @override
  String get stkStartSub =>
      'On récupère produits et prix. Tu pourras vérifier ensuite.';

  @override
  String get stkReview => 'Vérifie et corrige si besoin';

  @override
  String get stkRemember =>
      'Tes corrections seront mémorisées pour la prochaine fois.';

  @override
  String get stkStore => 'Magasin';

  @override
  String get date => 'Date';

  @override
  String get stkAddPantry => 'Ajouter aux placards';

  @override
  String get stkAddPantrySub => 'Chaque produit va à sa place';

  @override
  String stkProducts(int count) {
    return 'Produits ($count)';
  }

  @override
  String stkRaw(String name) {
    return 'Ticket : \"$name\"';
  }

  @override
  String get category => 'Catégorie';

  @override
  String get stkQty => 'Qté';

  @override
  String get stkSave => 'Enregistrer le ticket';

  @override
  String foodCategory(String cat) {
    String _temp0 = intl.Intl.selectLogic(cat, {
      'verdura': 'Légumes',
      'fruta': 'Fruits',
      'carne': 'Viande',
      'pescado': 'Poisson',
      'lacteos': 'Produits laitiers',
      'preparados': 'Plats préparés',
      'panaderia': 'Boulangerie',
      'cereales': 'Pâtes, riz et légumineuses',
      'conservas': 'Conserves',
      'congelados': 'Surgelés',
      'dulces': 'Sucreries et snacks',
      'bebidas': 'Boissons',
      'especias': 'Épices et condiments',
      'higiene': 'Hygiène',
      'limpieza': 'Ménage',
      'hogar': 'Maison',
      'other': 'Autres',
    });
    return '$_temp0';
  }

  @override
  String get cookMode => 'Mode cuisine';

  @override
  String get bpMeanwhile => 'Pendant ce temps';

  @override
  String bpTapers(String title) {
    return 'Boîtes · $title';
  }

  @override
  String get bpBatchCook => 'Cuisine en lot';

  @override
  String get bpStart => 'Commencer pas à pas';

  @override
  String bpHeroTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recettes en une fois',
      one: '1 recette en une fois',
    );
    return '$_temp0';
  }

  @override
  String bpSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes',
      one: '1 étape',
    );
    return '$_temp0';
  }

  @override
  String get bpStepsTitle => 'Le déroulé';

  @override
  String get bpCooking => 'Ce que tu vas cuisiner';

  @override
  String get cmTimer => 'Minuteur';

  @override
  String cmIngredientsReady(int done, int total) {
    return '$done sur $total prêts';
  }

  @override
  String get bpEmpty => 'Rien à cuisiner pour l\'instant';

  @override
  String get bpEmptySub =>
      'Quand tu auras des recettes planifiées, je te préparerai ici un plan pour tout faire d\'un coup.';

  @override
  String get bpNeed => 'Ce qu\'il te faut';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get ready => 'Prêt';

  @override
  String get pause => 'Pause';

  @override
  String get start => 'Démarrer';

  @override
  String get reset => 'Réinitialiser';

  @override
  String cmStep(int n) {
    return 'Étape $n';
  }

  @override
  String get cmTime => 'Temps écoulé';

  @override
  String get cmSeeStep => 'Voir l\'étape';

  @override
  String get ok => 'OK';

  @override
  String get cmMicPermission =>
      'Pour utiliser la voix, autorise le micro dans Réglages.';

  @override
  String get ingredients => 'Ingrédients';

  @override
  String get cmExit => 'Quitter le mode cuisine';

  @override
  String get cmHandsFreeOff => 'Désactiver mains libres';

  @override
  String get cmHandsFree => 'Mains libres';

  @override
  String get cmVoiceHint =>
      'Dis « suivant », « répète », « combien de sel ? » ou « minuteur 10 minutes »';

  @override
  String get cmStop => 'Arrêter';

  @override
  String cmStepOf(int n, int total) {
    return 'Étape $n sur $total';
  }

  @override
  String get cmTimerRunning => 'Minuteur en cours';

  @override
  String get cmThen => 'Ensuite';

  @override
  String get cmBeforeStart => 'Avant de commencer';

  @override
  String get cmPrepTitle => 'Préparez les ingrédients';

  @override
  String get cmLetsGo => 'Commencer à cuisiner';

  @override
  String get cmAllSteps => 'Toutes les étapes';

  @override
  String get shopSugDue => 'À racheter';

  @override
  String get shopSugOut => 'Manque à la maison';

  @override
  String get shopOutAtHome => 'Épuisé à la maison';

  @override
  String get shopGridView => 'Vue en grille';

  @override
  String get shopGridHint => 'Grandes photos, deux par ligne';

  @override
  String get shopShowSuggestions => 'Afficher les suggestions';

  @override
  String get shopSuggestionsHint =>
      'Ce qu\'il faut racheter et ce qui manque à la maison';

  @override
  String get shopShowPrices => 'Afficher les prix';

  @override
  String shopEveryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tous les $n jours',
      one: 'Chaque jour',
    );
    return '$_temp0';
  }

  @override
  String get slNewList => 'Nouvelle liste';

  @override
  String get slMyLists => 'Mes listes';

  @override
  String get slActive => 'Active';

  @override
  String get slNewCat => 'Nouvelle catégorie';

  @override
  String get slRenameCat => 'Renommer la catégorie';

  @override
  String get slCategories => 'Catégories';

  @override
  String get slAddCat => 'Ajouter une catégorie';

  @override
  String get slNoCats =>
      'Pas encore de catégories. Ajoute la première avec le bouton ci-dessous.';

  @override
  String get rename => 'Renommer';

  @override
  String ppDayMeals(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repas',
      one: '1 repas',
    );
    return '$day, $_temp0';
  }

  @override
  String ppFastTime(String time) {
    return '$time · Jeûne';
  }

  @override
  String get ppEatOut => '· Dehors';

  @override
  String mealAdd(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Ajouter le petit-déjeuner',
      'lunch': 'Ajouter le déjeuner',
      'snack': 'Ajouter le goûter',
      'dinner': 'Ajouter le dîner',
      'dessert': 'Ajouter le dessert',
      'other': 'Ajouter un repas',
    });
    return '$_temp0';
  }

  @override
  String get ppFromFreezer => 'Du congélateur';

  @override
  String ppServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count port.',
      one: '1 portion',
    );
    return '$_temp0';
  }

  @override
  String get ppFresh => 'Tout juste fait';

  @override
  String ppFridge(String days) {
    return 'Frigo · $days';
  }

  @override
  String ppFreezer(String days) {
    return 'Congélateur · $days';
  }

  @override
  String get ppTapersAuto =>
      'Les boîtes s\'ajoutent toutes seules dans Ma cuisine';

  @override
  String drGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Perdre du gras',
      'gain': 'Prendre du muscle',
      'protein': 'Riche en protéines',
      'other': 'Maintenir',
    });
    return '$_temp0';
  }

  @override
  String drDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'veg': 'Végétarien',
      'vegan': 'Végétalien',
      'quick': 'Rapide',
      'lowcarb': 'Pauvre en glucides',
      'other': 'Sans restriction',
    });
    return '$_temp0';
  }

  @override
  String drFreeOf(String allergen) {
    String _temp0 = intl.Intl.selectLogic(allergen, {
      'gluten': 'Sans gluten (cœliaquie)',
      'lactosa': 'Sans lactose',
      'huevo': 'Sans œuf',
      'marisco': 'Sans fruits de mer',
      'soja': 'Sans soja',
      'other': 'Sans fruits à coque',
    });
    return '$_temp0';
  }

  @override
  String get drAnyType => 'Peu importe';

  @override
  String get drNoIdeas => 'Aucune idée reçue';

  @override
  String get drSaved => 'Enregistrée dans tes recettes';

  @override
  String get drSearchSuper => 'Chercher un supermarché...';

  @override
  String get drNoSuper => 'Nous n\'avons pas trouvé ce supermarché.';

  @override
  String get drTitlePantry => 'Que cuisiner avec ça ?';

  @override
  String get drTitle => 'Idées personnalisées';

  @override
  String get drNewIdeas => 'Nouvelles idées';

  @override
  String get drWithPantry => 'Avec ce que j\'ai';

  @override
  String get drPantryLoading => 'On regarde ton garde-manger…';

  @override
  String get drPantryEmpty =>
      'Ton garde-manger est vide : ajoute ce que tu as chez toi pour recevoir des idées.';

  @override
  String drPantryUse(int count) {
    return 'Nous utiliserons $count aliments de ton garde-manger, en commençant par ce qui périme en premier.';
  }

  @override
  String get drCraving => 'De quoi as-tu envie ?';

  @override
  String get drSupers => 'Supermarchés';

  @override
  String get drSupersHint =>
      'Facultatif. Si tu n\'en choisis aucun, les recettes conviennent à tout supermarché.';

  @override
  String get drGoalTitle => 'Objectif';

  @override
  String get drDietTitle => 'Régime';

  @override
  String drDietLocked(String diet) {
    return 'Nous utilisons le régime de ton profil : $diet';
  }

  @override
  String get drAllergyTitle => 'Intolérances et allergies';

  @override
  String get drAllergyHint => 'Ils n\'apparaîtront jamais dans les recettes.';

  @override
  String get drAppliances => 'Appareils';

  @override
  String get drMaxCost => 'Coût maximum par portion';

  @override
  String get drMaxCostHint => 'Facultatif, ex. 2,50';

  @override
  String get drSearching => 'Recherche d\'idées…';

  @override
  String get drSeeIdeas => 'Voir les idées';

  @override
  String drAddedToShop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits ajoutés aux courses',
      one: 'Ajouté à la liste de courses',
    );
    return '$_temp0';
  }

  @override
  String get drAddFail =>
      'Impossible d\'ajouter aux courses. Vérifie la connexion et réessaie.';

  @override
  String drProteinShort(String grams) {
    return 'P : $grams g';
  }

  @override
  String get drCostTip =>
      'Indicatif : prix de tes tickets ou, sinon, prix moyens en supermarché.';

  @override
  String drPerServing(String price) {
    return '≈ $price/portion';
  }

  @override
  String get drHave => 'Tu as :';

  @override
  String get drMissing => 'Il te manque :';

  @override
  String get drAddedShort => 'Ajouté aux courses';

  @override
  String get drAddMissing => 'Ajouter ce qui manque';

  @override
  String get drSavedShort => 'Enregistrée';

  @override
  String get drSaveToRecipes => 'Enregistrer dans mes recettes';

  @override
  String taskKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bano': 'Salle de bain',
      'ropa': 'Linge',
      'compra': 'Courses',
      'basura': 'Poubelles',
      'platos': 'Vaisselle',
      'limpieza': 'Ménage',
      'plantas': 'Plantes',
      'cama': 'Lit',
      'mascota': 'Animal',
      'cocinar': 'Cuisine',
      'pagos': 'Paiements',
      'mantenimiento': 'Entretien',
      'other': 'Tâche',
    });
    return '$_temp0';
  }

  @override
  String taskPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'dishes': 'Faire la vaisselle',
      'vacuum': 'Passer l\'aspirateur',
      'bathroom': 'Nettoyer la salle de bain',
      'laundry': 'Lancer une lessive',
      'trash': 'Sortir les poubelles',
      'shopping': 'Faire les courses',
      'plants': 'Arroser les plantes',
      'other': 'Changer les draps',
    });
    return '$_temp0';
  }

  @override
  String get recQuick => 'Rapides';

  @override
  String get recLight => 'Légères';

  @override
  String get recFreezer => 'Congelables';

  @override
  String get recSearchHint => 'Cherche par nom ou ingrédient';

  @override
  String get recSort => 'Trier';

  @override
  String get recSortRecent => 'Plus récentes';

  @override
  String get recSortAz => 'De A à Z';

  @override
  String get recSortFastest => 'Plus rapides d\'abord';

  @override
  String get recSortLightest => 'Moins de calories d\'abord';

  @override
  String get recClearFilters => 'Effacer les filtres';

  @override
  String get recMore => 'Plus';

  @override
  String get recLess => 'Moins';

  @override
  String get planBusyAware => 'Organiser selon mon agenda';

  @override
  String get planBusyAwareHint =>
      'Les jours chargés, recettes rapides ou du congélateur ; on cuisine le jour le plus libre et les tâches sans heure vont dans un créneau libre. S\'applique en créant le plan.';

  @override
  String get planBusyDay => 'Journée chargée';

  @override
  String get nutAlternate => 'Un jour sur deux';

  @override
  String get nutAlternateSub =>
      'Je cuisine plus et je mange les restes le lendemain';

  @override
  String get planHowYouCook => 'Comment tu cuisines';

  @override
  String get planModeDaily => 'Chaque jour';

  @override
  String get planModeAlternate => 'Tous les 2 jours';

  @override
  String get planModeBatch => 'En lot';

  @override
  String get planLeftoverMeals => 'Ce qui se répète le lendemain';

  @override
  String get planLeftover => 'Restes d\'hier';

  @override
  String get planOldTapersTitle => 'Boîtes de l\'ancien planning';

  @override
  String planOldTapersBody(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boîtes',
      one: '1 boîte',
    );
    return 'Il reste $_temp0 au frigo que le nouveau planning n\'utilise plus : $names. Les retirer de Ma cuisine ?';
  }

  @override
  String get planOldTapersKeep => 'Les garder';

  @override
  String get hhCreateError => 'Impossible de créer le foyer';

  @override
  String get hhJoinTitle => 'Rejoindre un foyer';

  @override
  String get hhInviteCode => 'Code d\'invitation';

  @override
  String get hhJoin => 'Rejoindre';

  @override
  String get hhCodeFormat => 'Le code a 8 lettres et chiffres';

  @override
  String get hhCodeInvalid => 'Code invalide ou expiré';

  @override
  String get hhCodeCreateError => 'Impossible de créer le code';

  @override
  String get hhThisMember => 'ce membre';

  @override
  String hhRemoveMemberTitle(String name) {
    return 'Retirer $name du foyer ?';
  }

  @override
  String get hhRemoveMemberBody =>
      'Ne verra plus les courses, le garde-manger ni le planning.';

  @override
  String get hhRemoveError => 'Impossible de retirer';

  @override
  String get hhAddGuestTitle => 'Ajouter une personne sans compte';

  @override
  String get hhAddGuestBody =>
      'Pour quelqu\'un de la maison qui n\'utilise pas l\'appli. Tu pourras lui attribuer des tâches et noter celles qu\'il fait.';

  @override
  String get hhAddError => 'Impossible d\'ajouter';

  @override
  String hhRemoveGuestTitle(String name) {
    return 'Retirer $name ?';
  }

  @override
  String get hhRemoveGuestBody =>
      'Ses points seront supprimés et ses tâches ne seront plus attribuées.';

  @override
  String get hhLeaveTitle => 'Quitter le foyer ?';

  @override
  String get hhLeaveBody =>
      'Tu ne verras plus ses données. Pour revenir, il te faudra un nouveau code.';

  @override
  String get hhLeave => 'Quitter';

  @override
  String get hhLeaveError => 'Impossible de quitter le foyer';

  @override
  String get hhNameTitle => 'Nom du foyer';

  @override
  String get hhRenameError => 'Impossible de renommer';

  @override
  String get hhDeleteAccountTitle => 'Supprimer ton compte ?';

  @override
  String get hhDeleteAccountBody =>
      'Ton compte et tes données seront supprimés. Si tu es seul·e dans le foyer, le foyer aussi. C\'est irréversible.';

  @override
  String get hhDeleteConfirm => 'Supprimer';

  @override
  String get hhDeleteAccountError => 'Impossible de supprimer le compte';

  @override
  String get hhDeleteAccount => 'Supprimer mon compte';

  @override
  String get hhMyHome => 'Mon foyer';

  @override
  String get hhSignOut => 'Se déconnecter';

  @override
  String get hhNoHome => 'Tu n\'appartiens encore à aucun foyer.';

  @override
  String get hhCreateHome => 'Créer un nouveau foyer';

  @override
  String get hhJoinExisting => 'Rejoindre un foyer existant';

  @override
  String get hhRename => 'Renommer le foyer';

  @override
  String hhPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Un foyer de $count personnes.',
      one: 'Ton foyer, pour toi seul·e pour l\'instant.',
    );
    return '$_temp0';
  }

  @override
  String hhMembers(int count) {
    return 'Membres ($count)';
  }

  @override
  String get hhAdmin => 'Admin';

  @override
  String get hhRemoveFromHome => 'Retirer du foyer';

  @override
  String get hhYou => 'Toi';

  @override
  String get hhNoAccount => 'Sans compte';

  @override
  String get hhLeaveHome => 'Quitter le foyer';

  @override
  String get hhSettings => 'Foyer et réglages';

  @override
  String get modeTitle => 'Comment tu utilises PrezHome';

  @override
  String get modeHint =>
      'Choisis ce que tu veux voir. Tu peux changer quand tu veux.';

  @override
  String get modeCustomHint =>
      'Tu l\'as réglé à ta façon. Choisis un mode pour revenir à l\'un d\'eux.';

  @override
  String get modeEssential => 'Essentiel';

  @override
  String get modeEssentialSub => 'Courses, garde-manger et repas';

  @override
  String get modeKitchen => 'Cuisine';

  @override
  String get modeKitchenSub => 'L\'essentiel, plus cuisine en lot et calories';

  @override
  String get modeComplete => 'Complet';

  @override
  String get modeCompleteSub =>
      'Tout : tâches à tour de rôle, points et cuisine';

  @override
  String get hhAppearance => 'Apparence';

  @override
  String get hhPhoneAlerts => 'Notifications sur le téléphone';

  @override
  String get hhYourData => 'Tes données';

  @override
  String get hhYourDataSub =>
      'Graphiques des dépenses, courses, cuisine et tâches';

  @override
  String get hhExpenses => 'Dépenses et tickets';

  @override
  String get hhExpensesSub => 'Budget, tickets scannés et dépenses par mois';

  @override
  String get hhYourPlan => 'Ton forfait';

  @override
  String get hhYourPlanSub => 'Utilisations restantes ce mois-ci';

  @override
  String get hhNutrition => 'Mon profil nutritionnel';

  @override
  String get hhNutritionSub => 'Objectif calorique, préférences et assistant';

  @override
  String get hhInvite => 'Inviter quelqu\'un';

  @override
  String get hhCreateCode => 'Créer un code';

  @override
  String get hhCopy => 'Copier';

  @override
  String get hhCodeCopied => 'Code copié';

  @override
  String hhValidUntil(String date) {
    return 'Valable jusqu\'au $date';
  }

  @override
  String get hhNewCode => 'Nouveau code';

  @override
  String get hhChoose => 'Choisir';

  @override
  String get hhSupersHint =>
      'Les recettes s\'adapteront à ce que vendent tes supermarchés. Facultatif.';

  @override
  String get hhNoSuper => 'Aucun supermarché choisi.';

  @override
  String get hhCountryError => 'Impossible de changer de pays';

  @override
  String get hhWhereShop => 'Où faites-vous les courses ?';

  @override
  String get hhPickMany => 'Tu peux en choisir plusieurs. Facultatif.';

  @override
  String get hhSaveError => 'Impossible d\'enregistrer';

  @override
  String themeMode(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'claro': 'Clair',
      'oscuro': 'Sombre',
      'other': 'Système',
    });
    return '$_temp0';
  }

  @override
  String get bcNotFound =>
      'Je ne connais pas ce code. Cherche-le dans le magasin ou écris-le : la prochaine fois je le reconnaîtrai.';

  @override
  String get bcTitle => 'Scanner le code';

  @override
  String get bcSearching => 'Recherche du produit…';

  @override
  String get bcNoPermission =>
      'J\'ai besoin de la caméra pour scanner le code. Tu peux l\'autoriser dans les réglages du téléphone.';

  @override
  String get bcCameraError =>
      'Impossible d\'ouvrir la caméra. Tu peux ajouter le produit à la main depuis le garde-manger.';

  @override
  String planFeature(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'scan_ticket': 'Scanner des tickets',
      'recipes': 'Idées et recettes',
      'meal_photo': 'Photos du repas et du frigo',
      'other': 'Recettes depuis un lien',
    });
    return '$_temp0';
  }

  @override
  String puPlanName(String plan) {
    String _temp0 = intl.Intl.selectLogic(plan, {
      'pro': 'Forfait Pro',
      'other': 'Forfait gratuit',
    });
    return '$_temp0';
  }

  @override
  String get puExplain =>
      'Garde-manger, courses, tâches et planning sont illimités. Voici ce qu\'il te reste ce mois-ci ; ça se renouvelle le 1er. Si quelque chose échoue, ça ne compte pas.';

  @override
  String get puGoPro => 'Passer à Pro';

  @override
  String puLeft(int left, int limit) {
    return 'Il te reste $left sur $limit';
  }

  @override
  String get psTitle => 'Statistiques des courses';

  @override
  String get psMostBought => 'Ce que tu achètes le plus';

  @override
  String get psMostSpent => 'Là où tu dépenses le plus';

  @override
  String get psPriciest => 'Les plus chers (à l\'unité)';

  @override
  String get psHistory => 'Ton historique de courses';

  @override
  String psTotal(String amount) {
    return 'Dépenses totales enregistrées : $amount';
  }

  @override
  String get psNoPrices => 'Pas encore assez de données de prix.';

  @override
  String get psEmptyTitle => 'Pas encore de statistiques';

  @override
  String get psEmptyBody =>
      'Scanne tes tickets et tu verras ici ce que tu achètes le plus, où tu dépenses le plus et les produits les plus chers.';

  @override
  String get meals => 'Repas';

  @override
  String get mcNoHome => 'Tu n\'appartiens à aucun foyer.';

  @override
  String mcPrep(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'compra': 'Courses',
      'cocina': 'Cuisiner',
      'other': 'Sortir',
    });
    return '$_temp0';
  }

  @override
  String get mcPlanIt => 'Planifier';

  @override
  String get mcSeeInPlan => 'Voir dans le planning';

  @override
  String get mcNothing => 'Rien de prévu ce jour-là.';

  @override
  String get tasks => 'Tâches';

  @override
  String proPeriod(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'annual': 'Par an',
      'sixMonth': 'Tous les 6 mois',
      'threeMonth': 'Tous les 3 mois',
      'twoMonth': 'Tous les 2 mois',
      'monthly': 'Par mois',
      'weekly': 'Par semaine',
      'lifetime': 'À vie',
      'other': 'Pro',
    });
    return '$_temp0';
  }

  @override
  String get proAlready => 'Tu as déjà Pro';

  @override
  String get proMoreUses => 'Plus d\'utilisations chaque mois';

  @override
  String get proRestSame =>
      'Le reste ne change pas : illimité et pour tout le foyer.';

  @override
  String get proFree => 'Gratuit';

  @override
  String get proSoon => 'Pro sera bientôt disponible.';

  @override
  String get proNothingToRestore => 'Aucun achat à restaurer.';

  @override
  String get proRestore => 'Restaurer les achats';

  @override
  String get proRenews =>
      'Renouvellement automatique. Annulable à tout moment depuis la boutique.';

  @override
  String get proTerms => 'Conditions';

  @override
  String get proPrivacy => 'Confidentialité';

  @override
  String get aiSaveError => 'Erreur d\'enregistrement';

  @override
  String get aiStoreProduct => 'Produit du supermarché';

  @override
  String get aiRemoveProduct => 'Retirer le produit';

  @override
  String get aiEditTitle => 'Modifier le produit';

  @override
  String get aiAddTitle => 'Ajouter au garde-manger';

  @override
  String get aiChangePhoto => 'Changer la photo';

  @override
  String get aiProductType => 'Type de produit';

  @override
  String get aiWhatIsIt => 'Qu\'est-ce que c\'est ?';

  @override
  String aiDishKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'ingredient': 'Ingrédient à cuisiner',
      'base': 'Base déjà préparée',
      'other': 'Plat prêt à manger',
    });
    return '$_temp0';
  }

  @override
  String get aiSearchStore => 'Chercher au supermarché';

  @override
  String get aiSearchStoreLong =>
      'Trouver le produit du supermarché avec photo';

  @override
  String get aiQuickAdd => 'Ajoute les habituels en un geste';

  @override
  String get aiLocation => 'Emplacement';

  @override
  String get aiCategory => 'Catégorie';

  @override
  String get aiQuantity => 'Quantité';

  @override
  String get aiUnit => 'Unité';

  @override
  String get aiServings => 'Portions (facultatif)';

  @override
  String get aiFrozenDate => 'Date de congélation';

  @override
  String get aiFrozenOn => 'Congelé le (facultatif)';

  @override
  String get aiWillEstimate =>
      'Nous calculerons combien de temps il se conserve au congélateur.';

  @override
  String aiBestBefore(String date) {
    return 'À consommer de préférence avant le $date (env.).';
  }

  @override
  String get aiExpiryDate => 'Date d\'expiration';

  @override
  String get aiExpires => 'Expire le';

  @override
  String get aiExpiresApprox => 'Expire le (env.)';

  @override
  String get aiNotToList => 'Ne pas ajouter aux courses';

  @override
  String get aiStaplesSub => 'Basiques que tu as toujours';

  @override
  String get aiSaveChanges => 'Enregistrer';

  @override
  String get aiSaveNew => 'Enregistrer au garde-manger';

  @override
  String get kzMyKitchen => 'Ma cuisine';

  @override
  String kzSoonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count périment bientôt',
      one: '1 périme bientôt',
    );
    return '$_temp0';
  }

  @override
  String kzExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count périmés',
      one: '1 périmé',
    );
    return '$_temp0';
  }

  @override
  String get kzEmpty => 'Vide';

  @override
  String get kzAllGood => 'À jour';

  @override
  String get phStore => 'Choisir un produit du supermarché';

  @override
  String get phCamera => 'Prendre une photo';

  @override
  String get phGallery => 'Choisir dans la galerie';

  @override
  String get phError => 'Impossible de changer la photo';

  @override
  String get psStoreTitle => 'Produits du supermarché';

  @override
  String psStoreTitleOf(String store) {
    return 'Produits de $store';
  }

  @override
  String get psHint => 'Lait, yaourt grec, lessive…';

  @override
  String get psTypeHint => 'Écris un produit et touche chercher.';

  @override
  String get psThrottled =>
      'Trop de recherches à la suite. Réessaie dans une minute.';

  @override
  String get psOffline =>
      'Pas de connexion internet. Tu peux quand même l\'ajouter.';

  @override
  String get psDown =>
      'La recherche de produits ne répond pas. Réessaie plus tard ou ajoute-le quand même.';

  @override
  String get psNotInStore =>
      'Pas au supermarché. Tu peux quand même l\'ajouter.';

  @override
  String psNoResultsIn(String store) {
    return 'Aucun résultat chez $store. Ceux-ci viennent d\'autres supermarchés.';
  }

  @override
  String psNotYet(String store) {
    return 'Nous n\'avons pas encore les produits de $store. Ceux-ci viennent d\'autres supermarchés.';
  }

  @override
  String get psOffData => 'Données d\'Open Food Facts.';

  @override
  String psMemberPrice(String price) {
    return '$price avec Lidl Plus';
  }

  @override
  String psPriceFrom(String date) {
    return 'à partir du $date';
  }

  @override
  String psAddAsIs(String q) {
    return 'Ajouter « $q » sans choisir de produit';
  }

  @override
  String get offlineExplain =>
      'Courses et garde-manger fonctionnent ; tout s\'enverra au retour du réseau.';

  @override
  String get offlineNow => 'Hors connexion pour le moment';

  @override
  String streakMilestone(int days) {
    return '$days jours d\'affilée !';
  }

  @override
  String streakMilestoneSub(int next) {
    return 'Étape atteinte. Prochaine : $next jours.';
  }

  @override
  String streakDoneSub(int next) {
    return 'Aujourd\'hui compte déjà. Prochaine étape : $next jours.';
  }

  @override
  String get streakKeepSub =>
      'Coche une tâche ou note un repas pour continuer.';

  @override
  String get streakStart => 'Commence ta série';

  @override
  String get streakStartSub => 'Coche une tâche ou note un repas aujourd\'hui.';

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours d\'affilée',
      one: '1 jour d\'affilée',
    );
    return '$_temp0';
  }

  @override
  String get syncSaved =>
      'Enregistré. Synchronisation au retour de la connexion.';

  @override
  String get fzTitle => 'Mettre des portions au congélateur ?';

  @override
  String get fzSave => 'Mettre au congélateur';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get fastIn => 'En jeûne';

  @override
  String get fastCanEat => 'Tu peux manger';

  @override
  String fastLeft(String left, String time) {
    return 'Encore $left · Tu manges à $time';
  }

  @override
  String fastUntil(String time) {
    return 'Jusqu\'à $time';
  }

  @override
  String get shWeekReady =>
      'Ta semaine est prête : déjeuners, dîners et liste de courses';

  @override
  String get comingSoon => 'Bientôt';

  @override
  String psSummary(int distinct, int lines) {
    return '$distinct produits différents · $lines achats';
  }

  @override
  String get errNoConnection =>
      'Il semble ne pas y avoir de connexion. Réessaie dans un instant.';

  @override
  String get errBadLogin => 'L\'e-mail ou le mot de passe est incorrect.';

  @override
  String get errConfirmEmail =>
      'Confirme ton e-mail (regarde ta boîte de réception) et réessaie.';

  @override
  String get errSession => 'Ta session a expiré. Reconnecte-toi.';

  @override
  String get errPermission =>
      'Tu n\'as pas la permission de faire ça dans ce foyer.';

  @override
  String get errRateLimit => 'Trop de demandes à la suite. Réessaie plus tard.';

  @override
  String get errExists => 'Ça existe déjà.';

  @override
  String get errUpload =>
      'Impossible d\'envoyer l\'image. Essaie une plus petite.';

  @override
  String get errGeneric => 'Quelque chose n\'a pas marché. Réessaie.';

  @override
  String get errBadQuantity => 'Saisis une quantité valide.';

  @override
  String get errRecipeComplete => 'Impossible de compléter la recette';

  @override
  String get errRecipeImport =>
      'Impossible d\'importer la recette depuis ce lien';

  @override
  String get someone => 'Quelqu\'un';

  @override
  String get reward => 'Récompense';

  @override
  String remKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tasks': 'Tâches avec horaire',
      'notes': 'Notes avec rappel',
      'kitchen': 'Congélateur et cuisine',
      'expiry': 'Produits qui expirent',
      'other': 'Semaine de la maison',
    });
    return '$_temp0';
  }

  @override
  String remTaskOne(String title) {
    return 'C\'est l\'heure : $title';
  }

  @override
  String remTaskMany(int count) {
    return '$count tâches à faire';
  }

  @override
  String get remTaskOneBody =>
      'Quand tu as fini, coche-la pour gagner des points.';

  @override
  String remTaskManyBody(String list) {
    return '$list. Coche-les une fois faites pour gagner des points.';
  }

  @override
  String remExpiryOne(String name) {
    return 'Expire demain : $name';
  }

  @override
  String remExpiryMany(int count) {
    return '$count produits expirent demain';
  }

  @override
  String get remExpiryBody =>
      'Cuisine-le aujourd\'hui ou congèle ce que tu n\'utiliseras pas.';

  @override
  String remStreakMilestone(int days) {
    return 'Aujourd\'hui tu atteins $days jours';
  }

  @override
  String get remStreakMilestoneBody =>
      'Coche une tâche ou note un repas pour fêter ça.';

  @override
  String remStreakDays(int days) {
    return '$days jours de foyer à jour';
  }

  @override
  String get remStreakDaysBody =>
      'Coche une tâche ou note un repas pour garder ta série.';

  @override
  String get remHowIsHome => 'Comment va la maison aujourd\'hui ?';

  @override
  String get remHowIsHomeBody =>
      'Un seul geste suffit pour ajouter un jour à ta série.';

  @override
  String get remStreakAlive => 'Ta série est toujours en vie';

  @override
  String get remStreakAliveBody =>
      'Note ce que tu as mangé ou coche une tâche avant de dormir.';

  @override
  String listAnd(String head, String last) {
    return '$head et $last';
  }

  @override
  String listMore(String items, int count) {
    return '$items et $count de plus';
  }

  @override
  String get planMovedLater => 'Je le garde pour plus tard';

  @override
  String get planTheDish => 'le plat';

  @override
  String planMovedTo(String recipe, String day) {
    return '$recipe déplacé à $day';
  }

  @override
  String weekday(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'lundi',
      '2': 'mardi',
      '3': 'mercredi',
      '4': 'jeudi',
      '5': 'vendredi',
      '6': 'samedi',
      'other': 'dimanche',
    });
    return '$_temp0';
  }

  @override
  String weekdayShortName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'lun',
      '2': 'mar',
      '3': 'mer',
      '4': 'jeu',
      '5': 'ven',
      '6': 'sam',
      'other': 'dim',
    });
    return '$_temp0';
  }

  @override
  String get prepShopTitle => 'Faire les courses';

  @override
  String prepShopLine(String day) {
    return 'Pour cuisiner en lot $day';
  }

  @override
  String get prepCookTitle => 'Cuisiner en lot';

  @override
  String get prepAutoTapers =>
      'Les boîtes sont ajoutées toutes seules à Ma cuisine';

  @override
  String get prepThawTitle => 'Du congélateur au frigo';

  @override
  String prepThawLine(String recipe, int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boîtes',
      one: '1 boîte',
    );
    return '$recipe : $_temp0 pour $day';
  }

  @override
  String get taperFresh => 'tout juste préparé';

  @override
  String taperFridge(String days) {
    return 'frigo pour $days';
  }

  @override
  String taperFreezer(String days) {
    return 'congélateur pour $days';
  }

  @override
  String stepPrepare(String recipe) {
    return 'Préparer $recipe';
  }

  @override
  String stepUseAppliance(String appliance, String recipes) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Allume le four',
      'stovetop': 'Allume les feux',
      'pot': 'Allume la cocotte',
      'airfryer': 'Allume la friteuse à air',
      'microwave': 'Allume le micro-ondes',
      'blender': 'Allume le mixeur',
      'other': 'Utilise $appliance',
    });
    return '$_temp0 pour $recipes';
  }

  @override
  String comidasTab(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'plan': 'Planning',
      'recipes': 'Recettes',
      'other': 'Journal',
    });
    return '$_temp0';
  }

  @override
  String bannerExpiring(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Expire bientôt',
    );
    return '$_temp0';
  }

  @override
  String get bannerIdeas => 'Idées';

  @override
  String get bannerHide => 'Masquer jusqu\'à demain';

  @override
  String get loading => 'Chargement';

  @override
  String get mascot => 'Mascotte';

  @override
  String voiceStep(int n) {
    return 'Étape $n.';
  }

  @override
  String voiceTime(String what) {
    return 'Temps écoulé. $what.';
  }

  @override
  String get voiceLastStep => 'C\'est la dernière étape.';

  @override
  String get voiceNoTime => 'Cette étape n\'a pas de durée.';

  @override
  String voiceTimer(int minutes) {
    return 'Minuteur de $minutes minutes.';
  }

  @override
  String get voiceNoTimers => 'Aucun minuteur.';

  @override
  String get voiceStopped => 'Arrêté.';

  @override
  String get voiceNoIngredients => 'Pas de liste d\'ingrédients.';

  @override
  String unitOne(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'unité',
      'diente': 'gousse',
      'loncha': 'tranche',
      'lata': 'boîte',
      'bote': 'pot',
      'bolsa': 'sachet',
      'comida': 'repas',
      'cucharada': 'c. à soupe',
      'cucharadita': 'c. à café',
      'pizca': 'pincée',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitMany(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'unités',
      'diente': 'gousses',
      'loncha': 'tranches',
      'lata': 'boîtes',
      'bote': 'pots',
      'bolsa': 'sachets',
      'comida': 'repas',
      'cucharada': 'c. à soupe',
      'cucharadita': 'c. à café',
      'pizca': 'pincées',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitShort(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'u.',
      'cucharada': 'c. s.',
      'cucharadita': 'c. c.',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitToTaste(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'a_ojo': 'à l\'œil',
      'other': 'selon le goût',
    });
    return '$_temp0';
  }

  @override
  String aiItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'hogar': 'Maison/Ménage',
      'other': 'Alimentation',
    });
    return '$_temp0';
  }

  @override
  String aiKindShort(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'prep': 'Préparé',
      'dish': 'Plat prêt',
      'other': 'Ingrédient',
    });
    return '$_temp0';
  }

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get hhSettingsSub => 'Mode d\'utilisation, apparence, alertes et pays';

  @override
  String get hhCustomizeHomeSub => 'Cartes et raccourcis d\'Aujourd\'hui';

  @override
  String get tskWeekShare => 'Répartition de la semaine';

  @override
  String get tskWeekShareEmpty =>
      'Personne n\'a encore fait de tâche cette semaine.';

  @override
  String get tskYourTurn => 'À toi';

  @override
  String get tskYouShort => 'Toi';

  @override
  String get shopInStore => 'Mode magasin';

  @override
  String shopInStoreAt(String store) {
    return 'Tu es chez $store';
  }

  @override
  String get planCookNow => 'À cuisiner';

  @override
  String get planEaten => 'Mangé';

  @override
  String get rdToShopping => 'À la liste';

  @override
  String get rdInList => 'Dans la liste';

  @override
  String get shopCompare => 'Comparer les magasins';

  @override
  String get shopCompareTitle => 'Où est-ce le moins cher ?';

  @override
  String get shopCompareCheapest => 'Le moins cher';

  @override
  String shopCompareFound(int found, int total) {
    return '$found sur $total produits';
  }

  @override
  String shopCompareCommon(int count) {
    return 'Comparé sur les $count produits présents partout';
  }

  @override
  String get shopComparePartial => 'Peu de produits';

  @override
  String get shopComparePartialWhy =>
      'Leur site affiche très peu de prix. Scanne un ticket de là-bas pour voir les tiens.';

  @override
  String get shopCompareFromTickets => 'Prix des tickets';

  @override
  String get shopCompareSetMain => 'Acheter ici';

  @override
  String get shopCompareIsMain => 'Votre magasin';

  @override
  String get shopCompareNote =>
      'Prix du site de chaque magasin (mis à jour chaque lundi) et des tickets scannés. En magasin, ils peuvent changer.';

  @override
  String get shopCompareEmpty =>
      'Vos produits sont introuvables dans les magasins.';

  @override
  String get shopCompareError => 'Comparaison impossible.';

  @override
  String get shopCompareRetry => 'Réessayer';

  @override
  String shopCompareMissing(String names) {
    return 'Introuvables : $names';
  }

  @override
  String get shopCompareOneStore => '1 magasin';

  @override
  String get shopCompareTwoStores => 'Répartir en 2';

  @override
  String shopCompareSplitSave(String amount) {
    return 'Économie ≈ $amount';
  }

  @override
  String get shopCompareSplitSame => 'Même prix en 1 ou 2 magasins';

  @override
  String shopCompareSplitCombined(String total) {
    return 'Total des 2 : ≈ $total';
  }

  @override
  String get shopCompareSplitOnlyHere => 'Seulement ici';

  @override
  String shopCompareMissingOne(String name) {
    return 'manque $name';
  }

  @override
  String shopCompareMissingMany(int count) {
    return '$count manquants';
  }

  @override
  String get shopCompareNotHere => 'Pas de données';

  @override
  String get shopCompareNotCounted => 'hors total';

  @override
  String shopCompareSplitMissing(String names) {
    return 'Restent dans cette liste : $names';
  }

  @override
  String get shopCompareSplitBtn => 'Séparer en 2 listes';

  @override
  String shopCompareSplitDone(
    String storeA,
    int countA,
    String storeB,
    int countB,
  ) {
    return 'Liste séparée : $storeA ($countA) et $storeB ($countB)';
  }

  @override
  String get shopCompareScopeNearby => 'Près de toi';

  @override
  String get shopCompareScopeMine => 'Tes magasins';

  @override
  String get shopCompareScopeAll => 'Tous';

  @override
  String get shopCompareLocating => 'Recherche des magasins à proximité…';

  @override
  String shopCompareNearbyCount(int count) {
    return '$count magasins à proximité';
  }

  @override
  String get shopCompareChangePlace => 'Changer de zone';

  @override
  String get shopCompareUseGps => 'Utiliser ma position';

  @override
  String get shopComparePlaceHint => 'Ville ou code postal (ex. Lyon)';

  @override
  String get shopCompareSearch => 'Chercher';

  @override
  String get shopCompareLocationDenied =>
      'Pas d\'accès à la position. Saisis une ville ou un code postal :';

  @override
  String get shopComparePlaceNotFound =>
      'Zone introuvable. Essaie une autre ville ou code postal.';

  @override
  String shopCompareNearbyNoCatalog(String names) {
    return 'Aussi à proximité (sans catalogue en ligne) : $names. Scanne un ticket pour inclure leurs prix.';
  }

  @override
  String shopCompareNearbyEmpty(String place) {
    return 'À $place, nous n\'avons pas encore de prix pour comparer cette liste.';
  }

  @override
  String get shopCompareShowAll => 'Voir tous les magasins';

  @override
  String get hhDetectNearby => 'Détecter près de moi';

  @override
  String hhDetectedIn(String place) {
    return 'Trouvés à $place';
  }

  @override
  String get tskCatchUp => 'Me remettre à jour';

  @override
  String get tskCatchUpExplain =>
      'Les tâches répétées passent à leur prochaine fois et les ponctuelles à aujourd\'hui. Elles ne sont pas marquées comme faites et ne donnent pas de points.';

  @override
  String get tskCaughtUp => 'C\'est fait, tu es à jour';

  @override
  String get captureTitle => 'Noter';

  @override
  String get captureToShopping => 'Courses';

  @override
  String get captureToPantry => 'À la maison';

  @override
  String get captureToTask => 'Tâche';

  @override
  String get captureHintShopping => 'Lait, pain et œufs';

  @override
  String get captureHintPantry => 'Ce que tu viens d\'acheter';

  @override
  String get captureHintTask => 'Appeler le plombier';

  @override
  String get captureSave => 'Noter';

  @override
  String captureDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notés',
      one: 'Noté',
    );
    return '$_temp0';
  }

  @override
  String get onbFoodTitle =>
      'Y a-t-il quelque chose qu\'on ne peut pas manger à la maison ?';

  @override
  String get onbFoodHint =>
      'Le planning des repas ne le proposera jamais. Tu peux le modifier dans ton profil.';

  @override
  String get onbFoodNone => 'On mange de tout';

  @override
  String get onbFoodAllergies => 'Allergies ou intolérances';

  @override
  String get onbFoodDiet => 'Régime';

  @override
  String get onbFoodVeg => 'Végétarienne';

  @override
  String get onbFoodVegan => 'Végane';

  @override
  String rdAllergyWarn(String allergen) {
    return 'Elle contient : $allergen, et quelqu\'un à la maison ne peut pas en manger.';
  }

  @override
  String rdDietWarn(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegana': 'végane',
      'pescetariana': 'pescétarien',
      'other': 'végétarien',
    });
    return 'Elle ne correspond pas au régime de la maison ($_temp0).';
  }

  @override
  String remDefrostOne(String name) {
    return 'Sors $name du congélateur';
  }

  @override
  String remDefrostMany(int count) {
    return 'Sors $count plats du congélateur';
  }

  @override
  String get remDefrostBody =>
      'Mets-le au frigo ce soir et il sera prêt demain.';

  @override
  String get remBatchTomorrow => 'Demain, on cuisine en lot';

  @override
  String remBatchTomorrowBody(int servings) {
    return '$servings portions. Vérifie que tu as tout avant de dormir.';
  }

  @override
  String get shopShareList => 'Envoyer la liste';

  @override
  String shopShareTitle(String name) {
    return 'Liste de courses : $name';
  }

  @override
  String get shopShareFooter => 'Faite avec PrezHome';

  @override
  String get shopShareCopied => 'Liste copiée : colle-la où tu veux';

  @override
  String get hhSendInvite => 'Envoyer l\'invitation';

  @override
  String hhInviteMessage(String code) {
    return 'Rejoins notre maison sur PrezHome ! On partagera le planning des repas, la liste de courses et les tâches.\n\n1. Installe PrezHome et crée ton compte.\n2. Copie ce message et touche « On m\'a invité dans un foyer » : le code se remplit tout seul.\n\nCode : $code';
  }

  @override
  String homeDefrostTomorrow(String names) {
    return 'Pour demain, sors du congélateur : $names';
  }

  @override
  String get homeDefrostTomorrowSub => 'Au frigo ce soir, il sera prêt demain';

  @override
  String homeOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches en retard',
      one: '1 tâche en retard',
    );
    return '$_temp0';
  }

  @override
  String get homeOverdueSub =>
      'Les récurrentes passent à leur prochaine fois et les ponctuelles à aujourd\'hui';

  @override
  String homeTomorrowTag(String meal) {
    return 'Demain · $meal';
  }

  @override
  String get homeYouHaveAll => 'Tu as tout à la maison';

  @override
  String homePutFor(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'lunch': 'Pour le déjeuner',
      'other': 'Pour le dîner',
    });
    return '$_temp0';
  }

  @override
  String get homeNextWeekEmpty => 'La semaine prochaine est vide';

  @override
  String get homeNextWeekSub =>
      'Je la prépare avec ce que vous avez préféré et la liste sera prête.';

  @override
  String get homeNextWeekGo => 'La préparer';

  @override
  String get winsTitle => 'Votre mois à la maison';

  @override
  String get winsRescued => 'utilisés avant péremption';

  @override
  String get winsThrown => 'jetés';

  @override
  String get winsMeals => 'repas à la maison';

  @override
  String get winsTasks => 'tâches faites';

  @override
  String winsThrownLess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits jetés de moins que le mois dernier',
      one: '1 produit jeté de moins que le mois dernier',
    );
    return '$_temp0';
  }

  @override
  String get winsEmpty =>
      'Quand vous utiliserez le garde-manger, le plan et les tâches, vous verrez ici votre mois.';

  @override
  String get proHeadline =>
      'Plus d\'aide pour ce qui vous prend le plus de temps';

  @override
  String get proHeadlineSub =>
      'Plus de tickets lus, plus de recettes depuis des liens et des photos, plus d\'idées chaque mois. Un abonnement pour tout le foyer.';

  @override
  String pantryShelf(String shelf) {
    String _temp0 = intl.Intl.selectLogic(shelf, {
      'preparados': 'Plats et préparés',
      'verduraFruta': 'Fruits et légumes',
      'carnePescado': 'Viande et poisson',
      'lacteos': 'Laitages et œufs',
      'bebidas': 'Boissons',
      'panCereales': 'Pain, pâtes et riz',
      'conservas': 'Conserves',
      'dulces': 'Sucreries et snacks',
      'otros': 'Autres',
      'other': '$shelf',
    });
    return '$_temp0';
  }

  @override
  String homeDoneOf(int done, int total) {
    return '$done sur $total fait';
  }

  @override
  String get shopPackSizeEdit => 'Contenu de chaque emballage…';

  @override
  String shopPackSizeTitle(String name) {
    return 'Combien contient chaque emballage de $name ?';
  }

  @override
  String get shopPackSizeHint =>
      'Par exemple, 570 g, ou 2 u dans une boîte de 2 coulants. La liste comptera des emballages entiers et le garde-manger ne retirera que ce que chaque recette utilise.';

  @override
  String get shopLeaveStore => 'Quitter le mode magasin';

  @override
  String shopAllBoughtAsk(int count) {
    return 'Marquer les $count produits comme achetés ?';
  }

  @override
  String get shopAllBoughtAskHint => 'Ils passeront au panier.';

  @override
  String get panLevelHalf => 'À moitié';

  @override
  String get panLevelLow => 'Presque fini';

  @override
  String get planShowWeek => 'Voir la semaine';

  @override
  String get planShowDay => 'Voir le jour';

  @override
  String get compraSubList => 'Liste';

  @override
  String get compraSubHome => 'À la maison';

  @override
  String get shopSaveToHome => 'Ranger à la maison';

  @override
  String shopSaveToHomeCount(int count) {
    return 'Ranger à la maison ($count)';
  }

  @override
  String get stkAlreadyInPantryNotice =>
      'Vous avez déjà rangé ces courses récemment. Par défaut, seuls les prix seront enregistrés pour éviter les doublons.';

  @override
  String get panSearchHint => 'Chercher à la maison…';

  @override
  String get panSearchEmpty => 'Aucun produit trouvé avec ce nom.';

  @override
  String get panUseSoonTitle => 'À utiliser vite';

  @override
  String get panOpenedBadge => 'Ouvert';

  @override
  String panPackLabel(String size) {
    return 'Paquet $size';
  }

  @override
  String get panMoveZone => 'Changer de zone';

  @override
  String panMovedTo(String zone) {
    return 'Déplacé vers $zone';
  }

  @override
  String get panThawToFridge => 'Au frigo';

  @override
  String get captureVoiceTooltip => 'Dicter à la voix';

  @override
  String get captureVoiceListening => 'Écoute…';

  @override
  String get captureBarcode => 'Code-barres';

  @override
  String get captureTicket => 'Ticket';

  @override
  String get captureRecipe => 'Recette';

  @override
  String get captureMeal => 'Ce que j\'ai mangé';

  @override
  String get mealQuickTitle => 'Noter ce que j\'ai mangé';

  @override
  String get mealQuickHint => 'Un biscuit, 2 tartines à l\'huile…';

  @override
  String get mealQuickSave => 'Noter';

  @override
  String get mealQuickPhoto => 'Avec une photo';

  @override
  String get mealQuickRepeat => 'L\'habituel';

  @override
  String mealQuickDone(String name, String kcal) {
    return 'Noté : $name · $kcal kcal';
  }

  @override
  String mealQuickDoneNoKcal(String name) {
    return 'Noté : $name. Je n\'ai pas pu calculer les calories ; ajoute-les depuis le journal.';
  }

  @override
  String get mealQuickError => 'Impossible de noter. Réessaie.';

  @override
  String get onbCountryLabel => 'Pays';

  @override
  String get onbPickCountry => 'Choisis ton pays';

  @override
  String get onbSummaryTitle => 'Voilà ta maison';

  @override
  String get recFilterReady => 'Avec ce que j\'ai';

  @override
  String recPantryReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tu peux préparer $count de tes recettes dès maintenant',
      one: 'Tu peux préparer 1 de tes recettes dès maintenant',
    );
    return '$_temp0';
  }

  @override
  String get rdCookedIt => 'Je l\'ai cuisiné';

  @override
  String get rdCookedShort => 'Fait';

  @override
  String get pcTitle => 'Bon appétit !';

  @override
  String get pcDeductTitle => 'Déduire de À la maison';

  @override
  String pcDeductSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingrédients seront mis à jour',
      one: '1 ingrédient sera mis à jour',
    );
    return '$_temp0';
  }

  @override
  String get pcNoIngredients => 'Aucun ingrédient à déduire de À la maison.';

  @override
  String get pcAddFromPantry => 'Ajouter un produit du garde-manger';

  @override
  String get pcEditHint =>
      'Touche les quantités si tu as utilisé autre chose : l\'app l\'apprendra.';

  @override
  String get pcLearnNote =>
      'C\'est noté. La prochaine fois que tu cuisines cette recette, je ferai comme ça.';

  @override
  String get pcNotUsed => 'Pas utilisé';

  @override
  String get pcPickTitle => 'Qu\'as-tu utilisé d\'autre ?';

  @override
  String get pcSearchPantry => 'Chercher dans le garde-manger';

  @override
  String pcMoreItems(int count) {
    return 'et $count de plus';
  }

  @override
  String get pcLeftoversTitle => 'Il reste des portions ?';

  @override
  String get pcLeftoversHint =>
      'Enregistre-les comme plat prêt dans À la maison';

  @override
  String get pcFridgeLabel => 'Frigo (tupperware)';

  @override
  String get pcFridgeHint => 'Se conserve ~3 jours';

  @override
  String get pcFreezerLabel => 'Congélateur';

  @override
  String get pcFreezerGreat => 'Se congèle très bien';

  @override
  String get pcFreezerHint => 'Prêt pour un autre jour';

  @override
  String pcServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count portions',
      one: '1 portion',
      zero: '0',
    );
    return '$_temp0';
  }

  @override
  String get pcConfirm => 'Enregistrer dans À la maison';

  @override
  String get pcJustClose => 'Terminer';

  @override
  String pcSummaryDeducted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingrédients déduits',
      one: '1 ingrédient déduit',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFridge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count portions au frigo',
      one: '1 portion au frigo',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFreezer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count portions au congélateur',
      one: '1 portion au congélateur',
    );
    return '$_temp0';
  }

  @override
  String get pcUndone => 'Modifications annulées';

  @override
  String get arImportFromPhoto => 'Importer une capture ou photo';

  @override
  String get arImportPhotoHint =>
      'Si la recette apparaît seulement à l\'écran ou sur papier, envoie une capture.';

  @override
  String get hhPacks => 'Formats habituels';

  @override
  String get hhPacksSub =>
      'Ce que contient chaque paquet que vous achetez toujours pareil : pois chiches 570 g, lait 1 L. Les courses comptent des paquets entiers et À la maison retire ce que chaque recette utilise.';

  @override
  String get packsEmpty =>
      'Aucun format enregistré. Ajoutez ceux que vous achetez toujours dans la même taille.';

  @override
  String get packsAdd => 'Ajouter un format';

  @override
  String get packsNameHint => 'Produit (ex. pois chiches)';

  @override
  String get hhLearned => 'Ce que l\'app a appris';

  @override
  String get hhLearnedShort =>
      'Emballages par magasin et ce que tu utilises en cuisinant';

  @override
  String get hhLearnedSub =>
      'Ce que l\'app a appris de ta façon de faire les courses et de cuisiner. Touche pour le changer, ou supprime-le et l\'app le recalculera seule.';

  @override
  String get learnedWhichStore => 'Dans quel magasin ?';

  @override
  String get learnedAnyStore => 'Dans n\'importe quel magasin';

  @override
  String get learnedCooking => 'En cuisinant';

  @override
  String get learnedCookingSub =>
      'Ce que tu as corrigé dans « Déduire de À la maison ». Utilisé chaque fois que tu cuisines cette recette, aussi pour le plan.';

  @override
  String learnedPerRecipe(String amount) {
    return '$amount par recette';
  }

  @override
  String get learnedCounting => 'Comment tu comptes';

  @override
  String get learnedCountingSub =>
      'Ce que tu as choisi dans « Compter en » de la liste de courses.';

  @override
  String get learnedZones => 'Où tu le ranges';

  @override
  String get learnedZonesSub =>
      'Les produits que tu as déplacés. La prochaine fois ils iront là (les boîtes et plats ne comptent pas).';

  @override
  String get learnedExpiry => 'Combien de temps ils durent';

  @override
  String get learnedExpirySub =>
      'Ce que durent les produits quand tu as corrigé leur date, à partir de leur arrivée à la maison.';

  @override
  String learnedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get learnedEmpty =>
      'Rien appris pour l\'instant. Quand tu changes un emballage dans les courses ou corriges ce qui sort du garde-manger après avoir cuisiné, ça apparaîtra ici.';

  @override
  String packsForStore(String store) {
    return 'Chez $store';
  }

  @override
  String get hhPacksShort => 'Pois chiches 570 g, lait 1 L…';

  @override
  String get captureToNote => 'Note';

  @override
  String get captureHintNote => 'Ce qui te passe par la tête';

  @override
  String get inboxTitle => 'À trier';

  @override
  String get inboxHint =>
      'Ce que vous avez noté avec +. Touchez pour l\'envoyer aux courses, en faire une tâche ou recevoir un rappel.';

  @override
  String get inboxEmptyTitle => 'Rien à trier';

  @override
  String get inboxEmptyHint =>
      'Notez n\'importe quoi avec + et décidez plus tard.';

  @override
  String get inboxToShopping => 'Aux courses';

  @override
  String get inboxToTask => 'En faire une tâche';

  @override
  String get inboxRemind => 'Me le rappeler…';

  @override
  String get inboxDone => 'C\'est fait (supprimer)';

  @override
  String get inboxToShoppingDone => 'Ajouté aux courses';

  @override
  String get inboxToTaskDone => 'C\'est une tâche maintenant';

  @override
  String inboxPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count choses à trier',
      one: '1 chose à trier',
    );
    return '$_temp0';
  }

  @override
  String get inboxPendingSub => 'Ce que vous avez noté avec +';

  @override
  String get remNoteBody => 'Vous l\'aviez noté pour maintenant.';

  @override
  String planEveryMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Tous les $months mois',
      one: 'Chaque mois',
    );
    return '$_temp0';
  }

  @override
  String planEveryYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Tous les $years ans',
      one: 'Chaque année',
    );
    return '$_temp0';
  }

  @override
  String maintPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'fridge': 'Nettoyer le frigo',
      'washer': 'Nettoyer le lave-linge',
      'filters': 'Nettoyer les filtres',
      'oven': 'Nettoyer le four',
      'mattress': 'Retourner le matelas',
      'curtains': 'Laver les rideaux',
      'boiler': 'Entretien de la chaudière',
      'other': 'Contrôle technique',
    });
    return '$_temp0';
  }

  @override
  String get tskMaintTitle => 'Entretien de la maison';

  @override
  String get tskMaintHint =>
      'Ce qui revient tous les quelques mois. On vous le rappelle le moment venu.';

  @override
  String get tskMaintSuggest => 'Ajouter en un geste';

  @override
  String tskMaintNext(String date) {
    return 'Prévu le $date';
  }

  @override
  String get tskMaintAsk => 'Quand l\'avez-vous fait pour la dernière fois ?';

  @override
  String get tskMaintDueNow => 'C\'est le moment';

  @override
  String get tskMaintDueNowSub => 'Apparaîtra aujourd\'hui dans vos tâches';

  @override
  String get tskMaintRecent => 'Je l\'ai fait récemment';

  @override
  String tskMaintRecentSub(String when) {
    return 'Revient le $when';
  }

  @override
  String get tskMaintAdded => 'Ajoutée à l\'entretien';

  @override
  String get tskMaintHide => 'Masquer les suggestions';

  @override
  String tskMaintMore(int count) {
    return 'Voir $count de plus';
  }

  @override
  String get pcDiaryTitle => 'Noter dans mon journal';

  @override
  String pcDiarySub(int kcal) {
    return '1 portion · $kcal kcal, dans le repas en cours';
  }

  @override
  String get pcDiaryOnly => 'Noter dans mon journal';

  @override
  String get pcSummaryDiary => 'Noté dans votre journal';

  @override
  String get hhLookTitle => 'Style';

  @override
  String hhLookName(String look) {
    String _temp0 = intl.Intl.selectLogic(look, {
      'calida': 'Cuisine chaleureuse',
      'other': 'Classique',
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
      other: '$n portions',
      one: '1 portion',
    );
    return '$_temp0';
  }

  @override
  String get warmCookNow => 'Cuisiner';

  @override
  String get warmSeePlan => 'Voir le plan';

  @override
  String get warmToBuy => 'À acheter';

  @override
  String get warmUseUp => 'À finir vite';

  @override
  String get warmTasks => 'Tâches en attente';

  @override
  String warmDoneToday(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n faites aujourd\'hui',
      one: '1 faite aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get warmNothingPlanned => 'Rien de prévu';

  @override
  String get gsTitle => 'Rechercher';

  @override
  String get gsHint => 'Recettes, produits, tâches…';

  @override
  String get gsTip =>
      'Cherchez dans votre liste, ce que vous avez à la maison, vos recettes et vos tâches.';

  @override
  String get gsClear => 'Effacer';

  @override
  String gsSection(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'shopping': 'Sur la liste',
      'pantry': 'À la maison',
      'recipe': 'Recettes',
      'other': 'Tâches',
    });
    return '$_temp0';
  }

  @override
  String gsNothing(String q) {
    return 'Rien pour « $q ».';
  }

  @override
  String gsAddToList(String q) {
    return 'Ajouter « $q » à la liste';
  }

  @override
  String gsAdded(String q) {
    return '« $q » est sur la liste';
  }

  @override
  String get gsAddFailed => 'Impossible d\'ajouter. Réessayez.';

  @override
  String get gsBought => 'dans le panier';

  @override
  String wToBuy(int n) {
    return '$n à acheter';
  }

  @override
  String wTasks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tâches en attente',
      one: '1 tâche en attente',
    );
    return '$_temp0';
  }

  @override
  String get wsTitle => 'Votre semaine à la maison';

  @override
  String get wsClose => 'Fermer le résumé';

  @override
  String get wsMeals => 'repas à la maison';

  @override
  String get wsSpent => 'en tickets';

  @override
  String get wsRescued => 'utilisé à temps';

  @override
  String get wsTasks => 'tâches faites';

  @override
  String wsThrownLess(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n choses jetées de moins que la semaine dernière.',
      one: '1 chose jetée de moins que la semaine dernière.',
    );
    return '$_temp0';
  }

  @override
  String get wsNothingThrown => 'Rien n\'a été jeté cette semaine.';

  @override
  String wsThrown(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n choses ont été jetées.',
      one: '1 chose a été jetée.',
    );
    return '$_temp0';
  }

  @override
  String get colTitle => 'Ma collection';

  @override
  String colIntro(int won, int total) {
    return 'Tu en as $won sur $total. Chaque semaine de la maison complète (6 jours sur 7 à jour) vous rapproche d\'une nouvelle illustration.';
  }

  @override
  String colWon(int n) {
    return 'Gagnée avec $n semaines complètes';
  }

  @override
  String colLocked(int n, int left) {
    return 'Avec $n semaines complètes. Il en manque $left.';
  }

  @override
  String colDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n semaines',
      one: '1 semaine',
    );
    return '$_temp0';
  }

  @override
  String get colWonShort => 'Gagnée';

  @override
  String colMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Il manque $n semaines',
      one: 'Il manque 1 semaine',
    );
    return '$_temp0';
  }

  @override
  String get wtTitle => 'Votre poids';

  @override
  String get wtEmpty => 'Notez-le de temps en temps pour voir son évolution.';

  @override
  String wtChange(String kg) {
    return '$kg kg en un mois';
  }

  @override
  String get wtAdd => 'Noter';

  @override
  String get wtDialogTitle => 'Votre poids aujourd\'hui';

  @override
  String get wtInvalid => 'Saisissez un poids entre 20 et 400 kg';

  @override
  String planKcalOf(int kcal, int target) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return '$kcalString sur $targetString kcal';
  }

  @override
  String get planKcalHint =>
      'Calories d\'une portion du menu prévu, par rapport à votre objectif quotidien';

  @override
  String get sxTitle => 'Dépenses partagées';

  @override
  String get sxTile => 'Dépenses partagées';

  @override
  String get sxTileSub => 'Qui a payé quoi et qui doit à qui';

  @override
  String get sxYou => 'Toi';

  @override
  String get sxAdd => 'Ajouter une dépense';

  @override
  String get sxEmpty =>
      'Notez ce que chacun paie pour la maison et l\'app vous dit comment être quittes.';

  @override
  String get sxPending => 'Non réglé';

  @override
  String get sxEven => 'Vous êtes quittes';

  @override
  String get sxToSettle => 'Pour être quittes';

  @override
  String sxTotal(String total, int n) {
    return '$total partagé à parts égales entre $n personnes';
  }

  @override
  String sxOwes(String from, String amount, String to) {
    return '$from donne $amount à $to';
  }

  @override
  String get sxSettle => 'Régler les comptes';

  @override
  String get sxSettleTitle => 'Régler les comptes ?';

  @override
  String get sxSettleBody =>
      'Faites les paiements ci-dessus. Toutes les dépenses en attente seront marquées comme réglées.';

  @override
  String sxPaidBy(String name, String date) {
    return 'Payé par $name · $date';
  }

  @override
  String get sxDelete => 'Supprimer la dépense';

  @override
  String get sxAmount => 'Montant';

  @override
  String get sxAmountInvalid => 'Saisissez un montant supérieur à 0';

  @override
  String get sxConcept => 'Libellé';

  @override
  String get sxConceptHint => 'Courses, électricité, internet…';

  @override
  String get sxDefaultConcept => 'Dépense de la maison';

  @override
  String get sxWhoPaid => 'Qui a payé ?';

  @override
  String get pushChannel => 'Alertes de la maison';

  @override
  String get pushShoppingTitle => 'Part faire les courses';

  @override
  String pushShoppingBody(String who) {
    return '$who va au supermarché. Il manque quelque chose ? Ajoute-le à la liste.';
  }

  @override
  String get pushTaskTitle => 'Tu as une nouvelle tâche';

  @override
  String pushTaskBody(String who, String task) {
    return '$who t\'a confié : $task';
  }

  @override
  String get pushShopAction =>
      'Prévenir la maison que tu vas faire les courses';

  @override
  String get pushShopSent =>
      'C\'est envoyé. Ce qu\'ils ajoutent apparaîtra dans la liste.';

  @override
  String get pushShopNobody =>
      'Personne d\'autre à la maison n\'a encore activé les alertes.';

  @override
  String get pushNotReady => 'Les alertes ne sont pas encore activées.';

  @override
  String get pushShopFailed => 'Impossible de prévenir. Réessaie.';

  @override
  String get kindReady => 'Plat tout prêt';

  @override
  String get kindFromFreezer => 'Du congélateur';

  @override
  String get kindNoCook => 'Sans cuisson';

  @override
  String get kindSeeRecipe => 'Voir la recette';

  @override
  String get kindNow => 'Maintenant';

  @override
  String get kindDone => 'Fait';

  @override
  String get kindNoCookSwitch => 'Pas besoin de cuisiner';

  @override
  String get kindNoCookSwitchSub =>
      'Comme un café ou un yaourt : n\'apparaît ni en mode cuisine ni en cuisine en lot.';

  @override
  String get ncAction => 'Pas envie aujourd\'hui';

  @override
  String get ncTitle => 'Qu\'est-ce qui te tente alors ?';

  @override
  String get ncBody =>
      'Voici ce que tu as déjà de prêt. La recette du jour passe au prochain jour libre de la semaine.';

  @override
  String get ncDishes => 'Déjà prêt à la maison';

  @override
  String get ncFrozen => 'Au congélateur, à décongeler';

  @override
  String get ncFridge => 'Au frigo';

  @override
  String get ncReady => 'Tes plats tout prêts';

  @override
  String get ncAtHome => 'Tu en as à la maison';

  @override
  String get ncNotAtHome => 'Il n\'en reste plus';

  @override
  String get ncQuick => 'Quelque chose de rapide';

  @override
  String get ncNothing =>
      'Pas de restes, de plats tout prêts ni de recettes rapides. Les plats tout prêts enregistrés dans le menu apparaîtront ici.';

  @override
  String get ncOut => 'On mange dehors aujourd\'hui';

  @override
  String get ncDoneNoMove => 'C\'est fait, pas de cuisine aujourd\'hui.';

  @override
  String ncDoneMoved(String title, String day) {
    return 'C\'est fait. $title passe à $day.';
  }

  @override
  String get recUsual => 'Les incontournables';

  @override
  String get apTitle => 'Ajouter au menu';

  @override
  String get apDay => 'Jour';

  @override
  String get apMeal => 'Repas';

  @override
  String get apToday => 'Aujourd\'hui';

  @override
  String get apTomorrow => 'Demain';

  @override
  String get apAdd => 'Ajouter au menu';

  @override
  String apDone(String meal, String day) {
    return 'Ajoutée au $meal de $day.';
  }

  @override
  String get recReadyMeals => 'Tes plats tout prêts';

  @override
  String get recReadyRemove => 'Retirer de tes plats tout prêts';

  @override
  String get rlTitle => 'Je les garde dans tes plats tout prêts ?';

  @override
  String get rlBody =>
      'Tu as acheté ça tout prêt. Si tu les gardes, je te les proposerai les jours sans envie de cuisiner.';

  @override
  String get rlYes => 'Garder';

  @override
  String get rlNo => 'Pas maintenant';

  @override
  String get pgStepRecipes =>
      'Je regarde tes recettes et ce que tu as à la maison…';

  @override
  String get pgStepWeek => 'Je répartis les repas de la semaine…';

  @override
  String get pgStepShopping => 'Je prépare la liste de courses…';

  @override
  String pgEmpty(int count, String meals) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repas sont restés vides',
      one: '1 repas est resté vide',
    );
    return '$_temp0 faute de recettes pour : $meals.';
  }

  @override
  String get pgEmptyAction => 'Idées';

  @override
  String warmOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en retard',
      one: '1 en retard',
    );
    return '$_temp0';
  }

  @override
  String get hiTitle => 'Fiche de la maison';

  @override
  String get hiTile => 'Fiche de la maison';

  @override
  String get hiTileSub => 'Wi-Fi, contacts utiles et garanties';

  @override
  String get hiIntro =>
      'Ce que tout le monde à la maison doit avoir sous la main. Visible par tout le foyer.';

  @override
  String get hiWifi => 'Wi-Fi';

  @override
  String get hiContacts => 'Contacts';

  @override
  String get hiAppliances => 'Électroménager';

  @override
  String get hiNotes => 'Notes';

  @override
  String get hiAdd => 'Ajouter';

  @override
  String get hiEdit => 'Modifier';

  @override
  String get hiDelete => 'Supprimer';

  @override
  String get hiSave => 'Enregistrer';

  @override
  String get hiDeleted => 'Supprimé';

  @override
  String get hiCopied => 'Copié';

  @override
  String get hiCopy => 'Copier';

  @override
  String get hiCopyKey => 'Copier le mot de passe';

  @override
  String get hiShareWifi => 'Partager le Wi-Fi avec un invité';

  @override
  String get hiCall => 'Appeler';

  @override
  String get hiWifiNetwork => 'Réseau';

  @override
  String get hiWifiKey => 'Mot de passe';

  @override
  String get hiFieldWho => 'Qui (propriétaire, plombier…)';

  @override
  String get hiFieldAppliance => 'Appareil';

  @override
  String get hiFieldTitle => 'Titre';

  @override
  String get hiFieldModel => 'Marque, modèle ou où est la facture';

  @override
  String get hiFieldNote => 'Note';

  @override
  String get hiFieldPhone => 'Téléphone';

  @override
  String get hiFieldWarranty => 'Garantie jusqu’au…';

  @override
  String hiWarrantyUntil(String date) {
    return 'Garantie jusqu’au $date';
  }

  @override
  String hiWarrantyExpired(String date) {
    return 'Garantie terminée le $date';
  }

  @override
  String get hiSugWifi => 'Wi-Fi de la maison';

  @override
  String get hiSugLandlord => 'Propriétaire';

  @override
  String get hiSugPlumber => 'Plombier';

  @override
  String get hiSugInsurance => 'Assurance habitation';

  @override
  String get hiSugBuilding => 'Syndic';

  @override
  String get hiSugWasher => 'Lave-linge';

  @override
  String get hiSugFridge => 'Réfrigérateur';

  @override
  String get hiSugBoiler => 'Chaudière';

  @override
  String get hiSugBins => 'Jours des poubelles et du tri';

  @override
  String get dxTile => 'Télécharger mes données';

  @override
  String get dxTileSub =>
      'Recettes, garde-manger, menu, courses et plus dans un fichier';

  @override
  String get dxWorking => 'Préparation de vos données…';

  @override
  String get dxError => 'Impossible de télécharger vos données';

  @override
  String get fsFacts => 'Le saviez-vous ?';

  @override
  String get stTabMoney => 'Argent';

  @override
  String get stTabKitchen => 'Cuisine';

  @override
  String get fsSecMoney => 'Argent et courses';

  @override
  String get fsSecKitchen => 'Cuisine et placards';

  @override
  String get fsSecHome => 'Maison';

  @override
  String get fsSecYou => 'Vous';

  @override
  String get fsSecYouNote => 'Vous seul le voyez';

  @override
  String get fsFactBoughtCaption => 'Achetés ce mois-ci';

  @override
  String fsFactStoreShare(int count) {
    return '$count tickets sur 10';
  }

  @override
  String get fsFactShopDay => 'Votre jour de courses';

  @override
  String fsFactRecord(String place) {
    return 'Ticket record · $place';
  }

  @override
  String fsFactTopRecipe(int count) {
    return 'Votre plat le plus mangé · $count fois';
  }

  @override
  String get fsFactRescued => 'Sauvés avant péremption ce mois-ci';

  @override
  String fsFactStreak(int best) {
    return 'Jours d’affilée · votre record : $best';
  }

  @override
  String fsDayPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Du matin',
      'afternoon': 'De l’après-midi',
      'other': 'Du soir',
    });
    return '$_temp0';
  }

  @override
  String fsFactDayPart(int count) {
    return '$count tâches sur 10';
  }

  @override
  String get fsFactDistinct => 'Produits différents en 6 mois';

  @override
  String get fsFactKcal => 'Kcal par jour en moyenne';

  @override
  String fsFactWeight(String date) {
    return 'Depuis le $date';
  }

  @override
  String get fsByStore => 'Par supermarché';

  @override
  String fsByStoreFooter(String avg, int count) {
    return 'Ticket moyen $avg · $count tickets en 6 mois';
  }

  @override
  String get fsShopDays => 'Quel jour vous faites les courses';

  @override
  String get fsShopDaysFooter => 'Tickets par jour de la semaine, 6 mois';

  @override
  String get fsPrices => 'Les prix qui bougent';

  @override
  String get fsPricesFooter => 'Même magasin, du premier au dernier achat';

  @override
  String fsPriceSince(String before, String now, String date) {
    return '$before → $now · depuis $date';
  }

  @override
  String get fsCheaper => 'Où c’est moins cher';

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
  String get fsCheaperFooter => 'Dernier prix dans chaque magasin';

  @override
  String get fsBoughtMonth => 'Acheté ce mois-ci';

  @override
  String get fsBoughtFooter => 'Unités sur vos tickets';

  @override
  String get fsTopRecipes => 'Ce que vous mangez le plus';

  @override
  String fsTopRecipesFooter(int now, int before) {
    return 'Plats différents : $now ce mois-ci, $before le mois dernier';
  }

  @override
  String get fsTopRecipesEmpty =>
      'Planifiez vos repas pour voir vos plats phares.';

  @override
  String get fsWaste => 'Utilisé et jeté';

  @override
  String get fsRescued => 'Utilisé';

  @override
  String get fsThrown => 'Jeté';

  @override
  String fsMostThrown(String list) {
    return 'Le plus jeté : $list';
  }

  @override
  String get fsWasteFooter => 'Utilisé : consommé juste avant la date limite';

  @override
  String get fsTaskTop => 'Les tâches les plus faites';

  @override
  String get fsTaskTopFooter => 'Fois sur les 3 derniers mois';

  @override
  String get fsTaskWhen => 'Quand les tâches sont faites';

  @override
  String get fsMorning => 'Matin';

  @override
  String get fsAfternoon => 'Après-midi';

  @override
  String get fsNight => 'Soir';

  @override
  String fsTaskWhenFooter(String day) {
    return 'Le jour le plus actif : $day';
  }

  @override
  String get fsActivity => 'Votre activité';

  @override
  String get fsActivityFooter => 'Tâches faites et repas notés, 12 semaines';

  @override
  String fsActivityA11y(int days, int weeks) {
    return '$days jours actifs en $weeks semaines';
  }

  @override
  String get fsStreakNow => 'Série';

  @override
  String get fsStreakBest => 'Meilleure série';

  @override
  String get fsDaysActive => 'Jours actifs';

  @override
  String fsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get fsKcal => 'Vos calories';

  @override
  String get fsKcalFooter => '30 derniers jours';

  @override
  String get fsKcalAvg => 'Moyenne';

  @override
  String get fsKcalLogged => 'Notés';

  @override
  String get fsKcalOnTarget => 'Dans l’objectif';

  @override
  String get fsGoal => 'Objectif';

  @override
  String fsMacros(int p, int c, int f) {
    return 'Protéines $p % · Glucides $c % · Lipides $f %';
  }

  @override
  String fsTopFoods(String list) {
    return 'Ce que vous notez le plus : $list';
  }

  @override
  String get fsWeight => 'Votre poids';

  @override
  String fsWeightChange(String change, String date) {
    return '$change depuis le $date';
  }

  @override
  String get tskSplitTitle => 'Répartition de la semaine';

  @override
  String get tskSplitBalanced => 'Équilibré';

  @override
  String get tskSplitUneven => 'Un peu inégal';

  @override
  String tskSplitCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches',
      one: '1 tâche',
    );
    return '$name · $_temp0';
  }

  @override
  String tskDoneOf(int done, int total) {
    return '$done sur $total faites';
  }

  @override
  String tskMaintInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dans $days jours',
      one: 'C\'est demain',
      zero: 'C\'est aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get warmInList => 'sur la liste';

  @override
  String get warmAllDone => 'tout est fait';

  @override
  String get warmTapToPlan => 'Touchez pour planifier';

  @override
  String get hhOwnStores => 'Tes commerces de quartier';

  @override
  String get hhOwnStoresHint =>
      'Primeur, boucherie, marché… Si tu scannes un ticket d\'un nouveau commerce, il s\'ajoute tout seul.';

  @override
  String get hhOwnStoreName => 'Nom (ex. Primeur Marie)';

  @override
  String get hhOwnStoreAdd => 'Ajouter';

  @override
  String get lsTitle => 'Fiche du commerce';

  @override
  String get lsAddress => 'Adresse';

  @override
  String get lsFindAddress => 'Chercher l\'adresse';

  @override
  String get lsHere => 'Je suis ici';

  @override
  String get lsOpenMaps => 'Voir dans Maps';

  @override
  String get lsPhoto => 'Photo du commerce';

  @override
  String get lsPhotoAdd => 'Ajouter une photo';

  @override
  String get lsPhotoChange => 'Changer la photo';

  @override
  String get lsPhotoRemove => 'Retirer la photo';

  @override
  String get lsShared =>
      'L\'afficher à ceux qui cherchent des commerces à proximité';

  @override
  String get lsSharedHint =>
      'Seuls le nom et l\'emplacement sont visibles, jamais qui l\'a ajouté. Si tu partages les prix, ses tickets aident les autres (toujours anonymes).';

  @override
  String get lsOnMap => 'Sur la carte';

  @override
  String get lsNoPlace => 'Pas encore localisé';

  @override
  String get lsNotFound => 'Nous n\'avons pas trouvé cette adresse';

  @override
  String get lsRemove => 'Retirer le commerce';

  @override
  String stkNewStore(String name) {
    return '« $name » ajouté à tes commerces';
  }

  @override
  String get hhSharePrices => 'Partager les prix de mes tickets';

  @override
  String get hhSharePricesHint =>
      'Aide tout le monde à avoir des prix à jour, y compris les commerces de quartier. C\'est anonyme : seule la moyenne est utilisée quand 3 foyers ou plus achètent la même chose.';

  @override
  String get stEditName => 'Changer ton prénom';

  @override
  String get stNameHint => 'C’est ainsi que ton foyer te verra';

  @override
  String get stNameSaved => 'Prénom enregistré';

  @override
  String get stSecApp => 'L’appli';

  @override
  String get stSecAlerts => 'Notifications';

  @override
  String get stSecHome => 'Ton foyer';

  @override
  String get stSecData => 'Tes données';

  @override
  String get stSecAccount => 'Compte';

  @override
  String get stSecHelp => 'Aide';

  @override
  String get stLanguage => 'Langue';

  @override
  String get stLanguageAuto => 'Celle du téléphone';

  @override
  String get stSupport => 'Écrire au support';

  @override
  String get stSupportSub => 'Questions, bugs ou idées';

  @override
  String get stPersonalTitle => 'Ton alimentation';

  @override
  String get stPrivacy => 'Confidentialité';

  @override
  String get stPrivacySub => 'Quelles données l’appli garde et pourquoi';

  @override
  String get stTerms => 'Conditions d’utilisation';

  @override
  String get stTermsSub => 'Les règles pour utiliser PrezHome et Pro';

  @override
  String stkCartLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles du panier ne sont pas sur le ticket',
      one: '1 article du panier n\'est pas sur le ticket',
    );
    return '$_temp0';
  }

  @override
  String get stkCartLeftHint => 'Ils y sont peut-être sous un autre nom.';

  @override
  String get stkCartLeftDrop => 'Déjà sur le ticket';

  @override
  String get stkCartLeftSave => 'Les ranger aussi';

  @override
  String get stkCartLeftKeep => 'Les laisser';

  @override
  String get hwTitle => 'Semaine de la maison';

  @override
  String hwDaysDone(int n) {
    return '$n sur 7';
  }

  @override
  String get hwTodayDone =>
      'Aujourd\'hui compte. 6 jours complètent la semaine.';

  @override
  String get hwTodayPending => 'Coche une tâche ou note un repas aujourd\'hui.';

  @override
  String get hwComplete => 'Semaine complète ! Regarde ta collection.';

  @override
  String get aisleFruitVeg => 'Fruits et légumes';

  @override
  String get aisleMeatFish => 'Viandes et poissons';

  @override
  String get aisleDairy => 'Produits laitiers';

  @override
  String get aisleReady => 'Plats préparés';

  @override
  String get aisleBakery => 'Boulangerie';

  @override
  String get aisleFrozen => 'Surgelés';

  @override
  String get aisleTins => 'Conserves';

  @override
  String get aislePastaCereal => 'Pâtes et céréales';

  @override
  String get aisleSweets => 'Sucreries et snacks';

  @override
  String get aisleDrinks => 'Boissons';

  @override
  String get aisleHygiene => 'Hygiène';

  @override
  String get aisleCleaning => 'Ménage et maison';

  @override
  String get aisleSpices => 'Condiments';

  @override
  String get aisleOther => 'Sans catégorie';

  @override
  String zoneItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits',
      one: '1 produit',
    );
    return '$_temp0';
  }

  @override
  String get bpToFreezer => 'Au congélateur';

  @override
  String get bpToFridge => 'Au frigo';

  @override
  String get bpSameDay => 'À faire le jour même';

  @override
  String get bpTodayShort => 'aujourd\'hui';

  @override
  String bpFreshLine(String days, int minutes) {
    return '$days · $minutes min';
  }

  @override
  String get keepFreezer => 'Congélateur';

  @override
  String get keepFridge => 'Frigo';

  @override
  String get keepFresh => 'Sur le moment';

  @override
  String get keepCardTitle => 'Pour cuisiner en lot';

  @override
  String get keepChange => 'Changer';

  @override
  String get keepSheetTitle => 'Où va chaque partie';

  @override
  String get keepSheetHint =>
      'Ce que tu choisis ici sert à répartir les boîtes.';

  @override
  String keepFreezesBetter(String part) {
    return '$part (encore meilleur)';
  }

  @override
  String keepFridgeOnly(String part, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return '$part ($_temp0)';
  }

  @override
  String keepFreshPart(String part, int minutes) {
    return '$part ($minutes min)';
  }

  @override
  String get keepTipPotato =>
      'La pomme de terre devient granuleuse à la congélation : ajoute-la en réchauffant.';

  @override
  String get keepTipBoiledEgg =>
      'L\'œuf dur devient caoutchouteux : ajoute-le au moment de servir.';

  @override
  String get keepTipCreamSauce =>
      'La crème ou le yaourt peuvent trancher : remue en réchauffant.';

  @override
  String get keepTipMayo => 'Avec de la mayonnaise, ça ne se congèle pas.';

  @override
  String get keepTipCrispy =>
      'Ce qui est frit perd son croustillant : fais-le frire le jour même.';

  @override
  String get keepTipRawVeg => 'Le cru, le jour même pour qu\'il reste frais.';

  @override
  String get keepTipPasta =>
      'Fais cuire les pâtes pendant que le reste chauffe.';

  @override
  String get keepTipRice =>
      'Le riz cuit se garde un jour au frigo : fais-le pendant que le reste chauffe.';

  @override
  String get kindFromTaper => 'De la boîte';

  @override
  String homeMakeFresh(String part, int minutes) {
    return 'Prépare : $part ($minutes min)';
  }

  @override
  String thawRateLine(String name) {
    return '$name décongelé : c\'était comment ?';
  }

  @override
  String thawRateTitle(String name) {
    return '$name : c\'était comment ?';
  }

  @override
  String get thawRateHint =>
      'Ça venait du congélateur. Avec ta réponse, la prochaine fournée le rangera là où ça reste le meilleur.';

  @override
  String get thawRateGood => 'Bien, comme fraîchement fait';

  @override
  String get thawRateBad => 'Moyen, mieux vaut ne pas congeler';

  @override
  String thawRateSaved(String name) {
    return 'C\'est noté : $name ira au frigo.';
  }

  @override
  String get planStarterRecipes => 'Commencer avec des recettes maison';

  @override
  String get shopPlanEmpty =>
      'Ton planning n\'a pas de repas pour les prochains jours. Fais-le dans Repas et la liste se remplit toute seule.';

  @override
  String stkFromList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De ta liste : $count produits',
      one: 'De ta liste : 1 produit',
    );
    return '$_temp0';
  }

  @override
  String get stkFromListHint =>
      'Ils sont barrés de la liste à l\'enregistrement. Décoche ce que tu veux garder.';

  @override
  String stkFromListLeft(String qty) {
    return 'Il reste $qty sur la liste';
  }

  @override
  String get stkPackSize => 'Format';

  @override
  String get stkPackSizeHint =>
      'Ex. : 500 g ou 1,5 L. Je m\'en souviendrai la prochaine fois';

  @override
  String get rdAddIngredients => 'Ajouter des ingrédients';

  @override
  String get hhSecHouse => 'La maison';

  @override
  String get hhSecNumbers => 'Argent et chiffres';

  @override
  String get hhSecPrices => 'Prix';

  @override
  String get stSecForYou => 'Pour vous';

  @override
  String get stSecLook => 'Apparence';

  @override
  String get cmDoneTitle => 'À table !';

  @override
  String cmDoneSub(int steps, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps étapes',
      one: '1 étape',
    );
    return '$_temp0 en $minutes min';
  }

  @override
  String get cmDoneSave => 'Noter et mettre à jour le garde-manger';

  @override
  String get cmDoneLater => 'Pas maintenant';

  @override
  String get cmFinish => 'Terminer';

  @override
  String get swSaveWeek => 'Enregistrer cette semaine';

  @override
  String get swSavedWeeks => 'Semaines enregistrées';

  @override
  String swDefaultName(String date) {
    return 'Semaine du $date';
  }

  @override
  String get swNameHint => 'Ex. : Semaine d\'hiver';

  @override
  String swSaved(String name) {
    return '« $name » enregistrée. Dans ⋯ > Semaines enregistrées.';
  }

  @override
  String get swEmpty =>
      'Aucune pour l\'instant. Quand une semaine te plaît : ⋯ > Enregistrer cette semaine.';

  @override
  String get swPickHint =>
      'Touche-en une pour la mettre cette semaine. Ensuite, change ce que tu veux à la main.';

  @override
  String swMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repas',
      one: '1 repas',
    );
    return '$_temp0';
  }

  @override
  String swApplyTitle(String name) {
    return 'Utiliser « $name »';
  }

  @override
  String get swApplyHint =>
      'Cette semaine a déjà des repas. Remplir seulement les trous ou tout remplacer ? Les repas répétés restent.';

  @override
  String get swFillEmpty => 'Seulement les trous';

  @override
  String get swReplace => 'Remplacer';

  @override
  String get swNothingToAdd =>
      'Il n\'y avait pas de place libre cette semaine.';

  @override
  String get phPortion => 'Combien en as-tu mangé ?';

  @override
  String recAutoName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'winter': 'Plats d\'hiver',
      'summer': 'Plats d\'été',
      'spoon': 'Soupes et mijotés',
      'beef': 'Au bœuf',
      'chicken': 'Au poulet',
      'pork': 'Au porc',
      'fish': 'Poisson et fruits de mer',
      'legumes': 'Légumineuses',
      'pasta': 'Pâtes',
      'rice': 'Riz',
      'oven': 'Au four',
      'airfryer': 'Friteuse à air',
      'other': 'Autres',
    });
    return '$_temp0';
  }

  @override
  String get recAutoTag => 'Automatique';

  @override
  String get recYourBook => 'Ton livre de recettes';

  @override
  String get recViewList => 'Liste';

  @override
  String get recViewPhotos => 'Photos';

  @override
  String get recSortUsual => 'Les plus faites';

  @override
  String get recFilterTitle => 'Filtrer les recettes';

  @override
  String get recFilterDone => 'OK';

  @override
  String get recOrganize => 'Organiser';

  @override
  String get recOrganizeTitle => 'Organiser les recettes';

  @override
  String get recOrganizeHint =>
      'Fais glisser pour réordonner et masque ce que tu n\'utilises pas. C\'est pareil pour toute la maison.';

  @override
  String get recOrganizeAutoHint =>
      'Les sections automatiques se remplissent seules. Pour choisir toi-même, fais-en la tienne depuis son menu.';

  @override
  String recSecOwnSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recettes',
      one: '1 recette',
    );
    return '$_temp0 · à toi';
  }

  @override
  String recSecAutoSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recettes',
      one: '1 recette',
    );
    return 'Automatique · $_temp0';
  }

  @override
  String get recSecOutOfSeason => 'Automatique · hors saison';

  @override
  String recSuggestText(int count, String name) {
    return 'Tu as $count recettes qui vont dans « $name ». On les regroupe dans ta propre section ?';
  }

  @override
  String get recSuggestCreate => 'Créer la section';

  @override
  String get recSuggestLater => 'Pas maintenant';

  @override
  String get recNewSection => 'Nouvelle section';

  @override
  String get recSectionNameHint => 'Recettes de mamie, Mijotés…';

  @override
  String get recSectionName => 'Nom de la section';

  @override
  String get recSaveIn => 'Enregistrer dans…';

  @override
  String get recSaveInHint => 'Elle peut être dans plusieurs à la fois.';

  @override
  String get recSaveInNone =>
      'Tu n\'as pas encore de sections. Crée la première, par exemple « Recettes de mamie ».';

  @override
  String recAlsoAuto(String names) {
    return 'Elle apparaît déjà dans : $names.';
  }

  @override
  String get recDone => 'Terminé';

  @override
  String get recSecRename => 'Renommer';

  @override
  String get recSecAddRecipes => 'Ajouter des recettes';

  @override
  String get recSecPlan => 'Planifier avec celles-ci';

  @override
  String get recSecMakeOwn => 'En faire la mienne';

  @override
  String get recSecHide => 'Masquer la section';

  @override
  String get recSecDelete => 'Supprimer la section';

  @override
  String recSecDeleteConfirm(String name) {
    return 'Supprimer la section « $name » ? Les recettes restent.';
  }

  @override
  String recSecRemoveFrom(String name) {
    return 'Retirer de « $name »';
  }

  @override
  String get recSecEmpty =>
      'Pas encore de recettes. Ajoute-les ici ou depuis chaque recette avec « Enregistrer dans… ».';

  @override
  String recPickTitle(String name) {
    return 'Ajouter à « $name »';
  }

  @override
  String recPickSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enregistrer $count recettes',
      one: 'Enregistrer 1 recette',
      zero: 'Enregistrer',
    );
    return '$_temp0';
  }

  @override
  String recPlanFocusTitle(String name) {
    return 'Refaire le plan en privilégiant « $name » ?';
  }

  @override
  String get recPlanFocusBody =>
      'Tu choisis la durée et le plan utilise surtout ces recettes. Les autres comblent les trous.';

  @override
  String get recPlanFocusGo => 'Choisir les dates';

  @override
  String planFocusOn(String name) {
    return 'En privilégiant « $name »';
  }

  @override
  String get recShowSection => 'Afficher';

  @override
  String get recHideSection => 'Masquer';

  @override
  String get recSecMenu => 'Options de la section';

  @override
  String get ppTitle => 'Photo du frigo';

  @override
  String get ppMenu => 'Photo du frigo ou du placard';

  @override
  String get ppMenuHint => 'Tu vérifies avant d’enregistrer';

  @override
  String get ppStartTitle => 'Prends en photo ton frigo ou ton placard';

  @override
  String get ppStartSub =>
      'Tu obtiens la liste de ce qu’on voit. Choisis quoi garder, combien et où.';

  @override
  String get ppLooking => 'On regarde ce qu’il y a…';

  @override
  String get ppCantRead => 'Impossible de lire la photo';

  @override
  String get ppSaveError => 'Impossible d’enregistrer';

  @override
  String get ppReview => 'Vérifie ce qu’on voit';

  @override
  String get ppReviewSub =>
      'Il peut manquer un produit ou un nom être faux, et les dates sont approximatives.';

  @override
  String get ppPlace => 'La photo montre';

  @override
  String get ppNothing => 'Aucun produit reconnu. Ajoute-les à la main.';

  @override
  String get ppAddRow => 'Ajouter un produit';

  @override
  String get ppChangeZone => 'Changer l’emplacement';

  @override
  String get ppChangeDate => 'Changer la date';

  @override
  String get ppNoDate => 'Sans date';

  @override
  String get ppHave => 'Déjà à la maison';

  @override
  String get ppName => 'Produit';

  @override
  String get ppLess => 'Un de moins';

  @override
  String get ppMore => 'Un de plus';

  @override
  String ppExpires(String date) {
    return 'jusqu’au $date';
  }

  @override
  String ppBestBefore(String date) {
    return 'congelé, jusqu’au $date';
  }

  @override
  String ppSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enregistrer $count produits',
      one: 'Enregistrer 1 produit',
    );
    return '$_temp0';
  }

  @override
  String ppAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits enregistrés',
      one: '1 produit enregistré',
    );
    return '$_temp0';
  }

  @override
  String get bwMenu => 'Semaine équilibrée sur mesure';

  @override
  String get bwTitle => 'Semaine équilibrée';

  @override
  String get bwExplain =>
      'Je prépare cette semaine avec de nouvelles recettes pensées pour ceux qui vivent à la maison : âge, objectif, calories, allergies et ce que vous n\'aimez pas. Légumineuses, poisson et œufs répartis, et des légumes chaque jour.\n\nRemplace les repas de cette semaine (les répétés restent) et refait la liste de courses. Utilise 1 semaine sur mesure du mois.';

  @override
  String get bwGo => 'Préparer';

  @override
  String get bwWorking =>
      'Préparation d\'une semaine équilibrée… jusqu\'à une minute.';

  @override
  String bwDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repas dans ta semaine',
      one: '1 repas dans ta semaine',
    );
    return '$_temp0';
  }

  @override
  String get bwDoneHint =>
      'Ce sont de nouvelles recettes : elles n\'apparaissent dans Recettes que si tu les gardes depuis la recette. Change à la main le repas que tu veux.';

  @override
  String get bwTrialHint =>
      'Nouvelle recette de ta semaine équilibrée. Tu la gardes ?';

  @override
  String get bwKeep => 'Garder';

  @override
  String get bwKept => 'Enregistrée dans tes recettes';

  @override
  String get phEditFood => 'Corriger l’aliment';

  @override
  String get phLess => '10 g de moins';

  @override
  String get phMore => '10 g de plus';

  @override
  String get onbMe => 'Toi';

  @override
  String onbMeNamed(String name) {
    return '$name (toi)';
  }

  @override
  String get onbMeHint => 'Touche pour ajouter ton prénom';

  @override
  String get onbAddPerson => 'Ajouter quelqu\'un';

  @override
  String get onbPersonName => 'Prénom';

  @override
  String get onbYourName => 'Ton prénom';

  @override
  String get onbRemovePerson => 'Retirer';

  @override
  String get onbBornIn => 'Né(e) quand ?';

  @override
  String ageGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Bébé (moins de 3 ans)',
      'child': 'Enfant (3 à 12 ans)',
      'teen': 'Ado',
      'other': 'Adulte',
    });
    return '$_temp0';
  }

  @override
  String ageGroupShort(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Bébé',
      'child': 'Enfant',
      'teen': 'Ado',
      'other': 'Adulte',
    });
    return '$_temp0';
  }

  @override
  String ageMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '1 mois',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ans',
      one: '1 an',
    );
    return '$_temp0';
  }

  @override
  String get onbYou => 'Toi';

  @override
  String get onbNewPerson => 'Quelqu\'un d\'autre à la maison';

  @override
  String get onbAgeTitle => 'Âge';

  @override
  String ageGroupRange(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Moins de 3 ans',
      'child': '3 à 12 ans',
      'teen': '12 à 17 ans',
      'other': '18 ans ou plus',
    });
    return '$_temp0';
  }

  @override
  String get onbCookTimeTitle => 'En semaine, pour cuisiner vous avez';

  @override
  String get onbAppliancesTitle => 'Dans la cuisine il y a';

  @override
  String get onbSummaryEditHint => 'Touche une ligne pour la modifier.';

  @override
  String get onbSumGoalsNone => 'Un peu de tout';

  @override
  String get onbSumGoalsSub => 'Ce que tu veux te sortir de la tête';

  @override
  String get onbSumBasicKitchen => 'Plaque et casserole';

  @override
  String get onbSumFoodSub => 'Ce qu\'on ne mange pas à la maison';

  @override
  String get onbSumNoStores => 'Aucun supermarché choisi';

  @override
  String get fsTitle => 'Premiers pas';

  @override
  String get fsSubtitle =>
      'Juste ce qu\'il faut pour que l\'app vous serve dès aujourd\'hui.';

  @override
  String fsProgress(int done, int total) {
    return '$done sur $total';
  }

  @override
  String get fsHide => 'Masquer';

  @override
  String get fsPlan => 'Regardez votre semaine de repas';

  @override
  String get fsPlanSub => 'Changez ce qui ne vous tente pas.';

  @override
  String get fsList => 'Vérifiez la liste de courses';

  @override
  String get fsListSub => 'Elle vient du menu. Retirez ce que vous avez déjà.';

  @override
  String get fsPantry => 'Voyez ce que vous avez à la maison';

  @override
  String get fsPantrySub =>
      'Notez ce qu\'il y a pour ne pas l\'acheter deux fois.';

  @override
  String get fsInvite => 'Invitez ceux qui vivent avec vous';

  @override
  String get fsInviteSub => 'Vous partagerez menu, liste et tâches.';

  @override
  String get hintComidas =>
      'Voici votre semaine. Touchez un repas pour le changer ou voir la recette.';

  @override
  String get hintCompra =>
      'Ce que vous cochez va au panier. De retour, « Ranger à la maison » et c\'est dans À la maison.';

  @override
  String get hintTareas =>
      'Touchez une tâche pour la cocher. Celles qui se répètent reviennent seules.';

  @override
  String get hintOk => 'Compris';

  @override
  String get tourSkip => 'Passer';

  @override
  String get tourNext => 'Suivant';

  @override
  String get tourBack => 'Retour';

  @override
  String get tourDone => 'Commencer';

  @override
  String get tourHoyTitle => 'Aujourd\'hui';

  @override
  String get tourHoyBody =>
      'Ta journée d\'un coup d\'œil : ce qu\'on mange, ce qu\'il faut faire et ce qui périme bientôt.';

  @override
  String get tourComidaTitle => 'Repas';

  @override
  String get tourComidaBody =>
      'Ta semaine de repas. Touche un repas pour le changer, voir la recette ou le cuisiner pas à pas.';

  @override
  String get tourListaTitle => 'Liste de courses';

  @override
  String get tourListaBody =>
      'Elle se remplit avec le plan. Ce que tu coches va au panier puis, en enregistrant, dans À la maison.';

  @override
  String get tourEnCasaTitle => 'À la maison';

  @override
  String get tourEnCasaBody =>
      'Ce que tu as, par zone, et quand ça périme, pour ne pas acheter deux fois.';

  @override
  String get tourTareasTitle => 'Maison';

  @override
  String get tourTareasBody =>
      'Les tâches et tout ce qui concerne la maison : animaux, factures, plantes ou voiture. Ce qui se répète revient tout seul.';

  @override
  String get tourMasTitle => 'Le bouton +';

  @override
  String get tourMasBody =>
      'Pour noter n\'importe quoi depuis n\'importe quel écran : un manque, une tâche, un ticket ou la photo d\'un plat.';

  @override
  String get tourCasaTitle => 'Et plus, quand tu veux';

  @override
  String tourCasaBody(
    String home,
    String extras,
    String settings,
    String help,
  ) {
    return 'Animaux, factures, plantes ou voiture s\'activent dans $home > $extras. Ce tour est dans $settings > $help.';
  }

  @override
  String get stTour => 'Voir le tour de l\'app';

  @override
  String get stTourSub => 'Un aperçu rapide de chaque onglet';

  @override
  String get pqTitle => 'Petits';

  @override
  String get pqAgeTitle => 'Attention à son âge';

  @override
  String get pqDoctor =>
      'Guide général basé sur l\'AEP et l\'AESAN. En cas de doute, demandez à son pédiatre.';

  @override
  String pqRule(String rule) {
    String _temp0 = intl.Intl.selectLogic(rule, {
      'milkOnly':
          'Jusqu\'à 6 mois, seulement du lait (maternel ou infantile). Son pédiatre vous dira quand commencer le reste.',
      'honey': 'Pas de miel avant 1 an.',
      'saltSugar': 'Ni sel ni sucre ajoutés avant 1 an.',
      'cowMilk': 'Pas encore de lait de vache comme boisson (avant 1 an).',
      'leafy': 'Ni épinards ni blettes avant 1 an.',
      'bigFish':
          'Ni espadon, ni requin, ni thon rouge, ni brochet avant 3 ans.',
      'bigFishLimit':
          'Espadon, requin, thon rouge ou brochet : 50 g par semaine au maximum jusqu\'à 12 ans.',
      'nuts':
          'Fruits à coque seulement moulus ou en purée, jamais entiers, jusqu\'à 5 ans.',
      'other':
          'Raisins, tomates cerises et olives toujours coupés en quatre dans la longueur.',
    });
    return '$_temp0';
  }

  @override
  String get pqFoodsTitle => 'Nouveaux aliments';

  @override
  String pqTriedCount(int n, int total) {
    return '$n sur $total goûtés';
  }

  @override
  String get pqFoodsHint =>
      'Touchez ce qu\'il a déjà goûté pour voir d\'un coup d\'œil ce qui manque.';

  @override
  String pqFoodGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'allergen': 'Allergènes',
      'veg': 'Légumes',
      'fruit': 'Fruits',
      'other': 'Et aussi',
    });
    return '$_temp0';
  }

  @override
  String get pqAllergenHint =>
      'Un par un, avec quelques jours entre chaque nouveau.';

  @override
  String pqFood(String food) {
    String _temp0 = intl.Intl.selectLogic(food, {
      'egg': 'Œuf',
      'fish': 'Poisson blanc',
      'gluten': 'Gluten (pain, pâtes)',
      'dairy': 'Yaourt nature',
      'peanut': 'Beurre de cacahuète',
      'nuts': 'Fruits à coque moulus',
      'soy': 'Soja',
      'sesame': 'Sésame (tahini)',
      'zucchini': 'Courgette',
      'carrot': 'Carotte',
      'pumpkin': 'Potiron',
      'broccoli': 'Brocoli',
      'potato': 'Pomme de terre',
      'greenBeans': 'Haricots verts',
      'banana': 'Banane',
      'pear': 'Poire',
      'apple': 'Pomme',
      'avocado': 'Avocat',
      'orange': 'Orange',
      'strawberry': 'Fraises',
      'chicken': 'Poulet',
      'beef': 'Bœuf',
      'lentils': 'Lentilles',
      'chickpeas': 'Pois chiches',
      'rice': 'Riz',
      'other': 'Avoine',
    });
    return '$_temp0';
  }

  @override
  String get pqBabyTitle => 'Pour bébé';

  @override
  String get pqBabyHint =>
      'Ce qui s\'épuise sans prévenir. Un toucher et c\'est sur la liste.';

  @override
  String pqBabyItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'diapers': 'Couches',
      'wipes': 'Lingettes',
      'formula': 'Lait infantile',
      'other': 'Crème pour le change',
    });
    return '$_temp0';
  }

  @override
  String get pqAddToList => 'À la liste';

  @override
  String get pqInList => 'Sur la liste';

  @override
  String pqAdded(String name) {
    return '$name ajouté à la liste';
  }

  @override
  String get pqOpen => 'Ouvrir Petits';

  @override
  String get stDrawings => 'Dessins au quotidien';

  @override
  String get stDrawingsSub =>
      'Le chat et les dessins (Aujourd\'hui, Repas, Courses, Maison). Sans eux, plus sobre.';

  @override
  String homeDayRing(int done, int total) {
    return '$done tâches sur $total faites aujourd\'hui';
  }

  @override
  String get homeDayRingToday => 'auj.';

  @override
  String get onbStyleTitle => 'Comment voulez-vous la voir ?';

  @override
  String get onbStyleDrawings => 'Avec dessins';

  @override
  String get onbStyleDrawingsSub => 'Aujourd\'hui et courses, illustrés';

  @override
  String get onbStyleSober => 'Sobre';

  @override
  String get onbStyleSoberSub => 'Épurée, l\'essentiel';

  @override
  String get onbStyleHint =>
      'Vous pouvez le changer à tout moment dans Réglages.';

  @override
  String get dlyTitle => 'Au quotidien';

  @override
  String get dlyTileSub =>
      'Ce qu\'on fait ou prend chaque jour : kéfir, pain, café…';

  @override
  String get dlyEmpty =>
      'Note ce que tu fais ou ce qu\'on prend chaque jour. L\'appli gère tout seule : elle le déduit de À la maison, l\'ajoute au journal et te prévient dans les courses avant qu\'il n\'y en ait plus.';

  @override
  String get dlyAdd => 'Ajouter';

  @override
  String get dlyNew => 'Nouveau';

  @override
  String get dlyName => 'Qu\'est-ce que c\'est';

  @override
  String get dlyNameHint => 'Kéfir, pain, café…';

  @override
  String get dlyMade => 'Je le fais';

  @override
  String get dlyBought => 'Je l\'achète';

  @override
  String get dlyRecipe => 'Recette';

  @override
  String get dlyRecipeNone => 'Sans recette';

  @override
  String get dlyRecipeHint =>
      'Une fois marqué fait, ses ingrédients sont déduits de À la maison';

  @override
  String get dlySearchRecipe => 'Chercher une recette';

  @override
  String get dlyEvery => 'Tous les combien tu le fais';

  @override
  String dlyEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count jours',
      one: 'Tous les jours',
    );
    return '$_temp0';
  }

  @override
  String get dlyLess => 'Moins';

  @override
  String get dlyMore => 'Plus';

  @override
  String get dlyBatch => 'Quantité obtenue à chaque fois';

  @override
  String get dlyUnit => 'Comment tu le comptes';

  @override
  String get dlyPortion => 'Quantité par personne et par jour';

  @override
  String get dlyWho => 'Qui en prend';

  @override
  String get dlyMeal => 'Quand';

  @override
  String get dlyMe => 'Moi';

  @override
  String get dlyDiary => 'Noter dans mon journal';

  @override
  String get dlyDiarySub => 'Chaque jour, à son heure';

  @override
  String get dlyKcal => 'Par portion';

  @override
  String get dlyActive => 'Actif';

  @override
  String get dlyActiveSub => 'Désactive-le si tu fais une pause';

  @override
  String get dlyPaused => 'En pause';

  @override
  String dlyEach(String qty) {
    return '$qty chacun';
  }

  @override
  String dlyPeople(int count) {
    return '$count personnes';
  }

  @override
  String dlyDeleteQ(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get dlyDone => 'Fait';

  @override
  String get dlyDue => 'À faire aujourd\'hui';

  @override
  String get dlyMadeToday => 'Fait aujourd\'hui';

  @override
  String dlyNext(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'À faire dans $count jours',
      one: 'À faire demain',
    );
    return '$_temp0';
  }

  @override
  String dlyMadeSnack(String name) {
    return '$name : fait';
  }

  @override
  String dlyUsed(String list) {
    return 'Utilisé : $list';
  }

  @override
  String dlyToFridge(String qty) {
    return '$qty au frigo';
  }

  @override
  String dlyShopFor(String name) {
    return 'Pour faire $name';
  }

  @override
  String get dlyShopDaily => 'Vous en prenez chaque jour';

  @override
  String get dlyFromRecipe => 'Je le fais chaque jour';

  @override
  String get xtTile => 'Plus de choses pour la maison';

  @override
  String get xtTileSub => 'Animaux, factures et voyages';

  @override
  String get xtTileAll => 'Choisis quelles sections afficher';

  @override
  String get xtSheetTitle => 'Qu\'y a-t-il d\'autre chez toi ?';

  @override
  String get xtSheetSub =>
      'Active seulement ce que tu utilises. Désactiver ne supprime rien.';

  @override
  String get xtPets => 'Animaux';

  @override
  String get xtPetsSub => 'Nourriture, vétérinaire et vaccins';

  @override
  String get xtBills => 'Factures et contrats';

  @override
  String get xtBillsSub => 'Électricité, eau, assurances et renouvellements';

  @override
  String get xtTodayLabel => 'Pour la maison';

  @override
  String xtTodayMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de plus',
      one: '1 de plus',
    );
    return '$_temp0';
  }

  @override
  String get xtDueToday => 'Aujourd\'hui';

  @override
  String get xtDueTomorrow => 'Demain';

  @override
  String xtDueIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dans $count jours',
      one: 'Demain',
    );
    return '$_temp0';
  }

  @override
  String xtFoodLow(String pet) {
    return 'Nourriture de $pet';
  }

  @override
  String petKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'dog': 'Chien',
      'cat': 'Chat',
      'bird': 'Oiseau',
      'fish': 'Poissons',
      'rodent': 'Rongeur',
      'other': 'Autre',
    });
    return '$_temp0';
  }

  @override
  String get petAdd => 'Ajouter un animal';

  @override
  String petDeleteQ(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get petDeleteBody => 'Ses soins seront aussi supprimés.';

  @override
  String get petEmptyTitle => 'Qui d\'autre vit à la maison ?';

  @override
  String get petEmptyMsg =>
      'Note sa nourriture, son vétérinaire et ses vaccins. On te prévient quand c\'est le moment.';

  @override
  String get petName => 'Nom';

  @override
  String get petBirth => 'Date de naissance (facultatif)';

  @override
  String get petFood => 'Sa nourriture';

  @override
  String get petFoodHint => 'Croquettes, pâtée, litière…';

  @override
  String get petFoodDays => 'Combien de jours dure un paquet ?';

  @override
  String petFoodRunsOut(String date) {
    return 'Fini vers le $date';
  }

  @override
  String get petFoodOut => 'Bientôt fini';

  @override
  String get petToShopping => 'Aux courses';

  @override
  String petAddedToShopping(String food) {
    return '$food, ajouté à la liste de courses';
  }

  @override
  String get petAddFood => 'Sa nourriture';

  @override
  String get petAddVet => 'Vétérinaire';

  @override
  String get petVet => 'Vétérinaire';

  @override
  String get petVetName => 'Clinique ou vétérinaire';

  @override
  String get petCall => 'Appeler';

  @override
  String get petCareAdd => 'Soin';

  @override
  String careAddFor(String name) {
    return 'De quoi a besoin $name ?';
  }

  @override
  String get careHint => 'Indique les dates données par ton vétérinaire.';

  @override
  String get careWhat => 'Soin à faire';

  @override
  String get careRhythm => 'Répétition';

  @override
  String get careOnce => 'Une fois';

  @override
  String get careYear => 'Chaque année';

  @override
  String careEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count mois',
      one: 'Chaque mois',
    );
    return '$_temp0';
  }

  @override
  String get careNextPick => 'C\'est pour quand ?';

  @override
  String careNextOn(String date) {
    return 'Prévu le $date';
  }

  @override
  String careDueOn(String date) {
    return 'Prévu le $date';
  }

  @override
  String careOverdue(String date) {
    return 'Était prévu le $date';
  }

  @override
  String get careDone => 'Fait';

  @override
  String careDoneSnack(String title, String date) {
    return '$title, fait. Le prochain le $date';
  }

  @override
  String careDoneOnce(String title) {
    return '$title, fait';
  }

  @override
  String get careRabies => 'Vaccin contre la rage';

  @override
  String get careVaccineDog => 'Vaccin polyvalent';

  @override
  String get careVaccineCat => 'Vaccin trivalent';

  @override
  String get careDewormIn => 'Vermifuge';

  @override
  String get careDewormOut => 'Pipette ou collier antiparasitaire';

  @override
  String get careCheckup => 'Visite chez le vétérinaire';

  @override
  String get careGrooming => 'Toilettage';

  @override
  String billKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'power': 'Électricité',
      'water': 'Eau',
      'gas': 'Gaz',
      'internet': 'Internet',
      'mobile': 'Mobile',
      'home_insurance': 'Assurance habitation',
      'car_insurance': 'Assurance auto',
      'health_insurance': 'Mutuelle santé',
      'life_insurance': 'Assurance vie',
      'rent': 'Loyer',
      'mortgage': 'Crédit immobilier',
      'subscription': 'Abonnement',
      'other': 'Autre',
    });
    return '$_temp0';
  }

  @override
  String get billOther => 'Autre';

  @override
  String get billChangeKind => 'Changer le type';

  @override
  String get billCompany => 'Société';

  @override
  String get billAmount => 'Montant';

  @override
  String billEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count mois',
      one: 'Tous les mois',
    );
    return '$_temp0';
  }

  @override
  String get billYear => 'À l\'année';

  @override
  String get billRenewPick => 'Date de renouvellement (facultatif)';

  @override
  String billRenews(String date) {
    return 'Renouvellement le $date';
  }

  @override
  String billRenewsSoon(String date) {
    return 'Renouvellement le $date : regarde si ça vaut le coup';
  }

  @override
  String get billNotice => 'Me prévenir avant';

  @override
  String billNoticeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get billPhone => 'Téléphone du service client';

  @override
  String get billRef => 'N° de contrat ou de client';

  @override
  String get billCopyRef => 'Copier le n° de contrat';

  @override
  String get billMonthly => 'Frais fixes par mois';

  @override
  String billYearly(String amount) {
    return 'Environ $amount par an';
  }

  @override
  String get billEmptyTitle => 'Ce que tu paies, sous la main';

  @override
  String get billEmptyMsg =>
      'Note chaque facture et sa date de renouvellement. On te prévient avant pour voir si ça vaut toujours le coup.';

  @override
  String billDeleteQ(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String remCare(String title, String pet) {
    return '$title pour $pet : c\'est aujourd\'hui';
  }

  @override
  String get remCareBody =>
      'Une fois fait, coche-le et on te rappellera la prochaine fois.';

  @override
  String remFood(String pet) {
    return '$pet n\'a presque plus de nourriture';
  }

  @override
  String remFoodBody(String food) {
    return 'Ajoute-la aux courses : $food.';
  }

  @override
  String remRenewal(String what, String date) {
    return '$what se renouvelle le $date';
  }

  @override
  String get remRenewalBody => 'Bon moment pour voir si tu gardes ou changes.';

  @override
  String get onbPetsTitle => 'Il y a des animaux à la maison';

  @override
  String get onbPetsHint =>
      'On te rappelle sa nourriture, le véto et ses soins.';

  @override
  String get xtTrips => 'On part en voyage';

  @override
  String get xtTripsSub => 'Mettre le planning en pause et préparer la maison';

  @override
  String get awWhen => 'Quand partez-vous ?';

  @override
  String get awEmptyTitle => 'Vous partez quelques jours ?';

  @override
  String get awEmptyMsg =>
      'Indiquez les dates : le planning ne mettra pas de repas ces jours-là, on vous dira ce qui périme avant le retour et vous aurez la liste pour fermer la maison.';

  @override
  String awLeaveIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous partez dans $count jours',
      one: 'Vous partez demain',
    );
    return '$_temp0';
  }

  @override
  String get awLeaveTomorrow => 'Vous partez demain';

  @override
  String get awLeaveToday => 'Vous partez aujourd\'hui';

  @override
  String awAwayUntil(String date) {
    return 'En voyage jusqu\'au $date';
  }

  @override
  String awRange(String from, String until, int nights) {
    return 'Du $from au $until · $nights jours';
  }

  @override
  String get awWhatChanges =>
      'Ces jours-là, le planning n\'ajoute pas de repas et il n\'y a ni rappels de cuisine ni d\'expiration.';

  @override
  String get awChangeDates => 'Changer les dates';

  @override
  String get awCancel => 'On ne part plus';

  @override
  String get awCancelQ => 'Supprimer le voyage ?';

  @override
  String get awCancelBody => 'Le planning recompte de nouveau ces jours-là.';

  @override
  String get awBeforeLeaving => 'À consommer ou congeler avant de partir';

  @override
  String get awNothingExpires => 'Rien ne périme avant votre retour.';

  @override
  String awExpiresOn(String date) {
    return 'Périme le $date';
  }

  @override
  String get awToFreezer => 'Au congélateur';

  @override
  String awFrozen(String name) {
    return '$name, au congélateur';
  }

  @override
  String get awCloseHouse => 'Pour fermer la maison';

  @override
  String awChecklistCount(int done, int total) {
    return '$done sur $total faits';
  }

  @override
  String get awAddItem => 'Ajouter à la liste';

  @override
  String get awPaused => 'Planning et rappels en pause';

  @override
  String awChk(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'fridge': 'Consommer ou congeler ce qui périme',
      'trash': 'Sortir les poubelles',
      'plants': 'Arroser les plantes ou demander à quelqu\'un',
      'pets': 'Qui s\'occupe des animaux',
      'windows': 'Fermer fenêtres et volets',
      'plugs': 'Débrancher ce qui est inutile',
      'heating': 'Éteindre le chauffage ou la clim',
      'water': 'Couper l\'eau et le gaz',
      'keys': 'Laisser les clés à quelqu\'un de confiance',
      'other': 'Autre chose',
    });
    return '$_temp0';
  }

  @override
  String get remTripTomorrow => 'Vous partez demain';

  @override
  String get remTripTomorrowBody => 'Vérifiez la liste pour fermer la maison.';

  @override
  String get remTripBack => 'Vous rentrez aujourd\'hui';

  @override
  String get remTripBackBody =>
      'Regardez ce qu\'il reste à la maison et faites les courses du retour.';

  @override
  String get xtGuests => 'Invités';

  @override
  String get xtGuestsSub => 'Menu pour tous, courses et tâches';

  @override
  String get xtPlants => 'Plantes';

  @override
  String get xtPlantsSub => 'Arrosage et engrais dans Tâches';

  @override
  String get xtCar => 'Voiture';

  @override
  String get xtCarSub => 'Contrôle technique, garage, pneus et taxe';

  @override
  String carEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count ans',
      one: 'Chaque année',
    );
    return '$_temp0';
  }

  @override
  String carDeleteQ(String name) {
    return 'Retirer $name ?';
  }

  @override
  String get carDeleteBody =>
      'Ses entretiens sont aussi supprimés. L\'assurance reste dans Factures.';

  @override
  String carInsuranceRenews(String date) {
    return 'Assurance · renouvelle le $date';
  }

  @override
  String carCareKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'itv': 'Contrôle technique',
      'service': 'Révision au garage',
      'tyres': 'Changer les pneus',
      'tax': 'Taxe automobile',
      'other': 'Autre chose',
    });
    return '$_temp0';
  }

  @override
  String get carCareOther => 'Autre chose';

  @override
  String get carAdd => 'Ajouter une voiture';

  @override
  String get carEmptyTitle => 'Ne rate pas le contrôle technique';

  @override
  String get carEmptyMsg =>
      'Ajoute ta voiture et on te rappelle le contrôle technique, la révision, les pneus et les taxes avant l\'échéance.';

  @override
  String get carName => 'Comment vous l\'appelez';

  @override
  String get carNameHint => 'La voiture, le van, la moto…';

  @override
  String get carPlate => 'Immatriculation (facultatif)';

  @override
  String carCareAddFor(String name) {
    return 'Un suivi pour $name';
  }

  @override
  String get carItvHint =>
      'Indique la date sur la vignette. Les délais dépendent du pays et de l\'âge du véhicule.';

  @override
  String get carCareHint =>
      'Indique quand c\'est dû et à quelle fréquence. On te le rappelle ce jour-là et dans Aujourd\'hui.';

  @override
  String get carAmount => 'Coût habituel (facultatif)';

  @override
  String plantMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'et $count autres',
      one: 'et 1 autre',
    );
    return '$_temp0';
  }

  @override
  String get plantAnd => 'et';

  @override
  String plantWaterTask(String names) {
    return 'Arroser : $names';
  }

  @override
  String plantFeedTask(String names) {
    return 'Mettre de l\'engrais : $names';
  }

  @override
  String plantWaterEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arrosage tous les $count jours',
      one: 'Arrosage quotidien',
    );
    return '$_temp0';
  }

  @override
  String plantFeedEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Engrais tous les $count jours',
      one: 'Engrais quotidien',
    );
    return '$_temp0';
  }

  @override
  String plantEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count jours',
      one: 'Tous les jours',
    );
    return '$_temp0';
  }

  @override
  String get plantAdd => 'Ajouter une plante';

  @override
  String get plantEmptyTitle => 'Qu\'aucune ne manque d\'eau';

  @override
  String get plantEmptyMsg =>
      'Ajoute tes plantes et leur rythme d\'arrosage. Les tâches d\'arrosage et d\'engrais apparaissent toutes seules dans Tâches.';

  @override
  String get plantTasksTitle => 'Dans Tâches';

  @override
  String get plantTasksHint =>
      'Les plantes arrosées au même rythme partagent une seule tâche.';

  @override
  String get plantPresetHint =>
      'Choisis quelle plante c\'est et on met son arrosage habituel. Tu peux le modifier.';

  @override
  String plantKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'pothos': 'Pothos',
      'monstera': 'Monstera',
      'ficus': 'Ficus',
      'calathea': 'Calathéa',
      'orchid': 'Orchidée',
      'snake': 'Sansevieria',
      'succulent': 'Succulente',
      'cactus': 'Cactus',
      'herbs': 'Aromatiques',
      'other': 'Autre',
    });
    return '$_temp0';
  }

  @override
  String get plantName => 'Nom';

  @override
  String get plantRoom => 'Où elle est (facultatif)';

  @override
  String get plantRoomHint => 'Salon, terrasse…';

  @override
  String get plantWater => 'Arrosage';

  @override
  String get plantFeed => 'Engrais';

  @override
  String get plantNoFeed => 'Sans engrais';

  @override
  String get plantTaskNote =>
      'En hiver, elles demandent souvent moins d\'eau : modifie-le quand tu veux.';

  @override
  String guSavedSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menu au planning pour $count',
      one: 'Menu au planning pour 1',
    );
    return '$_temp0';
  }

  @override
  String get guToShopping => 'Ce qui manque, aux courses';

  @override
  String get guNothingMissing => 'Tu as tout à la maison ou déjà sur la liste';

  @override
  String guAddedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits ajoutés aux courses',
      one: '1 produit ajouté aux courses',
    );
    return '$_temp0';
  }

  @override
  String guDeleteQ(String title) {
    return 'Annuler « $title » ?';
  }

  @override
  String get guDeleteBody =>
      'Ses plats sont retirés du planning et les tâches non faites sont supprimées.';

  @override
  String guMeal(String meal) {
    String _temp0 = intl.Intl.selectLogic(meal, {
      'breakfast': 'Petit-déjeuner',
      'lunch': 'Déjeuner',
      'dinner': 'Dîner',
      'snack': 'Goûter',
      'other': 'Repas',
    });
    return '$_temp0';
  }

  @override
  String guPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
    );
    return '$_temp0';
  }

  @override
  String get guCancel => 'Annuler';

  @override
  String get guNoMenu => 'Pas encore de menu';

  @override
  String guTasksDone(int done, int total) {
    return '$done sur $total tâches faites';
  }

  @override
  String get guAddMenu => 'Définir le menu';

  @override
  String get guAdd => 'On reçoit des invités';

  @override
  String get guEmptyTitle => 'Du monde à manger ?';

  @override
  String get guEmptyMsg =>
      'Dis quand et combien vous êtes, choisis le menu et on le met au planning, avec ce qu\'il manque pour les courses et les tâches avant et après.';

  @override
  String get guAddDish => 'Ajouter un plat';

  @override
  String guDefaultTitle(String meal) {
    return '$meal avec des invités';
  }

  @override
  String guTask(String key, String event) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Nettoyer la maison pour $event',
      'drinks': 'Acheter boissons et glaçons pour $event',
      'table': 'Mettre la table pour $event',
      'cook': 'Cuisiner pour $event',
      'dishes': 'Débarrasser et faire la vaisselle après $event',
      'leftovers': 'Ranger les restes de $event',
      'other': '$event',
    });
    return '$_temp0';
  }

  @override
  String guTaskChip(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Nettoyer la veille',
      'drinks': 'Boissons et glaçons',
      'table': 'Mettre la table',
      'cook': 'Cuisiner',
      'dishes': 'Débarrasser et ranger',
      'leftovers': 'Ranger les restes',
      'other': 'Autre',
    });
    return '$_temp0';
  }

  @override
  String get guTitle => 'Qu\'est-ce que c\'est';

  @override
  String get guTitleHint => 'Dîner avec les cousins, anniv de Léo…';

  @override
  String get guHowMany => 'Combien êtes-vous';

  @override
  String get guHowManyHint => 'En comptant ceux de la maison';

  @override
  String get guLess => 'Un de moins';

  @override
  String get guMore => 'Un de plus';

  @override
  String get guMenu => 'Menu';

  @override
  String guMenuHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajouté au planning de ce jour pour $count personnes.',
      one: 'Ajouté au planning de ce jour pour 1 personne.',
    );
    return '$_temp0';
  }

  @override
  String get guTasks => 'Tâches';

  @override
  String get guTasksHint =>
      'Elles s\'ajoutent dans Tâches le bon jour : la veille, le jour même ou le lendemain.';

  @override
  String xtGuestsDue(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
    );
    return '$title · $_temp0';
  }

  @override
  String get remCarBody =>
      'Marque-le fait dans Voiture et on te préviendra la prochaine fois.';

  @override
  String remCarSoon(String title, String car) {
    return 'Dans une semaine : $title ($car)';
  }

  @override
  String get remCarSoonBody => 'Bon moment pour prendre rendez-vous.';

  @override
  String remGuests(String title) {
    return 'Demain : $title';
  }

  @override
  String remGuestsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pour $count. Regarde le menu, les courses et les tâches.',
      one: 'Pour 1. Regarde le menu, les courses et les tâches.',
    );
    return '$_temp0';
  }

  @override
  String get medTitle => 'Armoire à pharmacie';

  @override
  String get medExtraSub => 'Médicaments, péremption et rappels de prise';

  @override
  String get medZoneSub => 'Médicaments et pansements';

  @override
  String get medNoDateHint =>
      'Note la date sur la boîte pour être prévenu avant qu\'il ne périme';

  @override
  String medRemoved(String name) {
    return '$name, retiré de l\'armoire à pharmacie';
  }

  @override
  String medLeft(String n) {
    return 'Reste $n';
  }

  @override
  String get medNoneLeft => 'Il n\'en reste plus';

  @override
  String medRunningLow(String name) {
    return 'Bientôt fini : $name';
  }

  @override
  String medAddedToShopping(String name) {
    return '$name, sur la liste (Pharmacie)';
  }

  @override
  String get medReminderOn => 'Rappel enregistré. Toi seul le vois';

  @override
  String get medReminderOff => 'Rappel retiré';

  @override
  String medExpired(String month) {
    return 'Périmé en $month';
  }

  @override
  String medExpires(String month) {
    return 'Périme en $month';
  }

  @override
  String get medNoDate => 'Sans date';

  @override
  String medReminderTip(String times) {
    return 'Rappel à $times';
  }

  @override
  String get medActions => 'Options';

  @override
  String get medTakeOne => 'En utiliser 1';

  @override
  String get medRemind => 'Rappel de prise';

  @override
  String get medRemindEdit => 'Modifier le rappel';

  @override
  String get medAdd => 'Ajouter un médicament';

  @override
  String get medEmptyTitle => 'L\'armoire à pharmacie, sous la main';

  @override
  String get medEmptyMsg =>
      'Note ce que tu as à la maison et reçois un rappel avant qu\'il ne périme ou ne se termine.';

  @override
  String get medAll => 'Tout';

  @override
  String get medForAll => 'À tous';

  @override
  String get medExpiredNote =>
      'Les médicaments périmés se rapportent en pharmacie : ils les récupèrent.';

  @override
  String get medNoAdvice =>
      'L\'appli ne donne aucun avis médical. Suis ce que te disent ton médecin ou ton pharmacien.';

  @override
  String medCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count médicaments',
      one: '1 médicament',
    );
    return '$_temp0';
  }

  @override
  String medCountExpired(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count périmés',
      one: '1 périmé',
    );
    return '$_temp0';
  }

  @override
  String medCountSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count périment bientôt',
      one: '1 périme bientôt',
    );
    return '$_temp0';
  }

  @override
  String medCountLow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count presque finis',
      one: '1 presque fini',
    );
    return '$_temp0';
  }

  @override
  String get medAllGood => 'Tout est bon';

  @override
  String get medName => 'Nom';

  @override
  String medForm(String form) {
    String _temp0 = intl.Intl.selectLogic(form, {
      'pills': 'Comprimés',
      'syrup': 'Sirop',
      'sachets': 'Sachets',
      'drops': 'Gouttes',
      'cream': 'Crème',
      'spray': 'Spray',
      'inhaler': 'Inhalateur',
      'firstaid': 'Premiers secours',
      'other': 'Autre',
    });
    return '$_temp0';
  }

  @override
  String get medPickExpiry => 'Date de péremption';

  @override
  String get medFor => 'Pour qui';

  @override
  String get medHowMany => 'Combien il en reste';

  @override
  String get medUnitsLeft => 'Restant';

  @override
  String get medPackUnits => 'Une boîte contient';

  @override
  String get medLowAt => 'Prévenir quand il reste';

  @override
  String get medNotes => 'Notes';

  @override
  String get medExpiryTitle => 'Péremption';

  @override
  String get medExpiryHint => 'Indiqué sur la boîte après EXP';

  @override
  String get medRemindTitle => 'Rappel de prise';

  @override
  String get medRemindPrivate => 'Toi seul le vois';

  @override
  String get medRemindTimes => 'À quelles heures';

  @override
  String get medRemindAddTime => 'Ajouter une heure';

  @override
  String get medDose => 'Ce que tu prends (facultatif)';

  @override
  String get medRemindNoEnd => 'Sans date de fin';

  @override
  String medRemindUntil(String date) {
    return 'Jusqu\'au $date';
  }

  @override
  String get medRemindRemove => 'Retirer le rappel';

  @override
  String medNotifTitle(String name) {
    return 'C\'est l\'heure : $name';
  }

  @override
  String get medNotifBody => 'Ton rappel de prise';

  @override
  String medToCabinet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles de pharmacie, dans l\'armoire à pharmacie',
      one: '1 article de pharmacie, dans l\'armoire à pharmacie',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoCamera => 'Photo de la boîte';

  @override
  String get medPhotoCameraSub => 'Lit le nom, le contenu et la péremption';

  @override
  String get medPhotoGallery => 'Choisir une photo';

  @override
  String get medWriteIt => 'L\'écrire';

  @override
  String get medPhotoNone => 'Aucun médicament lisible sur la photo';

  @override
  String get medPhotoReading => 'Lecture de la boîte…';

  @override
  String medPhotoSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enregistrés dans l\'armoire à pharmacie',
      one: '1 enregistré dans l\'armoire à pharmacie',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoReview => 'Vérifie ce qui a été lu';

  @override
  String get medPhotoReviewSub =>
      'Touche un élément pour le corriger avant d\'enregistrer.';

  @override
  String medPhotoSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enregistrer $count',
      one: 'Enregistrer 1',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoAdds => 'Déjà présent : ça s\'ajoute';

  @override
  String medPhotoBox(String n) {
    return '$n par boîte';
  }

  @override
  String get medPhotoNoDate => 'Sans date : vérifie la boîte';

  @override
  String get homeNumbersTitle => 'Tes chiffres';

  @override
  String get homeNumbersSub => 'La semaine de la maison, calories et dépenses';

  @override
  String get shopSyncPlan => 'Mettre à jour avec le plan';

  @override
  String get casaAddMore => 'Ajouter plus';

  @override
  String get casaYourHome => 'Ta maison';

  @override
  String get casaToDo => 'À faire';

  @override
  String get planChipAi => 'Avec IA';

  @override
  String get planChipMonth => 'Mois';

  @override
  String get planChipSaved => 'Mes semaines';

  @override
  String get frzTitle => 'Mon congélateur';

  @override
  String frzReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count portions prêtes',
      one: '1 portion prête',
    );
    return '$_temp0';
  }

  @override
  String frzLegendDishes(int count) {
    return '$count en plats';
  }

  @override
  String frzLegendKits(int count) {
    return '$count en sachets';
  }

  @override
  String frzLegendCombos(int count) {
    return '$count à composer';
  }

  @override
  String get frzEmptyTitle => 'Votre congélateur, votre allié';

  @override
  String get frzEmptyMsg =>
      'Gardez vos plats cuisinés, marinades prêtes à cuire et ingrédients hachés comme l’oignon ou le sofrito au même endroit.';

  @override
  String get frzSessionTitle => 'Séance de préparation';

  @override
  String get frzSessionHint => 'Pensée selon votre temps et ce qui manque';

  @override
  String get frzWeek => 'À sortir cette semaine';

  @override
  String get frzThawNight => 'Au frigo la veille au soir';

  @override
  String get frzCombos => 'Composer une boîte';

  @override
  String get frzCombosHint => 'avec ce que vous avez';

  @override
  String frzComboCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De quoi faire $count boîtes',
      one: 'De quoi faire 1 boîte',
    );
    return '$_temp0';
  }

  @override
  String get frzComboOwn => 'En composer une autre';

  @override
  String get frzUseSoon => 'À finir en premier';

  @override
  String frzSince(String date) {
    return 'Depuis le $date';
  }

  @override
  String get frzToPlan => 'Au planning';

  @override
  String get frzDishes => 'Plats prêts';

  @override
  String get frzKits => 'Sachets à cuire';

  @override
  String get frzPieces => 'À combiner';

  @override
  String frzRole(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'kit': 'Sachet à cuire',
      'wrapped': 'Emballé à l\'unité',
      'base': 'Base',
      'protein': 'Protéine',
      'sauce': 'Sauce',
      'veg': 'Légumes',
      'chopped': 'Légumes hachés',
      'other': 'Plat prêt',
    });
    return '$_temp0';
  }

  @override
  String frzBags(int bags, int portions) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags sachets',
      one: '1 sachet',
    );
    return '$_temp0 · $portions portions';
  }

  @override
  String frzPortions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count portions',
      one: '1 portion',
    );
    return '$_temp0';
  }

  @override
  String frzOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Et $count produits achetés de plus, dans À la maison',
      one: 'Et 1 produit acheté de plus, dans À la maison',
    );
    return '$_temp0';
  }

  @override
  String frzEntrySub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count portions prêtes',
      one: '1 portion prête',
      zero: 'Plats, marinades et ingrédients',
    );
    return '$_temp0';
  }

  @override
  String get frzComboSub =>
      'Choisissez-en un de chaque. Tout vient de votre congélateur.';

  @override
  String get frzComboNone => 'Sans';

  @override
  String get frzComboNeed =>
      'Pour composer une boîte, il faut une base (riz, pâtes) et une protéine au congélateur.';

  @override
  String get frzComboNow => 'Pour maintenant';

  @override
  String get frzComboFridge => 'Au frigo pour demain';

  @override
  String get frzComboDoneNow => 'Fait : retiré du congélateur';

  @override
  String get frzComboDoneFridge => 'Boîte au frigo pour demain';

  @override
  String frzComboFacts(int kcal, int protein) {
    return '$kcal kcal · $protein g de protéines';
  }

  @override
  String get frzComboMicro => 'Environ 5 min au micro-ondes';

  @override
  String get frzAnd => 'et';

  @override
  String frzSessionSub(int minutes) {
    return 'Environ $minutes min';
  }

  @override
  String frzSessionSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repas de semaine réglés',
      one: '1 repas de semaine réglé',
    );
    return '$_temp0';
  }

  @override
  String frzBestDay(String day) {
    return 'Idéal $day : votre jour le plus libre';
  }

  @override
  String get frzTime30 => '30 min';

  @override
  String get frzTime60 => '1 heure';

  @override
  String get frzTime120 => '2 heures';

  @override
  String get frzProcessor => 'J\'ai un robot';

  @override
  String get frzOut => 'Ce que vous obtenez';

  @override
  String get frzOrder => 'Dans cet ordre';

  @override
  String frzStepCook(String title, int minutes) {
    return 'Lancez la cuisson : $title ($minutes min)';
  }

  @override
  String frzStepChop(String list) {
    return 'Hachez tout en une fois : $list';
  }

  @override
  String frzStepChopProc(String list) {
    return 'Hachez tout en une fois au robot : $list';
  }

  @override
  String frzStepFill(String title, int bags) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: 'Remplissez $bags sachets',
      one: 'Remplissez 1 sachet',
    );
    return '$_temp0 : $title';
  }

  @override
  String get frzStepCool =>
      'Laissez refroidir, pas plus d\'1 heure dehors, et portionnez';

  @override
  String get frzStepLabel =>
      'Aplatissez les sachets et au congélateur : l\'appli note les dates';

  @override
  String get frzNew => 'Nouvelle';

  @override
  String frzShopping(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aux courses ($count)',
      one: 'Aux courses (1)',
      zero: 'Vous avez tout',
    );
    return '$_temp0';
  }

  @override
  String frzShoppingDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles ajoutés aux courses',
      one: '1 article ajouté aux courses',
    );
    return '$_temp0';
  }

  @override
  String get frzDone => 'Fait, au congélateur';

  @override
  String frzDoneMsg(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveautés au congélateur',
      one: '1 nouveauté au congélateur',
    );
    return '$_temp0';
  }

  @override
  String get frzSessionEmpty => 'Rien ne tient dans ce temps. Essayez plus.';

  @override
  String frzOutKit(int bags, int per) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags sachets',
      one: '1 sachet',
    );
    String _temp1 = intl.Intl.pluralLogic(
      per,
      locale: localeName,
      other: '$per portions par sachet',
      one: '1 portion par sachet',
    );
    return '$_temp0 · $_temp1 · à cuire un autre jour';
  }

  @override
  String get frzRemove => 'Retirer';

  @override
  String get frzFill => 'Remplir les sachets';

  @override
  String frzNoCookTime(int minutes) {
    return '$minutes min · sans cuisson';
  }

  @override
  String get frzLater => 'Le jour J';

  @override
  String get frzToday => 'Aujourd\'hui';

  @override
  String frzCookMinutes(int minutes) {
    return '$minutes min de cuisson';
  }

  @override
  String get frzPrepare => 'Préparer et congeler';

  @override
  String get frzPrepareTitle => 'Combien de portions au congélateur ?';

  @override
  String frzBagSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sachets de $count portions',
      one: 'Sachets d\'1 portion',
    );
    return '$_temp0';
  }

  @override
  String get frzPrepared => 'Congelé. Retrouvez-le dans Mon congélateur.';

  @override
  String get frzEditorLabel => 'Pour le congélateur';

  @override
  String get frzEditorHint =>
      'Un sachet se remplit cru et se cuit un autre jour ; un élément se combine dans des boîtes.';

  @override
  String get frzEditorNone => 'Non';

  @override
  String get frzRecipesSection => 'Pour le congélateur';

  @override
  String get frzPieceHint => 'Portionné pour composer des boîtes';

  @override
  String get frzRestock => 'Votre congélateur se vide';

  @override
  String get frzActionPlan => 'Ajouter au planning';

  @override
  String get frzActionRecipe => 'Voir la recette';

  @override
  String get frzWrapped => 'Emballés à l\'unité';

  @override
  String get frzNoThaw => 'Au four ou au micro-ondes, sans décongeler';

  @override
  String frzStepWrap(String title, int count) {
    return 'Emballez un à un dans du film ou de l\'aluminium : $title ($count)';
  }

  @override
  String get frzWrappedHint => 'Un par personne ; se réchauffe sans décongeler';

  @override
  String frzUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pièces',
      one: '1 pièce',
    );
    return '$_temp0';
  }

  @override
  String get frzGroupReady => 'Plats préparés';

  @override
  String get frzGroupReadyHint => 'Réchauffer et servir';

  @override
  String get frzGroupSemi => 'Prêt à cuire';

  @override
  String get frzGroupSemiHint => 'Marinades et sachets crus';

  @override
  String get frzGroupIng => 'Ingrédients et bases';

  @override
  String get frzGroupIngHint => 'Oignon haché, sofrito, sauces et bases';

  @override
  String get frzFilterAll => 'Tout';

  @override
  String get frzOthersTitle => 'Autres dans le congélateur';

  @override
  String get frzOthersHint => 'Depuis À la maison · touchez pour classer';

  @override
  String get frzAdd => 'Ajouter';

  @override
  String get frzAddTitle => 'Ajouter au congélateur';

  @override
  String get frzAddNameHint => 'Ex. Lentilles, poulet mariné, oignon haché…';

  @override
  String get frzAddSave => 'Mettre au congélateur';

  @override
  String get frzAddSaved => 'Enregistré dans Mon congélateur';

  @override
  String get frzActionUse => 'Utiliser 1';

  @override
  String get frzActionUsed => 'Déduit du congélateur';

  @override
  String get frzActionAddOne => 'Ajouter 1 de plus';

  @override
  String get frzActionMove => 'Catégorie';

  @override
  String get frzActionDelete => 'Retirer du congélateur';

  @override
  String get frzIdeasTitle => 'Idées à préparer';

  @override
  String get frzPickMore => 'Ajouter une autre idée';

  @override
  String get frzPickerTitle => 'Choisir quoi préparer';

  @override
  String get frzPreviewIngredients => 'Ingrédients';

  @override
  String get frzPreviewSteps => 'Comment préparer';

  @override
  String get frzPreviewRecipeNote =>
      'En l’enregistrant, elle sera aussi ajoutée à vos recettes.';

  @override
  String get frzShoppingSheetTitle => 'Ingrédients manquants';

  @override
  String frzShoppingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajouter $count à la liste',
      one: 'Ajouter 1 à la liste',
    );
    return '$_temp0';
  }

  @override
  String get adTitle => 'Adapter la recette';

  @override
  String get adEntryHint => 'Change d\'ingrédients, de régime ou de piquant';

  @override
  String adEntryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il t\'en manque $count : remplace-les par ce que tu as',
      one: 'Il t\'en manque 1 : remplace-le par ce que tu as',
    );
    return '$_temp0';
  }

  @override
  String get adMissingTitle => 'Je n\'ai pas';

  @override
  String get adMissingHint =>
      'Je le remplace par quelque chose que tu as à la maison.';

  @override
  String get adGoalsTitle => 'Adapte-la';

  @override
  String adGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'vegetarian': 'Végétarienne',
      'vegan': 'Végane',
      'glutenFree': 'Sans gluten',
      'lactoseFree': 'Sans lactose',
      'lighter': 'Plus légère',
      'moreProtein': 'Plus protéinée',
      'lessSpicy': 'Moins épicée',
      'quicker': 'Plus rapide',
      'kids': 'Pour les enfants',
      'cheaper': 'Moins chère',
      'other': 'Autre',
    });
    return '$_temp0';
  }

  @override
  String get adNote => 'Autre chose (facultatif)';

  @override
  String get adGo => 'Adapter';

  @override
  String get adCost => 'Décompte 1 utilisation du mois.';

  @override
  String get adWorking => 'Adaptation de la recette…';

  @override
  String get adResultTitle => 'La voici';

  @override
  String get adIngredients => 'Voir tous les ingrédients';

  @override
  String get adSaveNew => 'Enregistrer comme nouvelle recette';

  @override
  String get adReplace => 'Modifier cette recette';

  @override
  String get adReplaceTitle => 'Modifier la recette ?';

  @override
  String get adReplaceBody =>
      'La version actuelle sera perdue. Pour garder les deux, enregistre-la comme nouvelle recette.';

  @override
  String get adSavedNew => 'Enregistrée comme nouvelle recette';

  @override
  String get adReplaced => 'Recette modifiée';

  @override
  String get ptTitle => 'Semaines prêtes';

  @override
  String get ptHint =>
      'De nouvelles recettes pour ceux qui vivent à la maison. Remplace les repas de cette semaine (ceux qui se répètent restent) et refait les courses. Décompte 1 utilisation du mois.';

  @override
  String ptName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Équilibrée',
      'cheap': 'Économique',
      'quick': 'Rapide',
      'protein': 'Riche en protéines',
      'veggie': 'Végétarienne',
      'light': 'Légère',
      'noOven': 'Sans four',
      'lunchbox': 'À emporter',
      'kids': 'Pour les enfants',
      'pantry': 'Avec ce qu\'on a',
      'other': 'Semaine',
    });
    return '$_temp0';
  }

  @override
  String ptBlurb(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Légumineuses, poisson et légumes bien répartis',
      'cheap': 'De saison et sans rien gâcher',
      'quick': 'Tout en 30 minutes ou moins',
      'protein': '30 g ou plus par assiette',
      'veggie': 'Sans viande ni poisson',
      'light': 'Moins de calories et dîners légers',
      'noOven': 'Poêle, casserole ou micro-ondes',
      'lunchbox': 'Plats qui se transportent bien',
      'kids': 'Plats qui plaisent aux enfants',
      'pantry': 'Utilise ce que tu as et achète peu',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String ptWorking(String name) {
    return 'Préparation de la semaine « $name »… cela peut prendre jusqu\'à une minute.';
  }

  @override
  String roomName(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Cuisine',
      'bathroom': 'Salle de bain',
      'bedroom': 'Chambre',
      'living': 'Salon',
      'laundry': 'Buanderie',
      'outside': 'Terrasse et jardin',
      'other': 'Toute la maison',
    });
    return '$_temp0';
  }

  @override
  String get roomSection => 'Par pièce';

  @override
  String get roomOther => 'Autre pièce';

  @override
  String get roomPick => 'Quelle pièce ?';

  @override
  String roomDueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pour aujourd\'hui',
      one: '1 pour aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String roomDoneOf(int done, int total) {
    return '$done sur $total aujourd\'hui';
  }

  @override
  String get roomUpToDate => 'À jour';

  @override
  String roomOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en retard',
      one: '1 en retard',
    );
    return '$_temp0';
  }

  @override
  String get roomTasks => 'Tâches';

  @override
  String get roomNoTasks => 'Pas encore de tâches ici.';

  @override
  String get roomNewTask => 'Nouvelle tâche ici';

  @override
  String repasoTitle(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Remise en ordre de la cuisine',
      'bathroom': 'Remise en ordre de la salle de bain',
      'bedroom': 'Remise en ordre de la chambre',
      'living': 'Remise en ordre du salon',
      'laundry': 'Remise en ordre de la buanderie',
      'outside': 'Remise en ordre de la terrasse',
      'other': 'Remise en ordre de la maison',
    });
    return '$_temp0';
  }

  @override
  String repasoSteps(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen':
          'Débarrasser le plan de travail : vaisselle au lave-vaisselle, chaque chose à sa place|Nettoyer la plaque de cuisson|Passer un coup d\'éponge sur le plan et la table|Vider et essuyer l\'évier|Sortir la poubelle si elle est pleine|Balayer le sol',
      'bathroom':
          'Aérer|Ranger : serviettes accrochées, linge au panier|Lavabo et robinet|Miroir|Toilettes|Douche ou baignoire : passer la raclette|Balayer et laver le sol',
      'bedroom':
          'Ouvrir les rideaux et aérer|Faire le lit|Tables de nuit : verres à la cuisine, papiers à la poubelle, surface essuyée|Ranger les vêtements : le linge sale au panier|Commode : désencombrer et essuyer|Faire la poussière',
      'living':
          'Aérer|Ranger : chaque chose à sa place|Remettre coussins et plaids en place|Table : débarrasser et essuyer|Faire la poussière|Passer l\'aspirateur',
      'laundry':
          'Lancer ou étendre une machine|Plier et ranger le linge sec|Nettoyer le filtre du sèche-linge|Ranger les produits',
      'outside':
          'Ranger|Arroser les plantes|Essuyer la table et les chaises|Balayer',
      'other': 'Aérer|Ranger|Faire la poussière|Passer l\'aspirateur',
    });
    return '$_temp0';
  }

  @override
  String repasoInfo(int steps, int minutes) {
    return '$steps étapes · environ $minutes min';
  }

  @override
  String get repasoStart => 'Lancer la remise en ordre';

  @override
  String get repasoAdd => 'Ajouter une remise en ordre';

  @override
  String get repasoAddHint =>
      'Une courte liste pour remettre en ordre en quelques minutes. Tu peux modifier les étapes.';

  @override
  String repasoAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Remise en ordre il y a $days jours',
      one: 'Remise en ordre faite hier',
      zero: 'Remise en ordre faite aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get repasoNever => 'Pas encore fait';

  @override
  String repasoLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il en reste $count',
      one: 'Il en reste 1',
      zero: 'Tout est fait',
    );
    return '$_temp0';
  }

  @override
  String get repasoFinish => 'Terminer la remise en ordre';

  @override
  String get repasoFinishEarly => 'Terminer même s\'il reste quelque chose';

  @override
  String get tskWhere => 'Où ?';

  @override
  String get tskSteps => 'Étapes de la remise en ordre';

  @override
  String get tskStepsHint =>
      'Une par ligne. « Table de nuit : verres à la cuisine » ajoute du détail.';

  @override
  String tskStepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes',
      one: '1 étape',
    );
    return '$_temp0';
  }

  @override
  String get hiDocuments => 'Papiers';

  @override
  String get hiFieldDocument => 'Quel papier';

  @override
  String get hiFieldLocation => 'Où est l\'original';

  @override
  String get hiFieldBackup => 'Où est la copie';

  @override
  String get hiFieldExpiry => 'Date d\'expiration';

  @override
  String hiExpires(String date) {
    return 'Expire le $date';
  }

  @override
  String hiExpired(String date) {
    return 'A expiré le $date';
  }

  @override
  String hiCopyAt(String where) {
    return 'Copie : $where';
  }

  @override
  String hiDocGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'identity': 'Identité',
      'health': 'Santé',
      'money': 'Argent et assurances',
      'home': 'Maison et voiture',
      'other': 'Autres',
    });
    return '$_temp0';
  }

  @override
  String hiDocPreset(String doc) {
    String _temp0 = intl.Intl.selectLogic(doc, {
      'dni': 'Carte d\'identité',
      'passport': 'Passeport',
      'license': 'Permis de conduire',
      'health': 'Carte Vitale',
      'family': 'Livret de famille',
      'deeds': 'Acte de propriété',
      'car': 'Carte grise',
      'other': 'Document',
    });
    return '$_temp0';
  }

  @override
  String docDueText(String title) {
    return '$title expire';
  }

  @override
  String remDoc(String title, String date) {
    return '$title expire le $date';
  }

  @override
  String get remDocBody => 'Prends rendez-vous à temps pour le renouveler.';

  @override
  String kidSnackProduct(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'bocadillo': 'Pain à sandwich',
      'sandwich': 'Pain de mie',
      'fruta': 'Fruit',
      'yogur': 'Yaourt à boire',
      'galletas': 'Biscuits',
      'york': 'Jambon blanc',
      'pavo': 'Blanc de dinde',
      'queso': 'Fromage en tranches',
      'serrano': 'Jambon cru',
      'tortilla': 'Œufs',
      'other': 'Chorizo',
    });
    return '$_temp0';
  }

  @override
  String kidSnackItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'bocadillo': 'Sandwich',
      'sandwich': 'Sandwich pain de mie',
      'fruta': 'Fruit',
      'yogur': 'Yaourt',
      'other': 'Biscuits',
    });
    return '$_temp0';
  }

  @override
  String kidFilling(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Jambon blanc',
      'pavo': 'Dinde',
      'queso': 'Fromage',
      'serrano': 'Jambon cru',
      'tortilla': 'Omelette',
      'other': 'Chorizo',
    });
    return '$_temp0';
  }

  @override
  String kidSandwichItem(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Sandwichs au jambon blanc',
      'pavo': 'Sandwichs à la dinde',
      'queso': 'Sandwichs au fromage',
      'serrano': 'Sandwichs au jambon cru',
      'tortilla': 'Sandwichs à l\'omelette',
      'chorizo': 'Sandwichs au chorizo',
      'other': 'Sandwichs',
    });
    return '$_temp0';
  }

  @override
  String get kidSchoolTitle => 'Cantine';

  @override
  String kidHolidaysUntil(String date) {
    return 'En vacances jusqu\'au $date';
  }

  @override
  String get kidHolidaysHint =>
      'Pas de cantine, de goûter ni d\'activités avant ce jour-là.';

  @override
  String get kidHolidaysEnd => 'L\'école a repris';

  @override
  String get kidSnackTitle => 'Goûter pour l\'école';

  @override
  String get kidSnackDays => 'Quels jours';

  @override
  String get kidSnackWhat => 'Quoi emporter';

  @override
  String get kidSnackFillings => 'Garniture';

  @override
  String kidFrozenCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sandwichs congelés',
      one: '1 sandwich congelé',
      zero: 'Aucun sandwich congelé',
    );
    return '$_temp0';
  }

  @override
  String get kidFrozenAdd => 'Noter';

  @override
  String get kidFrozenHow =>
      'Emballe-les un par un, sans salade, tomate ni mayonnaise. Ils se gardent un mois. Sors-en un le matin et il sera prêt pour la récré.';

  @override
  String get kidFrozenSave => 'Mettre au congélateur';

  @override
  String kidFrozenSaved(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sandwichs au congélateur',
      one: '1 sandwich au congélateur',
    );
    return '$_temp0';
  }

  @override
  String get kidHowMany => 'Combien';

  @override
  String get kidActivitiesTitle => 'Activités extrascolaires';

  @override
  String get kidActivitiesEmpty =>
      'Elles apparaissent dans Aujourd\'hui le jour J.';

  @override
  String get kidActivityAdd => 'Ajouter une activité';

  @override
  String get kidActivityName => 'Qu\'est-ce que c\'est';

  @override
  String get kidActivityDays => 'Quels jours';

  @override
  String get kidActivityTime => 'À quelle heure';

  @override
  String get kidActivityNoTime => 'Sans horaire';

  @override
  String get kidActivityBring => 'À apporter (facultatif)';

  @override
  String kidActivityDelete(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String kidActivitySuggest(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'natacion': 'Natation',
      'futbol': 'Football',
      'ingles': 'Anglais',
      'musica': 'Musique',
      'baile': 'Danse',
      'other': 'Judo',
    });
    return '$_temp0';
  }

  @override
  String kidActivityLine(String name, String kid, String time) {
    return '$name de $kid à $time';
  }

  @override
  String kidActivityLineNoTime(String name, String kid) {
    return '$name de $kid aujourd\'hui';
  }

  @override
  String kidActivityBringLine(String what) {
    return 'Apporter : $what';
  }

  @override
  String kidSandwichToday(String names) {
    return 'Sors du congélateur le sandwich de $names';
  }

  @override
  String kidSandwichTomorrow(String names) {
    return 'Demain : sandwich du congélateur pour $names';
  }

  @override
  String get kidSandwichTaken => 'Sorti du congélateur';

  @override
  String kidSnackToday(String names, String what) {
    return 'Goûter de $names : $what';
  }

  @override
  String get kidPlanSnack => 'Goûter de l\'école';

  @override
  String kidPlanCanteen(String names) {
    return 'Cantine : $names';
  }

  @override
  String remSandwich(String names) {
    return 'Sors le sandwich de $names';
  }

  @override
  String get remSandwichBody =>
      'Du congélateur au cartable : ce sera prêt pour la récré.';

  @override
  String remActivityBody(String what) {
    return 'N\'oublie pas : $what';
  }

  @override
  String kidSnackWith(String item, String filling) {
    return '$item ($filling)';
  }

  @override
  String get kidOther => 'Autre…';

  @override
  String get kidOtherSnack => 'Quoi d\'autre à emporter ?';

  @override
  String get kidOtherFilling => 'Autre garniture';

  @override
  String kidSandwichCustom(String filling) {
    return 'Sandwichs ($filling)';
  }

  @override
  String get kidFrozenSheetTitle => 'Sandwichs congelés';

  @override
  String get kidWeekTitle => 'Sa semaine';

  @override
  String get kidWeekHint => 'Touche un jour pour le modifier';

  @override
  String get kidAtHome => 'À la maison';

  @override
  String get kidSnackShort => 'Goûter';

  @override
  String get kidSnackNone => 'Pas de goûter';

  @override
  String get kidTapToSet => 'Touche pour choisir';

  @override
  String get kidSnackStop => 'Rien à emporter';

  @override
  String get kidHolidaysTitle => 'Vacances';

  @override
  String get kidSchoolOn => 'Il y a école';

  @override
  String get kidHolidaysTap => 'Touche si c\'est les vacances';

  @override
  String shopCartCount(int count) {
    return '$count dans le panier';
  }

  @override
  String get shopCompareShort => 'Comparer';

  @override
  String get tskStartTypical => 'Commencer avec les habituelles';

  @override
  String get savedSharesTitle => 'Recettes enregistrées';

  @override
  String get savedSharesHint =>
      'Tu les as enregistrées depuis Partager sans quitter l\'app. Importe-les quand tu veux.';

  @override
  String get savedSharesLater => 'Plus tard';

  @override
  String get kidCanteenAsk => 'Mange-t-il à la cantine en semaine ?';

  @override
  String get kidCanteenWeekdays => 'Oui, du lundi au vendredi';

  @override
  String get kidCanteenNever => 'Non, à la maison';

  @override
  String get shopRangeTitle => 'Pour combien de jours ?';

  @override
  String get shopRangeHint =>
      'La liste reprend ce que demandent les repas prévus ces jours-là.';

  @override
  String get shopRangeTwo => 'Aujourd\'hui et demain';

  @override
  String get shopRangeThree => 'Les 3 prochains jours';

  @override
  String get shopRangeWeek => 'Toute la semaine';

  @override
  String get avPhotoGallery => 'Ta photo';

  @override
  String get avPhotoCamera => 'Prendre une photo';

  @override
  String get hiFieldOwner => 'À qui est-ce ?';

  @override
  String get hiOwnerHome => 'De la maison';

  @override
  String hiOwnerOf(String name) {
    return 'À $name';
  }

  @override
  String get billPayDay => 'Jour de prélèvement';

  @override
  String get billPayDayNone => 'Pas de jour fixe';

  @override
  String billPaysOn(int day) {
    return 'Prélevé le $day';
  }

  @override
  String modPetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count animaux',
      one: '1 animal',
    );
    return '$_temp0';
  }

  @override
  String get modPetsSub => 'Nourriture, vaccins et vétérinaire, sous la main';

  @override
  String modCarsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voitures',
      one: '1 voiture',
    );
    return '$_temp0';
  }

  @override
  String get modCarsSub =>
      'Contrôle technique, assurance et entretien sans surprise';

  @override
  String modGuestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repas avec invités',
      one: '1 repas avec invités',
      zero: 'Rien de prévu',
    );
    return '$_temp0';
  }

  @override
  String get modGuestsSub => 'Menu, courses et tâches de chaque repas';

  @override
  String modBillsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count factures et contrats',
      one: '1 facture ou contrat',
    );
    return '$_temp0';
  }

  @override
  String get modBillsSub => 'Ce que vous payez et quand ça se renouvelle';

  @override
  String get warmNothingSoon => 'tout est bon';

  @override
  String get casaAlsoForHome => 'Aussi pour ta maison';

  @override
  String get casaTurnOn => 'Activer';

  @override
  String get casaManage => 'Ajouter ou retirer des rubriques';

  @override
  String get loginCheckEmailTitle => 'Regarde tes e-mails';

  @override
  String loginCheckEmailBody(String email) {
    return 'Nous t\'avons envoyé un lien à $email. Ouvre-le sur ce téléphone et tu seras connecté·e.';
  }

  @override
  String get loginCheckEmailDone => 'Je l\'ai confirmé';

  @override
  String get loginEmailResend => 'Renvoyer l\'e-mail';

  @override
  String get loginEmailResent => 'Nous l\'avons renvoyé.';

  @override
  String planPastEmpty(String meals) {
    return 'Passé sans rien noter : $meals';
  }

  @override
  String get planPastEmptyAdd => 'Noter';

  @override
  String get planFillThisDay => 'Remplir ce jour';

  @override
  String planFillDays(int count) {
    return 'Remplir ces $count jours';
  }

  @override
  String tskSplitFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches sans personne',
      one: '1 tâche sans personne',
    );
    return '$_temp0';
  }

  @override
  String get tskSplitDo => 'Répartir';

  @override
  String tskSplitDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches réparties équitablement',
      one: '1 tâche répartie',
    );
    return '$_temp0';
  }

  @override
  String homeFreezeFirst(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'À congeler maintenant : $names. Périment avant leur jour dans le menu',
      one: 'À congeler maintenant : $names. Périme avant son jour dans le menu',
    );
    return '$_temp0';
  }

  @override
  String get homeFreezeFirstSub =>
      'Mets-le au congélateur et sors-le la veille';

  @override
  String get homeJoinName => 'Ton prénom';

  @override
  String get homeJoinNameNeeded =>
      'Dis-nous ton prénom pour que ta maison sache qui tu es';

  @override
  String get cmTimeUp => 'Temps écoulé';

  @override
  String get cmResume => 'Continuer la recette';

  @override
  String get cmLateAlarm => 'Téléphone verrouillé, il peut sonner en retard.';

  @override
  String get cmAllow => 'Autoriser';

  @override
  String get cmLess => 'Moins de temps';

  @override
  String get cmMore => 'Plus de temps';

  @override
  String voiceLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Il reste $minutes minutes',
      one: 'Il reste 1 minute',
    );
    return '$_temp0.';
  }

  @override
  String get cmNextShort => 'Suivant';

  @override
  String cmSetTimer(int minutes) {
    return 'Lancer $minutes min';
  }

  @override
  String get homeCookedDone => 'Déjà préparé';

  @override
  String get pcPlanDeducted =>
      'Le plan l’a déjà retiré de À la maison à l’heure du repas.';

  @override
  String get fsTasks => 'Ajoute les tâches de la maison';

  @override
  String get fsTasksSub =>
      'Commence par les habituelles et retire celles que vous ne faites pas.';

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
