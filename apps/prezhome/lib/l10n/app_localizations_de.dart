// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String avTitle(String name) {
    return 'Bild für $name wählen';
  }

  @override
  String get avPick => 'Bild';

  @override
  String get avSub => 'Erscheint bei Aufgaben, Aufteilung und Punktestand';

  @override
  String get avUseInitial => 'Initiale';

  @override
  String avChange(String name) {
    return 'Bild von $name ändern';
  }

  @override
  String tabLabel(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'inicio': 'Heute',
      'comidas': 'Essen',
      'compra': 'Einkauf',
      'despensa': 'Vorrat',
      'tareas': 'Zuhause',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get country => 'Land';

  @override
  String get countryHint => 'Währung, Supermärkte und Richtpreise';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get back => 'Zurück';

  @override
  String get oneMoment => 'Einen Moment…';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get loginAccountCreated => 'Konto erstellt. Willkommen bei PrezHome';

  @override
  String get loginConfirmEmailSent =>
      'Wir haben dir eine E-Mail zur Bestätigung deines Kontos geschickt. Öffne sie auf diesem Handy, dann bist du angemeldet.';

  @override
  String get loginAuthError => 'Anmeldefehler';

  @override
  String loginProviderError(String provider) {
    return 'Anmeldung mit $provider fehlgeschlagen';
  }

  @override
  String get loginResetNeedsEmail =>
      'Gib zuerst deine E-Mail ein, dann schicke ich dir einen Link zum Zurücksetzen des Passworts.';

  @override
  String get loginResetSent =>
      'Ich habe dir eine E-Mail zum Zurücksetzen des Passworts geschickt.';

  @override
  String get loginResetError => 'E-Mail konnte nicht gesendet werden';

  @override
  String get loginWelcomeBack => 'Willkommen zurück';

  @override
  String get loginCreateAccount => 'Erstelle dein Konto';

  @override
  String get loginTagline => 'PrezHome, dein Zuhause organisiert';

  @override
  String loginContinueWith(String provider) {
    return 'Weiter mit $provider';
  }

  @override
  String get loginOrEmail => 'oder mit deiner E-Mail';

  @override
  String get loginEmail => 'E-Mail';

  @override
  String get loginEmailInvalid => 'Gib eine gültige E-Mail ein';

  @override
  String get loginPassword => 'Passwort';

  @override
  String get loginShowPassword => 'Passwort anzeigen';

  @override
  String get loginHidePassword => 'Passwort verbergen';

  @override
  String get loginPasswordShort => 'Mindestens 6 Zeichen';

  @override
  String get loginForgot => 'Passwort vergessen?';

  @override
  String get loginSignIn => 'Anmelden';

  @override
  String get loginSignUp => 'Registrieren';

  @override
  String get loginNoAccount => 'Kein Konto? Registrieren';

  @override
  String get loginHaveAccount => 'Schon ein Konto? Anmelden';

  @override
  String get homeCodeFormat =>
      'Der Code hat 8 Buchstaben und Ziffern (zum Beispiel ABCD-EFGH).';

  @override
  String get homeSetupError => 'Zuhause konnte nicht eingerichtet werden';

  @override
  String get homeLastStep => 'Letzter Schritt: dein Zuhause';

  @override
  String get homeCreateHint =>
      'Erstelle es jetzt und lade später unter Heute ein, wer mit dir wohnt.';

  @override
  String get homeCreate => 'Mein Zuhause erstellen';

  @override
  String get homeInvited => 'Ich wurde in ein Zuhause eingeladen';

  @override
  String get homeInviteCode => 'Einladungscode';

  @override
  String get homeJoin => 'Einem Zuhause beitreten';

  @override
  String get sessionLoadError => 'Dein Profil konnte nicht geladen werden.';

  @override
  String get onbSectionHome => 'Dein Zuhause';

  @override
  String get onbPeopleTitle => 'Wer wohnt bei euch?';

  @override
  String get onbPeopleHint =>
      'Auch wer die App nicht nutzt. Daraus ergeben sich Portionen, Aufgaben und der Kinderbereich.';

  @override
  String get onbSectionGoals => 'Was dich beschäftigt';

  @override
  String get onbGoalsTitle => 'Was möchtest du aus dem Kopf haben?';

  @override
  String get onbGoalsHint =>
      'Wähle so viel du willst. Der Rest bleibt verborgen.';

  @override
  String get onbPickOne => 'Wähle mindestens eins';

  @override
  String onbContinueCount(int count) {
    return 'Weiter ($count)';
  }

  @override
  String get onbSectionKitchen => 'In der Küche';

  @override
  String get onbCookingTitle => 'Wie kocht ihr?';

  @override
  String get onbCookingHint =>
      'So wissen wir, ob wir Vorkochen und Gefrierfach planen.';

  @override
  String get onbSectionShopping => 'Einkauf';

  @override
  String get onbShopTitle => 'Wo kaufst du ein?';

  @override
  String get onbShopHint =>
      'Der erste wird dein Hauptsupermarkt: Dort suchen wir die Produkte deiner Einkaufsliste.';

  @override
  String get onbSkipSeeHome => 'Überspringen und mein Zuhause ansehen';

  @override
  String get onbSeeHome => 'Mein Zuhause ansehen';

  @override
  String get onbSlogan => 'Ein Zuhause in Ordnung, ein ruhiger Kopf.';

  @override
  String get onbStart => 'Los geht\'s';

  @override
  String get onbHaveAccount => 'Ich habe schon ein Konto';

  @override
  String get onbOneLess => 'Eine weniger';

  @override
  String get onbOneMore => 'Eine mehr';

  @override
  String onbPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen',
      one: 'Nur ich',
    );
    return '$_temp0';
  }

  @override
  String get onbProfileBadge => 'Dein Haushaltsprofil';

  @override
  String onbProfileName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo': 'Solo',
      'duo': 'Das Duo',
      'tribu': 'Der Clan',
      'other': 'Die Familie',
    });
    return '$_temp0';
  }

  @override
  String onbProfileDescription(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo':
          'Das ganze Zuhause hängt an dir. PrezHome merkt sich, was da ist, was abläuft und was ansteht, damit du es nicht musst.',
      'duo':
          'Zwei Personen, ein Zuhause. PrezHome verteilt die Last sichtbar, damit niemand alles im Kopf behalten muss.',
      'familia':
          'Jede und jeder mit eigenen Zeiten, Vorlieben und Aufgaben. PrezHome plant Essen, Einkauf und Aufgaben mit Blick auf alle und erinnert jeden an seinen Teil.',
      'other':
          'Viele Münder und vieles gleichzeitig. PrezHome plant Essen, Einkauf und Aufgaben für alle und erinnert jeden an seinen Teil.',
    });
    return '$_temp0';
  }

  @override
  String get onbLoadToday => 'Mentale Last heute';

  @override
  String get onbLoadWithApp => 'Mit PrezHome';

  @override
  String onbLoad(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'hoch',
      'medium': 'mittel',
      'other': 'gering',
    });
    return '$_temp0';
  }

  @override
  String get onbCreateAccount => 'Mein Konto erstellen';

  @override
  String onbFeature(String f) {
    String _temp0 = intl.Intl.selectLogic(f, {
      'compra': 'Einkaufsliste',
      'comidas': 'Was wir essen',
      'despensa': 'Vorrat und Ablaufdaten',
      'tareas': 'Haus und Aufgaben',
      'other': 'Haushaltsausgaben',
    });
    return '$_temp0';
  }

  @override
  String goalLabel(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Was wir essen',
      'compra': 'Einkauf',
      'despensa': 'Was zu Hause ist',
      'tareas': 'Hausarbeit',
      'lote': 'Vorkochen',
      'other': 'Haushaltsausgaben',
    });
    return '$_temp0';
  }

  @override
  String goalHint(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Essensplan und Rezepte',
      'compra': 'Eine Liste, die sich selbst schreibt',
      'despensa': 'Vorrat, Kühlschrank und Ablaufdaten',
      'tareas': 'Faire Aufteilung und Erinnerungen',
      'lote': 'Dosen und Gefrierfach im Griff',
      'other': 'Budget und Kassenbons',
    });
    return '$_temp0';
  }

  @override
  String cookingLabel(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Jeden Tag',
      'lote': 'Vorkochen',
      'mixto': 'Ein bisschen von beidem',
      'other': 'Fast nie',
    });
    return '$_temp0';
  }

  @override
  String cookingHint(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Ich koche spontan',
      'lote': 'Ich koche für mehrere Tage vor',
      'mixto': 'An manchen Tagen vorgekocht',
      'other': 'Ich esse auswärts oder etwas Schnelles',
    });
    return '$_temp0';
  }

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Guten Morgen',
      'afternoon': 'Guten Tag',
      'other': 'Guten Abend',
    });
    return '$_temp0';
  }

  @override
  String get homeCustomize => 'Heute anpassen';

  @override
  String get homeYourData => 'Deine Daten';

  @override
  String get homeYourHome => 'Dein Zuhause';

  @override
  String homeTodayTag(String meal) {
    return 'Heute · $meal';
  }

  @override
  String mealType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Frühstück',
      'lunch': 'Mittagessen',
      'snack': 'Snack',
      'dinner': 'Abendessen',
      'dessert': 'Dessert',
      'drink': 'Getränk',
      'other': 'Mahlzeit',
    });
    return '$_temp0';
  }

  @override
  String get homeEatingOut => 'Auswärts';

  @override
  String get homeWhatToEat => 'Was essen wir heute?';

  @override
  String get homeNothingPlanned => 'Für heute ist noch nichts geplant.';

  @override
  String get homePlan => 'Planen';

  @override
  String get homeWithWhatIHave => 'Mit dem, was da ist';

  @override
  String get homeExpiring => 'Läuft ab';

  @override
  String homeTasksToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aufgaben heute',
      one: 'Aufgabe heute',
    );
    return '$_temp0';
  }

  @override
  String get homeInShopping => 'Auf der Liste';

  @override
  String get homeShortcuts => 'Schnellzugriffe';

  @override
  String get homeForToday => 'Für heute';

  @override
  String get homeSeeAll => 'Alle ansehen';

  @override
  String get homeYourDay => 'Dein Tag';

  @override
  String get homeNextUp => 'Als Nächstes';

  @override
  String get homeNextDone => 'Erledigt';

  @override
  String get homeNextLater => 'Später';

  @override
  String get homeNextOpen => 'Öffnen';

  @override
  String homeDefrost(String names) {
    return 'Aus dem Gefrierfach nehmen: $names';
  }

  @override
  String homeExpiringLine(String names) {
    return 'Läuft bald ab: $names';
  }

  @override
  String homeExpiredLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abgelaufene Produkte',
      one: '1 abgelaufenes Produkt',
    );
    return '$_temp0';
  }

  @override
  String homeExpiredShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abgelaufen',
      one: '1 abgelaufen',
    );
    return '$_temp0';
  }

  @override
  String homeMoreTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'und $count weitere Aufgaben',
      one: 'und 1 weitere Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String homeShoppingLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Produkte auf der Einkaufsliste',
      one: '1 Produkt auf der Einkaufsliste',
    );
    return '$_temp0';
  }

  @override
  String get homeAllDone => 'Zuhause ist alles erledigt';

  @override
  String get homeAllDoneSub => 'Für heute steht nichts mehr an.';

  @override
  String homePoints(int points) {
    return '$points Pkt.';
  }

  @override
  String homePointsSnack(int points) {
    return '+$points Punkte';
  }

  @override
  String get homeToday => 'Heute';

  @override
  String get homeTomorrow => 'Morgen';

  @override
  String get homeCaloriesTitle => 'Berechne dein Kalorienziel';

  @override
  String get homeCaloriesHint =>
      'Beantworte ein paar kurze Fragen und ich passe PrezHome an dich an.';

  @override
  String homeOf(String total) {
    return 'von $total';
  }

  @override
  String get homeCaloriesToday => 'Kalorien heute';

  @override
  String homeKcal(int kcal) {
    return '$kcal kcal';
  }

  @override
  String homeKcalLeft(int kcal) {
    return 'Noch $kcal kcal';
  }

  @override
  String homeKcalOver(int kcal) {
    return '$kcal kcal zu viel';
  }

  @override
  String get homeMonthSpend => 'Ausgaben diesen Monat';

  @override
  String homeMoneyLeft(String amount) {
    return 'Noch $amount';
  }

  @override
  String homeMoneyOver(String amount) {
    return '$amount über dem Budget';
  }

  @override
  String get save => 'Speichern';

  @override
  String get homeCardsSection => 'Karten (ziehen zum Sortieren)';

  @override
  String get homeQuickSection => 'Schnellaktionen';

  @override
  String get homeQuickHint => 'Wähle die Schnellzugriffe oben auf Heute.';

  @override
  String dashCard(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'meals': 'Essen heute',
      'calories': 'Kalorien heute',
      'tasks': 'Aufgaben',
      'other': 'Ausgaben diesen Monat',
    });
    return '$_temp0';
  }

  @override
  String quickAction(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'add_inventory': 'Zum Vorrat hinzufügen',
      'scan_ticket': 'Kassenbon scannen',
      'shopping': 'Einkaufsliste',
      'add_recipe': 'Neues Rezept',
      'meal_plan': 'Wochenplan',
      'other': 'Kalorientagebuch',
    });
    return '$_temp0';
  }

  @override
  String get shopPickStore => 'Supermarkt wählen';

  @override
  String get shopStoreModeOn => 'Ich bin im Laden';

  @override
  String get shopStoreModeOff => 'Ladenmodus beenden';

  @override
  String get shopAddFromPlan => 'Wochenplan hinzufügen';

  @override
  String get shopListOptions => 'Listenoptionen';

  @override
  String get shopAllInCart => 'Alles im Wagen';

  @override
  String shopPending(int pending, int done) {
    return '$pending zu kaufen · $done im Wagen';
  }

  @override
  String shopUnpriced(int count) {
    return ' · $count ohne Preis';
  }

  @override
  String get shopAddProduct => 'Produkt hinzufügen';

  @override
  String get shopSearchStore => 'Im Supermarkt suchen';

  @override
  String get shopAddDetailed => 'Mit Details hinzufügen';

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get less => 'Weniger';

  @override
  String get more => 'Mehr';

  @override
  String shopAdded(String name) {
    return '$name, hinzugefügt';
  }

  @override
  String shopAdd(String name) {
    return '$name hinzufügen';
  }

  @override
  String get shopLiveOffline =>
      'Gerade keine Live-Verbindung; wird beim Neuladen aktualisiert.';

  @override
  String get couldNotUpdate => 'Aktualisierung fehlgeschlagen';

  @override
  String shopSavedToPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Produkte zu Hause gespeichert',
      one: '1 Produkt zu Hause gespeichert',
    );
    return '$_temp0';
  }

  @override
  String get shopRemoveFromList => 'Von der Liste entfernen';

  @override
  String shopRemovedOne(String name) {
    return '\"$name\" entfernt';
  }

  @override
  String get couldNotChangePhoto => 'Foto konnte nicht geändert werden';

  @override
  String get shopAddToList => 'Zur Liste hinzufügen';

  @override
  String get shopTypeFood => 'Lebensmittel';

  @override
  String get shopTypeHome => 'Haushalt/Reinigung';

  @override
  String get name => 'Name';

  @override
  String get product => 'Produkt';

  @override
  String get quantity => 'Menge';

  @override
  String get unit => 'Einheit';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get add => 'Hinzufügen';

  @override
  String get nameEmpty => 'Der Name darf nicht leer sein.';

  @override
  String get couldNotAdd => 'Hinzufügen fehlgeschlagen';

  @override
  String get shopPlanAllAtHome => 'Du hast schon alles aus dem Plan zu Hause';

  @override
  String shopAddedFromPlan(int count) {
    return '$count Produkte aus dem Plan hinzugefügt';
  }

  @override
  String get shopListTitle => 'Einkaufsliste';

  @override
  String get shopMainList => 'Hauptliste';

  @override
  String get couldNotCreateList => 'Liste konnte nicht erstellt werden';

  @override
  String get shopRecipesUseStore =>
      'Die Produkte deiner Liste werden in diesem Supermarkt gesucht. Rezepte passen zu jedem.';

  @override
  String get shopStoreSaveError =>
      'Supermarkt konnte nicht gespeichert werden. Versuch es noch einmal.';

  @override
  String get shopGroupByAisle => 'Nach Gang gruppieren';

  @override
  String get shopGroupHint => 'Gemüse, Fleisch, Reinigung…';

  @override
  String get shopShowPhotos => 'Produktfotos anzeigen';

  @override
  String get shopShowIcons => 'Zeichnungen zeigen, wenn es kein Foto gibt';

  @override
  String get shopMyLists => 'Meine Listen';

  @override
  String get categories => 'Kategorien';

  @override
  String get shopFinish => 'Einkauf beenden';

  @override
  String shopFinishCount(int count) {
    return 'Einkauf beenden ($count)';
  }

  @override
  String get shopScanTicket => 'Kassenbon scannen';

  @override
  String get shopAllBought => 'Alles in den Wagen';

  @override
  String get shopToBuy => 'Zu kaufen';

  @override
  String get shopUsual => 'Das Übliche';

  @override
  String get shopInCart => 'Im Wagen';

  @override
  String shopRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Produkte entfernt',
      one: '1 Produkt entfernt',
    );
    return '$_temp0';
  }

  @override
  String get couldNotRemove => 'Entfernen fehlgeschlagen';

  @override
  String get undo => 'Rückgängig';

  @override
  String get couldNotUndo => 'Rückgängig machen fehlgeschlagen';

  @override
  String get shopToCart => 'In den Wagen';

  @override
  String get shopFromPlan => 'Aus dem Plan';

  @override
  String get shopCountIn => 'Zählen in';

  @override
  String get shopCountPack => 'Packungen vom Markt';

  @override
  String get shopCountPiece => 'Stück';

  @override
  String get shopCountWeight => 'Gewicht oder Volumen';

  @override
  String get shopPackNotFound =>
      'Packung dieses Produkts in deinem Markt nicht gefunden';

  @override
  String shopPackNeed(String need) {
    return 'für $need';
  }

  @override
  String get changePhoto => 'Foto ändern';

  @override
  String get shopEmptyTitle => 'Deine Liste ist leer';

  @override
  String get shopEmptyHint =>
      'Schreib oben, was du brauchst, oder übernimm den Plan.';

  @override
  String get shopFromPlanAction => 'Aus dem Plan';

  @override
  String get shopDoneTitle => 'Einkauf erledigt';

  @override
  String get shopDoneHint => 'Du hast alles von der Liste. Gut gemacht!';

  @override
  String panUsedInOne(String meal) {
    return 'Entfernt, was du für $meal verbraucht hast';
  }

  @override
  String panUsedInMany(int count) {
    return 'Entfernt, was du für $count geplante Mahlzeiten verbraucht hast';
  }

  @override
  String get view => 'Ansehen';

  @override
  String get couldNotDelete => 'Löschen fehlgeschlagen';

  @override
  String panNoLongerShop(String name) {
    return '$name erscheint nicht mehr im Einkauf.';
  }

  @override
  String panBackToShop(String name) {
    return '$name erscheint wieder im Einkauf.';
  }

  @override
  String panCouldNotMarkOut(String name) {
    return '$name konnte nicht als aufgebraucht markiert werden';
  }

  @override
  String panMarkedOut(String name) {
    return 'Ich habe $name als aufgebraucht markiert.';
  }

  @override
  String panOutNotAdded(String name) {
    return '$name ist aufgebraucht, aber ich konnte es nicht zum Einkauf hinzufügen';
  }

  @override
  String panAlreadyInList(String name) {
    return '$name steht schon auf deiner Einkaufsliste.';
  }

  @override
  String panAddedToShop(String name) {
    return 'Ich habe $name zum Einkauf hinzugefügt';
  }

  @override
  String get panAddManual => 'Manuell hinzufügen';

  @override
  String get panScanBarcode => 'Barcode scannen';

  @override
  String get panFreezeDish => 'Gekochtes Gericht in den Gefrierschrank';

  @override
  String get panFreezeDishHint => 'Wähle das Rezept und die Portionen';

  @override
  String get panSaveRecipeFirst => 'Speichere zuerst ein Rezept.';

  @override
  String get panWhichDish => 'Welches Gericht frierst du ein?';

  @override
  String get panHowManyServings => 'Wie viele Portionen frierst du ein?';

  @override
  String get panTitle => 'Vorrat und Kühlschrank';

  @override
  String get panAddTooltip => 'Zum Vorrat hinzufügen';

  @override
  String get panLoadError => 'Vorrat konnte nicht geladen werden';

  @override
  String get panEmptyTitle => 'Dein Vorrat ist leer';

  @override
  String get panEmptyHint =>
      'Füge hinzu, was du zu Hause hast, oder hake den Einkauf ab, dann landet es hier.';

  @override
  String get panAddProduct => 'Produkt hinzufügen';

  @override
  String get panWhatToCook => 'Was koche ich damit?';

  @override
  String panReviewTitle(int position, int total) {
    return 'Kurzer Check · $position von $total';
  }

  @override
  String panReviewAsk(String name) {
    return 'Noch gut: $name?';
  }

  @override
  String panReviewExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tagen',
      one: '1 Tag',
    );
    return 'Seit $_temp0 abgelaufen';
  }

  @override
  String get panReviewOk => 'Noch gut';

  @override
  String get panReviewUsed => 'Aufgebraucht';

  @override
  String get panReviewThrown => 'Weggeworfen';

  @override
  String get panExpiringHeader => 'Abgelaufen und bald ablaufend';

  @override
  String get panNothingHere => 'Hier ist nichts.';

  @override
  String kitchenZone(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'nevera': 'Kühlschrank',
      'congelador': 'Gefrierschrank',
      'despensa': 'Vorrat',
      'bebidas': 'Getränke',
      'especias': 'Gewürze',
      'limpieza': 'Reinigung',
      'hogar': 'Sonstiges',
      'other': '$zone',
    });
    return '$_temp0';
  }

  @override
  String get kitchenReview => 'Prüfen';

  @override
  String expiryGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'expired': 'Abgelaufen',
      'week': 'Diese Woche',
      'later': 'Später',
      'other': 'Ohne Datum',
    });
    return '$_temp0';
  }

  @override
  String panExpiredAgo(int days) {
    return 'Seit $days Tagen abgelaufen';
  }

  @override
  String get panExpiredYesterday => 'Gestern abgelaufen';

  @override
  String get panExpiresToday => 'Läuft heute ab';

  @override
  String get panExpiresTomorrow => 'Läuft morgen ab';

  @override
  String panExpiresIn(int days) {
    return 'Läuft in $days Tagen ab';
  }

  @override
  String panDays(int days) {
    return '$days Tage';
  }

  @override
  String get panNotBought => 'Wird nicht gekauft';

  @override
  String get panConsumed => 'Verbraucht';

  @override
  String get panToShopping => 'Zum Einkauf';

  @override
  String panCouldNotAddToShop(String name) {
    return '$name konnte nicht zum Einkauf hinzugefügt werden';
  }

  @override
  String panExpiredDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abgelaufene gelöscht',
      one: 'Abgelaufenes gelöscht',
    );
    return '$_temp0';
  }

  @override
  String get panMyKitchen => 'Meine Küche';

  @override
  String get panUsedHistory => 'Was verbraucht wurde';

  @override
  String get panNothingExpired => 'Nichts abgelaufen';

  @override
  String panDeleteExpired(int count) {
    return 'Abgelaufene löschen ($count)';
  }

  @override
  String panEmptyZone(String where) {
    return '$where leeren';
  }

  @override
  String panEmptyAsk(String where) {
    return '$where leeren?';
  }

  @override
  String panWillDelete(int count) {
    return '$count Produkte werden gelöscht.';
  }

  @override
  String get panEmpty => 'Leeren';

  @override
  String panDeleted(int count) {
    return '$count Produkte gelöscht';
  }

  @override
  String get edit => 'Bearbeiten';

  @override
  String get panShopAgain => 'Wieder zum Einkauf hinzufügen';

  @override
  String get panDontShop => 'Nicht zum Einkauf hinzufügen';

  @override
  String get panStapleHint => 'Für Grundlagen, die du immer hast';

  @override
  String get panWillAddToShop => 'Ich setze es auf den Einkauf';

  @override
  String get delete => 'Löschen';

  @override
  String panDeleteAsk(String name) {
    return '$name löschen?';
  }

  @override
  String panConsumedOn(String name, String day) {
    return '$name, verbraucht $day';
  }

  @override
  String get todayLower => 'heute';

  @override
  String get yesterdayLower => 'gestern';

  @override
  String panOnDate(int day, int month) {
    return 'am $day.$month.';
  }

  @override
  String get panWhen => 'Wann?';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String get panOtherDay => 'Anderer Tag';

  @override
  String get panWhichDay => 'Welcher Tag?';

  @override
  String get panHowMany => 'Wie viele?';

  @override
  String panAll(String qty) {
    return 'Alles ($qty)';
  }

  @override
  String get couldNotLoad => 'Laden fehlgeschlagen';

  @override
  String get panNothingYet => 'Noch nichts.';

  @override
  String get panWhenCooking => 'Beim Kochen';

  @override
  String get planHowLong => 'Für wie lange?';

  @override
  String get thisWeek => 'Diese Woche';

  @override
  String planWeeks(int count) {
    return '$count Wochen';
  }

  @override
  String get planMonth4 => 'Ein Monat (4 Wochen)';

  @override
  String get planPickDates => 'Daten wählen';

  @override
  String get planDates => 'Plandaten';

  @override
  String get planMaxTwoMonths => 'Höchstens zwei Monate auf einmal.';

  @override
  String planCostEstimate(String amount) {
    return 'Dieser Plan kostet dich etwa $amount an Zutaten.';
  }

  @override
  String get planReadyAllHome => 'Plan fertig. Du hast schon alles zu Hause';

  @override
  String planListReady(int count) {
    return 'Plan fertig. Einkaufsliste mit $count Produkten';
  }

  @override
  String get planBackInPlan => 'Ist wieder im Plan';

  @override
  String planEntryTitle(String meal, String recipe) {
    return '$meal · $recipe';
  }

  @override
  String get planNoRecipe => 'Kein Rezept';

  @override
  String get planChangeRecipe => 'Rezept ändern';

  @override
  String get planWhoEats => 'Wer isst mit';

  @override
  String get planMarkHome => 'Als zu Hause markieren';

  @override
  String get planMarkOut => 'Als auswärts markieren';

  @override
  String get planStopRepeat => 'Nicht mehr wiederholen';

  @override
  String get planStopRepeatHint => 'Entfernt die nächsten Male';

  @override
  String get planRepeat => 'Wiederholen';

  @override
  String get planRepeatHint => 'Täglich, wöchentlich… oder für immer';

  @override
  String get planRemove => 'Aus dem Plan entfernen';

  @override
  String planRepeatTitle(String meal) {
    return '$meal wiederholen';
  }

  @override
  String get planHowOften => 'Wie oft?';

  @override
  String planEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Alle $days Tage',
      one: 'Jeden Tag',
    );
    return '$_temp0';
  }

  @override
  String planEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Alle $weeks Wochen',
      one: 'Jede Woche',
    );
    return '$_temp0';
  }

  @override
  String get planUntilWhen => 'Bis wann?';

  @override
  String get planForever => 'Für immer';

  @override
  String planMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '1 Monat',
    );
    return '$_temp0';
  }

  @override
  String get planRepeatDone =>
      'Erledigt. Du siehst es in den nächsten Wochen im Plan; hat ein Tag schon etwas anderes, bleibt es.';

  @override
  String get planWhoAtHome => 'Wer isst zu Hause?';

  @override
  String get planCalendarPermission =>
      'Erlaube den Kalenderzugriff in den Handy-Einstellungen';

  @override
  String get planInFast => 'Fällt in die Fastenzeit';

  @override
  String get planSettings => 'Planeinstellungen';

  @override
  String get planBatchCook => 'Ich koche vor';

  @override
  String get planBatchCookHint => 'Einkaufstag, Kochtag und Dosen';

  @override
  String get planAddDish => 'Weiteres Gericht hinzufügen';

  @override
  String get planAutoDessert => 'Automatischer Nachtisch';

  @override
  String get planAutoDessertHint =>
      'Der Plan fügt diesen Mahlzeiten einen Nachtisch hinzu';

  @override
  String get planBoughtReady => 'Fertig gekauft';

  @override
  String get planBoughtReadyHint =>
      'Ein Fertiggericht aus dem Supermarkt, ohne Kochen';

  @override
  String get planYourReady => 'Deine Fertiggerichte';

  @override
  String get planReadySearch => 'Im Supermarkt suchen';

  @override
  String get planReadyEmpty =>
      'Du hast noch keine bewährten Fertiggerichte. Such sie im Supermarkt-Katalog.';

  @override
  String get planReadyMain => 'Gericht';

  @override
  String get planReadyDessert => 'Nachtisch';

  @override
  String get planReadyKcal => 'Kalorien pro Portion (optional)';

  @override
  String get planReadyRemove => 'Aus deinen Fertiggerichten entfernen';

  @override
  String get planTimes => 'Uhrzeiten';

  @override
  String get planFasting => 'Intervallfasten';

  @override
  String get no => 'Nein';

  @override
  String planEatWindow(String from, String to) {
    return 'Du isst von $from bis $to. Verschiebt sich mit der Abendessenszeit.';
  }

  @override
  String get planCalendar => 'Kalender';

  @override
  String get planToCalendar => 'In den Kalender übernehmen';

  @override
  String get planCalendarLinked => 'Kalender verbunden';

  @override
  String get planCalendarHint =>
      'Mahlzeiten und Aufgaben mit Uhrzeit, im Google Kalender';

  @override
  String get planCalendarUpdates => 'Wird beim Öffnen des Plans aktualisiert';

  @override
  String get remove => 'Entfernen';

  @override
  String get planPickRecipe => 'Wähle ein Rezept';

  @override
  String get planDayFull => 'Dieser Tag hat schon alle Mahlzeiten.';

  @override
  String get planWhichMeal => 'Welche Mahlzeit fügst du hinzu?';

  @override
  String get planTitle => 'Wochenplan';

  @override
  String get planNoHome => 'Du gehörst zu keinem Haushalt.';

  @override
  String get planMake => 'Plan erstellen';

  @override
  String get planRemake => 'Plan neu erstellen';

  @override
  String get planNeedRecipes => 'Füge zuerst ein paar Rezepte hinzu';

  @override
  String get planNeedRecipesHint =>
      'Der Planer verteilt deine Rezepte über die Woche. Speichere ein paar unter Rezepte oder starte mit Hausmannskost, dann plane ich Woche und Einkauf.';

  @override
  String get planPrevWeek => 'Vorherige Woche';

  @override
  String get planNextWeekLabel => 'Nächste Woche';

  @override
  String get planLastWeek => 'Letzte Woche';

  @override
  String get planWeek => 'Woche';

  @override
  String get planBackToToday => 'Zurück zu heute';

  @override
  String get planNextWeek => 'Nächste Woche';

  @override
  String get planDay => 'Tag';

  @override
  String get planMonthCalendar => 'Monatskalender';

  @override
  String get planNoPlanYet => 'Noch kein Plan für diese Woche.';

  @override
  String get recipe => 'Rezept';

  @override
  String get planCookMode => 'Kochmodus';

  @override
  String get planCookWeek => 'Koch die ganze Woche auf einmal';

  @override
  String get planBatch => 'Vorkochen';

  @override
  String planCookDays(int days, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Kochtage',
      one: '1 Kochtag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: '$recipes Rezepte',
      one: '1 Rezept',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get planBatchEmpty =>
      'Sobald der Plan steht, sage ich dir, wann du einkaufst, wann du kochst und was in den Kühlschrank oder Gefrierschrank kommt.';

  @override
  String get planCookedToFreezer => 'Gekocht · in den Gefrierschrank';

  @override
  String planFrozen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gerichte im Gefrierschrank gespeichert.',
      one: 'Mit Foto im Gefrierschrank gespeichert.',
    );
    return '$_temp0';
  }

  @override
  String get planEnergyLow => 'Wenig';

  @override
  String get planEnergyNormal => 'Normal';

  @override
  String get planEnergyHigh => 'Viel';

  @override
  String get planEnergyHint =>
      'Mit „wenig“ wählt der Plan schnelle Rezepte und nutzt Gefrierfach und deine Fertiggerichte.';

  @override
  String get planHowMuchCook => 'Wie viel kochen';

  @override
  String planServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Portionen',
      one: '1 Portion',
    );
    return '$_temp0';
  }

  @override
  String get close => 'Schließen';

  @override
  String get planSearchRecipe => 'Rezept suchen...';

  @override
  String get planNoMatch => 'Keine passenden Rezepte.';

  @override
  String get diaDeleteError => 'Mahlzeit konnte nicht gelöscht werden.';

  @override
  String get diaManual => 'Manuell';

  @override
  String get diaManualHint => 'Gib Name und Kalorien ein';

  @override
  String get diaFromRecipe => 'Aus einem Rezept';

  @override
  String get diaFromRecipeHint => 'Trag eines deiner Rezepte als Mahlzeit ein';

  @override
  String get diaWithPhoto => 'Mit einem Foto';

  @override
  String get diaWithPhotoHint =>
      'Fotografiere das Gericht und wir berechnen die Kalorien';

  @override
  String get diaAddManual => 'Manuell hinzufügen';

  @override
  String get diaKcalField => 'Kalorien (kcal)';

  @override
  String get diaMealTypeOptional => 'Mahlzeit (optional)';

  @override
  String get diaNoType => 'Ohne Typ';

  @override
  String get diaProteinG => 'Eiweiß (g)';

  @override
  String get diaCarbsG => 'Kohlenhydrate (g)';

  @override
  String get diaFatG => 'Fett (g)';

  @override
  String get diaNeedNameKcal =>
      'Gib mindestens einen Namen und die Kalorien ein.';

  @override
  String get diaSaveError => 'Mahlzeit konnte nicht gespeichert werden.';

  @override
  String get diaRecipesLoadError => 'Rezepte konnten nicht geladen werden.';

  @override
  String get diaNoRecipes => 'Du hast noch keine Rezepte zum Eintragen.';

  @override
  String diaKcalPerServing(int kcal) {
    return '$kcal kcal pro Portion';
  }

  @override
  String get diaNoKcal => 'Keine Kalorien eingetragen';

  @override
  String get diaServings => 'Portionen';

  @override
  String get diaServingsError => 'Gib eine Portionenzahl über 0 ein.';

  @override
  String get diaLog => 'Eintragen';

  @override
  String get diaRecipeLogError => 'Rezept konnte nicht eingetragen werden.';

  @override
  String get diaTitle => 'Mein Tagebuch';

  @override
  String get diaAddMeal => 'Mahlzeit hinzufügen';

  @override
  String get previous => 'Zurück';

  @override
  String get next => 'Weiter';

  @override
  String get diaDayCalories => 'Kalorien des Tages';

  @override
  String diaOfTarget(int kcal) {
    return 'von $kcal kcal';
  }

  @override
  String get diaNoTarget =>
      'Vervollständige dein Profil, um ein tägliches Kalorienziel festzulegen und zu sehen, wie viel dir bleibt.';

  @override
  String get diaCompleteProfile => 'Mein Profil vervollständigen';

  @override
  String get diaOthers => 'Andere';

  @override
  String get diaMeal => 'Mahlzeit';

  @override
  String get diaLast7 => 'Deine letzten 7 Tage';

  @override
  String diaTargetPerDay(int kcal) {
    return 'Ziel: $kcal kcal pro Tag';
  }

  @override
  String get diaTarget => 'Ziel';

  @override
  String get diaTodaySplit => 'Heutige Verteilung';

  @override
  String get diaNoMacros => 'Heute noch keine Makros eingetragen.';

  @override
  String get diaProtein => 'Eiweiß';

  @override
  String get diaCarbs => 'Kohlenhydrate';

  @override
  String get diaFat => 'Fett';

  @override
  String get diaAteThePlan => 'Hast du gegessen, was geplant war?';

  @override
  String diaAskLine(String day, String meal, String name, int kcal) {
    return '$day, $meal: $name · $kcal kcal';
  }

  @override
  String get yes => 'Ja';

  @override
  String get diaAnswerError => 'Antwort konnte nicht gespeichert werden.';

  @override
  String get diaAskFirst => 'Frag mich, bevor der Plan eingetragen wird';

  @override
  String get diaAskOn =>
      'Wir fragen, ob du jede geplante Mahlzeit gegessen hast.';

  @override
  String get diaAskOff =>
      'Geplante Mahlzeiten werden nach ihrer Uhrzeit automatisch eingetragen.';

  @override
  String get diaSettingError => 'Einstellung konnte nicht gespeichert werden.';

  @override
  String get diaEmpty =>
      'Für diesen Tag hast du noch nichts eingetragen.\nFüge deine erste Mahlzeit hinzu.';

  @override
  String get diaKcalLeft => 'kcal hast du heute noch';

  @override
  String get diaKcalLeftPast => 'kcal waren übrig';

  @override
  String get diaKcalOver => 'kcal zu viel';

  @override
  String get diaKcalLogged => 'kcal eingetragen';

  @override
  String get diaKcalAverage => 'kcal im Schnitt pro Tag';

  @override
  String get diaEatenToday => 'Heute gegessen';

  @override
  String get diaUsual => 'Wie immer';

  @override
  String get diaFewer => 'Weniger Portionen';

  @override
  String get diaMore => 'Mehr Portionen';

  @override
  String get diaLogMeal => 'Essen eintragen';

  @override
  String diaLogged(String name) {
    return 'Eingetragen: $name';
  }

  @override
  String get diaMacrosAverage => 'Im Schnitt pro Tag';

  @override
  String get recUnfavorite => 'Aus Favoriten entfernen';

  @override
  String get recFavorite => 'Als Favorit markieren';

  @override
  String get recDelete => 'Rezept löschen';

  @override
  String get recDeleteAsk => 'Rezept löschen?';

  @override
  String recRemoveAsk(String name) {
    return '\"$name\" und seine Zutaten werden gelöscht.';
  }

  @override
  String recDeleted(String name) {
    return '\"$name\" gelöscht.';
  }

  @override
  String get recTitle => 'Rezepte';

  @override
  String get recNew => 'Neues Rezept';

  @override
  String get recLoadError => 'Ich konnte die Rezepte nicht laden';

  @override
  String get recEmptyTitle => 'Noch keine Rezepte';

  @override
  String get recEmptyHint =>
      'Erstelle das erste oder hol dir Ideen mit dem, was du hast.';

  @override
  String get recIdeas => 'Ideen mit dem, was ich habe';

  @override
  String get recNoResults => 'Keine Ergebnisse';

  @override
  String recCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte',
      one: '1 Rezept',
    );
    return '$_temp0';
  }

  @override
  String get recWhatToCook => 'Was koche ich mit dem, was ich habe?';

  @override
  String get recPantryIdeas => 'Ideen mit dem, was in deinem Vorrat ist';

  @override
  String get recAll => 'Alle';

  @override
  String get recFavorites => 'Favoriten';

  @override
  String get recReadyNow => 'Jetzt kochbar';

  @override
  String get recHaveAll => 'Alles da';

  @override
  String get recMissingOne => '1 fehlt';

  @override
  String get recOther => 'Weitere';

  @override
  String recSeeAll(int count) {
    return 'Alle $count ansehen';
  }

  @override
  String get recNoFilter =>
      'Keine Rezepte mit diesem Filter.\nVersuch eine andere Kategorie.';

  @override
  String get clear => 'Löschen';

  @override
  String recNoMatch(String query) {
    return 'Keine Rezepte passen zu\n\"$query\".';
  }

  @override
  String get rdPhoto => 'Rezeptfoto';

  @override
  String get rdAutoPhoto => 'Automatisch ein anderes Foto suchen';

  @override
  String get rdAutoPhotoHint => 'Sucht ein neues Bild nach dem Namen';

  @override
  String get rdGallery => 'Aus der Galerie wählen';

  @override
  String get rdAiPhoto => 'Gerichtfoto erstellen';

  @override
  String get rdAiPhotoHint =>
      'Erstellt ein neues Foto des Gerichts. Verbraucht 1 Foto dieses Monats';

  @override
  String get rdAiPhotoWorking => 'Foto des Gerichts wird erstellt…';

  @override
  String get rdAiPhotoError => 'Das Foto konnte nicht erstellt werden';

  @override
  String get rdNoBetterPhoto => 'Ich habe vorerst kein besseres Foto gefunden';

  @override
  String get rdRemovePhoto => 'Foto entfernen';

  @override
  String get rdRemovePhotoHint =>
      'Stattdessen wird die Zeichnung des Gerichts gezeigt';

  @override
  String get rdUploadError => 'Foto konnte nicht hochgeladen werden';

  @override
  String rdShareText(String title, String code) {
    return 'Hier ist mein Rezept für $title in PrezHome. Geh in der App zu Rezepte, tippe auf Rezept hinzufügen und dann Mit einem Code: $code';
  }

  @override
  String get rdSavedFreezer => 'Im Gefrierschrank gespeichert.';

  @override
  String get couldNotSave => 'Speichern fehlgeschlagen';

  @override
  String get rdVideoError => 'Videolink konnte nicht geöffnet werden';

  @override
  String get rdWatchVideo => 'Video ansehen';

  @override
  String get share => 'Teilen';

  @override
  String get rdEdit => 'Rezept bearbeiten';

  @override
  String get rdMinutes => 'Minuten';

  @override
  String get rdKcalServing => 'Kcal/Portion';

  @override
  String get rdPerServingShort => 'pro Portion';

  @override
  String rdServingWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Portionen',
      one: 'Portion',
    );
    return '$_temp0';
  }

  @override
  String get rdFreezable => 'Einfrierbar';

  @override
  String get rdIngredients => 'Zutaten';

  @override
  String get rdStepsWord => 'Schritte';

  @override
  String rdSteps(int count) {
    return 'Schritte ($count)';
  }

  @override
  String get rdNutrition => 'Nährwerte';

  @override
  String get rdNoIngredients => 'Keine Zutaten eingetragen.';

  @override
  String rdOriginal(String servings) {
    return 'Originalrezept: $servings';
  }

  @override
  String rdForHome(String servings) {
    return 'Für deinen Haushalt heute: $servings';
  }

  @override
  String get rdHaveAll => 'Du hast alles zu Hause';

  @override
  String rdHaveSome(int have, int total) {
    return 'Du hast $have von $total zu Hause';
  }

  @override
  String rdMissing(int count) {
    return '$count fehlen';
  }

  @override
  String get rdCook => 'Kochen';

  @override
  String rdAddNToShop(int count) {
    return '$count auf die Einkaufsliste';
  }

  @override
  String get rdAtHome => 'Zu Hause';

  @override
  String get rdLacking => 'Fehlt';

  @override
  String get rdNoSteps =>
      'Dieses Rezept hat keine Schritte. Du kannst sie beim Bearbeiten hinzufügen.';

  @override
  String get rdPerServingTitle => 'Pro Portion';

  @override
  String get rdNoNutrition => 'Keine Nährwertangaben.';

  @override
  String rdPerServing(String amount) {
    return '$amount pro Portion';
  }

  @override
  String rdTotal(String amount) {
    return '≈ $amount insgesamt';
  }

  @override
  String get rdApproxCost =>
      'Ungefähre Kosten. Scanne Kassenbons, um sie mit deinen echten Preisen zu verfeinern.';

  @override
  String get rdStartCooking => 'Mit dem Kochen beginnen';

  @override
  String rdAddedMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Produkte zum Einkauf hinzugefügt',
      one: 'Zur Einkaufsliste hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get rdNeedProfile =>
      'Vervollständige ein Ernährungsprofil, um zu sehen, wie viele Gramm und Kalorien jede Person bekommt.';

  @override
  String get rdMember => 'Mitglied';

  @override
  String get rdAdjustSplit =>
      'Passe die Kalorienverteilung pro Mahlzeit im Profil für diese Rezeptart an.';

  @override
  String get rdByProfile => 'Nach dem Profil jeder Person';

  @override
  String get rdByProfileHint =>
      'Menge und Kalorien pro Person für diese Mahlzeit.';

  @override
  String get arWriteName => 'Gib den Namen ein';

  @override
  String get arWriteNameHint =>
      'Gib den Namen ein oder füge ein ganzes Rezept ein…';

  @override
  String get arGenerate => 'Erstellen';

  @override
  String get arFilled => 'Rezept ausgefüllt. Prüfe es vor dem Speichern.';

  @override
  String get arFillError => 'Rezept konnte nicht vervollständigt werden';

  @override
  String get arImport => 'Rezept importieren';

  @override
  String get arPasteRecipe => 'Rezept einfügen';

  @override
  String get arOpenPost => 'Beitrag öffnen';

  @override
  String get arInstaHint =>
      'Instagram lässt diesen Beitrag nicht auslesen. Öffne ihn, kopiere die Beschreibung und komm zurück: Sie wird eingefügt.';

  @override
  String get arImportHint =>
      'Füge den Link von TikTok, YouTube oder einer Website oder den Rezepttext ein. Bei Instagram kopiere die Beschreibung des Beitrags und füge sie hier ein.';

  @override
  String get arLinkOrText => 'Rezeptlink oder -text';

  @override
  String get arRecipeText => 'Rezepttext';

  @override
  String get paste => 'Einfügen';

  @override
  String get arImportBtn => 'Importieren';

  @override
  String get arNeedLink =>
      'Füge einen Link oder den vollständigen Rezepttext ein.';

  @override
  String get arImported => 'Rezept importiert. Prüfe es vor dem Speichern.';

  @override
  String get arImportLinkError =>
      'Ich konnte das Rezept von diesem Link nicht importieren';

  @override
  String get arImportError => 'Import fehlgeschlagen';

  @override
  String get arPickMealType => 'Wähle mindestens eine Mahlzeit.';

  @override
  String get arVideoNotUrl =>
      'Der Videolink sieht nicht wie eine URL aus, wir speichern ihn trotzdem.';

  @override
  String get arRecalculated =>
      'Kalorien und Makros aus den Zutaten neu berechnet.';

  @override
  String arPhotoFailed(String error) {
    return 'Rezept gespeichert, aber das Foto konnte nicht hochgeladen werden: $error';
  }

  @override
  String get arSaveError => 'Fehler beim Speichern';

  @override
  String get arReadingVideo => 'Rezept wird aus dem Video gelesen…';

  @override
  String get arCompleting => 'Rezept wird vervollständigt…';

  @override
  String get arAddPhoto => 'Foto hinzufügen (optional)';

  @override
  String get arTitleField => 'Titel';

  @override
  String get arTitleRequired => 'Gib ihm einen Titel';

  @override
  String get arDescription => 'Beschreibung (optional)';

  @override
  String get arVideoLink => 'Videolink (optional)';

  @override
  String get arMealTypes => 'Mahlzeit (mehrere möglich)';

  @override
  String get arAuto => 'Auto';

  @override
  String get arServingsHelper => 'Für wie viele';

  @override
  String get arGramsServing => 'Gramm / Portion';

  @override
  String get arNutritionTitle => 'Nährwerte (pro Portion)';

  @override
  String get arCooking => 'Kochen';

  @override
  String get arPrepMin => 'Vorbereitung (Min.)';

  @override
  String get arCookMin => 'Garzeit (Min.)';

  @override
  String get arAppliance => 'Hauptgerät';

  @override
  String get arFreezable => 'Einfrierbar';

  @override
  String get arAddIngredient => 'Zutat hinzufügen';

  @override
  String get arStepsTitle => 'Zubereitungsschritte';

  @override
  String get arStepsHint => 'Schreib die Schritte, einen pro Zeile…';

  @override
  String get arSaveChanges => 'Änderungen speichern';

  @override
  String get arSaveRecipe => 'Rezept speichern';

  @override
  String get arIngredient => 'Zutat';

  @override
  String get tskWhoDid => 'Wer hat die Aufgabe erledigt?';

  @override
  String get tskTheHome => 'den Haushalt';

  @override
  String tskPointsFor(int points, String who) {
    return '+$points Punkte für $who';
  }

  @override
  String tskPointsForPantry(int points, String who, int count) {
    return '+$points Punkte für $who. $count Produkte in den Vorrat';
  }

  @override
  String tskYou(String name) {
    return '$name (du)';
  }

  @override
  String get tskThisMember => 'dieses Mitglied';

  @override
  String get tskResetPoints => 'Punkte zurücksetzen';

  @override
  String tskResetAsk(String name) {
    return 'Die Punkte von $name werden auf 0 gesetzt. Das kann nicht rückgängig gemacht werden. Sicher?';
  }

  @override
  String get tskReset => 'Zurücksetzen';

  @override
  String tskResetDone(String name) {
    return 'Punkte von $name zurückgesetzt.';
  }

  @override
  String get tskDeleteTitle => 'Aufgabe löschen?';

  @override
  String tskDeleteAsk(String title) {
    return '\"$title\" wird gelöscht.';
  }

  @override
  String tskClaimed(String title) {
    return '\"$title\" gehört dir';
  }

  @override
  String get tskDone => 'Erledigt';

  @override
  String get tskToTomorrow => 'Auf morgen verschieben';

  @override
  String get tskToNextWeek => 'Auf nächste Woche verschieben';

  @override
  String get tskTitle => 'Aufgaben';

  @override
  String get tskEmptyTitle => 'Noch keine Aufgaben';

  @override
  String get tskEmptyHint => 'Füge die erste hinzu.';

  @override
  String get tskNew => 'Neue Aufgabe';

  @override
  String get tskAnyone => 'Jeder';

  @override
  String get tskRotates => 'Abwechselnd';

  @override
  String get tskRotatesHint => 'Wenn erledigt, ist die nächste Person dran';

  @override
  String tskTurnOf(String name) {
    return '$name ist dran';
  }

  @override
  String get tskForToday => 'Für heute';

  @override
  String get tskUpcoming => 'Nächste Tage';

  @override
  String get tskPoolEmpty => 'Nichts im Pool. Alles hat jemanden.';

  @override
  String get tskSwipeToClaim => 'Nach links wischen, um sie zu übernehmen.';

  @override
  String get tskNothingDone => 'Heute noch nichts erledigt.';

  @override
  String get tskAll => 'Alle';

  @override
  String get tskMine => 'Meine';

  @override
  String get tskAllDoneToday => 'Heute ist alles erledigt';

  @override
  String get tskNextBelow => 'Das Nächste steht unten.';

  @override
  String get tskNothingLeft => 'Nichts mehr offen.';

  @override
  String get tskScoreboard => 'Punktestand';

  @override
  String get tskPointsPerPerson => 'Punkte pro Person';

  @override
  String get tskNoPoints => 'Noch keine Punkte';

  @override
  String get tskNoPointsHint => 'Erledige Aufgaben, um Punkte zu sammeln.';

  @override
  String get tskSomeDays => 'An manchen Tagen';

  @override
  String get tskOnce => 'Einmalig';

  @override
  String get tskNothingToday => 'Nichts für heute';

  @override
  String get tskAllDone => 'Alles erledigt';

  @override
  String tskLeft(int count) {
    return '$count übrig';
  }

  @override
  String tskOverdueCount(int count) {
    return '$count überfällig';
  }

  @override
  String tskMarkDone(String title) {
    return '$title als erledigt markieren';
  }

  @override
  String tskClaim(String title) {
    return '$title übernehmen';
  }

  @override
  String get tskOverdue => 'Überfällig';

  @override
  String tskPts(int points) {
    return '$points P.';
  }

  @override
  String tskView(String view) {
    String _temp0 = intl.Intl.selectLogic(view, {
      'pending': 'Offen',
      'pool': 'Nicht zugewiesen',
      'other': 'Erledigt',
    });
    return '$_temp0';
  }

  @override
  String get tskOtherDay => 'Anderer Tag';

  @override
  String get tskEdit => 'Aufgabe bearbeiten';

  @override
  String get tskNameHint => 'Name der Aufgabe';

  @override
  String get tskOrTypeAnother => 'Oder schreib eine andere';

  @override
  String get tskWhen => 'Wann';

  @override
  String get tomorrow => 'Morgen';

  @override
  String get tskNoDate => 'Ohne Datum';

  @override
  String get tskRepeats => 'Wiederholt sich';

  @override
  String get tskWho => 'Wer';

  @override
  String get tskMe => 'Ich';

  @override
  String get tskAddPersonHint =>
      'Um sie jemandem zuzuweisen, füge die Person unter Zuhause hinzu (auch ohne Konto).';

  @override
  String get tskDetails => 'Details';

  @override
  String get tskNoTime => 'Ohne Uhrzeit';

  @override
  String get tskRemoveTime => 'Uhrzeit entfernen';

  @override
  String tskFreeAt(String time) {
    return 'Frei um $time';
  }

  @override
  String get tskNotes => 'Notizen';

  @override
  String get tskPoints => 'Punkte';

  @override
  String get tskAdd => 'Aufgabe hinzufügen';

  @override
  String get arcTitle => 'Rezept hinzufügen';

  @override
  String get arcLinkTitle => 'Videolink einfügen';

  @override
  String get arcLinkSub => 'Von TikTok oder YouTube, oder den Instagram-Text';

  @override
  String get arcNameTitle => 'Namen eingeben';

  @override
  String get arcNameSub => 'Wird mit Zutaten, Schritten und Makros ergänzt';

  @override
  String get arcIdeasTitle => 'Ideen für dich';

  @override
  String get arcIdeasSub => 'Passend zu Supermarkt, Ziel und Budget';

  @override
  String get arcManualTitle => 'Von Hand';

  @override
  String get arcManualSub => 'Jedes Feld selbst ausfüllen';

  @override
  String get arcCodeTitle => 'Mit einem Code';

  @override
  String get arcCodeSub => 'Speichere ein geteiltes Rezept';

  @override
  String get arcCodeDialog => 'Rezeptcode';

  @override
  String get search => 'Suchen';

  @override
  String get arcNoCode => 'Kein Rezept mit diesem Code';

  @override
  String arcIngredientsAsk(int count) {
    return '$count Zutaten. In deinen Rezepten speichern?';
  }

  @override
  String get arcSaved => 'Rezept gespeichert';

  @override
  String get nutLoadError => 'Profil konnte nicht geladen werden';

  @override
  String get nutSaved => 'Profil gespeichert';

  @override
  String get nutSaveError => 'Speichern fehlgeschlagen';

  @override
  String get nutBirthDate => 'Geburtsdatum';

  @override
  String get nutTitle => 'Mein Ernährungsprofil';

  @override
  String get nutDiary => 'Kalorientagebuch';

  @override
  String get nutWizard => 'Schritt für Schritt einrichten';

  @override
  String get nutWizardSub =>
      'Ein Assistent stellt dir ein paar Fragen und berechnet dein Ziel.';

  @override
  String get nutHowCook => 'Wie kochst du?';

  @override
  String get nutDaily => 'Täglich';

  @override
  String get nutDailySub => 'Ich koche jeden Tag';

  @override
  String get nutBatch => 'Vorkochen';

  @override
  String get nutBatchSub => 'Ich koche einmal für mehrere Tage';

  @override
  String get nutAmounts => 'Mengen';

  @override
  String get nutPractical => 'Praktisch';

  @override
  String get nutPracticalSub => 'Supermarkt-Packungen';

  @override
  String get nutExact => 'Exakt';

  @override
  String get nutExactSub => 'Aufs Gramm';

  @override
  String get nutSex => 'Geschlecht';

  @override
  String get nutFemale => 'Weiblich';

  @override
  String get nutMale => 'Männlich';

  @override
  String get nutSelect => 'Auswählen…';

  @override
  String nutAge(int age) {
    return '($age Jahre)';
  }

  @override
  String get nutHeight => 'Größe (cm)';

  @override
  String get nutWeight => 'Gewicht (kg)';

  @override
  String get nutActivityLevel => 'Aktivitätslevel';

  @override
  String get nutGoalLabel => 'Ziel';

  @override
  String nutActivity(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'sedentary': 'Sitzend (wenig oder kein Sport)',
      'light': 'Leicht (1-3 Tage/Woche)',
      'moderate': 'Mäßig (3-5 Tage/Woche)',
      'active': 'Aktiv (6-7 Tage/Woche)',
      'other': 'Sehr aktiv (intensiver Sport oder körperliche Arbeit)',
    });
    return '$_temp0';
  }

  @override
  String nutGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Abnehmen',
      'gain': 'Zunehmen',
      'other': 'Gewicht halten',
    });
    return '$_temp0';
  }

  @override
  String get nutSplit => 'Kalorien pro Mahlzeit';

  @override
  String nutTotal(int pct) {
    return 'Gesamt: $pct%';
  }

  @override
  String get nutSplitHint =>
      'Setze 0% für Mahlzeiten, die du auslässt. Die Summe sollte 100% sein.';

  @override
  String get nutAtHome => 'Mahlzeiten zu Hause';

  @override
  String get nutAtHomeHint =>
      'Markiere die Tage, an denen du jede Mahlzeit zu Hause isst. Wenn du auswärts isst (z. B. bei der Arbeit), entferne den Tag und er zählt nicht.';

  @override
  String get nutShare => 'Mein Profil mit dem Haushalt teilen';

  @override
  String get nutShareSub => 'Wenn aus, ist dein Profil privat.';

  @override
  String get nutSave => 'Profil speichern';

  @override
  String get nutIncomplete =>
      'Gib Geschlecht, Geburtsdatum, Größe und Gewicht an, um deine täglichen Kalorien und Makros zu berechnen.';

  @override
  String get nutDailyTarget => 'Dein Tagesziel (ca.)';

  @override
  String nutKcalDay(int kcal) {
    return '$kcal kcal / Tag';
  }

  @override
  String nutPerMeal(int kcal, int meals) {
    return '≈ $kcal kcal pro Mahlzeit ($meals Mahlzeiten)';
  }

  @override
  String get ecoBudgetTitle => 'Monatsbudget';

  @override
  String ecoAmount(String symbol) {
    return 'Betrag ($symbol)';
  }

  @override
  String get ecoDeleteTicket => 'Kassenbon löschen?';

  @override
  String get ecoDeleteTicketSub =>
      'Er zählt dann nicht mehr zu deinen Ausgaben.';

  @override
  String ecoRedeemed(String title) {
    return 'Du hast \"$title\" eingelöst';
  }

  @override
  String get ecoRedeemFail =>
      'Einlösen fehlgeschlagen. Vielleicht reicht dein Guthaben nicht.';

  @override
  String get ecoNewReward => 'Neue Belohnung';

  @override
  String get ecoRewardTitle => 'Titel';

  @override
  String get ecoRewardDesc => 'Beschreibung (optional)';

  @override
  String get ecoRewardCost => 'Kosten in Punkten';

  @override
  String get ecoTitle => 'Ausgaben und Kassenbons';

  @override
  String get ecoStats => 'Einkaufsstatistik';

  @override
  String get ecoScan => 'Kassenbon scannen';

  @override
  String ecoTicketsOf(String month) {
    return 'Kassenbons im $month';
  }

  @override
  String get ecoPointsBalance => 'Punktestand';

  @override
  String get ecoPointsBalanceSub => 'Guthaben jedes Mitglieds für Belohnungen.';

  @override
  String get ecoNoPoints => 'Noch keine Punkte zu verteilen';

  @override
  String get ecoNoPointsSub => 'Erledigt Hausaufgaben, um Punkte zu sammeln.';

  @override
  String get ecoRewards => 'Belohnungen';

  @override
  String ecoBalance(int points) {
    return 'Dein Guthaben: $points P.';
  }

  @override
  String get ecoRedeem => 'Einlösen';

  @override
  String get ecoNoRewards => 'Noch keine Belohnungen';

  @override
  String get ecoNoRewardsSub => 'Erstelle die erste mit \"Neue Belohnung\".';

  @override
  String get ecoTotalSpent => 'Erfasste Gesamtausgaben';

  @override
  String ecoTicketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kassenbons insgesamt',
      one: '1 Kassenbon insgesamt',
    );
    return '$_temp0';
  }

  @override
  String get ecoThisMonth => 'Dieser Monat';

  @override
  String ecoBudget(String amount) {
    return 'Budget: $amount';
  }

  @override
  String get ecoSetBudget => 'Budget festlegen';

  @override
  String ecoOver(String amount) {
    return 'Du liegst $amount über dem Budget';
  }

  @override
  String ecoLeft(String amount) {
    return 'Noch $amount übrig';
  }

  @override
  String get ecoLastMonths => 'Ausgaben der letzten Monate';

  @override
  String ecoBudgetPerMonth(String amount) {
    return 'Budget: $amount pro Monat';
  }

  @override
  String get ecoBudgetShort => 'Budget';

  @override
  String get ecoNoTrend =>
      'Noch keine Ausgaben in den letzten Monaten.\nScanne Kassenbons, um hier deinen Verlauf zu sehen.';

  @override
  String get ecoTicket => 'Kassenbon';

  @override
  String get ecoNoTickets =>
      'Diesen Monat noch keine Kassenbons.\nScanne den ersten.';

  @override
  String get stOthers => 'Sonstige';

  @override
  String get stNoCategory => 'Ohne Kategorie';

  @override
  String get stThisWeek => 'Diese';

  @override
  String get stTitle => 'Deine Daten';

  @override
  String get stSpendByMonth => 'Ausgaben pro Monat';

  @override
  String get stForecastFooter => 'Hell: was bis zur Prognose fehlt';

  @override
  String get stNoSpend =>
      'Scanne einen Kassenbon, um deine Ausgaben pro Monat zu sehen.';

  @override
  String get stWhereSpend => 'Wofür du diesen Monat ausgibst';

  @override
  String get stNoTicketsMonth => 'Diesen Monat noch keine Kassenbons.';

  @override
  String get stTopProducts => 'Was du am meisten kaufst';

  @override
  String get stTopProductsFooter =>
      'Anzahl auf deinen Kassenbons der letzten 3 Monate';

  @override
  String get stTopProductsEmpty => 'Erscheint, sobald du Kassenbons scannst.';

  @override
  String get stPantry => 'Dein Vorrat';

  @override
  String get stMealsHome => 'Mahlzeiten zu Hause';

  @override
  String get stPerWeek => 'Pro Woche';

  @override
  String stMealsOut(int count) {
    return 'Pro Woche · $count auswärts';
  }

  @override
  String get stMealsEmpty =>
      'Plane Mahlzeiten, um zu sehen, wie viele ihr zu Hause esst.';

  @override
  String get stTasksDone => 'Erledigte Aufgaben';

  @override
  String get stTasksFooter =>
      'Pro Woche und wer diesen Monat am meisten gemacht hat';

  @override
  String get stTasksEmpty => 'Erledigte Aufgaben erscheinen hier.';

  @override
  String get stSoFar => 'Bisher diesen Monat';

  @override
  String get stForecast => 'Prognose: ';

  @override
  String stMoreThanAvg(int pct) {
    return ', $pct % über deinem Schnitt';
  }

  @override
  String stLessThanAvg(int pct) {
    return ', $pct % unter deinem Schnitt';
  }

  @override
  String get stTickets => 'Kassenbons';

  @override
  String get stExpired => 'Abgelaufen';

  @override
  String get stExpiringSoon => 'Läuft bald ab';

  @override
  String get stFresh => 'Gut';

  @override
  String stOverForecast(String amount) {
    return 'So liegst du $amount über dem Budget';
  }

  @override
  String stForecastTip(String amount) {
    return 'Prognose $amount';
  }

  @override
  String get pwPickOption => 'Wähle eine Option, um fortzufahren.';

  @override
  String get pwPickBirth => 'Wähle dein Geburtsdatum.';

  @override
  String get pwBadHeight => 'Gib eine gültige Größe in Zentimetern ein.';

  @override
  String get pwBadWeight => 'Gib ein gültiges Gewicht in Kilo ein.';

  @override
  String get pwCompleteStep => 'Schließe diesen Schritt ab, um fortzufahren.';

  @override
  String get pwStart => 'PrezHome nutzen';

  @override
  String get pwSeeGoal => 'Mein Ziel ansehen';

  @override
  String get pwFinish => 'Fertig';

  @override
  String get pwIntroTitle => 'Lernen wir uns kennen';

  @override
  String get pwIntroSub =>
      'Ein paar kurze Fragen, um PrezHome an dich anzupassen. Du kannst es jederzeit ändern.';

  @override
  String get pwTrackKcal => 'Ich möchte Kalorien zählen';

  @override
  String get pwTrackKcalSub =>
      'Geplante Mahlzeiten werden danach automatisch eingetragen.';

  @override
  String get pwOnlyHome => 'Nur den Haushalt organisieren';

  @override
  String get pwOnlyHomeSub => 'Ohne Gewicht oder Maße.';

  @override
  String get pwSex => 'Dein Geschlecht';

  @override
  String get pwSexSub => 'Damit berechnen wir deinen Stoffwechsel genauer.';

  @override
  String get pwPickDate => 'Datum wählen';

  @override
  String get pwBirthTitle => 'Wann bist du geboren?';

  @override
  String get pwBirthSub =>
      'Dein Alter hilft uns, die Kalorien genauer zu berechnen.';

  @override
  String pwAgeYears(int age) {
    return '$age Jahre';
  }

  @override
  String get pwHeightTitle => 'Wie groß bist du?';

  @override
  String get pwHeightSub => 'Gib deine Größe in Zentimetern an.';

  @override
  String get pwWeightTitle => 'Wie viel wiegst du?';

  @override
  String get pwWeightSub => 'Gib dein aktuelles Gewicht in Kilo an.';

  @override
  String get pwActivityTitle => 'Dein Aktivitätslevel';

  @override
  String get pwActivitySub => 'Wähle, was deine Woche am besten beschreibt.';

  @override
  String get pwGoalTitle => 'Was ist dein Ziel?';

  @override
  String get pwGoalSub => 'Wir passen deine Kalorien an dein Ziel an.';

  @override
  String pwGoalDesc(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Sanftes Defizit, um langsam abzunehmen.',
      'gain': 'Sanfter Überschuss für gesunden Masseaufbau.',
      'other': 'Dein Gewicht halten und dich wohlfühlen.',
    });
    return '$_temp0';
  }

  @override
  String get pwDietTitle => 'Wie ernährst du dich?';

  @override
  String get pwDietSub => 'Rezepte passen sich deiner Ernährung an.';

  @override
  String pwDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegetariana': 'Vegetarisch',
      'vegana': 'Vegan',
      'pescetariana': 'Pescetarisch',
      'baja_carbo': 'Low Carb',
      'sin_gluten': 'Glutenfrei',
      'other': 'Alles',
    });
    return '$_temp0';
  }

  @override
  String get pwAllergiesTitle => 'Allergien oder Unverträglichkeiten';

  @override
  String get pwOptional => 'Optional.';

  @override
  String pwAllergy(String allergy) {
    String _temp0 = intl.Intl.selectLogic(allergy, {
      'frutossecos': 'Nüsse',
      'lactosa': 'Laktose',
      'gluten': 'Gluten (Zöliakie)',
      'huevo': 'Ei',
      'marisco': 'Meeresfrüchte',
      'soja': 'Soja',
      'other': 'Fisch',
    });
    return '$_temp0';
  }

  @override
  String get pwCuisinesTitle => 'Was isst du gern?';

  @override
  String get pwCuisinesSub => 'Wähle so viele du willst.';

  @override
  String pwCuisine(String cuisine) {
    String _temp0 = intl.Intl.selectLogic(cuisine, {
      'casera': 'Hausmannskost',
      'mediterranea': 'Mediterran',
      'ligera': 'Leicht',
      'rapida': 'Schnell und einfach',
      'italiana': 'Italienisch',
      'asiatica': 'Asiatisch',
      'mexicana': 'Mexikanisch',
      'other': 'Aus aller Welt',
    });
    return '$_temp0';
  }

  @override
  String get pwAppliancesTitle => 'Was hast du in der Küche?';

  @override
  String get pwAppliancesSub =>
      'Der Plan nutzt nur Rezepte, die du kochen kannst.';

  @override
  String appliance(String appliance) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Backofen',
      'stovetop': 'Pfanne',
      'pot': 'Topf',
      'airfryer': 'Heißluftfritteuse',
      'microwave': 'Mikrowelle',
      'blender': 'Mixer',
      'other': 'Keins',
    });
    return '$_temp0';
  }

  @override
  String get pwDislikedTitle => 'Zutaten, die du nicht magst';

  @override
  String get pwDislikedSub => 'Durch Kommas getrennt. Optional.';

  @override
  String get pwDislikedHint => 'Zwiebel, Koriander...';

  @override
  String get pwCookTimeTitle => 'Wie lange möchtest du kochen?';

  @override
  String get pwCookTimeSub =>
      'So passen die Rezepte zu deinem Tempo. Du kannst es offen lassen.';

  @override
  String pwCookTime(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Schnell (unter 20 Min.)',
      'elaborado': 'Aufwendig (ich koche gern)',
      'other': 'Normal',
    });
    return '$_temp0';
  }

  @override
  String pwCookTimeDesc(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Gerichte in kurzer Zeit.',
      'elaborado': 'Ich koche gern in Ruhe.',
      'other': 'Eine Mischung aus schnell und aufwendig.',
    });
    return '$_temp0';
  }

  @override
  String get pwCookStyleTitle => 'Wie kochst du am liebsten?';

  @override
  String get pwChangeAnytime => 'Du kannst es jederzeit ändern.';

  @override
  String cookStyle(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Vorkochen',
      'mixed': 'Gemischt',
      'other': 'Täglich',
    });
    return '$_temp0';
  }

  @override
  String cookStyleSub(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Ich koche auf Vorrat für mehrere Tage',
      'mixed': 'Ich kombiniere Vorkochen und tägliches Kochen',
      'other': 'Ich koche jeden Tag frisch',
    });
    return '$_temp0';
  }

  @override
  String get pwModulesTitle => 'Was möchtest du aktivieren?';

  @override
  String get pwModulesSub => 'Was du ausschaltest, wird nicht angezeigt.';

  @override
  String homeModule(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Punktemodus',
      'tasks': 'Aufgaben',
      'other': 'Vorkochen',
    });
    return '$_temp0';
  }

  @override
  String homeModuleDesc(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Sammle Punkte und Belohnungen für deine Aufgaben.',
      'tasks': 'Organisiere die Hausarbeit.',
      'other': 'Koche auf Vorrat und plane die Zubereitung.',
    });
    return '$_temp0';
  }

  @override
  String get pwAllSet => 'Alles bereit';

  @override
  String get pwAllSetSub =>
      'Rezepte, Plan und Einkauf passen sich deinen Angaben an.';

  @override
  String get pwDailyGoal => 'Dein Tagesziel';

  @override
  String get pwKcalDay => 'kcal / Tag';

  @override
  String get pwEstimate =>
      'Das ist eine erste Schätzung. Geplante Mahlzeiten werden danach automatisch ins Tagebuch eingetragen.';

  @override
  String get phCantAnalyze => 'Die Mahlzeit konnte nicht analysiert werden';

  @override
  String phAnalyzeError(String error) {
    return 'Foto konnte nicht analysiert werden: $error';
  }

  @override
  String get phAnalyzeFail => 'Foto konnte nicht analysiert werden';

  @override
  String get phAddOne => 'Füge mindestens ein Lebensmittel mit Namen hinzu.';

  @override
  String get phTitle => 'Mit Foto erfassen';

  @override
  String get phLooking => 'Schaue mir den Teller an…';

  @override
  String get phStartTitle => 'Fotografiere deinen Teller';

  @override
  String get phStartSub =>
      'Wir erkennen Lebensmittel und Kalorien. Du kannst vor dem Speichern korrigieren.';

  @override
  String get takePhoto => 'Foto aufnehmen';

  @override
  String get phReview => 'Prüfe und korrigiere das Erkannte';

  @override
  String get phApprox => 'Die Kalorien sind ungefähr.';

  @override
  String get phMealType => 'Mahlzeit (optional)';

  @override
  String get phNoType => 'Keine';

  @override
  String get day => 'Tag';

  @override
  String get phNothing => 'Kein Lebensmittel erkannt. Füge sie von Hand hinzu.';

  @override
  String phFoods(int count) {
    return 'Lebensmittel ($count)';
  }

  @override
  String get phAddFood => 'Lebensmittel hinzufügen';

  @override
  String get phFood => 'Lebensmittel';

  @override
  String get phGrams => 'g (ca.)';

  @override
  String get phP => 'E (g)';

  @override
  String get phC => 'KH (g)';

  @override
  String get phF => 'F (g)';

  @override
  String get total => 'Gesamt';

  @override
  String kcalAmount(int kcal) {
    return '$kcal kcal';
  }

  @override
  String get phSave => 'Im Tagebuch speichern';

  @override
  String get stkOpenError => 'Kassenbon konnte nicht geöffnet werden';

  @override
  String get stkReadError => 'Kassenbon konnte nicht gelesen werden';

  @override
  String get stkSlow =>
      'Der Kassenbon dauert zu lange. Versuch es noch einmal oder mit einem schärferen Foto.';

  @override
  String get stkScanError => 'Scannen fehlgeschlagen';

  @override
  String get stkPantryError =>
      'Kassenbon gespeichert, aber der Vorrat konnte nicht aktualisiert werden';

  @override
  String stkCrossed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Produkte von der Liste abgehakt',
      one: '1 Produkt von der Liste abgehakt',
    );
    return '$_temp0';
  }

  @override
  String get stkEdit => 'Kassenbon bearbeiten';

  @override
  String get stkReading => 'Lese den Kassenbon…';

  @override
  String get stkStartTitle => 'Scanne deinen Kassenbon';

  @override
  String get stkStartSub =>
      'Wir lesen Produkte und Preise aus. Du kannst es danach prüfen.';

  @override
  String get stkReview => 'Prüfe und korrigiere, was nötig ist';

  @override
  String get stkRemember =>
      'Deine Korrekturen werden fürs nächste Mal gemerkt.';

  @override
  String get stkStore => 'Geschäft';

  @override
  String get date => 'Datum';

  @override
  String get stkAddPantry => 'Zum Vorrat hinzufügen';

  @override
  String get stkAddPantrySub => 'Jedes Produkt an seinen Platz';

  @override
  String stkProducts(int count) {
    return 'Produkte ($count)';
  }

  @override
  String stkRaw(String name) {
    return 'Bon: \"$name\"';
  }

  @override
  String get category => 'Kategorie';

  @override
  String get stkQty => 'Menge';

  @override
  String get stkSave => 'Kassenbon speichern';

  @override
  String foodCategory(String cat) {
    String _temp0 = intl.Intl.selectLogic(cat, {
      'verdura': 'Gemüse',
      'fruta': 'Obst',
      'carne': 'Fleisch',
      'pescado': 'Fisch',
      'lacteos': 'Milchprodukte',
      'preparados': 'Fertiggerichte',
      'panaderia': 'Backwaren',
      'cereales': 'Nudeln, Reis und Hülsenfrüchte',
      'conservas': 'Konserven',
      'congelados': 'Tiefkühlkost',
      'dulces': 'Süßes und Snacks',
      'bebidas': 'Getränke',
      'especias': 'Gewürze und Würzmittel',
      'higiene': 'Körperpflege',
      'limpieza': 'Reinigung',
      'hogar': 'Haushalt',
      'other': 'Sonstiges',
    });
    return '$_temp0';
  }

  @override
  String get cookMode => 'Kochmodus';

  @override
  String get bpMeanwhile => 'Währenddessen';

  @override
  String bpTapers(String title) {
    return 'Dosen · $title';
  }

  @override
  String get bpBatchCook => 'Vorkochen';

  @override
  String get bpStart => 'Schritt für Schritt starten';

  @override
  String bpHeroTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte auf einmal',
      one: '1 Rezept auf einmal',
    );
    return '$_temp0';
  }

  @override
  String bpSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schritte',
      one: '1 Schritt',
    );
    return '$_temp0';
  }

  @override
  String get bpStepsTitle => 'So läuft das Vorkochen';

  @override
  String get bpCooking => 'Was du kochst';

  @override
  String get cmTimer => 'Timer';

  @override
  String cmIngredientsReady(int done, int total) {
    return '$done von $total bereit';
  }

  @override
  String get bpEmpty => 'Gerade gibt es nichts zu kochen';

  @override
  String get bpEmptySub =>
      'Sobald du Rezepte geplant hast, erstelle ich hier einen Kochplan, um alles auf einmal zu machen.';

  @override
  String get bpNeed => 'Was du brauchst';

  @override
  String minutesShort(int count) {
    return '$count Min.';
  }

  @override
  String get ready => 'Fertig';

  @override
  String get pause => 'Pause';

  @override
  String get start => 'Start';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String cmStep(int n) {
    return 'Schritt $n';
  }

  @override
  String get cmTime => 'Zeit ist um';

  @override
  String get cmSeeStep => 'Schritt ansehen';

  @override
  String get ok => 'OK';

  @override
  String get cmMicPermission =>
      'Um die Sprachsteuerung zu nutzen, erlaube das Mikrofon in den Einstellungen.';

  @override
  String get ingredients => 'Zutaten';

  @override
  String get cmExit => 'Kochmodus beenden';

  @override
  String get cmHandsFreeOff => 'Freihändig aus';

  @override
  String get cmHandsFree => 'Freihändig';

  @override
  String get cmVoiceHint =>
      'Sag „weiter“, „nochmal“, „wie viel Salz?“ oder „Timer 10 Minuten“';

  @override
  String get cmStop => 'Stopp';

  @override
  String cmStepOf(int n, int total) {
    return 'Schritt $n von $total';
  }

  @override
  String get cmTimerRunning => 'Timer läuft';

  @override
  String get cmThen => 'Danach';

  @override
  String get cmBeforeStart => 'Bevor du anfängst';

  @override
  String get cmPrepTitle => 'Zutaten bereitlegen';

  @override
  String get cmLetsGo => 'Loslegen';

  @override
  String get cmAllSteps => 'Alle Schritte';

  @override
  String get shopSugDue => 'Ist fällig';

  @override
  String get shopSugOut => 'Fehlt zu Hause';

  @override
  String get shopOutAtHome => 'Zu Hause leer';

  @override
  String get shopGridView => 'Rasteransicht';

  @override
  String get shopGridHint => 'Große Fotos, zwei pro Reihe';

  @override
  String get shopShowSuggestions => 'Vorschläge anzeigen';

  @override
  String get shopSuggestionsHint =>
      'Was nachgekauft werden muss und was zu Hause fehlt';

  @override
  String get shopShowPrices => 'Preise anzeigen';

  @override
  String shopEveryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Alle $n Tage',
      one: 'Jeden Tag',
    );
    return '$_temp0';
  }

  @override
  String get slNewList => 'Neue Liste';

  @override
  String get slMyLists => 'Meine Listen';

  @override
  String get slActive => 'Aktiv';

  @override
  String get slNewCat => 'Neue Kategorie';

  @override
  String get slRenameCat => 'Kategorie umbenennen';

  @override
  String get slCategories => 'Kategorien';

  @override
  String get slAddCat => 'Kategorie hinzufügen';

  @override
  String get slNoCats =>
      'Noch keine Kategorien. Füge die erste mit dem Button unten hinzu.';

  @override
  String get rename => 'Umbenennen';

  @override
  String ppDayMeals(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mahlzeiten',
      one: '1 Mahlzeit',
    );
    return '$day, $_temp0';
  }

  @override
  String ppFastTime(String time) {
    return '$time · Fasten';
  }

  @override
  String get ppEatOut => '· Auswärts';

  @override
  String mealAdd(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Frühstück hinzufügen',
      'lunch': 'Mittagessen hinzufügen',
      'snack': 'Snack hinzufügen',
      'dinner': 'Abendessen hinzufügen',
      'dessert': 'Dessert hinzufügen',
      'other': 'Mahlzeit hinzufügen',
    });
    return '$_temp0';
  }

  @override
  String get ppFromFreezer => 'Aus dem Gefrierfach';

  @override
  String ppServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Port.',
      one: '1 Portion',
    );
    return '$_temp0';
  }

  @override
  String get ppFresh => 'Frisch gekocht';

  @override
  String ppFridge(String days) {
    return 'Kühlschrank · $days';
  }

  @override
  String ppFreezer(String days) {
    return 'Gefrierfach · $days';
  }

  @override
  String get ppTapersAuto => 'Die Boxen landen automatisch in Meine Küche';

  @override
  String drGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Fett verlieren',
      'gain': 'Muskeln aufbauen',
      'protein': 'Proteinreich',
      'other': 'Halten',
    });
    return '$_temp0';
  }

  @override
  String drDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'veg': 'Vegetarisch',
      'vegan': 'Vegan',
      'quick': 'Schnell',
      'lowcarb': 'Low Carb',
      'other': 'Keine Einschränkung',
    });
    return '$_temp0';
  }

  @override
  String drFreeOf(String allergen) {
    String _temp0 = intl.Intl.selectLogic(allergen, {
      'gluten': 'Glutenfrei (Zöliakie)',
      'lactosa': 'Laktosefrei',
      'huevo': 'Ohne Ei',
      'marisco': 'Ohne Meeresfrüchte',
      'soja': 'Ohne Soja',
      'other': 'Ohne Nüsse',
    });
    return '$_temp0';
  }

  @override
  String get drAnyType => 'Egal';

  @override
  String get drNoIdeas => 'Keine Ideen erhalten';

  @override
  String get drSaved => 'In deinen Rezepten gespeichert';

  @override
  String get drSearchSuper => 'Supermarkt suchen...';

  @override
  String get drNoSuper => 'Diesen Supermarkt haben wir nicht gefunden.';

  @override
  String get drTitlePantry => 'Was koche ich damit?';

  @override
  String get drTitle => 'Persönliche Ideen';

  @override
  String get drNewIdeas => 'Neue Ideen';

  @override
  String get drWithPantry => 'Mit dem, was ich habe';

  @override
  String get drPantryLoading => 'Wir schauen in deinen Vorrat…';

  @override
  String get drPantryEmpty =>
      'Dein Vorrat ist leer: Füge hinzu, was du zu Hause hast, um Ideen damit zu bekommen.';

  @override
  String drPantryUse(int count) {
    return 'Wir nutzen $count Lebensmittel aus deinem Vorrat, zuerst das, was bald abläuft.';
  }

  @override
  String get drCraving => 'Worauf hast du Lust?';

  @override
  String get drSupers => 'Supermärkte';

  @override
  String get drSupersHint =>
      'Optional. Wenn du keinen wählst, passen die Rezepte zu jedem Supermarkt.';

  @override
  String get drGoalTitle => 'Ziel';

  @override
  String get drDietTitle => 'Ernährung';

  @override
  String drDietLocked(String diet) {
    return 'Wir nutzen die Ernährung aus deinem Profil: $diet';
  }

  @override
  String get drAllergyTitle => 'Unverträglichkeiten und Allergien';

  @override
  String get drAllergyHint => 'Sie kommen nie in den Rezepten vor.';

  @override
  String get drAppliances => 'Küchengeräte';

  @override
  String get drMaxCost => 'Maximale Kosten pro Portion';

  @override
  String get drMaxCostHint => 'Optional, z. B. 2,50';

  @override
  String get drSearching => 'Suche Ideen…';

  @override
  String get drSeeIdeas => 'Ideen ansehen';

  @override
  String drAddedToShop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Produkte zur Einkaufsliste hinzugefügt',
      one: 'Zur Einkaufsliste hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get drAddFail =>
      'Konnte nicht zur Einkaufsliste hinzugefügt werden. Prüfe die Verbindung und versuche es erneut.';

  @override
  String drProteinShort(String grams) {
    return 'E: ${grams}g';
  }

  @override
  String get drCostTip =>
      'Richtwert: Preise aus deinen Kassenbons oder sonst durchschnittliche Supermarktpreise.';

  @override
  String drPerServing(String price) {
    return '≈ $price/Portion';
  }

  @override
  String get drHave => 'Du hast:';

  @override
  String get drMissing => 'Dir fehlt:';

  @override
  String get drAddedShort => 'Zum Einkauf hinzugefügt';

  @override
  String get drAddMissing => 'Fehlendes hinzufügen';

  @override
  String get drSavedShort => 'Gespeichert';

  @override
  String get drSaveToRecipes => 'In meinen Rezepten speichern';

  @override
  String taskKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bano': 'Bad',
      'ropa': 'Wäsche',
      'compra': 'Einkauf',
      'basura': 'Müll',
      'platos': 'Geschirr',
      'limpieza': 'Putzen',
      'plantas': 'Pflanzen',
      'cama': 'Bett',
      'mascota': 'Haustier',
      'cocinar': 'Kochen',
      'pagos': 'Zahlungen',
      'mantenimiento': 'Wartung',
      'other': 'Aufgabe',
    });
    return '$_temp0';
  }

  @override
  String taskPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'dishes': 'Geschirr spülen',
      'vacuum': 'Staubsaugen',
      'bathroom': 'Bad putzen',
      'laundry': 'Wäsche waschen',
      'trash': 'Müll rausbringen',
      'shopping': 'Einkaufen',
      'plants': 'Pflanzen gießen',
      'other': 'Bettwäsche wechseln',
    });
    return '$_temp0';
  }

  @override
  String get recQuick => 'Schnell';

  @override
  String get recLight => 'Leicht';

  @override
  String get recFreezer => 'Einfrierbar';

  @override
  String get recSearchHint => 'Nach Name oder Zutat suchen';

  @override
  String get recSort => 'Sortieren';

  @override
  String get recSortRecent => 'Neueste';

  @override
  String get recSortAz => 'A bis Z';

  @override
  String get recSortFastest => 'Schnellste zuerst';

  @override
  String get recSortLightest => 'Wenigste Kalorien zuerst';

  @override
  String get recClearFilters => 'Filter löschen';

  @override
  String get recMore => 'Mehr';

  @override
  String get recLess => 'Weniger';

  @override
  String get planBusyAware => 'Nach meinem Kalender planen';

  @override
  String get planBusyAwareHint =>
      'An vollen Tagen schnelle oder tiefgekühlte Gerichte, gekocht wird am freiesten Tag und Aufgaben ohne Uhrzeit kommen in eine freie Lücke. Gilt beim Erstellen des Plans.';

  @override
  String get planBusyDay => 'Voller Tag';

  @override
  String get nutAlternate => 'Jeden zweiten Tag';

  @override
  String get nutAlternateSub =>
      'Ich koche mehr und esse am nächsten Tag die Reste';

  @override
  String get planHowYouCook => 'Wie du kochst';

  @override
  String get planModeDaily => 'Täglich';

  @override
  String get planModeAlternate => 'Alle 2 Tage';

  @override
  String get planModeBatch => 'Vorkochen';

  @override
  String get planLeftoverMeals => 'Was sich am nächsten Tag wiederholt';

  @override
  String get planLeftover => 'Reste von gestern';

  @override
  String get planOldTapersTitle => 'Dosen vom alten Plan';

  @override
  String planOldTapersBody(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'stehen $count Dosen',
      one: 'steht 1 Dose',
    );
    return 'Im Kühlschrank $_temp0, die der neue Plan nicht mehr nutzt: $names. Aus Meine Küche entfernen?';
  }

  @override
  String get planOldTapersKeep => 'Behalten';

  @override
  String get hhCreateError => 'Haushalt konnte nicht erstellt werden';

  @override
  String get hhJoinTitle => 'Einem Haushalt beitreten';

  @override
  String get hhInviteCode => 'Einladungscode';

  @override
  String get hhJoin => 'Beitreten';

  @override
  String get hhCodeFormat => 'Der Code hat 8 Buchstaben und Ziffern';

  @override
  String get hhCodeInvalid => 'Ungültiger oder abgelaufener Code';

  @override
  String get hhCodeCreateError => 'Code konnte nicht erstellt werden';

  @override
  String get hhThisMember => 'dieses Mitglied';

  @override
  String hhRemoveMemberTitle(String name) {
    return '$name aus dem Haushalt entfernen?';
  }

  @override
  String get hhRemoveMemberBody =>
      'Sieht dann Einkauf, Vorrat und Plan nicht mehr.';

  @override
  String get hhRemoveError => 'Konnte nicht entfernt werden';

  @override
  String get hhAddGuestTitle => 'Person ohne Konto hinzufügen';

  @override
  String get hhAddGuestBody =>
      'Für jemanden zu Hause ohne App. Du kannst Aufgaben zuweisen und erledigte eintragen.';

  @override
  String get hhAddError => 'Konnte nicht hinzugefügt werden';

  @override
  String hhRemoveGuestTitle(String name) {
    return '$name entfernen?';
  }

  @override
  String get hhRemoveGuestBody =>
      'Die Punkte werden gelöscht und die Aufgaben sind dann niemandem zugewiesen.';

  @override
  String get hhLeaveTitle => 'Haushalt verlassen?';

  @override
  String get hhLeaveBody =>
      'Du siehst die Daten dann nicht mehr. Zum Zurückkehren brauchst du einen neuen Code.';

  @override
  String get hhLeave => 'Verlassen';

  @override
  String get hhLeaveError => 'Haushalt konnte nicht verlassen werden';

  @override
  String get hhNameTitle => 'Name des Haushalts';

  @override
  String get hhRenameError => 'Umbenennen fehlgeschlagen';

  @override
  String get hhDeleteAccountTitle => 'Konto löschen?';

  @override
  String get hhDeleteAccountBody =>
      'Dein Konto und deine Daten werden gelöscht. Bist du allein im Haushalt, auch der ganze Haushalt. Das lässt sich nicht rückgängig machen.';

  @override
  String get hhDeleteConfirm => 'Löschen';

  @override
  String get hhDeleteAccountError => 'Konto konnte nicht gelöscht werden';

  @override
  String get hhDeleteAccount => 'Mein Konto löschen';

  @override
  String get hhMyHome => 'Mein Zuhause';

  @override
  String get hhSignOut => 'Abmelden';

  @override
  String get hhNoHome => 'Du gehörst noch zu keinem Haushalt.';

  @override
  String get hhCreateHome => 'Neuen Haushalt erstellen';

  @override
  String get hhJoinExisting => 'Bestehendem Haushalt beitreten';

  @override
  String get hhRename => 'Haushalt umbenennen';

  @override
  String hhPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ein Haushalt mit $count Personen.',
      one: 'Dein Zuhause, vorerst nur für dich.',
    );
    return '$_temp0';
  }

  @override
  String hhMembers(int count) {
    return 'Mitglieder ($count)';
  }

  @override
  String get hhAdmin => 'Admin';

  @override
  String get hhRemoveFromHome => 'Aus Haushalt entfernen';

  @override
  String get hhYou => 'Du';

  @override
  String get hhNoAccount => 'Ohne Konto';

  @override
  String get hhLeaveHome => 'Haushalt verlassen';

  @override
  String get hhSettings => 'Haushalt und Einstellungen';

  @override
  String get modeTitle => 'So nutzt du PrezHome';

  @override
  String get modeHint =>
      'Wähle, was du sehen willst. Du kannst es jederzeit ändern.';

  @override
  String get modeCustomHint =>
      'Du hast es nach deinem Geschmack eingestellt. Wähle einen Modus, um zu einem davon zurückzukehren.';

  @override
  String get modeEssential => 'Grundlagen';

  @override
  String get modeEssentialSub => 'Einkauf, Vorrat und was es zu essen gibt';

  @override
  String get modeKitchen => 'Küche';

  @override
  String get modeKitchenSub => 'Die Grundlagen plus Vorkochen und Kalorien';

  @override
  String get modeComplete => 'Komplett';

  @override
  String get modeCompleteSub => 'Alles: Aufgaben im Wechsel, Punkte und Kochen';

  @override
  String get hhAppearance => 'Darstellung';

  @override
  String get hhPhoneAlerts => 'Benachrichtigungen';

  @override
  String get hhYourData => 'Deine Daten';

  @override
  String get hhYourDataSub =>
      'Diagramme zu Ausgaben, Einkauf, Kochen und Aufgaben';

  @override
  String get hhExpenses => 'Ausgaben und Kassenbons';

  @override
  String get hhExpensesSub => 'Budget, gescannte Bons und Ausgaben pro Monat';

  @override
  String get hhYourPlan => 'Dein Tarif';

  @override
  String get hhYourPlanSub => 'Verbleibende Nutzungen diesen Monat';

  @override
  String get hhNutrition => 'Mein Ernährungsprofil';

  @override
  String get hhNutritionSub => 'Kalorienziel, Vorlieben und Assistent';

  @override
  String get hhInvite => 'Jemanden einladen';

  @override
  String get hhCreateCode => 'Code erstellen';

  @override
  String get hhCopy => 'Kopieren';

  @override
  String get hhCodeCopied => 'Code kopiert';

  @override
  String hhValidUntil(String date) {
    return 'Gültig bis $date';
  }

  @override
  String get hhNewCode => 'Neuer Code';

  @override
  String get hhChoose => 'Auswählen';

  @override
  String get hhSupersHint =>
      'Rezepte passen sich an das Angebot deiner Supermärkte an. Optional.';

  @override
  String get hhNoSuper => 'Kein Supermarkt ausgewählt.';

  @override
  String get hhCountryError => 'Land konnte nicht geändert werden';

  @override
  String get hhWhereShop => 'Wo kauft ihr ein?';

  @override
  String get hhPickMany => 'Mehrere möglich. Optional.';

  @override
  String get hhSaveError => 'Speichern fehlgeschlagen';

  @override
  String themeMode(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'claro': 'Hell',
      'oscuro': 'Dunkel',
      'other': 'System',
    });
    return '$_temp0';
  }

  @override
  String get bcNotFound =>
      'Diesen Code kenne ich nicht. Such ihn im Supermarkt oder tipp ihn ein: Beim nächsten Mal erkenne ich ihn.';

  @override
  String get bcTitle => 'Code scannen';

  @override
  String get bcSearching => 'Produkt wird gesucht…';

  @override
  String get bcNoPermission =>
      'Ich brauche Zugriff auf die Kamera, um den Code zu scannen. Du kannst ihn in den Einstellungen erlauben.';

  @override
  String get bcCameraError =>
      'Kamera ließ sich nicht öffnen. Du kannst das Produkt im Vorrat von Hand hinzufügen.';

  @override
  String planFeature(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'scan_ticket': 'Kassenbons scannen',
      'recipes': 'Ideen und Rezepte',
      'meal_photo': 'Fotos von Mahlzeit und Kühlschrank',
      'other': 'Rezepte aus einem Link',
    });
    return '$_temp0';
  }

  @override
  String puPlanName(String plan) {
    String _temp0 = intl.Intl.selectLogic(plan, {
      'pro': 'Pro-Tarif',
      'other': 'Gratis-Tarif',
    });
    return '$_temp0';
  }

  @override
  String get puExplain =>
      'Vorrat, Einkauf, Aufgaben und Plan sind unbegrenzt. Das ist dein Rest für diesen Monat; er erneuert sich am 1. Wenn etwas fehlschlägt, zählt es nicht.';

  @override
  String get puGoPro => 'Zu Pro wechseln';

  @override
  String puLeft(int left, int limit) {
    return '$left von $limit übrig';
  }

  @override
  String get psTitle => 'Einkaufsstatistik';

  @override
  String get psMostBought => 'Was du am meisten kaufst';

  @override
  String get psMostSpent => 'Wofür du am meisten ausgibst';

  @override
  String get psPriciest => 'Am teuersten (pro Stück)';

  @override
  String get psHistory => 'Dein Einkaufsverlauf';

  @override
  String psTotal(String amount) {
    return 'Erfasste Gesamtausgaben: $amount';
  }

  @override
  String get psNoPrices => 'Noch nicht genug Preisdaten.';

  @override
  String get psEmptyTitle => 'Noch keine Statistik';

  @override
  String get psEmptyBody =>
      'Scanne Kassenbons und du siehst hier, was du am meisten kaufst, wofür du am meisten ausgibst und die teuersten Produkte.';

  @override
  String get meals => 'Mahlzeiten';

  @override
  String get mcNoHome => 'Du gehörst zu keinem Haushalt.';

  @override
  String mcPrep(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'compra': 'Einkauf',
      'cocina': 'Kochen',
      'other': 'Herausnehmen',
    });
    return '$_temp0';
  }

  @override
  String get mcPlanIt => 'Planen';

  @override
  String get mcSeeInPlan => 'Im Plan ansehen';

  @override
  String get mcNothing => 'An diesem Tag ist nichts geplant.';

  @override
  String get tasks => 'Aufgaben';

  @override
  String proPeriod(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'annual': 'Jährlich',
      'sixMonth': 'Alle 6 Monate',
      'threeMonth': 'Alle 3 Monate',
      'twoMonth': 'Alle 2 Monate',
      'monthly': 'Monatlich',
      'weekly': 'Wöchentlich',
      'lifetime': 'Für immer',
      'other': 'Pro',
    });
    return '$_temp0';
  }

  @override
  String get proAlready => 'Du hast schon Pro';

  @override
  String get proMoreUses => 'Mehr Nutzungen jeden Monat';

  @override
  String get proRestSame =>
      'Alles andere bleibt gleich: unbegrenzt und für den ganzen Haushalt.';

  @override
  String get proFree => 'Gratis';

  @override
  String get proSoon => 'Pro ist bald verfügbar.';

  @override
  String get proNothingToRestore => 'Keine Käufe zum Wiederherstellen.';

  @override
  String get proRestore => 'Käufe wiederherstellen';

  @override
  String get proRenews =>
      'Verlängert sich automatisch. Jederzeit im Store kündbar.';

  @override
  String get proTerms => 'Bedingungen';

  @override
  String get proPrivacy => 'Datenschutz';

  @override
  String get aiSaveError => 'Fehler beim Speichern';

  @override
  String get aiStoreProduct => 'Supermarkt-Produkt';

  @override
  String get aiRemoveProduct => 'Produkt entfernen';

  @override
  String get aiEditTitle => 'Produkt bearbeiten';

  @override
  String get aiAddTitle => 'Zum Vorrat hinzufügen';

  @override
  String get aiChangePhoto => 'Foto ändern';

  @override
  String get aiProductType => 'Produktart';

  @override
  String get aiWhatIsIt => 'Was ist es?';

  @override
  String aiDishKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'ingredient': 'Zutat zum Kochen',
      'base': 'Fertige Basis',
      'other': 'Fertiges Gericht',
    });
    return '$_temp0';
  }

  @override
  String get aiSearchStore => 'Im Supermarkt suchen';

  @override
  String get aiSearchStoreLong => 'Supermarkt-Produkt mit Foto suchen';

  @override
  String get aiQuickAdd => 'Füge die üblichen mit einem Tipp hinzu';

  @override
  String get aiLocation => 'Ort';

  @override
  String get aiCategory => 'Kategorie';

  @override
  String get aiQuantity => 'Menge';

  @override
  String get aiUnit => 'Einheit';

  @override
  String get aiServings => 'Portionen (optional)';

  @override
  String get aiFrozenDate => 'Einfrierdatum';

  @override
  String get aiFrozenOn => 'Eingefroren am (optional)';

  @override
  String get aiWillEstimate =>
      'Wir berechnen, wie lange es im Gefrierfach hält.';

  @override
  String aiBestBefore(String date) {
    return 'Mindestens haltbar bis $date (ca.).';
  }

  @override
  String get aiExpiryDate => 'Ablaufdatum';

  @override
  String get aiExpires => 'Läuft ab am';

  @override
  String get aiExpiresApprox => 'Läuft ab am (ca.)';

  @override
  String get aiNotToList => 'Nicht auf die Einkaufsliste';

  @override
  String get aiStaplesSub => 'Grundvorräte, die du immer hast';

  @override
  String get aiSaveChanges => 'Änderungen speichern';

  @override
  String get aiSaveNew => 'Im Vorrat speichern';

  @override
  String get kzMyKitchen => 'Meine Küche';

  @override
  String kzSoonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laufen bald ab',
      one: '1 läuft bald ab',
    );
    return '$_temp0';
  }

  @override
  String kzExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abgelaufen',
      one: '1 abgelaufen',
    );
    return '$_temp0';
  }

  @override
  String get kzEmpty => 'Leer';

  @override
  String get kzAllGood => 'Alles ok';

  @override
  String get phStore => 'Supermarkt-Produkt wählen';

  @override
  String get phCamera => 'Foto aufnehmen';

  @override
  String get phGallery => 'Aus Galerie wählen';

  @override
  String get phError => 'Foto konnte nicht geändert werden';

  @override
  String get psStoreTitle => 'Supermarkt-Produkte';

  @override
  String psStoreTitleOf(String store) {
    return 'Produkte von $store';
  }

  @override
  String get psHint => 'Milch, griechischer Joghurt, Waschmittel…';

  @override
  String get psTypeHint => 'Gib ein Produkt ein und tippe auf Suchen.';

  @override
  String get psThrottled =>
      'Zu viele Suchen hintereinander. Versuch es in einer Minute.';

  @override
  String get psOffline =>
      'Keine Internetverbindung. Du kannst es trotzdem hinzufügen.';

  @override
  String get psDown =>
      'Die Produktsuche antwortet gerade nicht. Versuch es später oder füge es trotzdem hinzu.';

  @override
  String get psNotInStore =>
      'Nicht im Supermarkt. Du kannst es trotzdem hinzufügen.';

  @override
  String psNoResultsIn(String store) {
    return 'Keine Treffer bei $store. Diese sind aus anderen Supermärkten.';
  }

  @override
  String psNotYet(String store) {
    return 'Wir haben die Produkte von $store noch nicht. Diese sind aus anderen Supermärkten.';
  }

  @override
  String get psOffData => 'Daten von Open Food Facts.';

  @override
  String psMemberPrice(String price) {
    return '$price mit Lidl Plus';
  }

  @override
  String psPriceFrom(String date) {
    return 'ab $date';
  }

  @override
  String psAddAsIs(String q) {
    return '\"$q\" ohne Produkt hinzufügen';
  }

  @override
  String get offlineExplain =>
      'Einkauf und Vorrat funktionieren weiter; Änderungen werden später gesendet.';

  @override
  String get offlineNow => 'Gerade offline';

  @override
  String streakMilestone(int days) {
    return '$days Tage am Stück!';
  }

  @override
  String streakMilestoneSub(int next) {
    return 'Meilenstein geschafft. Nächster: $next Tage.';
  }

  @override
  String streakDoneSub(int next) {
    return 'Heute zählt schon. Nächster Meilenstein: $next Tage.';
  }

  @override
  String get streakKeepSub =>
      'Hake eine Aufgabe ab oder trage eine Mahlzeit ein, um weiterzumachen.';

  @override
  String get streakStart => 'Starte deine Serie';

  @override
  String get streakStartSub =>
      'Hake heute eine Aufgabe ab oder trage eine Mahlzeit ein.';

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage am Stück',
      one: '1 Tag am Stück',
    );
    return '$_temp0';
  }

  @override
  String get syncSaved =>
      'Gespeichert. Wird synchronisiert, sobald die Verbindung zurück ist.';

  @override
  String get fzTitle => 'Portionen einfrieren?';

  @override
  String get fzSave => 'Einfrieren';

  @override
  String get notNow => 'Jetzt nicht';

  @override
  String get fastIn => 'Fasten';

  @override
  String get fastCanEat => 'Du kannst essen';

  @override
  String fastLeft(String left, String time) {
    return 'Noch $left · Essen um $time';
  }

  @override
  String fastUntil(String time) {
    return 'Bis $time';
  }

  @override
  String get shWeekReady =>
      'Deine Woche steht: Mittagessen, Abendessen und Einkaufsliste';

  @override
  String get comingSoon => 'Demnächst';

  @override
  String psSummary(int distinct, int lines) {
    return '$distinct verschiedene Produkte · $lines Käufe';
  }

  @override
  String get errNoConnection =>
      'Anscheinend keine Verbindung. Versuch es gleich noch einmal.';

  @override
  String get errBadLogin => 'E-Mail oder Passwort ist falsch.';

  @override
  String get errConfirmEmail =>
      'Bestätige deine E-Mail (schau in dein Postfach) und versuch es erneut.';

  @override
  String get errSession =>
      'Deine Sitzung ist abgelaufen. Melde dich erneut an.';

  @override
  String get errPermission =>
      'Dazu hast du in diesem Haushalt keine Berechtigung.';

  @override
  String get errRateLimit =>
      'Zu viele Anfragen hintereinander. Versuch es später.';

  @override
  String get errExists => 'Das gibt es schon.';

  @override
  String get errUpload =>
      'Bild konnte nicht hochgeladen werden. Versuch ein kleineres.';

  @override
  String get errGeneric => 'Etwas ist schiefgelaufen. Versuch es erneut.';

  @override
  String get errBadQuantity => 'Gib eine gültige Menge ein.';

  @override
  String get errRecipeComplete => 'Rezept konnte nicht ergänzt werden';

  @override
  String get errRecipeImport =>
      'Das Rezept aus dem Link konnte nicht importiert werden';

  @override
  String get someone => 'Jemand';

  @override
  String get reward => 'Belohnung';

  @override
  String remKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tasks': 'Aufgaben mit Uhrzeit',
      'notes': 'Notizen mit Erinnerung',
      'kitchen': 'Gefrierfach und Kochen',
      'expiry': 'Ablaufende Produkte',
      'other': 'Haushaltswoche',
    });
    return '$_temp0';
  }

  @override
  String remTaskOne(String title) {
    return 'Jetzt: $title';
  }

  @override
  String remTaskMany(int count) {
    return '$count Aufgaben stehen an';
  }

  @override
  String get remTaskOneBody =>
      'Wenn du fertig bist, hake sie ab und sammle Punkte.';

  @override
  String remTaskManyBody(String list) {
    return '$list. Hake sie danach ab und sammle Punkte.';
  }

  @override
  String remExpiryOne(String name) {
    return 'Läuft morgen ab: $name';
  }

  @override
  String remExpiryMany(int count) {
    return 'Morgen laufen $count Produkte ab';
  }

  @override
  String get remExpiryBody =>
      'Koch heute damit oder friere ein, was du nicht brauchst.';

  @override
  String remStreakMilestone(int days) {
    return 'Heute erreichst du $days Tage';
  }

  @override
  String get remStreakMilestoneBody =>
      'Hake eine Aufgabe ab oder trage eine Mahlzeit ein und feiere.';

  @override
  String remStreakDays(int days) {
    return '$days Tage Haushalt im Griff';
  }

  @override
  String get remStreakDaysBody =>
      'Hake eine Aufgabe ab oder trage eine Mahlzeit ein, um die Serie zu halten.';

  @override
  String get remHowIsHome => 'Wie läuft es heute zu Hause?';

  @override
  String get remHowIsHomeBody =>
      'Eine Kleinigkeit reicht für einen weiteren Tag in deiner Serie.';

  @override
  String get remStreakAlive => 'Deine Serie läuft noch';

  @override
  String get remStreakAliveBody =>
      'Trag ein, was du gegessen hast, oder hake vor dem Schlafen eine Aufgabe ab.';

  @override
  String listAnd(String head, String last) {
    return '$head und $last';
  }

  @override
  String listMore(String items, int count) {
    return '$items und $count weitere';
  }

  @override
  String get planMovedLater => 'Ich verschiebe es auf später';

  @override
  String get planTheDish => 'das Gericht';

  @override
  String planMovedTo(String recipe, String day) {
    return '$recipe auf $day verschoben';
  }

  @override
  String weekday(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'Montag',
      '2': 'Dienstag',
      '3': 'Mittwoch',
      '4': 'Donnerstag',
      '5': 'Freitag',
      '6': 'Samstag',
      'other': 'Sonntag',
    });
    return '$_temp0';
  }

  @override
  String weekdayShortName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'Mo',
      '2': 'Di',
      '3': 'Mi',
      '4': 'Do',
      '5': 'Fr',
      '6': 'Sa',
      'other': 'So',
    });
    return '$_temp0';
  }

  @override
  String get prepShopTitle => 'Einkaufen';

  @override
  String prepShopLine(String day) {
    return 'Zum Vorkochen am $day';
  }

  @override
  String get prepCookTitle => 'Vorkochen';

  @override
  String get prepAutoTapers =>
      'Die Dosen werden automatisch in Meine Küche eingetragen';

  @override
  String get prepThawTitle => 'Vom Gefrierfach in den Kühlschrank';

  @override
  String prepThawLine(String recipe, int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dosen',
      one: '1 Dose',
    );
    return '$recipe: $_temp0 für $day';
  }

  @override
  String get taperFresh => 'frisch gemacht';

  @override
  String taperFridge(String days) {
    return 'Kühlschrank für $days';
  }

  @override
  String taperFreezer(String days) {
    return 'Gefrierfach für $days';
  }

  @override
  String stepPrepare(String recipe) {
    return '$recipe vorbereiten';
  }

  @override
  String stepUseAppliance(String appliance, String recipes) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Ofen anschalten',
      'stovetop': 'Herd anschalten',
      'pot': 'Topf anschalten',
      'airfryer': 'Heißluftfritteuse anschalten',
      'microwave': 'Mikrowelle anschalten',
      'blender': 'Mixer anschalten',
      'other': '$appliance nutzen',
    });
    return '$_temp0 für $recipes';
  }

  @override
  String comidasTab(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'plan': 'Plan',
      'recipes': 'Rezepte',
      'other': 'Tagebuch',
    });
    return '$_temp0';
  }

  @override
  String bannerExpiring(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Läuft bald ab',
    );
    return '$_temp0';
  }

  @override
  String get bannerIdeas => 'Ideen';

  @override
  String get bannerHide => 'Bis morgen ausblenden';

  @override
  String get loading => 'Lädt';

  @override
  String get mascot => 'Maskottchen';

  @override
  String voiceStep(int n) {
    return 'Schritt $n.';
  }

  @override
  String voiceTime(String what) {
    return 'Zeit ist um. $what.';
  }

  @override
  String get voiceLastStep => 'Das ist der letzte Schritt.';

  @override
  String get voiceNoTime => 'Dieser Schritt hat keine Zeit.';

  @override
  String voiceTimer(int minutes) {
    return 'Timer für $minutes Minuten.';
  }

  @override
  String get voiceNoTimers => 'Keine Timer.';

  @override
  String get voiceStopped => 'Gestoppt.';

  @override
  String get voiceNoIngredients => 'Keine Zutatenliste.';

  @override
  String unitOne(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'Stück',
      'diente': 'Zehe',
      'loncha': 'Scheibe',
      'lata': 'Dose',
      'bote': 'Glas',
      'bolsa': 'Beutel',
      'comida': 'Mahlzeit',
      'cucharada': 'EL',
      'cucharadita': 'TL',
      'pizca': 'Prise',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitMany(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'Stück',
      'diente': 'Zehen',
      'loncha': 'Scheiben',
      'lata': 'Dosen',
      'bote': 'Gläser',
      'bolsa': 'Beutel',
      'comida': 'Mahlzeiten',
      'cucharada': 'EL',
      'cucharadita': 'TL',
      'pizca': 'Prisen',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitShort(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'Stk',
      'cucharada': 'EL',
      'cucharadita': 'TL',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitToTaste(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'a_ojo': 'nach Augenmaß',
      'other': 'nach Geschmack',
    });
    return '$_temp0';
  }

  @override
  String aiItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'hogar': 'Haushalt/Putzen',
      'other': 'Lebensmittel',
    });
    return '$_temp0';
  }

  @override
  String aiKindShort(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'prep': 'Vorbereitet',
      'dish': 'Fertiges Gericht',
      'other': 'Zutat',
    });
    return '$_temp0';
  }

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get hhSettingsSub => 'Nutzungsmodus, Aussehen, Hinweise und Land';

  @override
  String get hhCustomizeHomeSub => 'Karten und Kurzbefehle auf Heute';

  @override
  String get tskWeekShare => 'Verteilung der Woche';

  @override
  String get tskWeekShareEmpty =>
      'Diese Woche hat noch niemand Aufgaben erledigt.';

  @override
  String get tskYourTurn => 'Du bist dran';

  @override
  String get tskYouShort => 'Du';

  @override
  String get shopInStore => 'Ladenmodus';

  @override
  String shopInStoreAt(String store) {
    return 'Du bist bei $store';
  }

  @override
  String get planCookNow => 'Jetzt kochen';

  @override
  String get planEaten => 'Gegessen';

  @override
  String get rdToShopping => 'Auf die Liste';

  @override
  String get rdInList => 'Auf der Liste';

  @override
  String get shopCompare => 'Märkte vergleichen';

  @override
  String get shopCompareTitle => 'Wo ist es am günstigsten?';

  @override
  String get shopCompareCheapest => 'Am günstigsten';

  @override
  String shopCompareFound(int found, int total) {
    return '$found von $total Produkten';
  }

  @override
  String shopCompareCommon(int count) {
    return 'Verglichen mit den $count Produkten, die überall da sind';
  }

  @override
  String get shopComparePartial => 'Wenige Produkte';

  @override
  String get shopComparePartialWhy =>
      'Ihre Website zeigt kaum Preise. Scanne einen Kassenbon von dort, dann siehst du deine.';

  @override
  String get shopCompareFromTickets => 'Preis vom Kassenbon';

  @override
  String get shopCompareSetMain => 'Hier einkaufen';

  @override
  String get shopCompareIsMain => 'Dein Markt';

  @override
  String get shopCompareNote =>
      'Preise von der Website jedes Markts (jeden Montag aktualisiert) und von gescannten Kassenbons. Im Laden können sie abweichen.';

  @override
  String get shopCompareEmpty =>
      'Deine Produkte wurden in keinem Markt gefunden.';

  @override
  String get shopCompareError => 'Vergleich nicht möglich.';

  @override
  String get shopCompareRetry => 'Erneut versuchen';

  @override
  String shopCompareMissing(String names) {
    return 'Nicht gefunden: $names';
  }

  @override
  String get shopCompareOneStore => '1 Markt';

  @override
  String get shopCompareTwoStores => 'Auf 2 aufteilen';

  @override
  String shopCompareSplitSave(String amount) {
    return 'Du sparst ≈ $amount';
  }

  @override
  String get shopCompareSplitSame => 'Gleicher Preis in 1 oder 2 Märkten';

  @override
  String shopCompareSplitCombined(String total) {
    return 'Gesamt für beide: ≈ $total';
  }

  @override
  String get shopCompareSplitOnlyHere => 'Nur hier';

  @override
  String shopCompareMissingOne(String name) {
    return 'ohne $name';
  }

  @override
  String shopCompareMissingMany(int count) {
    return '$count fehlen';
  }

  @override
  String get shopCompareNotHere => 'Keine Daten';

  @override
  String get shopCompareNotCounted => 'nicht in Summe';

  @override
  String shopCompareSplitMissing(String names) {
    return 'Bleiben in dieser Liste: $names';
  }

  @override
  String get shopCompareSplitBtn => 'In 2 Listen teilen';

  @override
  String shopCompareSplitDone(
    String storeA,
    int countA,
    String storeB,
    int countB,
  ) {
    return 'Liste geteilt: $storeA ($countA) und $storeB ($countB)';
  }

  @override
  String get shopCompareScopeNearby => 'In deiner Nähe';

  @override
  String get shopCompareScopeMine => 'Deine Märkte';

  @override
  String get shopCompareScopeAll => 'Alle';

  @override
  String get shopCompareLocating => 'Suche Märkte in deiner Nähe…';

  @override
  String shopCompareNearbyCount(int count) {
    return '$count Märkte in der Nähe';
  }

  @override
  String get shopCompareChangePlace => 'Ort ändern';

  @override
  String get shopCompareUseGps => 'Meinen Standort nutzen';

  @override
  String get shopComparePlaceHint => 'Stadt oder PLZ (z. B. Berlin)';

  @override
  String get shopCompareSearch => 'Suchen';

  @override
  String get shopCompareLocationDenied =>
      'Kein Standortzugriff. Gib eine Stadt oder PLZ ein:';

  @override
  String get shopComparePlaceNotFound =>
      'Ort nicht gefunden. Versuch eine andere Stadt oder PLZ.';

  @override
  String shopCompareNearbyNoCatalog(String names) {
    return 'Auch in der Nähe (ohne Online-Katalog): $names. Scanne einen Kassenbon, um Preise zu nutzen.';
  }

  @override
  String shopCompareNearbyEmpty(String place) {
    return 'In $place haben wir noch keine Preise zum Vergleichen dieser Liste.';
  }

  @override
  String get shopCompareShowAll => 'Alle Märkte zeigen';

  @override
  String get hhDetectNearby => 'In meiner Nähe erkennen';

  @override
  String hhDetectedIn(String place) {
    return 'Gefunden in $place';
  }

  @override
  String get tskCatchUp => 'Aufholen';

  @override
  String get tskCatchUpExplain =>
      'Wiederkehrende Aufgaben springen zum nächsten Termin, einmalige auf heute. Sie werden nicht als erledigt markiert und bringen keine Punkte.';

  @override
  String get tskCaughtUp => 'Fertig, du bist auf dem Laufenden';

  @override
  String get captureTitle => 'Notieren';

  @override
  String get captureToShopping => 'Einkauf';

  @override
  String get captureToPantry => 'Zuhause';

  @override
  String get captureToTask => 'Aufgabe';

  @override
  String get captureHintShopping => 'Milch, Brot und Eier';

  @override
  String get captureHintPantry => 'Was du gerade gekauft hast';

  @override
  String get captureHintTask => 'Klempner anrufen';

  @override
  String get captureSave => 'Notieren';

  @override
  String captureDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notiert',
      one: 'Notiert',
    );
    return '$_temp0';
  }

  @override
  String get onbFoodTitle => 'Gibt es etwas, das bei euch niemand essen darf?';

  @override
  String get onbFoodHint =>
      'Der Essensplan schlägt es nie vor. Du kannst es in deinem Profil ändern.';

  @override
  String get onbFoodNone => 'Wir essen alles';

  @override
  String get onbFoodAllergies => 'Allergien oder Unverträglichkeiten';

  @override
  String get onbFoodDiet => 'Ernährung';

  @override
  String get onbFoodVeg => 'Vegetarisch';

  @override
  String get onbFoodVegan => 'Vegan';

  @override
  String rdAllergyWarn(String allergen) {
    return 'Enthält $allergen, und jemand bei euch verträgt das nicht.';
  }

  @override
  String rdDietWarn(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegana': 'vegan',
      'pescetariana': 'pescetarisch',
      'other': 'vegetarisch',
    });
    return 'Passt nicht zur Ernährung bei euch ($_temp0).';
  }

  @override
  String remDefrostOne(String name) {
    return 'Nimm $name aus dem Gefrierfach';
  }

  @override
  String remDefrostMany(int count) {
    return 'Nimm $count Gerichte aus dem Gefrierfach';
  }

  @override
  String get remDefrostBody =>
      'Stell es heute Abend in den Kühlschrank, dann ist es morgen fertig.';

  @override
  String get remBatchTomorrow => 'Morgen wird vorgekocht';

  @override
  String remBatchTomorrowBody(int servings) {
    return '$servings Portionen. Schau vor dem Schlafen, ob alles da ist.';
  }

  @override
  String get shopShareList => 'Liste senden';

  @override
  String shopShareTitle(String name) {
    return 'Einkaufsliste: $name';
  }

  @override
  String get shopShareFooter => 'Erstellt mit PrezHome';

  @override
  String get shopShareCopied => 'Liste kopiert: füge sie ein, wo du willst';

  @override
  String get hhSendInvite => 'Einladung senden';

  @override
  String hhInviteMessage(String code) {
    return 'Komm in unser Zuhause bei PrezHome! So teilen wir Essensplan, Einkaufsliste und Aufgaben.\n\n1. Installiere PrezHome und erstelle dein Konto.\n2. Kopiere diese Nachricht und tippe auf „Ich wurde in ein Zuhause eingeladen“: Der Code wird automatisch eingetragen.\n\nCode: $code';
  }

  @override
  String homeDefrostTomorrow(String names) {
    return 'Für morgen aus dem Gefrierfach nehmen: $names';
  }

  @override
  String get homeDefrostTomorrowSub =>
      'Heute Abend in den Kühlschrank, morgen ist es fertig';

  @override
  String homeOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count überfällige Aufgaben',
      one: '1 überfällige Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String get homeOverdueSub =>
      'Wiederkehrende rücken auf ihren nächsten Termin, einmalige auf heute';

  @override
  String homeTomorrowTag(String meal) {
    return 'Morgen · $meal';
  }

  @override
  String get homeYouHaveAll => 'Du hast alles zu Hause';

  @override
  String homePutFor(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'lunch': 'Heute zum Mittagessen',
      'other': 'Heute zum Abendessen',
    });
    return '$_temp0';
  }

  @override
  String get homeNextWeekEmpty => 'Die nächste Woche ist leer';

  @override
  String get homeNextWeekSub =>
      'Ich fülle sie mit dem, was euch am besten geschmeckt hat, und mache die Liste fertig.';

  @override
  String get homeNextWeekGo => 'Planen';

  @override
  String get winsTitle => 'Dein Monat zu Hause';

  @override
  String get winsRescued => 'vor dem Ablauf verbraucht';

  @override
  String get winsThrown => 'weggeworfen';

  @override
  String get winsMeals => 'Mahlzeiten zu Hause';

  @override
  String get winsTasks => 'erledigte Aufgaben';

  @override
  String winsThrownLess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Produkte weniger weggeworfen als letzten Monat',
      one: '1 Produkt weniger weggeworfen als letzten Monat',
    );
    return '$_temp0';
  }

  @override
  String get winsEmpty =>
      'Sobald du Vorrat, Plan und Aufgaben nutzt, siehst du hier deinen Monat.';

  @override
  String get proHeadline =>
      'Mehr Hilfe bei dem, was dich am meisten Zeit kostet';

  @override
  String get proHeadlineSub =>
      'Mehr Kassenbons, mehr Rezepte aus Links und Fotos und mehr Ideen jeden Monat. Ein Abo gilt für den ganzen Haushalt.';

  @override
  String pantryShelf(String shelf) {
    String _temp0 = intl.Intl.selectLogic(shelf, {
      'preparados': 'Gerichte und Fertiges',
      'verduraFruta': 'Obst und Gemüse',
      'carnePescado': 'Fleisch und Fisch',
      'lacteos': 'Milchprodukte und Eier',
      'bebidas': 'Getränke',
      'panCereales': 'Brot, Nudeln und Reis',
      'conservas': 'Konserven',
      'dulces': 'Süßes und Snacks',
      'otros': 'Sonstiges',
      'other': '$shelf',
    });
    return '$_temp0';
  }

  @override
  String homeDoneOf(int done, int total) {
    return '$done von $total erledigt';
  }

  @override
  String get shopPackSizeEdit => 'Packungsgröße…';

  @override
  String shopPackSizeTitle(String name) {
    return 'Wie viel enthält jede Packung $name?';
  }

  @override
  String get shopPackSizeHint =>
      'Zum Beispiel 570 g, oder 2 Stk. in einer Packung mit 2 Lava Cakes. Die Einkaufsliste zählt ganze Packungen und der Vorrat zieht nur ab, was jedes Rezept verbraucht.';

  @override
  String get shopLeaveStore => 'Ladenmodus beenden';

  @override
  String shopAllBoughtAsk(int count) {
    return 'Alle $count Produkte als gekauft markieren?';
  }

  @override
  String get shopAllBoughtAskHint => 'Sie wandern in den Wagen.';

  @override
  String get panLevelHalf => 'Halb voll';

  @override
  String get panLevelLow => 'Fast leer';

  @override
  String get planShowWeek => 'Woche anzeigen';

  @override
  String get planShowDay => 'Tag anzeigen';

  @override
  String get compraSubList => 'Liste';

  @override
  String get compraSubHome => 'Zuhause';

  @override
  String get shopSaveToHome => 'Zuhause speichern';

  @override
  String shopSaveToHomeCount(int count) {
    return 'Zuhause speichern ($count)';
  }

  @override
  String get stkAlreadyInPantryNotice =>
      'Du hast diesen Einkauf vor Kurzem schon zuhause gespeichert. Standardmäßig speichern wir nur die Preise, um Duplikate zu vermeiden.';

  @override
  String get panSearchHint => 'Zuhause suchen…';

  @override
  String get panSearchEmpty => 'Nichts mit diesem Namen gefunden.';

  @override
  String get panUseSoonTitle => 'Bald verbrauchen';

  @override
  String get panOpenedBadge => 'Geöffnet';

  @override
  String panPackLabel(String size) {
    return 'Packung $size';
  }

  @override
  String get panMoveZone => 'Bereich wechseln';

  @override
  String panMovedTo(String zone) {
    return 'Verschoben nach $zone';
  }

  @override
  String get panThawToFridge => 'In den Kühlschrank';

  @override
  String get captureVoiceTooltip => 'Per Sprache eingeben';

  @override
  String get captureVoiceListening => 'Höre zu…';

  @override
  String get captureBarcode => 'Barcode';

  @override
  String get captureTicket => 'Kassenbon';

  @override
  String get captureRecipe => 'Rezept';

  @override
  String get captureMeal => 'Was ich gegessen habe';

  @override
  String get mealQuickTitle => 'Eintragen, was ich gegessen habe';

  @override
  String get mealQuickHint => 'Ein Keks, 2 Scheiben Toast mit Öl…';

  @override
  String get mealQuickSave => 'Eintragen';

  @override
  String get mealQuickPhoto => 'Mit einem Foto';

  @override
  String get mealQuickRepeat => 'Das Übliche';

  @override
  String mealQuickDone(String name, String kcal) {
    return 'Eingetragen: $name · $kcal kcal';
  }

  @override
  String mealQuickDoneNoKcal(String name) {
    return 'Eingetragen: $name. Kalorien konnten nicht berechnet werden; trage sie im Tagebuch nach.';
  }

  @override
  String get mealQuickError =>
      'Eintragen hat nicht geklappt. Versuche es noch einmal.';

  @override
  String get onbCountryLabel => 'Land';

  @override
  String get onbPickCountry => 'Wähle dein Land';

  @override
  String get onbSummaryTitle => 'So sieht euer Zuhause aus';

  @override
  String get recFilterReady => 'Mit dem, was ich habe';

  @override
  String recPantryReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du kannst jetzt sofort $count deiner Rezepte kochen',
      one: 'Du kannst jetzt sofort 1 deiner Rezepte kochen',
    );
    return '$_temp0';
  }

  @override
  String get rdCookedIt => 'Habe ich gekocht';

  @override
  String get rdCookedShort => 'Fertig';

  @override
  String get pcTitle => 'Guten Appetit!';

  @override
  String get pcDeductTitle => 'Von Zuhause abziehen';

  @override
  String pcDeductSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zutaten werden aktualisiert',
      one: '1 Zutat wird aktualisiert',
    );
    return '$_temp0';
  }

  @override
  String get pcNoIngredients => 'Keine Zutaten zum Abziehen in Zuhause.';

  @override
  String get pcAddFromPantry => 'Etwas aus dem Vorrat hinzufügen';

  @override
  String get pcEditHint =>
      'Tippe die Mengen an, wenn du etwas anderes verbraucht hast: die App lernt es.';

  @override
  String get pcLearnNote =>
      'Alles klar. Wenn du dieses Rezept das nächste Mal kochst, mache ich es so.';

  @override
  String get pcNotUsed => 'Nicht verwendet';

  @override
  String get pcPickTitle => 'Was hast du noch verwendet?';

  @override
  String get pcSearchPantry => 'Im Vorrat suchen';

  @override
  String pcMoreItems(int count) {
    return 'und $count weitere';
  }

  @override
  String get pcLeftoversTitle => 'Reste übrig?';

  @override
  String get pcLeftoversHint => 'Als fertiges Gericht in Zuhause speichern';

  @override
  String get pcFridgeLabel => 'Kühlschrank (Dose)';

  @override
  String get pcFridgeHint => 'Hält ~3 Tage';

  @override
  String get pcFreezerLabel => 'Gefrierfach';

  @override
  String get pcFreezerGreat => 'Lässt sich super einfrieren';

  @override
  String get pcFreezerHint => 'Bereit für einen anderen Tag';

  @override
  String pcServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Portionen',
      one: '1 Portion',
      zero: '0',
    );
    return '$_temp0';
  }

  @override
  String get pcConfirm => 'In Zuhause speichern';

  @override
  String get pcJustClose => 'Fertig';

  @override
  String pcSummaryDeducted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zutaten abgezogen',
      one: '1 Zutat abgezogen',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFridge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Portionen im Kühlschrank',
      one: '1 Portion im Kühlschrank',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFreezer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Portionen im Gefrierfach',
      one: '1 Portion im Gefrierfach',
    );
    return '$_temp0';
  }

  @override
  String get pcUndone => 'Änderungen rückgängig gemacht';

  @override
  String get arImportFromPhoto => 'Screenshot oder Foto hochladen';

  @override
  String get arImportPhotoHint =>
      'Wenn das Rezept nur im Video oder auf Papier steht, lade einen Screenshot hoch.';

  @override
  String get hhPacks => 'Übliche Packungsgrößen';

  @override
  String get hhPacksSub =>
      'Was jede Packung enthält, die du immer gleich kaufst: Kichererbsen 570 g, Milch 1 L. Der Einkauf zählt ganze Packungen und Zu Hause zieht ab, was jedes Rezept verbraucht.';

  @override
  String get packsEmpty =>
      'Noch keine Packungsgrößen gespeichert. Füge die hinzu, die du immer in derselben Größe kaufst.';

  @override
  String get packsAdd => 'Packungsgröße hinzufügen';

  @override
  String get packsNameHint => 'Produkt (z. B. Kichererbsen)';

  @override
  String get hhLearned => 'Was die App gelernt hat';

  @override
  String get hhLearnedShort =>
      'Packungen pro Laden und was du beim Kochen verbrauchst';

  @override
  String get hhLearnedSub =>
      'Was die App darüber gelernt hat, wie du einkaufst und kochst. Tippe zum Ändern oder lösche es, dann rechnet die App wieder selbst.';

  @override
  String get learnedWhichStore => 'In welchem Laden?';

  @override
  String get learnedAnyStore => 'In jedem Laden';

  @override
  String get learnedCooking => 'Beim Kochen';

  @override
  String get learnedCookingSub =>
      'Was du bei „Von Zuhause abziehen“ korrigiert hast. Gilt jedes Mal, wenn du dieses Rezept kochst, auch beim Abziehen des Plans.';

  @override
  String learnedPerRecipe(String amount) {
    return '$amount pro Rezept';
  }

  @override
  String get learnedCounting => 'Wie du zählst';

  @override
  String get learnedCountingSub =>
      'Was du bei „Zählen in“ auf der Einkaufsliste gewählt hast.';

  @override
  String get learnedZones => 'Wo du es aufbewahrst';

  @override
  String get learnedZonesSub =>
      'Produkte, die du umgeräumt hast. Beim nächsten Mal kommen sie dorthin (Dosen und Gerichte zählen nicht).';

  @override
  String get learnedExpiry => 'Wie lange sie halten';

  @override
  String get learnedExpirySub =>
      'Wie lange Produkte halten, wenn du ihr Datum korrigiert hast, ab dem Tag, an dem sie ins Haus kommen.';

  @override
  String learnedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get learnedEmpty =>
      'Noch nichts gelernt. Wenn du eine Packung in der Einkaufsliste änderst oder korrigierst, was nach dem Kochen aus dem Vorrat geht, erscheint es hier.';

  @override
  String packsForStore(String store) {
    return 'Bei $store';
  }

  @override
  String get hhPacksShort => 'Kichererbsen 570 g, Milch 1 L…';

  @override
  String get captureToNote => 'Notiz';

  @override
  String get captureHintNote => 'Was dir gerade einfällt';

  @override
  String get inboxTitle => 'Zu sortieren';

  @override
  String get inboxHint =>
      'Was du mit + notiert hast. Tippe, um es auf die Einkaufsliste zu setzen, eine Aufgabe daraus zu machen oder dich erinnern zu lassen.';

  @override
  String get inboxEmptyTitle => 'Nichts zu sortieren';

  @override
  String get inboxEmptyHint =>
      'Notiere alles mit + und entscheide später, was es ist.';

  @override
  String get inboxToShopping => 'Auf die Einkaufsliste';

  @override
  String get inboxToTask => 'Als Aufgabe';

  @override
  String get inboxRemind => 'Erinnere mich…';

  @override
  String get inboxDone => 'Erledigt (löschen)';

  @override
  String get inboxToShoppingDone => 'Auf die Einkaufsliste gesetzt';

  @override
  String get inboxToTaskDone => 'Ist jetzt eine Aufgabe';

  @override
  String inboxPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sachen zu sortieren',
      one: '1 Sache zu sortieren',
    );
    return '$_temp0';
  }

  @override
  String get inboxPendingSub => 'Was du mit + notiert hast';

  @override
  String get remNoteBody => 'Du hast das für jetzt notiert.';

  @override
  String planEveryMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Alle $months Monate',
      one: 'Jeden Monat',
    );
    return '$_temp0';
  }

  @override
  String planEveryYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Alle $years Jahre',
      one: 'Jedes Jahr',
    );
    return '$_temp0';
  }

  @override
  String maintPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'fridge': 'Kühlschrank putzen',
      'washer': 'Waschmaschine reinigen',
      'filters': 'Filter reinigen',
      'oven': 'Backofen putzen',
      'mattress': 'Matratze wenden',
      'curtains': 'Vorhänge waschen',
      'boiler': 'Heizung warten lassen',
      'other': 'Auto zum TÜV',
    });
    return '$_temp0';
  }

  @override
  String get tskMaintTitle => 'Haus-Wartung';

  @override
  String get tskMaintHint =>
      'Was alle paar Monate ansteht. Wir erinnern dich, wenn es so weit ist.';

  @override
  String get tskMaintSuggest => 'Mit einem Tipp hinzufügen';

  @override
  String tskMaintNext(String date) {
    return 'Fällig am $date';
  }

  @override
  String get tskMaintAsk => 'Wann hast du es zuletzt gemacht?';

  @override
  String get tskMaintDueNow => 'Ist jetzt fällig';

  @override
  String get tskMaintDueNowSub => 'Erscheint heute in deinen Aufgaben';

  @override
  String get tskMaintRecent => 'Habe ich vor Kurzem gemacht';

  @override
  String tskMaintRecentSub(String when) {
    return 'Wieder am $when';
  }

  @override
  String get tskMaintAdded => 'Zur Wartung hinzugefügt';

  @override
  String get tskMaintHide => 'Vorschläge ausblenden';

  @override
  String tskMaintMore(int count) {
    return '$count weitere anzeigen';
  }

  @override
  String get pcDiaryTitle => 'Ins Tagebuch eintragen';

  @override
  String pcDiarySub(int kcal) {
    return '1 Portion · $kcal kcal, bei der aktuellen Mahlzeit';
  }

  @override
  String get pcDiaryOnly => 'Ins Tagebuch eintragen';

  @override
  String get pcSummaryDiary => 'Im Tagebuch eingetragen';

  @override
  String get hhLookTitle => 'Stil';

  @override
  String hhLookName(String look) {
    String _temp0 = intl.Intl.selectLogic(look, {
      'calida': 'Warme Küche',
      'other': 'Klassisch',
    });
    return '$_temp0';
  }

  @override
  String warmMinutes(int n) {
    return '$n Min.';
  }

  @override
  String warmServings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Portionen',
      one: '1 Portion',
    );
    return '$_temp0';
  }

  @override
  String get warmCookNow => 'Jetzt kochen';

  @override
  String get warmSeePlan => 'Plan ansehen';

  @override
  String get warmToBuy => 'Einzukaufen';

  @override
  String get warmUseUp => 'Bald aufbrauchen';

  @override
  String get warmTasks => 'Offene Aufgaben';

  @override
  String warmDoneToday(int n) {
    return '$n heute erledigt';
  }

  @override
  String get warmNothingPlanned => 'Noch nichts geplant';

  @override
  String get gsTitle => 'Suchen';

  @override
  String get gsHint => 'Rezepte, Produkte, Aufgaben…';

  @override
  String get gsTip =>
      'Suche in deiner Liste, deinem Vorrat, deinen Rezepten und Aufgaben.';

  @override
  String get gsClear => 'Löschen';

  @override
  String gsSection(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'shopping': 'Auf der Liste',
      'pantry': 'Zu Hause',
      'recipe': 'Rezepte',
      'other': 'Aufgaben',
    });
    return '$_temp0';
  }

  @override
  String gsNothing(String q) {
    return 'Nichts gefunden für „$q“.';
  }

  @override
  String gsAddToList(String q) {
    return '„$q“ zur Liste hinzufügen';
  }

  @override
  String gsAdded(String q) {
    return '„$q“ ist auf der Liste';
  }

  @override
  String get gsAddFailed =>
      'Konnte nicht hinzugefügt werden. Versuch es noch einmal.';

  @override
  String get gsBought => 'im Wagen';

  @override
  String wToBuy(int n) {
    return '$n einzukaufen';
  }

  @override
  String wTasks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n offene Aufgaben',
      one: '1 offene Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String get wsTitle => 'Deine Woche zu Hause';

  @override
  String get wsClose => 'Zusammenfassung schließen';

  @override
  String get wsMeals => 'Mahlzeiten zu Hause';

  @override
  String get wsSpent => 'laut Kassenbons';

  @override
  String get wsRescued => 'rechtzeitig verbraucht';

  @override
  String get wsTasks => 'Aufgaben erledigt';

  @override
  String wsThrownLess(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Sachen weniger weggeworfen als letzte Woche.',
      one: '1 Sache weniger weggeworfen als letzte Woche.',
    );
    return '$_temp0';
  }

  @override
  String get wsNothingThrown => 'Diese Woche wurde nichts weggeworfen.';

  @override
  String wsThrown(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Sachen wurden weggeworfen.',
      one: '1 Sache wurde weggeworfen.',
    );
    return '$_temp0';
  }

  @override
  String get colTitle => 'Meine Sammlung';

  @override
  String colIntro(int won, int total) {
    return 'Du hast $won von $total. Jede volle Haushaltswoche (6 von 7 Tagen erledigt) bringt euch einer neuen Illustration näher.';
  }

  @override
  String colWon(int n) {
    return 'Gewonnen mit $n vollen Wochen';
  }

  @override
  String colLocked(int n, int left) {
    return 'Mit $n vollen Wochen. Noch $left.';
  }

  @override
  String colDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Wochen',
      one: '1 Woche',
    );
    return '$_temp0';
  }

  @override
  String get colWonShort => 'Gewonnen';

  @override
  String colMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Noch $n Wochen',
      one: 'Noch 1 Woche',
    );
    return '$_temp0';
  }

  @override
  String get wtTitle => 'Dein Gewicht';

  @override
  String get wtEmpty => 'Trag es ab und zu ein und sieh, wie es sich ändert.';

  @override
  String wtChange(String kg) {
    return '$kg kg in einem Monat';
  }

  @override
  String get wtAdd => 'Eintragen';

  @override
  String get wtDialogTitle => 'Dein Gewicht heute';

  @override
  String get wtInvalid => 'Gib ein Gewicht zwischen 20 und 400 kg ein';

  @override
  String planKcalOf(int kcal, int target) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return '$kcalString von $targetString kcal';
  }

  @override
  String get planKcalHint =>
      'Kalorien einer Portion des Geplanten im Vergleich zu deinem Tagesziel';

  @override
  String get sxTitle => 'Geteilte Ausgaben';

  @override
  String get sxTile => 'Geteilte Ausgaben';

  @override
  String get sxTileSub => 'Wer was bezahlt hat und wer wem etwas schuldet';

  @override
  String get sxYou => 'Du';

  @override
  String get sxAdd => 'Ausgabe hinzufügen';

  @override
  String get sxEmpty =>
      'Tragt ein, was jeder für den Haushalt zahlt, und die App sagt euch, wie ihr quitt werdet.';

  @override
  String get sxPending => 'Offen';

  @override
  String get sxEven => 'Ihr seid quitt';

  @override
  String get sxToSettle => 'Um quitt zu sein';

  @override
  String sxTotal(String total, int n) {
    return '$total zu gleichen Teilen auf $n Personen';
  }

  @override
  String sxOwes(String from, String amount, String to) {
    return '$from gibt $to $amount';
  }

  @override
  String get sxSettle => 'Abrechnen';

  @override
  String get sxSettleTitle => 'Abrechnen?';

  @override
  String get sxSettleBody =>
      'Macht die Zahlungen oben. Alle offenen Ausgaben werden als beglichen markiert.';

  @override
  String sxPaidBy(String name, String date) {
    return 'Bezahlt von $name · $date';
  }

  @override
  String get sxDelete => 'Ausgabe löschen';

  @override
  String get sxAmount => 'Betrag';

  @override
  String get sxAmountInvalid => 'Gib einen Betrag über 0 ein';

  @override
  String get sxConcept => 'Beschreibung';

  @override
  String get sxConceptHint => 'Einkauf, Strom, Internet…';

  @override
  String get sxDefaultConcept => 'Haushaltsausgabe';

  @override
  String get sxWhoPaid => 'Wer hat bezahlt?';

  @override
  String get pushChannel => 'Haushalts-Hinweise';

  @override
  String get pushShoppingTitle => 'Geht einkaufen';

  @override
  String pushShoppingBody(String who) {
    return '$who geht einkaufen. Fehlt etwas? Setz es auf die Liste.';
  }

  @override
  String get pushTaskTitle => 'Du hast eine neue Aufgabe';

  @override
  String pushTaskBody(String who, String task) {
    return '$who hat dir gegeben: $task';
  }

  @override
  String get pushShopAction => 'Dem Haushalt sagen, dass du einkaufen gehst';

  @override
  String get pushShopSent =>
      'Gesendet. Was sie hinzufügen, erscheint auf der Liste.';

  @override
  String get pushShopNobody =>
      'Sonst hat noch niemand im Haushalt Hinweise aktiviert.';

  @override
  String get pushNotReady => 'Hinweise sind noch nicht aktiviert.';

  @override
  String get pushShopFailed =>
      'Konnte nicht gesendet werden. Versuch es noch mal.';

  @override
  String get kindReady => 'Fertiggericht';

  @override
  String get kindFromFreezer => 'Aus dem Gefrierfach';

  @override
  String get kindNoCook => 'Ohne Kochen';

  @override
  String get kindSeeRecipe => 'Rezept ansehen';

  @override
  String get kindNow => 'Jetzt';

  @override
  String get kindDone => 'Erledigt';

  @override
  String get kindNoCookSwitch => 'Kein Kochen nötig';

  @override
  String get kindNoCookSwitchSub =>
      'Wie ein Kaffee oder Joghurt: erscheint nicht im Kochmodus oder beim Vorkochen.';

  @override
  String get ncAction => 'Heute keine Lust';

  @override
  String get ncTitle => 'Worauf hast du stattdessen Lust?';

  @override
  String get ncBody =>
      'Das hast du schon fertig. Das heutige Rezept rückt auf den nächsten freien Tag der Woche.';

  @override
  String get ncDishes => 'Schon fertig zu Hause';

  @override
  String get ncFrozen => 'Im Gefrierfach, muss auftauen';

  @override
  String get ncFridge => 'Im Kühlschrank';

  @override
  String get ncReady => 'Deine Fertiggerichte';

  @override
  String get ncAtHome => 'Hast du zu Hause';

  @override
  String get ncNotAtHome => 'Keins mehr da';

  @override
  String get ncQuick => 'Etwas Schnelles';

  @override
  String get ncNothing =>
      'Keine Reste, Fertiggerichte oder schnellen Rezepte. Fertiggerichte, die du im Plan speicherst, erscheinen hier.';

  @override
  String get ncOut => 'Heute essen wir auswärts';

  @override
  String get ncDoneNoMove => 'Erledigt, heute wird nicht gekocht.';

  @override
  String ncDoneMoved(String title, String day) {
    return 'Erledigt. $title rückt auf $day.';
  }

  @override
  String get recUsual => 'Eure Klassiker';

  @override
  String get apTitle => 'In den Plan';

  @override
  String get apDay => 'Tag';

  @override
  String get apMeal => 'Mahlzeit';

  @override
  String get apToday => 'Heute';

  @override
  String get apTomorrow => 'Morgen';

  @override
  String get apAdd => 'Zum Plan hinzufügen';

  @override
  String apDone(String meal, String day) {
    return 'Hinzugefügt: $meal am $day.';
  }

  @override
  String get recReadyMeals => 'Deine Fertiggerichte';

  @override
  String get recReadyRemove => 'Aus deinen Fertiggerichten entfernen';

  @override
  String get rlTitle => 'Bei deinen Fertiggerichten speichern?';

  @override
  String get rlBody =>
      'Das hast du fertig gekauft. Wenn du es speicherst, schlage ich es an Tagen ohne Kochlust vor.';

  @override
  String get rlYes => 'Speichern';

  @override
  String get rlNo => 'Jetzt nicht';

  @override
  String get pgStepRecipes => 'Ich schaue deine Rezepte und Vorräte an…';

  @override
  String get pgStepWeek => 'Ich verteile die Mahlzeiten auf die Woche…';

  @override
  String get pgStepShopping => 'Ich bereite die Einkaufsliste vor…';

  @override
  String pgEmpty(int count, String meals) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mahlzeiten sind leer geblieben',
      one: '1 Mahlzeit ist leer geblieben',
    );
    return '$_temp0, weil Rezepte fehlen für: $meals.';
  }

  @override
  String get pgEmptyAction => 'Ideen';

  @override
  String warmOverdue(int count) {
    return '$count überfällig';
  }

  @override
  String get hiTitle => 'Haus-Infos';

  @override
  String get hiTile => 'Haus-Infos';

  @override
  String get hiTileSub => 'WLAN, wichtige Kontakte und Garantien';

  @override
  String get hiIntro =>
      'Was alle im Haushalt griffbereit haben sollten. Für den ganzen Haushalt sichtbar.';

  @override
  String get hiWifi => 'WLAN';

  @override
  String get hiContacts => 'Kontakte';

  @override
  String get hiAppliances => 'Geräte';

  @override
  String get hiNotes => 'Notizen';

  @override
  String get hiAdd => 'Hinzufügen';

  @override
  String get hiEdit => 'Bearbeiten';

  @override
  String get hiDelete => 'Löschen';

  @override
  String get hiSave => 'Speichern';

  @override
  String get hiDeleted => 'Gelöscht';

  @override
  String get hiCopied => 'Kopiert';

  @override
  String get hiCopy => 'Kopieren';

  @override
  String get hiCopyKey => 'Passwort kopieren';

  @override
  String get hiShareWifi => 'WLAN mit Gästen teilen';

  @override
  String get hiCall => 'Anrufen';

  @override
  String get hiWifiNetwork => 'Netzwerk';

  @override
  String get hiWifiKey => 'Passwort';

  @override
  String get hiFieldWho => 'Wer (Vermieter, Klempner…)';

  @override
  String get hiFieldAppliance => 'Gerät';

  @override
  String get hiFieldTitle => 'Titel';

  @override
  String get hiFieldModel => 'Marke, Modell oder wo die Rechnung ist';

  @override
  String get hiFieldNote => 'Notiz';

  @override
  String get hiFieldPhone => 'Telefon';

  @override
  String get hiFieldWarranty => 'Garantie bis…';

  @override
  String hiWarrantyUntil(String date) {
    return 'Garantie bis $date';
  }

  @override
  String hiWarrantyExpired(String date) {
    return 'Garantie endete am $date';
  }

  @override
  String get hiSugWifi => 'WLAN zu Hause';

  @override
  String get hiSugLandlord => 'Vermieter';

  @override
  String get hiSugPlumber => 'Klempner';

  @override
  String get hiSugInsurance => 'Hausratversicherung';

  @override
  String get hiSugBuilding => 'Hausverwaltung';

  @override
  String get hiSugWasher => 'Waschmaschine';

  @override
  String get hiSugFridge => 'Kühlschrank';

  @override
  String get hiSugBoiler => 'Heizkessel';

  @override
  String get hiSugBins => 'Müllabfuhr-Tage';

  @override
  String get dxTile => 'Meine Daten herunterladen';

  @override
  String get dxTileSub =>
      'Rezepte, Vorrat, Plan, Einkäufe und mehr in einer Datei';

  @override
  String get dxWorking => 'Deine Daten werden vorbereitet…';

  @override
  String get dxError => 'Deine Daten konnten nicht heruntergeladen werden';

  @override
  String get fsFacts => 'Wusstest du?';

  @override
  String get stTabMoney => 'Geld';

  @override
  String get stTabKitchen => 'Küche';

  @override
  String get fsSecMoney => 'Geld und Einkauf';

  @override
  String get fsSecKitchen => 'Küche und Vorrat';

  @override
  String get fsSecHome => 'Zuhause';

  @override
  String get fsSecYou => 'Du';

  @override
  String get fsSecYouNote => 'Nur du siehst das';

  @override
  String get fsFactBoughtCaption => 'Diesen Monat gekauft';

  @override
  String fsFactStoreShare(int count) {
    return '$count von 10 Kassenbons';
  }

  @override
  String get fsFactShopDay => 'Dein Einkaufstag';

  @override
  String fsFactRecord(String place) {
    return 'Rekord-Kassenbon · $place';
  }

  @override
  String fsFactTopRecipe(int count) {
    return 'Am häufigsten gegessen · $count-mal';
  }

  @override
  String get fsFactRescued => 'Diesen Monat vor dem Ablauf gerettet';

  @override
  String fsFactStreak(int best) {
    return 'Tage am Stück · dein Rekord: $best';
  }

  @override
  String fsDayPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Morgens',
      'afternoon': 'Nachmittags',
      'other': 'Abends',
    });
    return '$_temp0';
  }

  @override
  String fsFactDayPart(int count) {
    return '$count von 10 Aufgaben';
  }

  @override
  String get fsFactDistinct => 'Verschiedene Produkte in 6 Monaten';

  @override
  String get fsFactKcal => 'Kcal pro Tag im Schnitt';

  @override
  String fsFactWeight(String date) {
    return 'Seit $date';
  }

  @override
  String get fsByStore => 'Nach Supermarkt';

  @override
  String fsByStoreFooter(String avg, int count) {
    return 'Kassenbon im Schnitt $avg · $count Kassenbons in 6 Monaten';
  }

  @override
  String get fsShopDays => 'An welchem Tag du einkaufst';

  @override
  String get fsShopDaysFooter => 'Kassenbons nach Wochentag, 6 Monate';

  @override
  String get fsPrices => 'Preise in Bewegung';

  @override
  String get fsPricesFooter =>
      'Gleicher Laden, vom ersten bis zum letzten Kauf';

  @override
  String fsPriceSince(String before, String now, String date) {
    return '$before → $now · seit $date';
  }

  @override
  String get fsCheaper => 'Wo es günstiger ist';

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
  String get fsCheaperFooter => 'Letzter Preis in jedem Laden';

  @override
  String get fsBoughtMonth => 'Diesen Monat bisher gekauft';

  @override
  String get fsBoughtFooter => 'Stück auf deinen Kassenbons';

  @override
  String get fsTopRecipes => 'Was ihr am meisten esst';

  @override
  String fsTopRecipesFooter(int now, int before) {
    return 'Verschiedene Gerichte: $now diesen Monat, $before letzten Monat';
  }

  @override
  String get fsTopRecipesEmpty =>
      'Plane Mahlzeiten und sieh eure Lieblingsgerichte.';

  @override
  String get fsWaste => 'Verbraucht und weggeworfen';

  @override
  String get fsRescued => 'Verbraucht';

  @override
  String get fsThrown => 'Weggeworfen';

  @override
  String fsMostThrown(String list) {
    return 'Am häufigsten weggeworfen: $list';
  }

  @override
  String get fsWasteFooter => 'Verbraucht: kurz vor dem Ablauf gegessen';

  @override
  String get fsTaskTop => 'Die häufigsten Aufgaben';

  @override
  String get fsTaskTopFooter => 'Mal in den letzten 3 Monaten';

  @override
  String get fsTaskWhen => 'Wann Aufgaben erledigt werden';

  @override
  String get fsMorning => 'Morgen';

  @override
  String get fsAfternoon => 'Nachmittag';

  @override
  String get fsNight => 'Abend';

  @override
  String fsTaskWhenFooter(String day) {
    return 'Aktivster Tag: $day';
  }

  @override
  String get fsActivity => 'Deine Aktivität';

  @override
  String get fsActivityFooter =>
      'Erledigte Aufgaben und eingetragene Mahlzeiten, 12 Wochen';

  @override
  String fsActivityA11y(int days, int weeks) {
    return '$days aktive Tage in $weeks Wochen';
  }

  @override
  String get fsStreakNow => 'Serie';

  @override
  String get fsStreakBest => 'Beste Serie';

  @override
  String get fsDaysActive => 'Aktive Tage';

  @override
  String fsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get fsKcal => 'Deine Kalorien';

  @override
  String get fsKcalFooter => 'Letzte 30 Tage';

  @override
  String get fsKcalAvg => 'Schnitt';

  @override
  String get fsKcalLogged => 'Eingetragen';

  @override
  String get fsKcalOnTarget => 'Im Ziel';

  @override
  String get fsGoal => 'Ziel';

  @override
  String fsMacros(int p, int c, int f) {
    return 'Eiweiß $p % · Kohlenhydrate $c % · Fett $f %';
  }

  @override
  String fsTopFoods(String list) {
    return 'Am häufigsten eingetragen: $list';
  }

  @override
  String get fsWeight => 'Dein Gewicht';

  @override
  String fsWeightChange(String change, String date) {
    return '$change seit $date';
  }

  @override
  String get tskSplitTitle => 'Aufteilung der Woche';

  @override
  String get tskSplitBalanced => 'Ausgeglichen';

  @override
  String get tskSplitUneven => 'Etwas ungleich';

  @override
  String tskSplitCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben',
      one: '1 Aufgabe',
    );
    return '$name · $_temp0';
  }

  @override
  String tskDoneOf(int done, int total) {
    return '$done von $total erledigt';
  }

  @override
  String tskMaintInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days Tagen fällig',
      one: 'Morgen fällig',
      zero: 'Heute fällig',
    );
    return '$_temp0';
  }

  @override
  String get warmInList => 'auf der Liste';

  @override
  String get warmAllDone => 'alles erledigt';

  @override
  String get warmTapToPlan => 'Tippen zum Planen';

  @override
  String get hhOwnStores => 'Deine Läden vor Ort';

  @override
  String get hhOwnStoresHint =>
      'Gemüseladen, Metzgerei, Wochenmarkt… Wenn du den Kassenbon eines neuen Ladens scannst, wird er von selbst hinzugefügt.';

  @override
  String get hhOwnStoreName => 'Name (z. B. Obstladen Müller)';

  @override
  String get hhOwnStoreAdd => 'Hinzufügen';

  @override
  String get lsTitle => 'Laden-Infos';

  @override
  String get lsAddress => 'Adresse';

  @override
  String get lsFindAddress => 'Adresse suchen';

  @override
  String get lsHere => 'Ich bin hier';

  @override
  String get lsOpenMaps => 'In Maps öffnen';

  @override
  String get lsPhoto => 'Foto des Ladens';

  @override
  String get lsPhotoAdd => 'Foto hinzufügen';

  @override
  String get lsPhotoChange => 'Foto ändern';

  @override
  String get lsPhotoRemove => 'Foto entfernen';

  @override
  String get lsShared => 'Für alle anzeigen, die Läden in der Nähe suchen';

  @override
  String get lsSharedHint =>
      'Sichtbar sind nur Name und Standort, niemals, wer ihn hinzugefügt hat. Wenn du Preise teilst, helfen die Kassenbons anderen (immer anonym).';

  @override
  String get lsOnMap => 'Auf der Karte';

  @override
  String get lsNoPlace => 'Noch kein Standort';

  @override
  String get lsNotFound => 'Wir konnten diese Adresse nicht finden';

  @override
  String get lsRemove => 'Laden entfernen';

  @override
  String stkNewStore(String name) {
    return '„$name“ zu deinen Läden hinzugefügt';
  }

  @override
  String get hhSharePrices => 'Preise meiner Kassenbons teilen';

  @override
  String get hhSharePricesHint =>
      'Hilft allen, aktuelle Preise zu sehen – auch aus Läden vor Ort. Es ist anonym: Nur wenn 3 oder mehr Haushalte dasselbe kaufen, fließt der Durchschnitt ein.';

  @override
  String get stEditName => 'Namen ändern';

  @override
  String get stNameHint => 'So sieht dich dein Haushalt';

  @override
  String get stNameSaved => 'Name gespeichert';

  @override
  String get stSecApp => 'Die App';

  @override
  String get stSecAlerts => 'Benachrichtigungen';

  @override
  String get stSecHome => 'Dein Zuhause';

  @override
  String get stSecData => 'Deine Daten';

  @override
  String get stSecAccount => 'Konto';

  @override
  String get stSecHelp => 'Hilfe';

  @override
  String get stLanguage => 'Sprache';

  @override
  String get stLanguageAuto => 'Wie das Handy';

  @override
  String get stSupport => 'Support schreiben';

  @override
  String get stSupportSub => 'Fragen, Fehler oder Ideen';

  @override
  String get stPersonalTitle => 'Deine Ernährung';

  @override
  String get stPrivacy => 'Datenschutz';

  @override
  String get stPrivacySub => 'Welche Daten die App speichert und wozu';

  @override
  String get stTerms => 'Nutzungsbedingungen';

  @override
  String get stTermsSub => 'Die Regeln für PrezHome und Pro';

  @override
  String stkCartLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel im Wagen stehen nicht auf dem Kassenbon',
      one: '1 Artikel im Wagen steht nicht auf dem Kassenbon',
    );
    return '$_temp0';
  }

  @override
  String get stkCartLeftHint =>
      'Vielleicht stehen sie unter anderem Namen drauf.';

  @override
  String get stkCartLeftDrop => 'Sind schon drauf';

  @override
  String get stkCartLeftSave => 'Auch einräumen';

  @override
  String get stkCartLeftKeep => 'Lassen';

  @override
  String get hwTitle => 'Haushaltswoche';

  @override
  String hwDaysDone(int n) {
    return '$n von 7';
  }

  @override
  String get hwTodayDone => 'Heute zählt schon. 6 Tage machen die Woche voll.';

  @override
  String get hwTodayPending =>
      'Hake heute eine Aufgabe ab oder trage eine Mahlzeit ein.';

  @override
  String get hwComplete => 'Woche geschafft! Schau in deine Sammlung.';

  @override
  String get aisleFruitVeg => 'Obst und Gemüse';

  @override
  String get aisleMeatFish => 'Fleisch und Fisch';

  @override
  String get aisleDairy => 'Milchprodukte';

  @override
  String get aisleReady => 'Fertiggerichte';

  @override
  String get aisleBakery => 'Backwaren';

  @override
  String get aisleFrozen => 'Tiefkühlware';

  @override
  String get aisleTins => 'Konserven';

  @override
  String get aislePastaCereal => 'Nudeln und Getreide';

  @override
  String get aisleSweets => 'Süßes und Snacks';

  @override
  String get aisleDrinks => 'Getränke';

  @override
  String get aisleHygiene => 'Körperpflege';

  @override
  String get aisleCleaning => 'Putzen und Haushalt';

  @override
  String get aisleSpices => 'Gewürze';

  @override
  String get aisleOther => 'Ohne Kategorie';

  @override
  String zoneItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
    );
    return '$_temp0';
  }

  @override
  String get bpToFreezer => 'Ins Gefrierfach';

  @override
  String get bpToFridge => 'In den Kühlschrank';

  @override
  String get bpSameDay => 'Machst du am selben Tag';

  @override
  String get bpTodayShort => 'heute';

  @override
  String bpFreshLine(String days, int minutes) {
    return '$days · $minutes Min.';
  }

  @override
  String get keepFreezer => 'Gefrierfach';

  @override
  String get keepFridge => 'Kühlschrank';

  @override
  String get keepFresh => 'Am selben Tag';

  @override
  String get keepCardTitle => 'Zum Vorkochen';

  @override
  String get keepChange => 'Ändern';

  @override
  String get keepSheetTitle => 'Wohin jeder Teil kommt';

  @override
  String get keepSheetHint =>
      'Was du hier auswählst, gilt beim Aufteilen der Dosen.';

  @override
  String keepFreezesBetter(String part) {
    return '$part (wird besser)';
  }

  @override
  String keepFridgeOnly(String part, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return '$part ($_temp0)';
  }

  @override
  String keepFreshPart(String part, int minutes) {
    return '$part ($minutes Min.)';
  }

  @override
  String get keepTipPotato =>
      'Kartoffeln werden beim Einfrieren mehlig: erst beim Aufwärmen dazugeben.';

  @override
  String get keepTipBoiledEgg =>
      'Gekochtes Ei wird gummiartig: erst beim Servieren dazugeben.';

  @override
  String get keepTipCreamSauce =>
      'Sahne oder Joghurt können gerinnen: beim Erwärmen umrühren.';

  @override
  String get keepTipMayo => 'Mit Mayonnaise nicht einfrieren.';

  @override
  String get keepTipCrispy =>
      'Frittiertes verliert die Knusprigkeit: erst am selben Tag zubereiten.';

  @override
  String get keepTipRawVeg =>
      'Rohes erst am selben Tag, damit es frisch bleibt.';

  @override
  String get keepTipPasta => 'Koch die Nudeln, während der Rest warm wird.';

  @override
  String get keepTipRice =>
      'Gekochter Reis hält sich einen Tag im Kühlschrank: koch ihn, während der Rest warm wird.';

  @override
  String get kindFromTaper => 'Aus der Dose';

  @override
  String homeMakeFresh(String part, int minutes) {
    return 'Zubereiten: $part ($minutes Min.)';
  }

  @override
  String thawRateLine(String name) {
    return '$name aufgetaut: Wie war es?';
  }

  @override
  String thawRateTitle(String name) {
    return '$name: Wie war es?';
  }

  @override
  String get thawRateHint =>
      'Es kam aus dem Gefrierfach. Mit deiner Antwort plant die nächste Runde es dort ein, wo es am besten bleibt.';

  @override
  String get thawRateGood => 'Gut, wie frisch gemacht';

  @override
  String get thawRateBad => 'Mäßig, lieber nicht einfrieren';

  @override
  String thawRateSaved(String name) {
    return 'Gespeichert: $name kommt in den Kühlschrank.';
  }

  @override
  String get planStarterRecipes => 'Mit Hausmannskost starten';

  @override
  String get shopPlanEmpty =>
      'Dein Plan hat für die nächsten Tage keine Mahlzeiten. Erstelle ihn unter Essen, dann füllt sich die Einkaufsliste von selbst.';

  @override
  String stkFromList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Von deiner Liste: $count Produkte',
      one: 'Von deiner Liste: 1 Produkt',
    );
    return '$_temp0';
  }

  @override
  String get stkFromListHint =>
      'Beim Speichern werden sie von der Liste gestrichen. Entferne das Häkchen bei dem, was bleiben soll.';

  @override
  String stkFromListLeft(String qty) {
    return '$qty bleibt auf der Liste';
  }

  @override
  String get stkPackSize => 'Größe';

  @override
  String get stkPackSizeHint =>
      'z. B. 500 g oder 1,5 L. Wird beim nächsten Mal erkannt';

  @override
  String get rdAddIngredients => 'Zutaten hinzufügen';

  @override
  String get hhSecHouse => 'Das Zuhause';

  @override
  String get hhSecNumbers => 'Geld und Zahlen';

  @override
  String get hhSecPrices => 'Preise';

  @override
  String get stSecForYou => 'Für dich';

  @override
  String get stSecLook => 'Aussehen';

  @override
  String get cmDoneTitle => 'Guten Appetit!';

  @override
  String cmDoneSub(int steps, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps Schritte',
      one: '1 Schritt',
    );
    return '$_temp0 in $minutes Min.';
  }

  @override
  String get cmDoneSave => 'Eintragen und Vorrat aktualisieren';

  @override
  String get cmDoneLater => 'Nicht jetzt';

  @override
  String get cmFinish => 'Fertig';

  @override
  String get swSaveWeek => 'Diese Woche speichern';

  @override
  String get swSavedWeeks => 'Gespeicherte Wochen';

  @override
  String swDefaultName(String date) {
    return 'Woche vom $date';
  }

  @override
  String get swNameHint => 'z. B. Winterwoche';

  @override
  String swSaved(String name) {
    return '„$name“ gespeichert. Unter ⋯ > Gespeicherte Wochen.';
  }

  @override
  String get swEmpty =>
      'Noch keine gespeichert. Gefällt dir eine Woche: ⋯ > Diese Woche speichern.';

  @override
  String get swPickHint =>
      'Tippe auf eine, um sie in diese Woche zu übernehmen. Danach kannst du alles von Hand ändern.';

  @override
  String swMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mahlzeiten',
      one: '1 Mahlzeit',
    );
    return '$_temp0';
  }

  @override
  String swApplyTitle(String name) {
    return '„$name“ übernehmen';
  }

  @override
  String get swApplyHint =>
      'Diese Woche hat schon Mahlzeiten. Nur Lücken füllen oder alles ersetzen? Wiederkehrende Mahlzeiten bleiben.';

  @override
  String get swFillEmpty => 'Nur Lücken';

  @override
  String get swReplace => 'Ersetzen';

  @override
  String get swNothingToAdd => 'Für diese Woche gab es keine freien Plätze.';

  @override
  String get phPortion => 'Wie viel hast du gegessen?';

  @override
  String recAutoName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'winter': 'Winterküche',
      'summer': 'Sommerküche',
      'spoon': 'Suppen und Eintöpfe',
      'beef': 'Mit Rind',
      'chicken': 'Mit Hähnchen',
      'pork': 'Mit Schwein',
      'fish': 'Fisch und Meeresfrüchte',
      'legumes': 'Hülsenfrüchte',
      'pasta': 'Pasta',
      'rice': 'Reisgerichte',
      'oven': 'Aus dem Ofen',
      'airfryer': 'Heißluftfritteuse',
      'other': 'Andere',
    });
    return '$_temp0';
  }

  @override
  String get recAutoTag => 'Automatisch';

  @override
  String get recYourBook => 'Dein Rezeptbuch';

  @override
  String get recViewList => 'Liste';

  @override
  String get recViewPhotos => 'Fotos';

  @override
  String get recSortUsual => 'Am häufigsten';

  @override
  String get recFilterTitle => 'Rezepte filtern';

  @override
  String get recFilterDone => 'Fertig';

  @override
  String get recOrganize => 'Ordnen';

  @override
  String get recOrganizeTitle => 'Rezeptbuch ordnen';

  @override
  String get recOrganizeHint =>
      'Zum Umsortieren ziehen, Unbenutztes ausblenden. Gilt für den ganzen Haushalt.';

  @override
  String get recOrganizeAutoHint =>
      'Automatische Abschnitte füllt die App selbst. Um selbst zu wählen, mach ihn über sein Menü zu deinem.';

  @override
  String recSecOwnSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte',
      one: '1 Rezept',
    );
    return '$_temp0 · deins';
  }

  @override
  String recSecAutoSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte',
      one: '1 Rezept',
    );
    return 'Automatisch · $_temp0';
  }

  @override
  String get recSecOutOfSeason => 'Automatisch · außerhalb der Saison';

  @override
  String recSuggestText(int count, String name) {
    return 'Du hast $count Rezepte für „$name“. In einem eigenen Abschnitt sammeln?';
  }

  @override
  String get recSuggestCreate => 'Abschnitt anlegen';

  @override
  String get recSuggestLater => 'Jetzt nicht';

  @override
  String get recNewSection => 'Neuer Abschnitt';

  @override
  String get recSectionNameHint => 'Omas Rezepte, Eintöpfe…';

  @override
  String get recSectionName => 'Name des Abschnitts';

  @override
  String get recSaveIn => 'Speichern in…';

  @override
  String get recSaveInHint => 'Es kann in mehreren gleichzeitig sein.';

  @override
  String get recSaveInNone =>
      'Du hast noch keine eigenen Abschnitte. Leg den ersten an, z. B. „Omas Rezepte“.';

  @override
  String recAlsoAuto(String names) {
    return 'Erscheint schon in: $names.';
  }

  @override
  String get recDone => 'Fertig';

  @override
  String get recSecRename => 'Umbenennen';

  @override
  String get recSecAddRecipes => 'Rezepte hinzufügen';

  @override
  String get recSecPlan => 'Damit planen';

  @override
  String get recSecMakeOwn => 'Zu meinem machen';

  @override
  String get recSecHide => 'Abschnitt ausblenden';

  @override
  String get recSecDelete => 'Abschnitt löschen';

  @override
  String recSecDeleteConfirm(String name) {
    return 'Abschnitt „$name“ löschen? Die Rezepte bleiben.';
  }

  @override
  String recSecRemoveFrom(String name) {
    return 'Aus „$name“ entfernen';
  }

  @override
  String get recSecEmpty =>
      'Noch keine Rezepte. Füge sie hier oder im Rezept mit „Speichern in…“ hinzu.';

  @override
  String recPickTitle(String name) {
    return 'Zu „$name“ hinzufügen';
  }

  @override
  String recPickSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte speichern',
      one: '1 Rezept speichern',
      zero: 'Speichern',
    );
    return '$_temp0';
  }

  @override
  String recPlanFocusTitle(String name) {
    return 'Plan neu erstellen mit Vorrang für „$name“?';
  }

  @override
  String get recPlanFocusBody =>
      'Du wählst den Zeitraum, der Plan nimmt vor allem diese Rezepte. Lücken füllen die übrigen.';

  @override
  String get recPlanFocusGo => 'Zeitraum wählen';

  @override
  String planFocusOn(String name) {
    return 'Mit Vorrang für „$name“';
  }

  @override
  String get recShowSection => 'Anzeigen';

  @override
  String get recHideSection => 'Ausblenden';

  @override
  String get recSecMenu => 'Abschnittsoptionen';

  @override
  String get ppTitle => 'Kühlschrankfoto';

  @override
  String get ppMenu => 'Foto von Kühlschrank oder Vorrat';

  @override
  String get ppMenuHint => 'Du prüfst alles vor dem Speichern';

  @override
  String get ppStartTitle => 'Fotografiere Kühlschrank oder Vorrat';

  @override
  String get ppStartSub =>
      'Du bekommst eine Liste mit allem, was zu sehen ist. Wähle, was, wie viel und wo.';

  @override
  String get ppLooking => 'Schaue nach, was da ist…';

  @override
  String get ppCantRead => 'Foto konnte nicht gelesen werden';

  @override
  String get ppSaveError => 'Speichern fehlgeschlagen';

  @override
  String get ppReview => 'Prüfe, was erkannt wurde';

  @override
  String get ppReviewSub =>
      'Es kann etwas fehlen oder falsch benannt sein, und die Daten sind ungefähr.';

  @override
  String get ppPlace => 'Das Foto zeigt';

  @override
  String get ppNothing => 'Keine Produkte erkannt. Füge sie von Hand hinzu.';

  @override
  String get ppAddRow => 'Produkt hinzufügen';

  @override
  String get ppChangeZone => 'Aufbewahrungsort ändern';

  @override
  String get ppChangeDate => 'Datum ändern';

  @override
  String get ppNoDate => 'Ohne Datum';

  @override
  String get ppHave => 'Schon zu Hause';

  @override
  String get ppName => 'Produkt';

  @override
  String get ppLess => 'Eins weniger';

  @override
  String get ppMore => 'Eins mehr';

  @override
  String ppExpires(String date) {
    return 'bis $date';
  }

  @override
  String ppBestBefore(String date) {
    return 'gefroren, bis $date';
  }

  @override
  String ppSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Produkte speichern',
      one: '1 Produkt speichern',
    );
    return '$_temp0';
  }

  @override
  String ppAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Produkte gespeichert',
      one: '1 Produkt gespeichert',
    );
    return '$_temp0';
  }

  @override
  String get bwMenu => 'Ausgewogene Woche nach Maß';

  @override
  String get bwTitle => 'Ausgewogene Woche';

  @override
  String get bwExplain =>
      'Ich plane diese Woche mit neuen Rezepten für die Menschen im Haushalt: Alter, Ziel, Kalorien, Allergien und Abneigungen. Hülsenfrüchte, Fisch und Eier verteilt, jeden Tag Gemüse.\n\nErsetzt die Mahlzeiten dieser Woche (wiederkehrende bleiben) und erstellt die Einkaufsliste neu. Verbraucht 1 Woche nach Maß dieses Monats.';

  @override
  String get bwGo => 'Planen';

  @override
  String get bwWorking =>
      'Plane eine ausgewogene Woche… dauert bis zu einer Minute.';

  @override
  String bwDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mahlzeiten in deiner Woche',
      one: '1 Mahlzeit in deiner Woche',
    );
    return '$_temp0';
  }

  @override
  String get bwDoneHint =>
      'Das sind neue Rezepte: Sie erscheinen erst in Rezepte, wenn du sie im Rezept behältst. Ändere jede Mahlzeit von Hand.';

  @override
  String get bwTrialHint =>
      'Neues Rezept aus deiner ausgewogenen Woche. Behalten?';

  @override
  String get bwKeep => 'Behalten';

  @override
  String get bwKept => 'In deinen Rezepten gespeichert';

  @override
  String get phEditFood => 'Lebensmittel korrigieren';

  @override
  String get phLess => '10 g weniger';

  @override
  String get phMore => '10 g mehr';

  @override
  String get onbMe => 'Du';

  @override
  String onbMeNamed(String name) {
    return '$name (du)';
  }

  @override
  String get onbMeHint => 'Tippe, um deinen Namen einzugeben';

  @override
  String get onbAddPerson => 'Jemanden hinzufügen';

  @override
  String get onbPersonName => 'Name';

  @override
  String get onbYourName => 'Dein Name';

  @override
  String get onbRemovePerson => 'Entfernen';

  @override
  String get onbBornIn => 'Wann geboren?';

  @override
  String ageGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Baby (unter 3)',
      'child': 'Kind (3 bis 12)',
      'teen': 'Jugendliche(r)',
      'other': 'Erwachsen',
    });
    return '$_temp0';
  }

  @override
  String ageGroupShort(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Baby',
      'child': 'Kind',
      'teen': 'Jugendliche(r)',
      'other': 'Erwachsen',
    });
    return '$_temp0';
  }

  @override
  String ageMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '1 Monat',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Jahre',
      one: '1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String get onbYou => 'Du';

  @override
  String get onbNewPerson => 'Noch jemand im Haushalt';

  @override
  String get onbAgeTitle => 'Alter';

  @override
  String ageGroupRange(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Unter 3',
      'child': '3 bis 12',
      'teen': '12 bis 17',
      'other': 'Ab 18',
    });
    return '$_temp0';
  }

  @override
  String get onbCookTimeTitle => 'Unter der Woche habt ihr zum Kochen';

  @override
  String get onbAppliancesTitle => 'In der Küche gibt es';

  @override
  String get onbSummaryEditHint => 'Tippe auf eine Zeile, um sie zu ändern.';

  @override
  String get onbSumGoalsNone => 'Von allem etwas';

  @override
  String get onbSumGoalsSub => 'Was du aus dem Kopf haben willst';

  @override
  String get onbSumBasicKitchen => 'Herd und Topf';

  @override
  String get onbSumFoodSub => 'Was zu Hause nicht gegessen wird';

  @override
  String get onbSumNoStores => 'Kein Supermarkt gewählt';

  @override
  String get fsTitle => 'Erste Schritte';

  @override
  String get fsSubtitle => 'Gerade genug, damit dir die App ab heute hilft.';

  @override
  String fsProgress(int done, int total) {
    return '$done von $total';
  }

  @override
  String get fsHide => 'Ausblenden';

  @override
  String get fsPlan => 'Sieh dir deine Essenswoche an';

  @override
  String get fsPlanSub => 'Tausche, worauf du keine Lust hast.';

  @override
  String get fsList => 'Prüfe die Einkaufsliste';

  @override
  String get fsListSub =>
      'Sie entsteht aus dem Plan. Streiche, was du schon hast.';

  @override
  String get fsPantry => 'Schau, was du zu Hause hast';

  @override
  String get fsPantrySub =>
      'Trag ein, was da ist, dann kaufst du nichts doppelt.';

  @override
  String get fsInvite => 'Lade deine Mitbewohner ein';

  @override
  String get fsInviteSub => 'Ihr teilt Plan, Liste und Aufgaben.';

  @override
  String get hintComidas =>
      'Hier ist deine Woche. Tippe auf ein Essen, um es zu tauschen oder das Rezept zu sehen.';

  @override
  String get hintCompra =>
      'Abgehaktes kommt in den Wagen. Zu Hause „Zuhause speichern“ tippen, dann steht es unter Zuhause.';

  @override
  String get hintTareas =>
      'Tippe auf eine Aufgabe, um sie abzuhaken. Wiederkehrende kommen von selbst zurück.';

  @override
  String get hintOk => 'Verstanden';

  @override
  String get tourSkip => 'Überspringen';

  @override
  String get tourNext => 'Weiter';

  @override
  String get tourBack => 'Zurück';

  @override
  String get tourDone => 'Los geht\'s';

  @override
  String get tourHoyTitle => 'Heute';

  @override
  String get tourHoyBody =>
      'Dein Tag auf einen Blick: was es zu essen gibt, was zu tun ist und was bald abläuft.';

  @override
  String get tourComidaTitle => 'Essen';

  @override
  String get tourComidaBody =>
      'Deine Essenswoche. Tippe auf eine Mahlzeit, um sie zu ändern, das Rezept zu sehen oder Schritt für Schritt zu kochen.';

  @override
  String get tourListaTitle => 'Einkaufsliste';

  @override
  String get tourListaBody =>
      'Sie füllt sich aus dem Plan. Abgehaktes kommt in den Wagen und beim Speichern nach Zu Hause.';

  @override
  String get tourEnCasaTitle => 'Zu Hause';

  @override
  String get tourEnCasaBody =>
      'Was du hast, nach Bereichen, und wann es abläuft, damit du nichts doppelt kaufst.';

  @override
  String get tourTareasTitle => 'Zuhause';

  @override
  String get tourTareasBody =>
      'Aufgaben und alles rund ums Zuhause: Haustiere, Rechnungen, Pflanzen oder das Auto. Was sich wiederholt, kommt von selbst zurück.';

  @override
  String get tourMasTitle => 'Der +-Knopf';

  @override
  String get tourMasBody =>
      'Notiere alles von jedem Bildschirm aus: etwas, das fehlt, eine Aufgabe, einen Kassenbon oder ein Foto vom Teller.';

  @override
  String get tourCasaTitle => 'Und mehr, wann du willst';

  @override
  String tourCasaBody(
    String home,
    String extras,
    String settings,
    String help,
  ) {
    return 'Haustiere, Rechnungen, Pflanzen oder das Auto schaltest du in $home > $extras ein. Diese Tour findest du unter $settings > $help.';
  }

  @override
  String get stTour => 'App-Tour ansehen';

  @override
  String get stTourSub => 'Ein kurzer Blick auf jeden Tab';

  @override
  String get pqTitle => 'Kleine';

  @override
  String get pqAgeTitle => 'Achtung in diesem Alter';

  @override
  String get pqDoctor =>
      'Allgemeiner Leitfaden nach AEP und AESAN. Frag im Zweifel die Kinderärztin oder den Kinderarzt.';

  @override
  String pqRule(String rule) {
    String _temp0 = intl.Intl.selectLogic(rule, {
      'milkOnly':
          'Bis 6 Monate nur Milch (Mutter- oder Pre-Milch). Wann es mit Beikost losgeht, sagt dir die Kinderarztpraxis.',
      'honey': 'Kein Honig vor dem 1. Geburtstag.',
      'saltSugar': 'Kein zugesetztes Salz oder Zucker vor dem 1. Geburtstag.',
      'cowMilk': 'Kuhmilch noch nicht als Getränk (bis zum 1. Geburtstag).',
      'leafy': 'Kein Spinat und kein Mangold vor dem 1. Geburtstag.',
      'bigFish': 'Kein Schwertfisch, Hai, Roter Thun oder Hecht bis 3 Jahre.',
      'bigFishLimit':
          'Schwertfisch, Hai, Roter Thun oder Hecht: höchstens 50 g pro Woche bis 12 Jahre.',
      'nuts': 'Nüsse nur gemahlen oder als Mus, nie ganz, bis 5 Jahre.',
      'other': 'Trauben, Kirschtomaten und Oliven immer längs geviertelt.',
    });
    return '$_temp0';
  }

  @override
  String get pqFoodsTitle => 'Neue Lebensmittel';

  @override
  String pqTriedCount(int n, int total) {
    return '$n von $total probiert';
  }

  @override
  String get pqFoodsHint =>
      'Tippe an, was schon probiert wurde, dann siehst du sofort, was fehlt.';

  @override
  String pqFoodGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'allergen': 'Allergene',
      'veg': 'Gemüse',
      'fruit': 'Obst',
      'other': 'Und außerdem',
    });
    return '$_temp0';
  }

  @override
  String get pqAllergenHint =>
      'Einzeln, mit ein paar Tagen Abstand zwischen neuen.';

  @override
  String pqFood(String food) {
    String _temp0 = intl.Intl.selectLogic(food, {
      'egg': 'Ei',
      'fish': 'Weißfisch',
      'gluten': 'Gluten (Brot, Nudeln)',
      'dairy': 'Naturjoghurt',
      'peanut': 'Erdnussmus',
      'nuts': 'Gemahlene Nüsse',
      'soy': 'Soja',
      'sesame': 'Sesam (Tahini)',
      'zucchini': 'Zucchini',
      'carrot': 'Karotte',
      'pumpkin': 'Kürbis',
      'broccoli': 'Brokkoli',
      'potato': 'Kartoffel',
      'greenBeans': 'Grüne Bohnen',
      'banana': 'Banane',
      'pear': 'Birne',
      'apple': 'Apfel',
      'avocado': 'Avocado',
      'orange': 'Orange',
      'strawberry': 'Erdbeeren',
      'chicken': 'Hähnchen',
      'beef': 'Rind',
      'lentils': 'Linsen',
      'chickpeas': 'Kichererbsen',
      'rice': 'Reis',
      'other': 'Hafer',
    });
    return '$_temp0';
  }

  @override
  String get pqBabyTitle => 'Babysachen';

  @override
  String get pqBabyHint =>
      'Was plötzlich ausgeht. Ein Tipp und es steht auf der Liste.';

  @override
  String pqBabyItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'diapers': 'Windeln',
      'wipes': 'Feuchttücher',
      'formula': 'Säuglingsmilch',
      'other': 'Wundschutzcreme',
    });
    return '$_temp0';
  }

  @override
  String get pqAddToList => 'Auf die Liste';

  @override
  String get pqInList => 'Auf der Liste';

  @override
  String pqAdded(String name) {
    return '$name steht auf der Liste';
  }

  @override
  String get pqOpen => 'Kleine öffnen';

  @override
  String get stDrawings => 'Zeichnungen im Alltag';

  @override
  String get stDrawingsSub =>
      'Die Katze und die Zeichnungen (Heute, Essen, Einkauf, Zuhause). Ohne sie schlichter.';

  @override
  String homeDayRing(int done, int total) {
    return 'Heute $done von $total Aufgaben erledigt';
  }

  @override
  String get homeDayRingToday => 'heute';

  @override
  String get onbStyleTitle => 'Wie soll sie aussehen?';

  @override
  String get onbStyleDrawings => 'Mit Zeichnungen';

  @override
  String get onbStyleDrawingsSub => 'Heute und Einkauf, illustriert';

  @override
  String get onbStyleSober => 'Schlicht';

  @override
  String get onbStyleSoberSub => 'Klar, nur das Nötige';

  @override
  String get onbStyleHint =>
      'Du kannst es jederzeit in den Einstellungen ändern.';

  @override
  String get dlyTitle => 'Für jeden Tag';

  @override
  String get dlyTileSub =>
      'Was ihr täglich macht oder nehmt: Kefir, Brot, Kaffee…';

  @override
  String get dlyEmpty =>
      'Trag ein, was ihr jeden Tag macht oder nehmt. Die App erledigt den Rest: Sie zieht es von Zu Hause ab, trägt es ins Tagebuch ein und erinnert dich auf der Einkaufsliste, bevor es ausgeht.';

  @override
  String get dlyAdd => 'Hinzufügen';

  @override
  String get dlyNew => 'Neu';

  @override
  String get dlyName => 'Was ist es';

  @override
  String get dlyNameHint => 'Kefir, Brot, Kaffee…';

  @override
  String get dlyMade => 'Mache ich selbst';

  @override
  String get dlyBought => 'Kaufe ich';

  @override
  String get dlyRecipe => 'Rezept';

  @override
  String get dlyRecipeNone => 'Kein Rezept';

  @override
  String get dlyRecipeHint =>
      'Beim Abhaken werden die Zutaten von Zu Hause abgezogen';

  @override
  String get dlySearchRecipe => 'Rezept suchen';

  @override
  String get dlyEvery => 'Wie oft du es machst';

  @override
  String dlyEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Tage',
      one: 'Jeden Tag',
    );
    return '$_temp0';
  }

  @override
  String get dlyLess => 'Weniger';

  @override
  String get dlyMore => 'Mehr';

  @override
  String get dlyBatch => 'Wie viel jeweils entsteht';

  @override
  String get dlyUnit => 'Wie du es zählst';

  @override
  String get dlyPortion => 'Wie viel jede Person pro Tag nimmt';

  @override
  String get dlyWho => 'Wer es nimmt';

  @override
  String get dlyMeal => 'Wann';

  @override
  String get dlyMe => 'Ich';

  @override
  String get dlyDiary => 'In mein Tagebuch eintragen';

  @override
  String get dlyDiarySub => 'Jeden Tag zur passenden Zeit';

  @override
  String get dlyKcal => 'Pro Portion';

  @override
  String get dlyActive => 'Aktiv';

  @override
  String get dlyActiveSub => 'Ausschalten, wenn du eine Pause machst';

  @override
  String get dlyPaused => 'Pausiert';

  @override
  String dlyEach(String qty) {
    return '$qty pro Person';
  }

  @override
  String dlyPeople(int count) {
    return '$count Personen';
  }

  @override
  String dlyDeleteQ(String name) {
    return '$name löschen?';
  }

  @override
  String get dlyDone => 'Erledigt';

  @override
  String get dlyDue => 'Heute fällig';

  @override
  String get dlyMadeToday => 'Heute gemacht';

  @override
  String dlyNext(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Tagen fällig',
      one: 'Morgen fällig',
    );
    return '$_temp0';
  }

  @override
  String dlyMadeSnack(String name) {
    return '$name: erledigt';
  }

  @override
  String dlyUsed(String list) {
    return 'Verbraucht: $list';
  }

  @override
  String dlyToFridge(String qty) {
    return '$qty in den Kühlschrank';
  }

  @override
  String dlyShopFor(String name) {
    return 'Für $name';
  }

  @override
  String get dlyShopDaily => 'Nehmt ihr jeden Tag';

  @override
  String get dlyFromRecipe => 'Mache ich jeden Tag';

  @override
  String get xtTile => 'Mehr fürs Zuhause';

  @override
  String get xtTileSub => 'Haustiere, Rechnungen und Reisen';

  @override
  String get xtTileAll => 'Wähle, welche Bereiche angezeigt werden';

  @override
  String get xtSheetTitle => 'Was gibt es noch in deinem Zuhause?';

  @override
  String get xtSheetSub =>
      'Schalte nur ein, was du nutzt. Ausschalten löscht nichts.';

  @override
  String get xtPets => 'Haustiere';

  @override
  String get xtPetsSub => 'Futter, Tierarzt und Impfungen';

  @override
  String get xtBills => 'Rechnungen und Verträge';

  @override
  String get xtBillsSub => 'Strom, Wasser, Versicherungen und Verlängerungen';

  @override
  String get xtTodayLabel => 'Fürs Zuhause';

  @override
  String xtTodayMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere',
      one: '1 weiteres',
    );
    return '$_temp0';
  }

  @override
  String get xtDueToday => 'Heute';

  @override
  String get xtDueTomorrow => 'Morgen';

  @override
  String xtDueIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Tagen',
      one: 'Morgen',
    );
    return '$_temp0';
  }

  @override
  String xtFoodLow(String pet) {
    return 'Futter für $pet';
  }

  @override
  String petKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'dog': 'Hund',
      'cat': 'Katze',
      'bird': 'Vogel',
      'fish': 'Fische',
      'rodent': 'Nagetier',
      'other': 'Anderes',
    });
    return '$_temp0';
  }

  @override
  String get petAdd => 'Haustier hinzufügen';

  @override
  String petDeleteQ(String name) {
    return '$name löschen?';
  }

  @override
  String get petDeleteBody => 'Die Pflegetermine werden ebenfalls gelöscht.';

  @override
  String get petEmptyTitle => 'Wer wohnt noch zu Hause?';

  @override
  String get petEmptyMsg =>
      'Trag Futter, Tierarzt und Impfungen ein. Wir erinnern dich, wenn es soweit ist.';

  @override
  String get petName => 'Name';

  @override
  String get petBirth => 'Geburtsdatum (optional)';

  @override
  String get petFood => 'Futter';

  @override
  String get petFoodHint => 'Trockenfutter, Dosen, Katzenstreu…';

  @override
  String get petFoodDays => 'Wie viele Tage reicht eine Packung?';

  @override
  String petFoodRunsOut(String date) {
    return 'Geht etwa am $date aus';
  }

  @override
  String get petFoodOut => 'Geht jetzt aus';

  @override
  String get petToShopping => 'Auf die Liste';

  @override
  String petAddedToShopping(String food) {
    return '$food auf der Einkaufsliste';
  }

  @override
  String get petAddFood => 'Futter';

  @override
  String get petAddVet => 'Tierarzt';

  @override
  String get petVet => 'Tierarzt';

  @override
  String get petVetName => 'Praxis oder Tierarzt';

  @override
  String get petCall => 'Anrufen';

  @override
  String get petCareAdd => 'Pflege';

  @override
  String careAddFor(String name) {
    return 'Was braucht $name?';
  }

  @override
  String get careHint =>
      'Trag die Termine ein, die deine Tierarztpraxis dir nennt.';

  @override
  String get careWhat => 'Was ansteht';

  @override
  String get careRhythm => 'Wiederholt sich';

  @override
  String get careOnce => 'Einmalig';

  @override
  String get careYear => 'Jedes Jahr';

  @override
  String careEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Monate',
      one: 'Jeden Monat',
    );
    return '$_temp0';
  }

  @override
  String get careNextPick => 'Wann ist es fällig?';

  @override
  String careNextOn(String date) {
    return 'Fällig am $date';
  }

  @override
  String careDueOn(String date) {
    return 'Fällig am $date';
  }

  @override
  String careOverdue(String date) {
    return 'War am $date fällig';
  }

  @override
  String get careDone => 'Erledigt';

  @override
  String careDoneSnack(String title, String date) {
    return '$title, erledigt. Nächstes Mal am $date';
  }

  @override
  String careDoneOnce(String title) {
    return '$title, erledigt';
  }

  @override
  String get careRabies => 'Tollwutimpfung';

  @override
  String get careVaccineDog => 'Mehrfachimpfung';

  @override
  String get careVaccineCat => 'Dreifachimpfung';

  @override
  String get careDewormIn => 'Entwurmung';

  @override
  String get careDewormOut => 'Floh- und Zeckenschutz';

  @override
  String get careCheckup => 'Kontrolle beim Tierarzt';

  @override
  String get careGrooming => 'Fellpflege';

  @override
  String billKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'power': 'Strom',
      'water': 'Wasser',
      'gas': 'Gas',
      'internet': 'Internet',
      'mobile': 'Handy',
      'home_insurance': 'Hausratversicherung',
      'car_insurance': 'Kfz-Versicherung',
      'health_insurance': 'Krankenversicherung',
      'life_insurance': 'Lebensversicherung',
      'rent': 'Miete',
      'mortgage': 'Hypothek',
      'subscription': 'Abo',
      'other': 'Sonstiges',
    });
    return '$_temp0';
  }

  @override
  String get billOther => 'Sonstiges';

  @override
  String get billChangeKind => 'Art ändern';

  @override
  String get billCompany => 'Anbieter';

  @override
  String get billAmount => 'Betrag (€)';

  @override
  String billEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Monate',
      one: 'Monatlich',
    );
    return '$_temp0';
  }

  @override
  String get billYear => 'Jährlich';

  @override
  String get billRenewPick => 'Verlängerungsdatum (optional)';

  @override
  String billRenews(String date) {
    return 'Verlängert sich am $date';
  }

  @override
  String billRenewsSoon(String date) {
    return 'Verlängert sich am $date: prüfe, ob es sich noch lohnt';
  }

  @override
  String get billNotice => 'Vorher erinnern';

  @override
  String billNoticeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get billPhone => 'Kundenservice-Telefon';

  @override
  String get billRef => 'Vertrags- oder Kundennummer';

  @override
  String get billCopyRef => 'Vertragsnummer kopieren';

  @override
  String get billMonthly => 'Fixkosten pro Monat';

  @override
  String billYearly(String amount) {
    return 'Etwa $amount im Jahr';
  }

  @override
  String get billEmptyTitle => 'Was du zahlst, griffbereit';

  @override
  String get billEmptyMsg =>
      'Trag jede Rechnung und ihre Verlängerung ein. Wir erinnern dich rechtzeitig, damit du prüfen kannst, ob sich der Tarif noch lohnt.';

  @override
  String billDeleteQ(String name) {
    return '$name löschen?';
  }

  @override
  String remCare(String title, String pet) {
    return '$title für $pet: heute fällig';
  }

  @override
  String get remCareBody =>
      'Wenn es erledigt ist, hake es ab – wir erinnern dich beim nächsten Mal.';

  @override
  String remFood(String pet) {
    return '$pet hat fast kein Futter mehr';
  }

  @override
  String remFoodBody(String food) {
    return 'Auf die Einkaufsliste setzen: $food.';
  }

  @override
  String remRenewal(String what, String date) {
    return '$what verlängert sich am $date';
  }

  @override
  String get remRenewalBody =>
      'Guter Zeitpunkt zu prüfen, ob du bleiben oder wechseln möchtest.';

  @override
  String get onbPetsTitle => 'Es gibt Haustiere';

  @override
  String get onbPetsHint => 'Wir erinnern dich an Futter, Tierarzt und Pflege.';

  @override
  String get xtTrips => 'Wir verreisen';

  @override
  String get xtTripsSub => 'Plan pausieren und das Zuhause vorbereiten';

  @override
  String get awWhen => 'Wann fahrt ihr weg?';

  @override
  String get awEmptyTitle => 'Ein paar Tage weg?';

  @override
  String get awEmptyMsg =>
      'Trag die Daten ein: Der Plan legt für diese Tage keine Mahlzeiten an, wir sagen dir, was vor eurer Rückkehr abläuft, und du bekommst eine Checkliste fürs Abschließen zu Hause.';

  @override
  String awLeaveIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ihr fahrt in $count Tagen los',
      one: 'Ihr fahrt morgen los',
    );
    return '$_temp0';
  }

  @override
  String get awLeaveTomorrow => 'Ihr fahrt morgen los';

  @override
  String get awLeaveToday => 'Ihr fahrt heute los';

  @override
  String awAwayUntil(String date) {
    return 'Unterwegs bis $date';
  }

  @override
  String awRange(String from, String until, int nights) {
    return 'Vom $from bis $until · $nights Tage';
  }

  @override
  String get awWhatChanges =>
      'An diesen Tagen legt der Plan keine Mahlzeiten an und es gibt keine Koch- oder Ablauferinnerungen.';

  @override
  String get awChangeDates => 'Daten ändern';

  @override
  String get awCancel => 'Wir fahren doch nicht';

  @override
  String get awCancelQ => 'Reise entfernen?';

  @override
  String get awCancelBody => 'Der Plan berücksichtigt diese Tage wieder.';

  @override
  String get awBeforeLeaving => 'Vor der Abreise aufbrauchen oder einfrieren';

  @override
  String get awNothingExpires => 'Vor eurer Rückkehr läuft nichts ab.';

  @override
  String awExpiresOn(String date) {
    return 'Läuft am $date ab';
  }

  @override
  String get awToFreezer => 'Ins Gefrierfach';

  @override
  String awFrozen(String name) {
    return '$name ins Gefrierfach verschoben';
  }

  @override
  String get awCloseHouse => 'Zuhause abschließen';

  @override
  String awChecklistCount(int done, int total) {
    return '$done von $total erledigt';
  }

  @override
  String get awAddItem => 'Zur Liste hinzufügen';

  @override
  String get awPaused => 'Plan und Hinweise pausiert';

  @override
  String awChk(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'fridge': 'Aufbrauchen oder einfrieren, was abläuft',
      'trash': 'Müll rausbringen',
      'plants': 'Pflanzen gießen oder jemanden bitten',
      'pets': 'Klären, wer sich um die Haustiere kümmert',
      'windows': 'Fenster schließen und Rollläden herunterlassen',
      'plugs': 'Nicht benötigte Stecker ziehen',
      'heating': 'Heizung oder Klimaanlage ausschalten',
      'water': 'Wasser- und Gashahn zudrehen',
      'keys': 'Schlüssel bei einer Vertrauensperson lassen',
      'other': 'Etwas anderes',
    });
    return '$_temp0';
  }

  @override
  String get remTripTomorrow => 'Morgen fahrt ihr los';

  @override
  String get remTripTomorrowBody => 'Geh die Checkliste fürs Zuhause durch.';

  @override
  String get remTripBack => 'Heute kommt ihr nach Hause';

  @override
  String get remTripBackBody =>
      'Schau, was zu Hause ist, und mach den Einkauf für die Rückkehr.';

  @override
  String get xtGuests => 'Gäste';

  @override
  String get xtGuestsSub => 'Menü für alle, Einkauf und Aufgaben';

  @override
  String get xtPlants => 'Pflanzen';

  @override
  String get xtPlantsSub => 'Gießen und Düngen in Aufgaben';

  @override
  String get xtCar => 'Auto';

  @override
  String get xtCarSub => 'HU/TÜV, Werkstatt, Reifen und Steuer';

  @override
  String carEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Jahre',
      one: 'Jedes Jahr',
    );
    return '$_temp0';
  }

  @override
  String carDeleteQ(String name) {
    return '$name entfernen?';
  }

  @override
  String get carDeleteBody =>
      'Die zugehörigen Termine werden ebenfalls gelöscht. Die Versicherung bleibt unter Rechnungen.';

  @override
  String carInsuranceRenews(String date) {
    return 'Versicherung · verlängert sich am $date';
  }

  @override
  String carCareKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'itv': 'HU / TÜV',
      'service': 'Werkstatt-Inspektion',
      'tyres': 'Reifen wechseln',
      'tax': 'Kfz-Steuer',
      'other': 'Etwas anderes',
    });
    return '$_temp0';
  }

  @override
  String get carCareOther => 'Etwas anderes';

  @override
  String get carAdd => 'Auto hinzufügen';

  @override
  String get carEmptyTitle => 'Den TÜV nie verpassen';

  @override
  String get carEmptyMsg =>
      'Trag dein Auto ein und wir erinnern dich rechtzeitig an HU/TÜV, Werkstatt, Reifen und Steuer.';

  @override
  String get carName => 'Wie ihr es nennt';

  @override
  String get carNameHint => 'Das Auto, der Transporter, das Motorrad…';

  @override
  String get carPlate => 'Kennzeichen (optional)';

  @override
  String carCareAddFor(String name) {
    return 'Etwas für $name';
  }

  @override
  String get carItvHint =>
      'Trag das Datum von der Plakette ein. Die Fristen hängen vom Land und vom Alter des Fahrzeugs ab.';

  @override
  String get carCareHint =>
      'Stell ein, wann es fällig ist und wie oft. Wir erinnern dich an dem Tag und unter Heute.';

  @override
  String get carAmount => 'Was es meist kostet (€, optional)';

  @override
  String plantMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'und $count weitere',
      one: 'und 1 weitere',
    );
    return '$_temp0';
  }

  @override
  String get plantAnd => 'und';

  @override
  String plantWaterTask(String names) {
    return 'Gießen: $names';
  }

  @override
  String plantFeedTask(String names) {
    return 'Düngen: $names';
  }

  @override
  String plantWaterEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Tage gießen',
      one: 'Täglich gießen',
    );
    return '$_temp0';
  }

  @override
  String plantFeedEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Tage düngen',
      one: 'Täglich düngen',
    );
    return '$_temp0';
  }

  @override
  String plantEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Tage',
      one: 'Täglich',
    );
    return '$_temp0';
  }

  @override
  String get plantAdd => 'Pflanze hinzufügen';

  @override
  String get plantEmptyTitle => 'Keine Pflanze bleibt durstig';

  @override
  String get plantEmptyMsg =>
      'Trag deine Pflanzen ein und wie oft sie Wasser brauchen. Aufgaben zum Gießen und Düngen erscheinen von selbst in Aufgaben.';

  @override
  String get plantTasksTitle => 'In Aufgaben';

  @override
  String get plantTasksHint =>
      'Pflanzen mit gleichem Gießrhythmus teilen sich eine Aufgabe.';

  @override
  String get plantPresetHint =>
      'Wähle die Pflanze aus und wir tragen das übliche Gießen ein. Du kannst es ändern.';

  @override
  String plantKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'pothos': 'Efeutute',
      'monstera': 'Monstera',
      'ficus': 'Ficus',
      'calathea': 'Calathea',
      'orchid': 'Orchidee',
      'snake': 'Bogenhanf',
      'succulent': 'Sukkulente',
      'cactus': 'Kaktus',
      'herbs': 'Kräuter',
      'other': 'Andere',
    });
    return '$_temp0';
  }

  @override
  String get plantName => 'Name';

  @override
  String get plantRoom => 'Wo sie steht (optional)';

  @override
  String get plantRoomHint => 'Wohnzimmer, Balkon…';

  @override
  String get plantWater => 'Gießen';

  @override
  String get plantFeed => 'Düngen';

  @override
  String get plantNoFeed => 'Kein Dünger';

  @override
  String get plantTaskNote =>
      'Im Winter brauchen Pflanzen meist weniger Wasser: Du kannst es jederzeit ändern.';

  @override
  String guSavedSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menü für $count Personen im Plan',
      one: 'Menü für 1 Person im Plan',
    );
    return '$_temp0';
  }

  @override
  String get guToShopping => 'Fehlendes auf die Einkaufsliste';

  @override
  String get guNothingMissing =>
      'Du hast alles zu Hause oder schon auf der Liste';

  @override
  String guAddedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Produkte zur Einkaufsliste',
      one: '1 Produkt zur Einkaufsliste',
    );
    return '$_temp0';
  }

  @override
  String guDeleteQ(String title) {
    return '„$title“ absagen?';
  }

  @override
  String get guDeleteBody =>
      'Die Gerichte verschwinden aus dem Plan und noch nicht erledigte Aufgaben werden entfernt.';

  @override
  String guMeal(String meal) {
    String _temp0 = intl.Intl.selectLogic(meal, {
      'breakfast': 'Frühstück',
      'lunch': 'Mittagessen',
      'dinner': 'Abendessen',
      'snack': 'Snack',
      'other': 'Mahlzeit',
    });
    return '$_temp0';
  }

  @override
  String guPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen',
      one: '1 Person',
    );
    return '$_temp0';
  }

  @override
  String get guCancel => 'Absagen';

  @override
  String get guNoMenu => 'Noch kein Menü';

  @override
  String guTasksDone(int done, int total) {
    return '$done von $total Aufgaben erledigt';
  }

  @override
  String get guAddMenu => 'Menü festlegen';

  @override
  String get guAdd => 'Es kommen Gäste';

  @override
  String get guEmptyTitle => 'Kommt Besuch zum Essen?';

  @override
  String get guEmptyMsg =>
      'Sag wann und wie viele ihr seid, wähle das Menü und wir setzen es in den Plan – samt Einkaufsliste für Fehlendes und Aufgaben davor und danach.';

  @override
  String get guAddDish => 'Gericht hinzufügen';

  @override
  String guDefaultTitle(String meal) {
    return '$meal mit Gästen';
  }

  @override
  String guTask(String key, String event) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Zuhause für $event sauber machen',
      'drinks': 'Getränke und Eis für $event kaufen',
      'table': 'Tisch für $event decken',
      'cook': 'Für $event kochen',
      'dishes': 'Nach $event abräumen und spülen',
      'leftovers': 'Reste von $event aufbewahren',
      'other': '$event',
    });
    return '$_temp0';
  }

  @override
  String guTaskChip(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Am Vortag putzen',
      'drinks': 'Getränke und Eis',
      'table': 'Tisch decken',
      'cook': 'Kochen',
      'dishes': 'Abräumen und spülen',
      'leftovers': 'Reste verstauen',
      'other': 'Sonstiges',
    });
    return '$_temp0';
  }

  @override
  String get guTitle => 'Was steht an';

  @override
  String get guTitleHint => 'Abendessen mit Freunden, Leos Geburtstag…';

  @override
  String get guHowMany => 'Wie viele seid ihr';

  @override
  String get guHowManyHint => 'Inklusive der Haushaltsmitglieder';

  @override
  String get guLess => 'Eine Person weniger';

  @override
  String get guMore => 'Eine Person mehr';

  @override
  String get guMenu => 'Menü';

  @override
  String guMenuHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kommt für $count Personen in den Tagesplan.',
      one: 'Kommt für 1 Person in den Tagesplan.',
    );
    return '$_temp0';
  }

  @override
  String get guTasks => 'Aufgaben';

  @override
  String get guTasksHint =>
      'Werden am passenden Tag unter Aufgaben eingetragen: am Vortag, am selben Tag oder am Tag danach.';

  @override
  String xtGuestsDue(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen',
      one: '1 Person',
    );
    return '$title · $_temp0';
  }

  @override
  String get remCarBody =>
      'Hake es unter Auto als erledigt ab – wir erinnern dich beim nächsten Mal.';

  @override
  String remCarSoon(String title, String car) {
    return 'In einer Woche: $title ($car)';
  }

  @override
  String get remCarSoonBody => 'Guter Zeitpunkt, einen Termin zu vereinbaren.';

  @override
  String remGuests(String title) {
    return 'Morgen: $title';
  }

  @override
  String remGuestsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Für $count Personen. Prüfe Menü, Einkauf und Aufgaben.',
      one: 'Für 1 Person. Prüfe Menü, Einkauf und Aufgaben.',
    );
    return '$_temp0';
  }

  @override
  String get medTitle => 'Hausapotheke';

  @override
  String get medExtraSub =>
      'Medikamente, Ablaufdaten und Einnahme-Erinnerungen';

  @override
  String get medZoneSub => 'Medikamente und Pflaster';

  @override
  String get medNoDateHint =>
      'Trag das Datum von der Packung ein, dann wirst du vor dem Ablauf gewarnt';

  @override
  String medRemoved(String name) {
    return '$name aus der Hausapotheke entfernt';
  }

  @override
  String medLeft(String n) {
    return 'Noch $n';
  }

  @override
  String get medNoneLeft => 'Nichts mehr da';

  @override
  String medRunningLow(String name) {
    return 'Wird knapp: $name';
  }

  @override
  String medAddedToShopping(String name) {
    return '$name auf der Liste (Apotheke)';
  }

  @override
  String get medReminderOn => 'Erinnerung gespeichert. Nur für dich sichtbar';

  @override
  String get medReminderOff => 'Erinnerung entfernt';

  @override
  String medExpired(String month) {
    return 'Abgelaufen $month';
  }

  @override
  String medExpires(String month) {
    return 'Läuft ab: $month';
  }

  @override
  String get medNoDate => 'Ohne Datum';

  @override
  String medReminderTip(String times) {
    return 'Erinnerung um $times';
  }

  @override
  String get medActions => 'Optionen';

  @override
  String get medTakeOne => '1 verbrauchen';

  @override
  String get medRemind => 'Einnahme-Erinnerung';

  @override
  String get medRemindEdit => 'Erinnerung ändern';

  @override
  String get medAdd => 'Medikament hinzufügen';

  @override
  String get medEmptyTitle => 'Die Hausapotheke, griffbereit';

  @override
  String get medEmptyMsg =>
      'Trag ein, was du zu Hause hast, und lass dich erinnern, bevor es abläuft oder ausgeht.';

  @override
  String get medAll => 'Alle';

  @override
  String get medForAll => 'Für alle';

  @override
  String get medExpiredNote =>
      'Abgelaufenes bringst du in die Apotheke: Dort wird es zurückgenommen.';

  @override
  String get medNoAdvice =>
      'Die App gibt keinen medizinischen Rat. Folge dem, was deine Ärztin, dein Arzt oder die Apotheke dir empfiehlt.';

  @override
  String medCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Medikamente',
      one: '1 Medikament',
    );
    return '$_temp0';
  }

  @override
  String medCountExpired(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abgelaufen',
      one: '1 abgelaufen',
    );
    return '$_temp0';
  }

  @override
  String medCountSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laufen bald ab',
      one: '1 läuft bald ab',
    );
    return '$_temp0';
  }

  @override
  String medCountLow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count werden knapp',
      one: '1 wird knapp',
    );
    return '$_temp0';
  }

  @override
  String get medAllGood => 'Alles noch haltbar';

  @override
  String get medName => 'Name';

  @override
  String medForm(String form) {
    String _temp0 = intl.Intl.selectLogic(form, {
      'pills': 'Tabletten',
      'syrup': 'Saft',
      'sachets': 'Beutel',
      'drops': 'Tropfen',
      'cream': 'Creme',
      'spray': 'Spray',
      'inhaler': 'Inhalator',
      'firstaid': 'Erste Hilfe',
      'other': 'Sonstiges',
    });
    return '$_temp0';
  }

  @override
  String get medPickExpiry => 'Ablaufdatum';

  @override
  String get medFor => 'Für wen';

  @override
  String get medHowMany => 'Wie viel ist noch da';

  @override
  String get medUnitsLeft => 'Übrig';

  @override
  String get medPackUnits => 'Inhalt pro Packung';

  @override
  String get medLowAt => 'Erinnern, wenn nur noch so viele übrig sind';

  @override
  String get medNotes => 'Notizen';

  @override
  String get medExpiryTitle => 'Läuft ab';

  @override
  String get medExpiryHint =>
      'Steht auf der Packung oft als EXP oder verwendbar bis';

  @override
  String get medRemindTitle => 'Einnahme-Erinnerung';

  @override
  String get medRemindPrivate => 'Nur für dich sichtbar';

  @override
  String get medRemindTimes => 'Zu welchen Zeiten';

  @override
  String get medRemindAddTime => 'Uhrzeit hinzufügen';

  @override
  String get medDose => 'Was du nimmst (optional)';

  @override
  String get medRemindNoEnd => 'Kein Enddatum';

  @override
  String medRemindUntil(String date) {
    return 'Bis $date';
  }

  @override
  String get medRemindRemove => 'Erinnerung entfernen';

  @override
  String medNotifTitle(String name) {
    return 'Zeit für: $name';
  }

  @override
  String get medNotifBody => 'Deine Einnahme-Erinnerung';

  @override
  String medToCabinet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel aus der Apotheke in die Hausapotheke verschoben',
      one: '1 Artikel aus der Apotheke in die Hausapotheke verschoben',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoCamera => 'Foto der Packung';

  @override
  String get medPhotoCameraSub => 'Liest Name, Inhalt und Ablaufdatum aus';

  @override
  String get medPhotoGallery => 'Foto auswählen';

  @override
  String get medWriteIt => 'Eintippen';

  @override
  String get medPhotoNone => 'Auf dem Foto ist kein Medikament lesbar';

  @override
  String get medPhotoReading => 'Lese die Packung…';

  @override
  String medPhotoSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in der Hausapotheke gespeichert',
      one: '1 in der Hausapotheke gespeichert',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoReview => 'Prüfe, was erkannt wurde';

  @override
  String get medPhotoReviewSub =>
      'Tippe auf einen Eintrag, um ihn vor dem Speichern zu korrigieren.';

  @override
  String medPhotoSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count speichern',
      one: '1 speichern',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoAdds => 'Schon vorhanden: wird addiert';

  @override
  String medPhotoBox(String n) {
    return 'Enthält $n';
  }

  @override
  String get medPhotoNoDate => 'Ohne Datum: auf der Packung nachsehen';

  @override
  String get homeNumbersTitle => 'Deine Zahlen';

  @override
  String get homeNumbersSub => 'Haushaltswoche, Kalorien und Ausgaben';

  @override
  String get shopSyncPlan => 'Mit dem Plan abgleichen';

  @override
  String get casaAddMore => 'Mehr hinzufügen';

  @override
  String get casaYourHome => 'Dein Zuhause';

  @override
  String get casaToDo => 'Zu erledigen';

  @override
  String get planChipAi => 'Mit KI';

  @override
  String get planChipMonth => 'Monat';

  @override
  String get planChipSaved => 'Meine Wochen';

  @override
  String get frzTitle => 'Mein Gefrierfach';

  @override
  String frzReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Portionen fertig',
      one: '1 Portion fertig',
    );
    return '$_temp0';
  }

  @override
  String frzLegendDishes(int count) {
    return '$count Gerichte';
  }

  @override
  String frzLegendKits(int count) {
    return '$count in Beuteln';
  }

  @override
  String frzLegendCombos(int count) {
    return '$count zum Kombinieren';
  }

  @override
  String get frzEmptyTitle => 'Dein Gefrierfach arbeitet für dich';

  @override
  String get frzEmptyMsg =>
      'Bewahre fertige Gerichte, Marinaden zum Garen und gehackte Zutaten wie Zwiebeln oder Suppengrün an einem Ort auf.';

  @override
  String get frzSessionTitle => 'Vorbereitungsrunde';

  @override
  String get frzSessionHint => 'Passend zu deiner Zeit und dem, was fehlt';

  @override
  String get frzWeek => 'Diese Woche nimmst du heraus';

  @override
  String get frzThawNight => 'Am Vorabend in den Kühlschrank';

  @override
  String get frzCombos => 'Lunchbox zusammenstellen';

  @override
  String get frzCombosHint => 'mit dem, was da ist';

  @override
  String frzComboCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reicht für $count Lunchboxen',
      one: 'Reicht für 1 Lunchbox',
    );
    return '$_temp0';
  }

  @override
  String get frzComboOwn => 'Andere zusammenstellen';

  @override
  String get frzUseSoon => 'Zuerst aufbrauchen';

  @override
  String frzSince(String date) {
    return 'Seit $date';
  }

  @override
  String get frzToPlan => 'In den Plan';

  @override
  String get frzDishes => 'Fertige Gerichte';

  @override
  String get frzKits => 'Beutel zum Kochen';

  @override
  String get frzPieces => 'Zum Kombinieren';

  @override
  String frzRole(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'kit': 'Beutel zum Kochen',
      'wrapped': 'Einzeln eingewickelt',
      'base': 'Beilage',
      'protein': 'Eiweiß',
      'sauce': 'Soße',
      'veg': 'Gemüse',
      'chopped': 'Gehacktes Gemüse',
      'other': 'Fertiges Gericht',
    });
    return '$_temp0';
  }

  @override
  String frzBags(int bags, int portions) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags Beutel',
      one: '1 Beutel',
    );
    return '$_temp0 · $portions Portionen';
  }

  @override
  String frzPortions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Portionen',
      one: '1 Portion',
    );
    return '$_temp0';
  }

  @override
  String frzOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Und $count gekaufte Produkte, unter Zu Hause',
      one: 'Und 1 gekauftes Produkt, unter Zu Hause',
    );
    return '$_temp0';
  }

  @override
  String frzEntrySub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Portionen fertig',
      one: '1 Portion fertig',
      zero: 'Gerichte, Marinaden & Zutaten',
    );
    return '$_temp0';
  }

  @override
  String get frzComboSub =>
      'Wähle je eins. Alles kommt aus deinem Gefrierfach.';

  @override
  String get frzComboNone => 'Ohne';

  @override
  String get frzComboNeed =>
      'Für eine Lunchbox brauchst du eine Beilage (Reis, Nudeln) und Eiweiß im Gefrierfach.';

  @override
  String get frzComboNow => 'Für jetzt';

  @override
  String get frzComboFridge => 'Für morgen in den Kühlschrank';

  @override
  String get frzComboDoneNow => 'Erledigt: aus dem Gefrierfach abgezogen';

  @override
  String get frzComboDoneFridge => 'Lunchbox für morgen im Kühlschrank';

  @override
  String frzComboFacts(int kcal, int protein) {
    return '$kcal kcal · $protein g Eiweiß';
  }

  @override
  String get frzComboMicro => 'Etwa 5 Min. Mikrowelle';

  @override
  String get frzAnd => 'und';

  @override
  String frzSessionSub(int minutes) {
    return 'Etwa $minutes Min.';
  }

  @override
  String frzSessionSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mahlzeiten für die Woche erledigt',
      one: '1 Mahlzeit für die Woche erledigt',
    );
    return '$_temp0';
  }

  @override
  String frzBestDay(String day) {
    return 'Am besten $day: dein freiester Tag';
  }

  @override
  String get frzTime30 => '30 Min.';

  @override
  String get frzTime60 => '1 Stunde';

  @override
  String get frzTime120 => '2 Stunden';

  @override
  String get frzProcessor => 'Ich habe einen Zerkleinerer';

  @override
  String get frzOut => 'Das kommt dabei heraus';

  @override
  String get frzOrder => 'In dieser Reihenfolge';

  @override
  String frzStepCook(String title, int minutes) {
    return '$title aufsetzen ($minutes Min.)';
  }

  @override
  String frzStepChop(String list) {
    return 'Alles auf einmal hacken: $list';
  }

  @override
  String frzStepChopProc(String list) {
    return 'Alles auf einmal im Zerkleinerer hacken: $list';
  }

  @override
  String frzStepFill(String title, int bags) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags Beutel füllen',
      one: '1 Beutel füllen',
    );
    return '$_temp0: $title';
  }

  @override
  String get frzStepCool =>
      'Gekochtes abkühlen lassen, höchstens 1 Stunde draußen, und portionieren';

  @override
  String get frzStepLabel =>
      'Beutel flach drücken und einfrieren: Die App merkt sich die Daten';

  @override
  String get frzNew => 'Neu';

  @override
  String frzShopping(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auf die Liste ($count)',
      one: 'Auf die Liste (1)',
      zero: 'Alles da',
    );
    return '$_temp0';
  }

  @override
  String frzShoppingDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sachen auf der Liste',
      one: '1 Sache auf der Liste',
    );
    return '$_temp0';
  }

  @override
  String get frzDone => 'Fertig, ab ins Gefrierfach';

  @override
  String frzDoneMsg(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Sachen im Gefrierfach',
      one: '1 neue Sache im Gefrierfach',
    );
    return '$_temp0';
  }

  @override
  String get frzSessionEmpty => 'In der Zeit passt nichts. Versuch mehr.';

  @override
  String frzOutKit(int bags, int per) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags Beutel',
      one: '1 Beutel',
    );
    String _temp1 = intl.Intl.pluralLogic(
      per,
      locale: localeName,
      other: '$per Portionen pro Beutel',
      one: '1 Portion pro Beutel',
    );
    return '$_temp0 · $_temp1 · an einem anderen Tag kochen';
  }

  @override
  String get frzRemove => 'Entfernen';

  @override
  String get frzFill => 'Beutel füllen';

  @override
  String frzNoCookTime(int minutes) {
    return '$minutes Min. · ohne Kochen';
  }

  @override
  String get frzLater => 'Am Kochtag';

  @override
  String get frzToday => 'Heute';

  @override
  String frzCookMinutes(int minutes) {
    return '$minutes Min. Kochzeit';
  }

  @override
  String get frzPrepare => 'Vorbereiten und einfrieren';

  @override
  String get frzPrepareTitle => 'Wie viele Portionen kommen ins Gefrierfach?';

  @override
  String frzBagSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Beutel à $count Portionen',
      one: 'Beutel à 1 Portion',
    );
    return '$_temp0';
  }

  @override
  String get frzPrepared =>
      'Eingefroren. Du findest es unter Mein Gefrierfach.';

  @override
  String get frzEditorLabel => 'Für das Gefrierfach';

  @override
  String get frzEditorHint =>
      'Ein Beutel wird roh gefüllt und an einem anderen Tag gekocht; ein Baustein kommt in Lunchboxen.';

  @override
  String get frzEditorNone => 'Nein';

  @override
  String get frzRecipesSection => 'Für das Gefrierfach';

  @override
  String get frzPieceHint => 'Portioniert für Lunchboxen';

  @override
  String get frzRestock => 'Dein Gefrierfach wird leer';

  @override
  String get frzActionPlan => 'In den Plan setzen';

  @override
  String get frzActionRecipe => 'Rezept ansehen';

  @override
  String get frzWrapped => 'Einzeln eingewickelt';

  @override
  String get frzNoThaw => 'Im Ofen oder in der Mikrowelle, ohne Auftauen';

  @override
  String frzStepWrap(String title, int count) {
    return 'Einzeln in Folie oder Alufolie wickeln: $title ($count)';
  }

  @override
  String get frzWrappedHint => 'Eins pro Person; ohne Auftauen erwärmen';

  @override
  String frzUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stück',
      one: '1 Stück',
    );
    return '$_temp0';
  }

  @override
  String get frzGroupReady => 'Fertige Gerichte';

  @override
  String get frzGroupReadyHint => 'Aufwärmen und essen';

  @override
  String get frzGroupSemi => 'Kochfertig';

  @override
  String get frzGroupSemiHint => 'Marinaden & rohe Beutel';

  @override
  String get frzGroupIng => 'Zutaten & Basen';

  @override
  String get frzGroupIngHint => 'Gehackte Zwiebeln, Sofrito, Soßen & Basen';

  @override
  String get frzFilterAll => 'Alles';

  @override
  String get frzOthersTitle => 'Weiteres im Gefrierfach';

  @override
  String get frzOthersHint => 'Aus Zuhause · zum Sortieren tippen';

  @override
  String get frzAdd => 'Hinzufügen';

  @override
  String get frzAddTitle => 'Ins Gefrierfach legen';

  @override
  String get frzAddNameHint =>
      'Z. B. Linsen, mariniertes Hähnchen, Zwiebeln gehackt…';

  @override
  String get frzAddSave => 'Im Gefrierfach speichern';

  @override
  String get frzAddSaved => 'In Mein Gefrierfach gespeichert';

  @override
  String get frzActionUse => '1 verbrauchen';

  @override
  String get frzActionUsed => 'Aus dem Gefrierfach abgezogen';

  @override
  String get frzActionAddOne => '1 mehr hinzufügen';

  @override
  String get frzActionMove => 'Kategorie';

  @override
  String get frzActionDelete => 'Aus dem Gefrierfach entfernen';

  @override
  String get frzIdeasTitle => 'Ideen zum Vorbereiten';

  @override
  String get frzPickMore => 'Weitere Idee hinzufügen';

  @override
  String get frzPickerTitle => 'Auswählen, was du vorbereitest';

  @override
  String get frzPreviewIngredients => 'Zutaten';

  @override
  String get frzPreviewSteps => 'Zubereitung';

  @override
  String get frzPreviewRecipeNote =>
      'Beim Speichern wird es auch zu deinen Rezepten hinzugefügt.';

  @override
  String get frzShoppingSheetTitle => 'Fehlende Zutaten';

  @override
  String frzShoppingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count auf die Einkaufsliste',
      one: '1 auf die Einkaufsliste',
    );
    return '$_temp0';
  }

  @override
  String get adTitle => 'Rezept anpassen';

  @override
  String get adEntryHint => 'Zutaten, Ernährung oder Schärfe ändern';

  @override
  String adEntryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fehlen: gegen das tauschen, was du da hast',
      one: '1 fehlt: gegen das tauschen, was du da hast',
    );
    return '$_temp0';
  }

  @override
  String get adMissingTitle => 'Habe ich nicht';

  @override
  String get adMissingHint =>
      'Ich tausche es gegen etwas, das du zu Hause hast.';

  @override
  String get adGoalsTitle => 'Mach es';

  @override
  String adGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'vegetarian': 'Vegetarisch',
      'vegan': 'Vegan',
      'glutenFree': 'Glutenfrei',
      'lactoseFree': 'Laktosefrei',
      'lighter': 'Leichter',
      'moreProtein': 'Mehr Eiweiß',
      'lessSpicy': 'Weniger scharf',
      'quicker': 'Schneller',
      'kids': 'Für Kinder',
      'cheaper': 'Günstiger',
      'other': 'Anders',
    });
    return '$_temp0';
  }

  @override
  String get adNote => 'Noch etwas (optional)';

  @override
  String get adGo => 'Anpassen';

  @override
  String get adCost => 'Verbraucht 1 Nutzung dieses Monats.';

  @override
  String get adWorking => 'Passe das Rezept an…';

  @override
  String get adResultTitle => 'So sieht es aus';

  @override
  String get adIngredients => 'Alle Zutaten ansehen';

  @override
  String get adSaveNew => 'Als neues Rezept speichern';

  @override
  String get adReplace => 'Dieses Rezept ersetzen';

  @override
  String get adReplaceTitle => 'Rezept ändern?';

  @override
  String get adReplaceBody =>
      'Die aktuelle Version geht verloren. Um beide zu behalten, speichere es als neues Rezept.';

  @override
  String get adSavedNew => 'Als neues Rezept gespeichert';

  @override
  String get adReplaced => 'Rezept geändert';

  @override
  String get ptTitle => 'Fertige Wochen';

  @override
  String get ptHint =>
      'Neue Rezepte für die Menschen im Haushalt. Ersetzt die Mahlzeiten dieser Woche (wiederkehrende bleiben) und erstellt die Einkaufsliste neu. Verbraucht 1 Nutzung dieses Monats.';

  @override
  String ptName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Ausgewogen',
      'cheap': 'Günstig',
      'quick': 'Schnell',
      'protein': 'Eiweißreich',
      'veggie': 'Vegetarisch',
      'light': 'Leicht',
      'noOven': 'Ohne Ofen',
      'lunchbox': 'Für die Lunchbox',
      'kids': 'Für Kinder',
      'pantry': 'Mit dem, was da ist',
      'other': 'Woche',
    });
    return '$_temp0';
  }

  @override
  String ptBlurb(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Hülsenfrüchte, Fisch und Gemüse gut verteilt',
      'cheap': 'Saisonal und ohne Reste',
      'quick': 'Alles in höchstens 30 Minuten',
      'protein': '30 g oder mehr pro Portion',
      'veggie': 'Ohne Fleisch und Fisch',
      'light': 'Weniger Kalorien und leichte Abendessen',
      'noOven': 'Pfanne, Topf oder Mikrowelle',
      'lunchbox': 'Gerichte zum Mitnehmen',
      'kids': 'Gerichte, die Kindern schmecken',
      'pantry': 'Aufbrauchen, was da ist, wenig kaufen',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String ptWorking(String name) {
    return 'Bereite die Woche „$name“ vor… das dauert bis zu einer Minute.';
  }

  @override
  String roomName(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Küche',
      'bathroom': 'Bad',
      'bedroom': 'Schlafzimmer',
      'living': 'Wohnzimmer',
      'laundry': 'Waschküche',
      'outside': 'Terrasse und Garten',
      'other': 'Ganzes Zuhause',
    });
    return '$_temp0';
  }

  @override
  String get roomSection => 'Nach Zimmer';

  @override
  String get roomOther => 'Anderes Zimmer';

  @override
  String get roomPick => 'Welches Zimmer?';

  @override
  String roomDueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count für heute',
      one: '1 für heute',
    );
    return '$_temp0';
  }

  @override
  String roomDoneOf(int done, int total) {
    return '$done von $total heute';
  }

  @override
  String get roomUpToDate => 'Alles erledigt';

  @override
  String roomOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count überfällig',
      one: '1 überfällig',
    );
    return '$_temp0';
  }

  @override
  String get roomTasks => 'Aufgaben';

  @override
  String get roomNoTasks => 'Hier gibt es noch keine Aufgaben.';

  @override
  String get roomNewTask => 'Neue Aufgabe hier';

  @override
  String repasoTitle(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Küchen-Check',
      'bathroom': 'Bad-Check',
      'bedroom': 'Schlafzimmer-Check',
      'living': 'Wohnzimmer-Check',
      'laundry': 'Waschküchen-Check',
      'outside': 'Terrassen-Check',
      'other': 'Haus-Check',
    });
    return '$_temp0';
  }

  @override
  String repasoSteps(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen':
          'Arbeitsfläche abräumen: Geschirr in die Spülmaschine, alles an seinen Platz|Kochfeld abwischen|Arbeitsplatte und Tisch abwischen|Spüle leeren und trocknen|Müll rausbringen, wenn er voll ist|Boden fegen',
      'bathroom':
          'Lüften|Aufräumen: Handtücher aufhängen, Wäsche in den Korb|Waschbecken und Armatur|Spiegel|Toilette|Dusche oder Badewanne: abziehen|Boden fegen und wischen',
      'bedroom':
          'Vorhänge öffnen und lüften|Bett machen|Nachttische: Gläser in die Küche, Zettel in den Müll, Fläche abwischen|Kleidung wegräumen: Schmutziges in den Korb|Kommode: freiräumen und abwischen|Staub wischen',
      'living':
          'Lüften|Aufräumen: alles an seinen Platz|Kissen und Decken zurechtlegen|Tisch: freiräumen und abwischen|Staub wischen|Staubsaugen',
      'laundry':
          'Waschmaschine anstellen oder Wäsche aufhängen|Trockene Wäsche falten und wegräumen|Flusensieb des Trockners reinigen|Waschmittel und Co. ordnen',
      'outside': 'Aufräumen|Pflanzen gießen|Tisch und Stühle abwischen|Fegen',
      'other': 'Lüften|Aufräumen|Staub wischen|Staubsaugen',
    });
    return '$_temp0';
  }

  @override
  String repasoInfo(int steps, int minutes) {
    return '$steps Schritte · ca. $minutes Min.';
  }

  @override
  String get repasoStart => 'Check starten';

  @override
  String get repasoAdd => 'Check hinzufügen';

  @override
  String get repasoAddHint =>
      'Eine kurze Liste, um in wenigen Minuten wieder Ordnung zu schaffen. Du kannst die Schritte ändern.';

  @override
  String repasoAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Check vor $days Tagen',
      one: 'Check gestern gemacht',
      zero: 'Check heute gemacht',
    );
    return '$_temp0';
  }

  @override
  String get repasoNever => 'Noch kein Check gemacht';

  @override
  String repasoLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count',
      one: 'Noch 1',
      zero: 'Alles erledigt',
    );
    return '$_temp0';
  }

  @override
  String get repasoFinish => 'Check beenden';

  @override
  String get repasoFinishEarly => 'Trotzdem beenden';

  @override
  String get tskWhere => 'Wo?';

  @override
  String get tskSteps => 'Schritte des Checks';

  @override
  String get tskStepsHint =>
      'Einer pro Zeile. „Nachttisch: Gläser in die Küche“ fügt ein Detail hinzu.';

  @override
  String tskStepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schritte',
      one: '1 Schritt',
    );
    return '$_temp0';
  }

  @override
  String get hiDocuments => 'Dokumente';

  @override
  String get hiFieldDocument => 'Welches Dokument ist es';

  @override
  String get hiFieldLocation => 'Wo liegt das Original';

  @override
  String get hiFieldBackup => 'Wo liegt die Kopie';

  @override
  String get hiFieldExpiry => 'Ablaufdatum';

  @override
  String hiExpires(String date) {
    return 'Läuft ab am $date';
  }

  @override
  String hiExpired(String date) {
    return 'Abgelaufen am $date';
  }

  @override
  String hiCopyAt(String where) {
    return 'Kopie: $where';
  }

  @override
  String hiDocGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'identity': 'Ausweise',
      'health': 'Gesundheit',
      'money': 'Geld und Versicherungen',
      'home': 'Zuhause und Auto',
      'other': 'Sonstiges',
    });
    return '$_temp0';
  }

  @override
  String hiDocPreset(String doc) {
    String _temp0 = intl.Intl.selectLogic(doc, {
      'dni': 'Personalausweis',
      'passport': 'Reisepass',
      'license': 'Führerschein',
      'health': 'Krankenkassenkarte',
      'family': 'Familienstammbuch',
      'deeds': 'Kaufvertrag / Grundbuch',
      'car': 'Fahrzeugschein',
      'other': 'Dokument',
    });
    return '$_temp0';
  }

  @override
  String docDueText(String title) {
    return '$title läuft ab';
  }

  @override
  String remDoc(String title, String date) {
    return '$title läuft am $date ab';
  }

  @override
  String get remDocBody =>
      'Vereinbare rechtzeitig einen Termin zur Verlängerung.';

  @override
  String kidSnackProduct(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'bocadillo': 'Brötchen',
      'sandwich': 'Toastbrot',
      'fruta': 'Obst',
      'yogur': 'Trinkjoghurt',
      'galletas': 'Kekse',
      'york': 'Kochschinken',
      'pavo': 'Putenbrust',
      'queso': 'Scheibenkäse',
      'serrano': 'Serrano-Schinken',
      'tortilla': 'Eier',
      'other': 'Chorizo',
    });
    return '$_temp0';
  }

  @override
  String kidSnackItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'bocadillo': 'Brötchen',
      'sandwich': 'Sandwich',
      'fruta': 'Obst',
      'yogur': 'Joghurt',
      'other': 'Kekse',
    });
    return '$_temp0';
  }

  @override
  String kidFilling(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Kochschinken',
      'pavo': 'Putenbrust',
      'queso': 'Käse',
      'serrano': 'Serrano-Schinken',
      'tortilla': 'Omelett',
      'other': 'Chorizo',
    });
    return '$_temp0';
  }

  @override
  String kidSandwichItem(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Brötchen mit Kochschinken',
      'pavo': 'Brötchen mit Putenbrust',
      'queso': 'Brötchen mit Käse',
      'serrano': 'Brötchen mit Serrano-Schinken',
      'tortilla': 'Brötchen mit Omelett',
      'chorizo': 'Brötchen mit Chorizo',
      'other': 'Brötchen',
    });
    return '$_temp0';
  }

  @override
  String get kidSchoolTitle => 'Schulessen';

  @override
  String kidHolidaysUntil(String date) {
    return 'In den Ferien bis $date';
  }

  @override
  String get kidHolidaysHint =>
      'Kein Schulessen, Pausenbrot oder Aktivitäten bis zu diesem Tag.';

  @override
  String get kidHolidaysEnd => 'Schule läuft wieder';

  @override
  String get kidSnackTitle => 'Pausenbrot für die Schule';

  @override
  String get kidSnackDays => 'Welche Tage';

  @override
  String get kidSnackWhat => 'Was mitkommt';

  @override
  String get kidSnackFillings => 'Belag';

  @override
  String kidFrozenCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eingefrorene Brötchen',
      one: '1 eingefrorenes Brötchen',
      zero: 'Keine eingefrorenen Brötchen',
    );
    return '$_temp0';
  }

  @override
  String get kidFrozenAdd => 'Hinzufügen';

  @override
  String get kidFrozenHow =>
      'Wickle sie einzeln ein, ohne Salat, Tomate oder Mayonnaise. Sie halten einen Monat. Nimm morgens eins heraus, und zur Pause ist es fertig.';

  @override
  String get kidFrozenSave => 'Im Gefrierfach speichern';

  @override
  String kidFrozenSaved(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Brötchen im Gefrierfach',
      one: '1 Brötchen im Gefrierfach',
    );
    return '$_temp0';
  }

  @override
  String get kidHowMany => 'Wie viele';

  @override
  String get kidActivitiesTitle => 'Aktivitäten';

  @override
  String get kidActivitiesEmpty =>
      'Erscheinen am jeweiligen Tag unter Heute, samt dem, was mitzunehmen ist.';

  @override
  String get kidActivityAdd => 'Aktivität hinzufügen';

  @override
  String get kidActivityName => 'Was ist es';

  @override
  String get kidActivityDays => 'Welche Tage';

  @override
  String get kidActivityTime => 'Um wie viel Uhr';

  @override
  String get kidActivityNoTime => 'Ohne Uhrzeit';

  @override
  String get kidActivityBring => 'Was mitzubringen ist (optional)';

  @override
  String kidActivityDelete(String name) {
    return '$name löschen?';
  }

  @override
  String kidActivitySuggest(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'natacion': 'Schwimmen',
      'futbol': 'Fußball',
      'ingles': 'Englisch',
      'musica': 'Musik',
      'baile': 'Tanzen',
      'other': 'Judo',
    });
    return '$_temp0';
  }

  @override
  String kidActivityLine(String name, String kid, String time) {
    return '$name von $kid um $time';
  }

  @override
  String kidActivityLineNoTime(String name, String kid) {
    return 'Heute $name von $kid';
  }

  @override
  String kidActivityBringLine(String what) {
    return 'Mitbringen: $what';
  }

  @override
  String kidSandwichToday(String names) {
    return 'Nimm das Brötchen von $names aus dem Gefrierfach';
  }

  @override
  String kidSandwichTomorrow(String names) {
    return 'Morgen: Brötchen aus dem Gefrierfach für $names';
  }

  @override
  String get kidSandwichTaken => 'Aus dem Gefrierfach genommen';

  @override
  String kidSnackToday(String names, String what) {
    return 'Pausenbrot von $names: $what';
  }

  @override
  String get kidPlanSnack => 'Pausenbrot';

  @override
  String kidPlanCanteen(String names) {
    return 'Schulessen: $names';
  }

  @override
  String remSandwich(String names) {
    return 'Nimm das Brötchen von $names heraus';
  }

  @override
  String get remSandwichBody =>
      'Aus dem Gefrierfach in den Rucksack: Bis zur Pause ist es fertig.';

  @override
  String remActivityBody(String what) {
    return 'Denk daran: $what';
  }

  @override
  String kidSnackWith(String item, String filling) {
    return '$item mit $filling';
  }

  @override
  String get kidOther => 'Anderes…';

  @override
  String get kidOtherSnack => 'Was kommt noch mit?';

  @override
  String get kidOtherFilling => 'Anderer Belag';

  @override
  String kidSandwichCustom(String filling) {
    return 'Brötchen mit $filling';
  }

  @override
  String get kidFrozenSheetTitle => 'Eingefrorene Brötchen';

  @override
  String get kidWeekTitle => 'Die Woche';

  @override
  String get kidWeekHint => 'Tippe auf einen Tag, um ihn zu ändern';

  @override
  String get kidAtHome => 'Zu Hause';

  @override
  String get kidSnackShort => 'Pausenbrot';

  @override
  String get kidSnackNone => 'Kein Pausenbrot';

  @override
  String get kidTapToSet => 'Tippen zum Wählen';

  @override
  String get kidSnackStop => 'Nichts mitnehmen';

  @override
  String get kidHolidaysTitle => 'Ferien';

  @override
  String get kidSchoolOn => 'Schulzeit';

  @override
  String get kidHolidaysTap => 'Tippen, wenn Ferien sind';

  @override
  String shopCartCount(int count) {
    return '$count im Wagen';
  }

  @override
  String get shopCompareShort => 'Vergleichen';

  @override
  String get tskStartTypical => 'Mit den üblichen starten';

  @override
  String get savedSharesTitle => 'Gespeicherte Rezepte';

  @override
  String get savedSharesHint =>
      'Du hast sie über Teilen gespeichert, ohne die App zu verlassen. Importiere sie, wann du willst.';

  @override
  String get savedSharesLater => 'Später';

  @override
  String get kidCanteenAsk => 'Isst das Kind unter der Woche in der Mensa?';

  @override
  String get kidCanteenWeekdays => 'Ja, Montag bis Freitag';

  @override
  String get kidCanteenNever => 'Nein, zu Hause';

  @override
  String get shopRangeTitle => 'Für wie viele Tage?';

  @override
  String get shopRangeHint =>
      'Die Liste holt, was die geplanten Mahlzeiten an diesen Tagen brauchen.';

  @override
  String get shopRangeTwo => 'Heute und morgen';

  @override
  String get shopRangeThree => 'Die nächsten 3 Tage';

  @override
  String get shopRangeWeek => 'Die ganze Woche';

  @override
  String get avPhotoGallery => 'Dein Foto';

  @override
  String get avPhotoCamera => 'Foto machen';

  @override
  String get hiFieldOwner => 'Wem gehört es?';

  @override
  String get hiOwnerHome => 'Vom Haushalt';

  @override
  String hiOwnerOf(String name) {
    return 'Von $name';
  }

  @override
  String get billPayDay => 'Abbuchungstag';

  @override
  String get billPayDayNone => 'Kein fester Tag';

  @override
  String billPaysOn(int day) {
    return 'Abbuchung am $day.';
  }

  @override
  String modPetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Haustiere',
      one: '1 Haustier',
    );
    return '$_temp0';
  }

  @override
  String get modPetsSub => 'Futter, Impfungen und Tierarzt griffbereit';

  @override
  String modCarsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Autos',
      one: '1 Auto',
    );
    return '$_temp0';
  }

  @override
  String get modCarsSub => 'TÜV, Versicherung und Wartung ohne Überraschungen';

  @override
  String modGuestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Essen mit Gästen',
      one: '1 Essen mit Gästen',
      zero: 'Nichts geplant',
    );
    return '$_temp0';
  }

  @override
  String get modGuestsSub => 'Menü, Einkauf und Aufgaben für jedes Essen';

  @override
  String modBillsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rechnungen und Verträge',
      one: '1 Rechnung oder Vertrag',
    );
    return '$_temp0';
  }

  @override
  String get modBillsSub => 'Was du zahlst und wann es sich verlängert';

  @override
  String get warmNothingSoon => 'alles frisch';

  @override
  String get casaAlsoForHome => 'Auch für dein Zuhause';

  @override
  String get casaTurnOn => 'Aktivieren';

  @override
  String get casaManage => 'Bereiche hinzufügen oder entfernen';

  @override
  String get loginCheckEmailTitle => 'Schau in dein E-Mail-Postfach';

  @override
  String loginCheckEmailBody(String email) {
    return 'Wir haben dir einen Link an $email geschickt. Öffne ihn auf diesem Handy und du bist angemeldet.';
  }

  @override
  String get loginCheckEmailDone => 'Ich habe bestätigt';

  @override
  String get loginEmailResend => 'E-Mail erneut senden';

  @override
  String get loginEmailResent => 'Wir haben sie erneut gesendet.';

  @override
  String planPastEmpty(String meals) {
    return 'Vorbei, nichts eingetragen: $meals';
  }

  @override
  String get planPastEmptyAdd => 'Eintragen';

  @override
  String get planFillThisDay => 'Diesen Tag füllen';

  @override
  String planFillDays(int count) {
    return 'Diese $count Tage füllen';
  }

  @override
  String tskSplitFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben ohne Zuständige',
      one: '1 Aufgabe ohne Zuständige',
    );
    return '$_temp0';
  }

  @override
  String get tskSplitDo => 'Aufteilen';

  @override
  String tskSplitDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben gleichmäßig aufgeteilt',
      one: '1 Aufgabe aufgeteilt',
    );
    return '$_temp0';
  }

  @override
  String homeFreezeFirst(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jetzt einfrieren: $names. Laufen vor dem geplanten Tag ab',
      one: 'Jetzt einfrieren: $names. Läuft vor dem geplanten Tag ab',
    );
    return '$_temp0';
  }

  @override
  String get homeFreezeFirstSub => 'Ins Gefrierfach und am Vortag herausnehmen';

  @override
  String get homeJoinName => 'Dein Name';

  @override
  String get homeJoinNameNeeded =>
      'Sag uns deinen Namen, damit dein Haushalt weiß, wer du bist';

  @override
  String get cmTimeUp => 'Zeit ist um';

  @override
  String get cmResume => 'Weiterkochen';

  @override
  String get cmLateAlarm => 'Bei gesperrtem Handy klingelt es evtl. verspätet.';

  @override
  String get cmAllow => 'Erlauben';

  @override
  String get cmLess => 'Weniger Zeit';

  @override
  String get cmMore => 'Mehr Zeit';

  @override
  String voiceLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Noch $minutes Minuten',
      one: 'Noch 1 Minute',
    );
    return '$_temp0.';
  }

  @override
  String get cmNextShort => 'Weiter';

  @override
  String cmSetTimer(int minutes) {
    return '$minutes Min. stellen';
  }

  @override
  String get homeCookedDone => 'Schon gekocht';

  @override
  String get pcPlanDeducted =>
      'Der Plan hat es zur Essenszeit schon von Zuhause abgezogen.';

  @override
  String get fsTasks => 'Leg die Hausaufgaben an';

  @override
  String get fsTasksSub =>
      'Starte mit den üblichen und entferne, was ihr nicht macht.';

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
