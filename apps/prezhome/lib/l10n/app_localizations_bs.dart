// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bosnian (`bs`).
class AppLocalizationsBs extends AppLocalizations {
  AppLocalizationsBs([String locale = 'bs']) : super(locale);

  @override
  String avTitle(String name) {
    return 'Izaberi sliku za $name';
  }

  @override
  String get avPick => 'Slika';

  @override
  String get avSub => 'Vidi se u zadacima, podjeli i bodovima';

  @override
  String get avUseInitial => 'Inicijal';

  @override
  String avChange(String name) {
    return 'Promijeni sliku za $name';
  }

  @override
  String tabLabel(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'inicio': 'Danas',
      'comidas': 'Obroci',
      'compra': 'Kupovina',
      'despensa': 'Ostava',
      'tareas': 'Dom',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get country => 'Država';

  @override
  String get countryHint => 'Valuta, supermarketi i okvirne cijene';

  @override
  String get continueLabel => 'Nastavi';

  @override
  String get back => 'Nazad';

  @override
  String get oneMoment => 'Trenutak…';

  @override
  String get retry => 'Pokušaj ponovo';

  @override
  String get loginAccountCreated => 'Račun je kreiran. Dobro došli u PrezHome';

  @override
  String get loginConfirmEmailSent =>
      'Poslali smo vam e-mail za potvrdu računa. Otvorite ga na ovom telefonu i bit ćete prijavljeni.';

  @override
  String get loginAuthError => 'Greška pri prijavi';

  @override
  String loginProviderError(String provider) {
    return 'Prijava putem $provider nije uspjela';
  }

  @override
  String get loginResetNeedsEmail =>
      'Prvo upiši svoj e-mail i poslat ću ti link za promjenu lozinke.';

  @override
  String get loginResetSent => 'Poslala sam ti e-mail za promjenu lozinke.';

  @override
  String get loginResetError => 'E-mail nije poslan';

  @override
  String get loginWelcomeBack => 'Dobro došli nazad';

  @override
  String get loginCreateAccount => 'Kreiraj svoj račun';

  @override
  String get loginTagline => 'PrezHome, tvoj organizovani dom';

  @override
  String loginContinueWith(String provider) {
    return 'Nastavi putem $provider';
  }

  @override
  String get loginOrEmail => 'ili putem e-maila';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginEmailInvalid => 'Unesi ispravan e-mail';

  @override
  String get loginPassword => 'Lozinka';

  @override
  String get loginShowPassword => 'Prikaži lozinku';

  @override
  String get loginHidePassword => 'Sakrij lozinku';

  @override
  String get loginPasswordShort => 'Najmanje 6 znakova';

  @override
  String get loginForgot => 'Zaboravila si lozinku?';

  @override
  String get loginSignIn => 'Prijavi se';

  @override
  String get loginSignUp => 'Registruj se';

  @override
  String get loginNoAccount => 'Nemaš račun? Registruj se';

  @override
  String get loginHaveAccount => 'Već imaš račun? Prijavi se';

  @override
  String get homeCodeFormat =>
      'Kod ima 8 slova i brojeva (na primjer ABCD-EFGH).';

  @override
  String get homeSetupError => 'Dom nije podešen';

  @override
  String get homeLastStep => 'Zadnji korak: tvoj dom';

  @override
  String get homeCreateHint =>
      'Kreiraj ga sada i, kad poželiš, pozovi ukućane iz Danas.';

  @override
  String get homeCreate => 'Kreiraj moj dom';

  @override
  String get homeInvited => 'Pozvan/a sam u dom';

  @override
  String get homeInviteCode => 'Kod pozivnice';

  @override
  String get homeJoin => 'Pridruži se domu';

  @override
  String get sessionLoadError => 'Profil se nije mogao učitati.';

  @override
  String get onbSectionHome => 'Tvoj dom';

  @override
  String get onbPeopleTitle => 'Ko živi u kući?';

  @override
  String get onbPeopleHint =>
      'I one koji neće koristiti aplikaciju. Tako se računaju porcije, zadaci i prostor za djecu.';

  @override
  String get onbSectionGoals => 'Šta te zaokuplja';

  @override
  String get onbGoalsTitle => 'Šta želiš izbaciti iz glave?';

  @override
  String get onbGoalsHint => 'Izaberi koliko želiš. Ostalo će biti sakriveno.';

  @override
  String get onbPickOne => 'Izaberi barem jednu';

  @override
  String onbContinueCount(int count) {
    return 'Nastavi ($count)';
  }

  @override
  String get onbSectionKitchen => 'U kuhinji';

  @override
  String get onbCookingTitle => 'Kako kuhate?';

  @override
  String get onbCookingHint =>
      'Tako znamo trebamo li planirati kuhanje unaprijed i zamrzivač.';

  @override
  String get onbSectionShopping => 'Kupovina';

  @override
  String get onbShopTitle => 'Gdje kupuješ?';

  @override
  String get onbShopHint =>
      'Prvi će biti tvoj glavni supermarket: tamo ćemo tražiti proizvode s tvoje liste za kupovinu.';

  @override
  String get onbSkipSeeHome => 'Preskoči i vidi moj dom';

  @override
  String get onbSeeHome => 'Vidi moj dom';

  @override
  String get onbSlogan => 'Uredan dom, miran um.';

  @override
  String get onbStart => 'Započni';

  @override
  String get onbHaveAccount => 'Već imam račun';

  @override
  String get onbOneLess => 'Jedna manje';

  @override
  String get onbOneMore => 'Jedna više';

  @override
  String onbPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoba',
      one: 'Samo ja',
    );
    return '$_temp0';
  }

  @override
  String get onbProfileBadge => 'Profil tvog doma';

  @override
  String onbProfileName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo': 'Solo',
      'duo': 'Duo',
      'tribu': 'Pleme',
      'other': 'Porodica',
    });
    return '$_temp0';
  }

  @override
  String onbProfileDescription(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo':
          'Cijeli dom zavisi od tebe. PrezHome pamti šta imaš, šta ističe i šta treba uraditi, da ti ne moraš.',
      'duo':
          'Dvije osobe i jedan dom. PrezHome vidljivo dijeli obaveze, da niko ne mora sve držati u glavi.',
      'familia':
          'Svako sa svojim rasporedom, ukusima i obavezama. PrezHome planira obroke, kupovinu i zadatke misleći na sve i podsjeća svakoga na njegov dio.',
      'other':
          'Mnogo usta i mnogo stvari odjednom. PrezHome planira obroke, kupovinu i zadatke za sve i podsjeća svakog na njegov dio.',
    });
    return '$_temp0';
  }

  @override
  String get onbLoadToday => 'Mentalno opterećenje danas';

  @override
  String get onbLoadWithApp => 'Uz PrezHome';

  @override
  String onbLoad(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'teško',
      'medium': 'srednje',
      'other': 'lagano',
    });
    return '$_temp0';
  }

  @override
  String get onbCreateAccount => 'Kreiraj moj račun';

  @override
  String onbFeature(String f) {
    String _temp0 = intl.Intl.selectLogic(f, {
      'compra': 'Lista za kupovinu',
      'comidas': 'Šta jedemo',
      'despensa': 'Ostava i rokovi trajanja',
      'tareas': 'Kuća i zadaci',
      'other': 'Troškovi doma',
    });
    return '$_temp0';
  }

  @override
  String goalLabel(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Šta jedemo',
      'compra': 'Kupovina',
      'despensa': 'Šta ima u kući',
      'tareas': 'Kućni poslovi',
      'lote': 'Kuhanje unaprijed',
      'other': 'Troškovi doma',
    });
    return '$_temp0';
  }

  @override
  String goalHint(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Plan obroka i recepti',
      'compra': 'Lista koja se sama piše',
      'despensa': 'Ostava, frižider i rokovi',
      'tareas': 'Pravedna podjela i podsjetnici',
      'lote': 'Posude i zamrzivač u redu',
      'other': 'Budžet i računi',
    });
    return '$_temp0';
  }

  @override
  String cookingLabel(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Svaki dan',
      'lote': 'Unaprijed',
      'mixto': 'Pomalo od svega',
      'other': 'Skoro nikad',
    });
    return '$_temp0';
  }

  @override
  String cookingHint(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Kuham kad treba',
      'lote': 'Spremam za više dana odjednom',
      'mixto': 'Neke dane unaprijed',
      'other': 'Jedem vani ili nešto brzo',
    });
    return '$_temp0';
  }

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Dobro jutro',
      'afternoon': 'Dobar dan',
      'other': 'Dobro veče',
    });
    return '$_temp0';
  }

  @override
  String get homeCustomize => 'Prilagodi Danas';

  @override
  String get homeYourData => 'Tvoji podaci';

  @override
  String get homeYourHome => 'Tvoj dom';

  @override
  String homeTodayTag(String meal) {
    return 'Danas · $meal';
  }

  @override
  String mealType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Doručak',
      'lunch': 'Ručak',
      'snack': 'Užina',
      'dinner': 'Večera',
      'dessert': 'Desert',
      'drink': 'Piće',
      'other': 'Obrok',
    });
    return '$_temp0';
  }

  @override
  String get homeEatingOut => 'Van kuće';

  @override
  String get homeWhatToEat => 'Šta jedemo danas?';

  @override
  String get homeNothingPlanned => 'Za danas još ništa nije planirano.';

  @override
  String get homePlan => 'Planiraj';

  @override
  String get homeWithWhatIHave => 'Sa onim što imam';

  @override
  String get homeExpiring => 'Ističe';

  @override
  String homeTasksToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zadaci danas',
      one: 'Zadatak danas',
    );
    return '$_temp0';
  }

  @override
  String get homeInShopping => 'Na listi';

  @override
  String get homeShortcuts => 'Prečice';

  @override
  String get homeForToday => 'Za danas';

  @override
  String get homeSeeAll => 'Vidi sve';

  @override
  String get homeYourDay => 'Tvoj dan';

  @override
  String get homeNextUp => 'Sljedeće';

  @override
  String get homeNextDone => 'Gotovo';

  @override
  String get homeNextLater => 'Kasnije';

  @override
  String get homeNextOpen => 'Otvori';

  @override
  String homeDefrost(String names) {
    return 'Izvadi iz zamrzivača: $names';
  }

  @override
  String homeExpiringLine(String names) {
    return 'Uskoro ističe: $names';
  }

  @override
  String homeExpiredLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proizvoda je isteklo',
      few: '$count proizvoda su istekla',
      one: '1 proizvod je istekao',
    );
    return '$_temp0';
  }

  @override
  String homeExpiredShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count isteklo',
      one: '1 istekao',
    );
    return '$_temp0';
  }

  @override
  String homeMoreTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'i još $count zadataka',
      few: 'i još $count zadatka',
      one: 'i još 1 zadatak',
    );
    return '$_temp0';
  }

  @override
  String homeShoppingLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proizvoda na spisku za kupovinu',
      few: '$count proizvoda na spisku za kupovinu',
      one: '1 proizvod na spisku za kupovinu',
    );
    return '$_temp0';
  }

  @override
  String get homeAllDone => 'Kuća je u redu';

  @override
  String get homeAllDoneSub => 'Za danas nema više ništa.';

  @override
  String homePoints(int points) {
    return '$points bod.';
  }

  @override
  String homePointsSnack(int points) {
    return '+$points bodova';
  }

  @override
  String get homeToday => 'Danas';

  @override
  String get homeTomorrow => 'Sutra';

  @override
  String get homeCaloriesTitle => 'Izračunaj svoj cilj kalorija';

  @override
  String get homeCaloriesHint =>
      'Odgovori na nekoliko brzih pitanja i prilagodit ću PrezHome tebi.';

  @override
  String homeOf(String total) {
    return 'od $total';
  }

  @override
  String get homeCaloriesToday => 'Današnje kalorije';

  @override
  String homeKcal(int kcal) {
    return '$kcal kcal';
  }

  @override
  String homeKcalLeft(int kcal) {
    return 'Preostalo $kcal kcal';
  }

  @override
  String homeKcalOver(int kcal) {
    return 'Prešla si $kcal kcal';
  }

  @override
  String get homeMonthSpend => 'Potrošnja ovog mjeseca';

  @override
  String homeMoneyLeft(String amount) {
    return 'Preostalo $amount';
  }

  @override
  String homeMoneyOver(String amount) {
    return '$amount preko budžeta';
  }

  @override
  String get save => 'Sačuvaj';

  @override
  String get homeCardsSection => 'Kartice (prevuci za redoslijed)';

  @override
  String get homeQuickSection => 'Brze akcije';

  @override
  String get homeQuickHint => 'Izaberi prečice koje ćeš vidjeti na vrhu Danas.';

  @override
  String dashCard(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'meals': 'Današnji obroci',
      'calories': 'Današnje kalorije',
      'tasks': 'Zadaci',
      'other': 'Potrošnja ovog mjeseca',
    });
    return '$_temp0';
  }

  @override
  String quickAction(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'add_inventory': 'Dodaj u ostavu',
      'scan_ticket': 'Skeniraj račun',
      'shopping': 'Lista za kupovinu',
      'add_recipe': 'Novi recept',
      'meal_plan': 'Sedmični plan',
      'other': 'Dnevnik kalorija',
    });
    return '$_temp0';
  }

  @override
  String get shopPickStore => 'Izaberi supermarket';

  @override
  String get shopStoreModeOn => 'U trgovini sam';

  @override
  String get shopStoreModeOff => 'Izađi iz načina trgovine';

  @override
  String get shopAddFromPlan => 'Dodaj sedmični plan';

  @override
  String get shopListOptions => 'Opcije liste';

  @override
  String get shopAllInCart => 'Sve je u korpi';

  @override
  String shopPending(int pending, int done) {
    return '$pending za kupiti · $done u korpi';
  }

  @override
  String shopUnpriced(int count) {
    return ' · $count bez cijene';
  }

  @override
  String get shopAddProduct => 'Dodaj proizvod';

  @override
  String get shopSearchStore => 'Traži u supermarketu';

  @override
  String get shopAddDetailed => 'Dodaj s detaljima';

  @override
  String get moreOptions => 'Više opcija';

  @override
  String get less => 'Manje';

  @override
  String get more => 'Više';

  @override
  String shopAdded(String name) {
    return '$name, dodano';
  }

  @override
  String shopAdd(String name) {
    return 'Dodaj $name';
  }

  @override
  String get shopLiveOffline =>
      'Trenutno nema veze uživo; ažurirat će se pri ponovnom učitavanju.';

  @override
  String get couldNotUpdate => 'Ažuriranje nije uspjelo';

  @override
  String shopSavedToPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proizvoda spremljeno kući',
      one: '1 proizvod spremljen kući',
    );
    return '$_temp0';
  }

  @override
  String get shopRemoveFromList => 'Ukloni s liste';

  @override
  String shopRemovedOne(String name) {
    return 'Uklonjeno \"$name\"';
  }

  @override
  String get couldNotChangePhoto => 'Fotografija nije promijenjena';

  @override
  String get shopAddToList => 'Dodaj na listu';

  @override
  String get shopTypeFood => 'Hrana';

  @override
  String get shopTypeHome => 'Dom/Čišćenje';

  @override
  String get name => 'Naziv';

  @override
  String get product => 'Proizvod';

  @override
  String get quantity => 'Količina';

  @override
  String get unit => 'Jedinica';

  @override
  String get cancel => 'Otkaži';

  @override
  String get add => 'Dodaj';

  @override
  String get nameEmpty => 'Naziv ne može biti prazan.';

  @override
  String get couldNotAdd => 'Dodavanje nije uspjelo';

  @override
  String get shopPlanAllAtHome => 'Već imaš kod kuće sve iz plana';

  @override
  String shopAddedFromPlan(int count) {
    return 'Dodano $count proizvoda iz plana';
  }

  @override
  String get shopListTitle => 'Lista za kupovinu';

  @override
  String get shopMainList => 'Glavna lista';

  @override
  String get couldNotCreateList => 'Lista nije kreirana';

  @override
  String get shopRecipesUseStore =>
      'Proizvodi s tvoje liste tražit će se u ovom supermarketu. Recepti vrijede za svaki.';

  @override
  String get shopStoreSaveError => 'Supermarket nije sačuvan. Pokušaj ponovo.';

  @override
  String get shopGroupByAisle => 'Grupiši po odjeljku';

  @override
  String get shopGroupHint => 'Povrće, meso, čišćenje…';

  @override
  String get shopShowPhotos => 'Prikaži fotografije proizvoda';

  @override
  String get shopShowIcons => 'Prikaži crteže kada nema fotografije';

  @override
  String get shopMyLists => 'Moje liste';

  @override
  String get categories => 'Kategorije';

  @override
  String get shopFinish => 'Završi kupovinu';

  @override
  String shopFinishCount(int count) {
    return 'Završi kupovinu ($count)';
  }

  @override
  String get shopScanTicket => 'Skeniraj račun';

  @override
  String get shopAllBought => 'Sve u korpu';

  @override
  String get shopToBuy => 'Za kupiti';

  @override
  String get shopUsual => 'Uobičajeno';

  @override
  String get shopInCart => 'U korpi';

  @override
  String shopRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uklonjeno $count proizvoda',
      one: 'Uklonjen 1 proizvod',
    );
    return '$_temp0';
  }

  @override
  String get couldNotRemove => 'Uklanjanje nije uspjelo';

  @override
  String get undo => 'Poništi';

  @override
  String get couldNotUndo => 'Poništavanje nije uspjelo';

  @override
  String get shopToCart => 'U korpu';

  @override
  String get shopFromPlan => 'Iz plana';

  @override
  String get shopCountIn => 'Brojati u';

  @override
  String get shopCountPack => 'Pakovanja iz marketa';

  @override
  String get shopCountPiece => 'Komadi';

  @override
  String get shopCountWeight => 'Težina ili zapremina';

  @override
  String get shopPackNotFound =>
      'Ne mogu naći pakovanje ovog proizvoda u tvom marketu';

  @override
  String shopPackNeed(String need) {
    return 'za $need';
  }

  @override
  String get changePhoto => 'Promijeni fotografiju';

  @override
  String get shopEmptyTitle => 'Tvoja lista je prazna';

  @override
  String get shopEmptyHint => 'Upiši gore šta ti treba ili preuzmi iz plana.';

  @override
  String get shopFromPlanAction => 'Iz plana';

  @override
  String get shopDoneTitle => 'Kupovina završena';

  @override
  String get shopDoneHint => 'Imaš sve s liste. Odlično!';

  @override
  String panUsedInOne(String meal) {
    return 'Uklonjeno ono što si iskoristio za $meal';
  }

  @override
  String panUsedInMany(int count) {
    return 'Uklonjeno ono što si iskoristio za $count obroka iz plana';
  }

  @override
  String get view => 'Pogledaj';

  @override
  String get couldNotDelete => 'Brisanje nije uspjelo';

  @override
  String panNoLongerShop(String name) {
    return '$name se više neće pojavljivati u kupovini.';
  }

  @override
  String panBackToShop(String name) {
    return '$name će se ponovo pojavljivati u kupovini.';
  }

  @override
  String panCouldNotMarkOut(String name) {
    return 'Nije moguće označiti $name kao potrošeno';
  }

  @override
  String panMarkedOut(String name) {
    return 'Označio sam $name kao potrošeno.';
  }

  @override
  String panOutNotAdded(String name) {
    return '$name je potrošeno, ali ga nisam mogao dodati u kupovinu';
  }

  @override
  String panAlreadyInList(String name) {
    return '$name je već na tvojoj listi za kupovinu.';
  }

  @override
  String panAddedToShop(String name) {
    return 'Dodao sam $name u kupovinu';
  }

  @override
  String get panAddManual => 'Dodaj ručno';

  @override
  String get panScanBarcode => 'Skeniraj barkod';

  @override
  String get panFreezeDish => 'Kuhano jelo u zamrzivač';

  @override
  String get panFreezeDishHint => 'Izaberi recept i broj porcija';

  @override
  String get panSaveRecipeFirst => 'Prvo sačuvaj neki recept.';

  @override
  String get panWhichDish => 'Koje jelo zamrzavaš?';

  @override
  String get panHowManyServings => 'Koliko porcija zamrzavaš?';

  @override
  String get panTitle => 'Ostava i frižider';

  @override
  String get panAddTooltip => 'Dodaj u ostavu';

  @override
  String get panLoadError => 'Zalihe nisu učitane';

  @override
  String get panEmptyTitle => 'Tvoja ostava je prazna';

  @override
  String get panEmptyHint =>
      'Dodaj ono što imaš kod kuće ili označi kupovinu i stići će samo.';

  @override
  String get panAddProduct => 'Dodaj proizvod';

  @override
  String get panWhatToCook => 'Šta da skuham s ovim?';

  @override
  String panReviewTitle(int position, int total) {
    return 'Brza provjera · $position od $total';
  }

  @override
  String panReviewAsk(String name) {
    return 'Još je dobro: $name?';
  }

  @override
  String panReviewExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dana',
      one: '1 dan',
    );
    return 'Istekao prije $_temp0';
  }

  @override
  String get panReviewOk => 'Još dobro';

  @override
  String get panReviewUsed => 'Potrošeno';

  @override
  String get panReviewThrown => 'U smeće';

  @override
  String get panExpiringHeader => 'Istekli i pred istekom';

  @override
  String get panNothingHere => 'Ovdje nema ničega.';

  @override
  String kitchenZone(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'nevera': 'Frižider',
      'congelador': 'Zamrzivač',
      'despensa': 'Ostava',
      'bebidas': 'Pića',
      'especias': 'Začini',
      'limpieza': 'Čišćenje',
      'hogar': 'Razno',
      'other': '$zone',
    });
    return '$_temp0';
  }

  @override
  String get kitchenReview => 'Provjeri';

  @override
  String expiryGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'expired': 'Isteklo',
      'week': 'Ove sedmice',
      'later': 'Kasnije',
      'other': 'Bez datuma',
    });
    return '$_temp0';
  }

  @override
  String panExpiredAgo(int days) {
    return 'Isteklo prije $days dana';
  }

  @override
  String get panExpiredYesterday => 'Isteklo jučer';

  @override
  String get panExpiresToday => 'Ističe danas';

  @override
  String get panExpiresTomorrow => 'Ističe sutra';

  @override
  String panExpiresIn(int days) {
    return 'Ističe za $days dana';
  }

  @override
  String panDays(int days) {
    return '$days dana';
  }

  @override
  String get panNotBought => 'Ne kupuje se';

  @override
  String get panConsumed => 'Potrošeno';

  @override
  String get panToShopping => 'U kupovinu';

  @override
  String panCouldNotAddToShop(String name) {
    return 'Nisam mogao dodati $name u kupovinu';
  }

  @override
  String panExpiredDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count isteklih obrisano',
      one: 'Isteklo obrisano',
    );
    return '$_temp0';
  }

  @override
  String get panMyKitchen => 'Moja kuhinja';

  @override
  String get panUsedHistory => 'Šta je potrošeno';

  @override
  String get panNothingExpired => 'Ništa nije isteklo';

  @override
  String panDeleteExpired(int count) {
    return 'Obriši istekle ($count)';
  }

  @override
  String panEmptyZone(String where) {
    return 'Isprazni $where';
  }

  @override
  String panEmptyAsk(String where) {
    return 'Isprazniti $where?';
  }

  @override
  String panWillDelete(int count) {
    return 'Bit će obrisano $count proizvoda.';
  }

  @override
  String get panEmpty => 'Isprazni';

  @override
  String panDeleted(int count) {
    return '$count proizvoda obrisano';
  }

  @override
  String get edit => 'Uredi';

  @override
  String get panShopAgain => 'Ponovo dodavaj u kupovinu';

  @override
  String get panDontShop => 'Ne dodaji u kupovinu';

  @override
  String get panStapleHint => 'Za osnovne stvari koje uvijek imaš';

  @override
  String get panWillAddToShop => 'Dodat ću ga u kupovinu';

  @override
  String get delete => 'Obriši';

  @override
  String panDeleteAsk(String name) {
    return 'Obrisati $name?';
  }

  @override
  String panConsumedOn(String name, String day) {
    return '$name, potrošeno $day';
  }

  @override
  String get todayLower => 'danas';

  @override
  String get yesterdayLower => 'jučer';

  @override
  String panOnDate(int day, int month) {
    return '$day.$month.';
  }

  @override
  String get panWhen => 'Kada?';

  @override
  String get today => 'Danas';

  @override
  String get yesterday => 'Jučer';

  @override
  String get panOtherDay => 'Drugi dan';

  @override
  String get panWhichDay => 'Koji dan?';

  @override
  String get panHowMany => 'Koliko?';

  @override
  String panAll(String qty) {
    return 'Sve ($qty)';
  }

  @override
  String get couldNotLoad => 'Učitavanje nije uspjelo';

  @override
  String get panNothingYet => 'Još ništa.';

  @override
  String get panWhenCooking => 'Pri kuhanju';

  @override
  String get planHowLong => 'Za koliko vremena?';

  @override
  String get thisWeek => 'Ove sedmice';

  @override
  String planWeeks(int count) {
    return '$count sedmice';
  }

  @override
  String get planMonth4 => 'Mjesec (4 sedmice)';

  @override
  String get planPickDates => 'Izaberi datume';

  @override
  String get planDates => 'Datumi plana';

  @override
  String get planMaxTwoMonths => 'Najviše dva mjeseca odjednom.';

  @override
  String planCostEstimate(String amount) {
    return 'Ovaj plan će te koštati oko $amount za namirnice.';
  }

  @override
  String get planReadyAllHome =>
      'Plan je spreman. Već imaš kod kuće sve što ti treba';

  @override
  String planListReady(int count) {
    return 'Plan je spreman. Lista za kupovinu sa $count proizvoda';
  }

  @override
  String get planBackInPlan => 'Ponovo je u planu';

  @override
  String planEntryTitle(String meal, String recipe) {
    return '$meal · $recipe';
  }

  @override
  String get planNoRecipe => 'Bez recepta';

  @override
  String get planChangeRecipe => 'Promijeni recept';

  @override
  String get planWhoEats => 'Ko jede';

  @override
  String get planMarkHome => 'Označi kod kuće';

  @override
  String get planMarkOut => 'Označi kao vani';

  @override
  String get planStopRepeat => 'Prestani ponavljati';

  @override
  String get planStopRepeatHint => 'Uklanja sljedeće puta';

  @override
  String get planRepeat => 'Ponovi';

  @override
  String get planRepeatHint => 'Svaki dan, svake sedmice… ili zauvijek';

  @override
  String get planRemove => 'Ukloni iz plana';

  @override
  String planRepeatTitle(String meal) {
    return 'Ponovi $meal';
  }

  @override
  String get planHowOften => 'Koliko često?';

  @override
  String planEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Svaka $days dana',
      one: 'Svaki dan',
    );
    return '$_temp0';
  }

  @override
  String planEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Svake $weeks sedmice',
      one: 'Svake sedmice',
    );
    return '$_temp0';
  }

  @override
  String get planUntilWhen => 'Do kada?';

  @override
  String get planForever => 'Zauvijek';

  @override
  String planMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mjeseca',
      one: '1 mjesec',
    );
    return '$_temp0';
  }

  @override
  String get planRepeatDone =>
      'Gotovo. Vidjet ćeš ga u planu narednih sedmica; ako dan već ima nešto drugo, to ostaje.';

  @override
  String get planWhoAtHome => 'Ko jede kod kuće?';

  @override
  String get planCalendarPermission =>
      'Dozvoli pristup kalendaru u postavkama telefona';

  @override
  String get planInFast => 'Pada u vrijeme posta';

  @override
  String get planSettings => 'Postavke plana';

  @override
  String get planBatchCook => 'Kuham unaprijed';

  @override
  String get planBatchCookHint => 'Dan kupovine, kuhanja i posude';

  @override
  String get planAddDish => 'Dodaj još jedno jelo';

  @override
  String get planAutoDessert => 'Automatski desert';

  @override
  String get planAutoDessertHint => 'Plan dodaje desert ovim obrocima';

  @override
  String get planBoughtReady => 'Kupljeno gotovo';

  @override
  String get planBoughtReadyHint =>
      'Gotov proizvod iz supermarketa, bez kuhanja';

  @override
  String get planYourReady => 'Tvoja gotova jela';

  @override
  String get planReadySearch => 'Traži u supermarketu';

  @override
  String get planReadyEmpty =>
      'Još nemaš gotovih jela od povjerenja. Potraži ih u katalogu supermarketa.';

  @override
  String get planReadyMain => 'Jelo';

  @override
  String get planReadyDessert => 'Desert';

  @override
  String get planReadyKcal => 'Kalorije po porciji (neobavezno)';

  @override
  String get planReadyRemove => 'Ukloni iz tvojih gotovih jela';

  @override
  String get planTimes => 'Vremena';

  @override
  String get planFasting => 'Povremeni post';

  @override
  String get no => 'Ne';

  @override
  String planEatWindow(String from, String to) {
    return 'Jedeš od $from do $to. Pomjera se s vremenom večere.';
  }

  @override
  String get planCalendar => 'Kalendar';

  @override
  String get planToCalendar => 'Prebaci u kalendar';

  @override
  String get planCalendarLinked => 'Kalendar povezan';

  @override
  String get planCalendarHint =>
      'Obroci i zadaci s vremenom, u Google kalendaru';

  @override
  String get planCalendarUpdates => 'Ažurira se kad otvoriš plan';

  @override
  String get remove => 'Ukloni';

  @override
  String get planPickRecipe => 'Izaberi recept';

  @override
  String get planDayFull => 'Taj dan već ima sve obroke.';

  @override
  String get planWhichMeal => 'Koji obrok dodaješ?';

  @override
  String get planTitle => 'Sedmični plan';

  @override
  String get planNoHome => 'Ne pripadaš nijednom domaćinstvu.';

  @override
  String get planMake => 'Napravi plan';

  @override
  String get planRemake => 'Ponovo napravi plan';

  @override
  String get planNeedRecipes => 'Prvo dodaj nekoliko recepata';

  @override
  String get planNeedRecipesHint =>
      'Planer raspoređuje tvoje recepte kroz sedmicu. Sačuvaj nekoliko u Receptima ili počni s domaćim pa ću pripremiti sedmicu i kupovinu.';

  @override
  String get planPrevWeek => 'Prethodna sedmica';

  @override
  String get planNextWeekLabel => 'Sljedeće sedmice';

  @override
  String get planLastWeek => 'Prošle sedmice';

  @override
  String get planWeek => 'Sedmica';

  @override
  String get planBackToToday => 'Nazad na danas';

  @override
  String get planNextWeek => 'Sljedeća sedmica';

  @override
  String get planDay => 'Dan';

  @override
  String get planMonthCalendar => 'Kalendar mjeseca';

  @override
  String get planNoPlanYet => 'Još nema plana za ovu sedmicu.';

  @override
  String get recipe => 'Recept';

  @override
  String get planCookMode => 'Način kuhanja';

  @override
  String get planCookWeek => 'Skuhaj cijelu sedmicu odjednom';

  @override
  String get planBatch => 'Kuhanje unaprijed';

  @override
  String planCookDays(int days, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dana kuhanja',
      one: '1 dan kuhanja',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: '$recipes recepata',
      one: '1 recept',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get planBatchEmpty =>
      'Kad plan bude gotov, reći ću ti kada kupovati, kada kuhati i šta ide u frižider ili zamrzivač.';

  @override
  String get planCookedToFreezer => 'Skuhano · u zamrzivač';

  @override
  String planFrozen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jela sačuvano u zamrzivaču.',
      one: 'Sačuvano u zamrzivaču s fotografijom.',
    );
    return '$_temp0';
  }

  @override
  String get planEnergyLow => 'Malo';

  @override
  String get planEnergyNormal => 'Normalno';

  @override
  String get planEnergyHigh => 'Puno';

  @override
  String get planEnergyHint =>
      'Sa \"malo\" plan bira brze recepte i koristi zamrzivač i tvoja gotova jela.';

  @override
  String get planHowMuchCook => 'Koliko kuhati';

  @override
  String planServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porcija',
      one: '1 porcija',
    );
    return '$_temp0';
  }

  @override
  String get close => 'Zatvori';

  @override
  String get planSearchRecipe => 'Traži recept...';

  @override
  String get planNoMatch => 'Nema odgovarajućih recepata.';

  @override
  String get diaDeleteError => 'Obrok nije obrisan.';

  @override
  String get diaManual => 'Ručno';

  @override
  String get diaManualHint => 'Upiši naziv i kalorije';

  @override
  String get diaFromRecipe => 'Iz recepta';

  @override
  String get diaFromRecipeHint => 'Zabilježi svoj recept kao obrok';

  @override
  String get diaWithPhoto => 'Fotografijom';

  @override
  String get diaWithPhotoHint => 'Fotografiši jelo i izračunat ćemo kalorije';

  @override
  String get diaAddManual => 'Dodaj ručno';

  @override
  String get diaKcalField => 'Kalorije (kcal)';

  @override
  String get diaMealTypeOptional => 'Vrsta obroka (neobavezno)';

  @override
  String get diaNoType => 'Bez vrste';

  @override
  String get diaProteinG => 'Proteini (g)';

  @override
  String get diaCarbsG => 'Ugljikohidrati (g)';

  @override
  String get diaFatG => 'Masti (g)';

  @override
  String get diaNeedNameKcal => 'Unesi barem naziv i kalorije.';

  @override
  String get diaSaveError => 'Obrok nije sačuvan.';

  @override
  String get diaRecipesLoadError => 'Recepti nisu učitani.';

  @override
  String get diaNoRecipes => 'Još nemaš recepata za bilježenje.';

  @override
  String diaKcalPerServing(int kcal) {
    return '$kcal kcal po porciji';
  }

  @override
  String get diaNoKcal => 'Nema zabilježenih kalorija';

  @override
  String get diaServings => 'Porcije';

  @override
  String get diaServingsError => 'Unesi broj porcija veći od 0.';

  @override
  String get diaLog => 'Zabilježi';

  @override
  String get diaRecipeLogError => 'Recept nije zabilježen.';

  @override
  String get diaTitle => 'Moj dnevnik';

  @override
  String get diaAddMeal => 'Dodaj obrok';

  @override
  String get previous => 'Prethodno';

  @override
  String get next => 'Sljedeće';

  @override
  String get diaDayCalories => 'Kalorije dana';

  @override
  String diaOfTarget(int kcal) {
    return 'od $kcal kcal';
  }

  @override
  String get diaNoTarget =>
      'Dopuni profil da postaviš dnevni cilj kalorija i vidiš koliko ti ostaje svaki dan.';

  @override
  String get diaCompleteProfile => 'Dopuni moj profil';

  @override
  String get diaOthers => 'Ostalo';

  @override
  String get diaMeal => 'Obrok';

  @override
  String get diaLast7 => 'Tvojih zadnjih 7 dana';

  @override
  String diaTargetPerDay(int kcal) {
    return 'Cilj: $kcal kcal dnevno';
  }

  @override
  String get diaTarget => 'Cilj';

  @override
  String get diaTodaySplit => 'Današnja raspodjela';

  @override
  String get diaNoMacros => 'Danas još nema zabilježenih makroa.';

  @override
  String get diaProtein => 'Proteini';

  @override
  String get diaCarbs => 'Ugljikohidrati';

  @override
  String get diaFat => 'Masti';

  @override
  String get diaAteThePlan => 'Jesi li jeo ono iz plana?';

  @override
  String diaAskLine(String day, String meal, String name, int kcal) {
    return '$day, $meal: $name · $kcal kcal';
  }

  @override
  String get yes => 'Da';

  @override
  String get diaAnswerError => 'Odgovor nije sačuvan.';

  @override
  String get diaAskFirst => 'Pitaj me prije bilježenja plana';

  @override
  String get diaAskOn => 'Pitamo te jesi li pojeo svaki obrok iz plana.';

  @override
  String get diaAskOff =>
      'Obroci iz plana bilježe se sami kad prođe njihovo vrijeme.';

  @override
  String get diaSettingError => 'Postavka nije sačuvana.';

  @override
  String get diaEmpty =>
      'Još nisi ništa zabilježio ovog dana.\nDodaj svoj prvi obrok.';

  @override
  String get diaKcalLeft => 'kcal ti je ostalo danas';

  @override
  String get diaKcalLeftPast => 'kcal ti je ostalo';

  @override
  String get diaKcalOver => 'kcal previše';

  @override
  String get diaKcalLogged => 'kcal zabilježeno';

  @override
  String get diaKcalAverage => 'kcal dnevno u prosjeku';

  @override
  String get diaEatenToday => 'Danas pojedeno';

  @override
  String get diaUsual => 'Kao i obično';

  @override
  String get diaFewer => 'Manje porcija';

  @override
  String get diaMore => 'Više porcija';

  @override
  String get diaLogMeal => 'Zabilježi obrok';

  @override
  String diaLogged(String name) {
    return 'Zabilježeno: $name';
  }

  @override
  String get diaMacrosAverage => 'U prosjeku dnevno';

  @override
  String get recUnfavorite => 'Ukloni iz omiljenih';

  @override
  String get recFavorite => 'Označi kao omiljeni';

  @override
  String get recDelete => 'Obriši recept';

  @override
  String get recDeleteAsk => 'Obrisati recept?';

  @override
  String recRemoveAsk(String name) {
    return '\"$name\" i njegovi sastojci bit će obrisani.';
  }

  @override
  String recDeleted(String name) {
    return '\"$name\" obrisan.';
  }

  @override
  String get recTitle => 'Recepti';

  @override
  String get recNew => 'Novi recept';

  @override
  String get recLoadError => 'Nisam mogao učitati recepte';

  @override
  String get recEmptyTitle => 'Još nema recepata';

  @override
  String get recEmptyHint => 'Napravi prvi ili zatraži ideje s onim što imaš.';

  @override
  String get recIdeas => 'Ideje s onim što imam';

  @override
  String get recNoResults => 'Nema rezultata';

  @override
  String recCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recepata',
      one: '1 recept',
    );
    return '$_temp0';
  }

  @override
  String get recWhatToCook => 'Šta da skuham s onim što imam?';

  @override
  String get recPantryIdeas => 'Ideje s onim što je u tvojoj ostavi';

  @override
  String get recAll => 'Svi';

  @override
  String get recFavorites => 'Omiljeni';

  @override
  String get recReadyNow => 'Možeš odmah';

  @override
  String get recHaveAll => 'Imaš sve';

  @override
  String get recMissingOne => 'Fali 1';

  @override
  String get recOther => 'Ostali';

  @override
  String recSeeAll(int count) {
    return 'Prikaži svih $count';
  }

  @override
  String get recNoFilter =>
      'Nema recepata s ovim filterom.\nProbaj drugu kategoriju.';

  @override
  String get clear => 'Očisti';

  @override
  String recNoMatch(String query) {
    return 'Nema recepata koji odgovaraju\n\"$query\".';
  }

  @override
  String get rdPhoto => 'Fotografija recepta';

  @override
  String get rdAutoPhoto => 'Automatski potraži drugu fotografiju';

  @override
  String get rdAutoPhotoHint => 'Traži novu sliku po nazivu';

  @override
  String get rdGallery => 'Izaberi iz galerije';

  @override
  String get rdAiPhoto => 'Napravi fotografiju jela';

  @override
  String get rdAiPhotoHint =>
      'Pravi novu fotografiju jela. Troši 1 fotografiju ovog mjeseca';

  @override
  String get rdAiPhotoWorking => 'Pravim fotografiju jela…';

  @override
  String get rdAiPhotoError => 'Nije moguće napraviti fotografiju';

  @override
  String get rdNoBetterPhoto => 'Za sada nisam našao bolju fotografiju';

  @override
  String get rdRemovePhoto => 'Ukloni fotografiju';

  @override
  String get rdRemovePhotoHint => 'Prikazat će se crtež jela';

  @override
  String get rdUploadError => 'Fotografija nije otpremljena';

  @override
  String rdShareText(String title, String code) {
    return 'Šaljem ti svoj recept za $title u PrezHome. U aplikaciji idi na Recepti, dodirni Dodaj recept pa S kodom: $code';
  }

  @override
  String get rdSavedFreezer => 'Sačuvano u zamrzivaču.';

  @override
  String get couldNotSave => 'Čuvanje nije uspjelo';

  @override
  String get rdVideoError => 'Link videa nije otvoren';

  @override
  String get rdWatchVideo => 'Pogledaj video';

  @override
  String get share => 'Podijeli';

  @override
  String get rdEdit => 'Uredi recept';

  @override
  String get rdMinutes => 'Minute';

  @override
  String get rdKcalServing => 'Kcal/porcija';

  @override
  String get rdPerServingShort => 'po porciji';

  @override
  String rdServingWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Porcije',
      one: 'Porcija',
    );
    return '$_temp0';
  }

  @override
  String get rdFreezable => 'Može se zamrznuti';

  @override
  String get rdIngredients => 'Sastojci';

  @override
  String get rdStepsWord => 'Koraci';

  @override
  String rdSteps(int count) {
    return 'Koraci ($count)';
  }

  @override
  String get rdNutrition => 'Nutritivne vrijednosti';

  @override
  String get rdNoIngredients => 'Nema zabilježenih sastojaka.';

  @override
  String rdOriginal(String servings) {
    return 'Originalni recept: $servings';
  }

  @override
  String rdForHome(String servings) {
    return 'Za tvoje domaćinstvo danas: $servings';
  }

  @override
  String get rdHaveAll => 'Imaš sve kod kuće';

  @override
  String rdHaveSome(int have, int total) {
    return 'Imaš $have od $total kod kuće';
  }

  @override
  String rdMissing(int count) {
    return 'Nedostaje $count';
  }

  @override
  String get rdCook => 'Kuhaj';

  @override
  String rdAddNToShop(int count) {
    return 'Dodaj $count u kupovinu';
  }

  @override
  String get rdAtHome => 'Kod kuće';

  @override
  String get rdLacking => 'Nedostaje';

  @override
  String get rdNoSteps =>
      'Ovaj recept nema koraka. Možeš ih dodati uređivanjem.';

  @override
  String get rdPerServingTitle => 'Po porciji';

  @override
  String get rdNoNutrition => 'Nema nutritivnih podataka.';

  @override
  String rdPerServing(String amount) {
    return '$amount po porciji';
  }

  @override
  String rdTotal(String amount) {
    return '≈ $amount ukupno';
  }

  @override
  String get rdApproxCost =>
      'Približan trošak. Skeniraj račune da ga preciziraš stvarnim cijenama.';

  @override
  String get rdStartCooking => 'Počni kuhati';

  @override
  String rdAddedMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodano $count proizvoda u kupovinu',
      one: 'Dodano na listu za kupovinu',
    );
    return '$_temp0';
  }

  @override
  String get rdNeedProfile =>
      'Dopuni nutritivni profil da vidiš koliko grama i kalorija pripada svakoj osobi.';

  @override
  String get rdMember => 'Član';

  @override
  String get rdAdjustSplit =>
      'Prilagodi raspodjelu kalorija po obroku u profilu za ovu vrstu recepta.';

  @override
  String get rdByProfile => 'Prema profilu svakog';

  @override
  String get rdByProfileHint => 'Količina i kalorije po osobi za ovaj obrok.';

  @override
  String get arWriteName => 'Upiši naziv';

  @override
  String get arWriteNameHint => 'Upiši naziv ili zalijepi cijeli recept…';

  @override
  String get arGenerate => 'Generiši';

  @override
  String get arFilled => 'Recept je popunjen. Provjeri ga prije čuvanja.';

  @override
  String get arFillError => 'Recept nije dovršen';

  @override
  String get arImport => 'Uvezi recept';

  @override
  String get arPasteRecipe => 'Zalijepi recept';

  @override
  String get arOpenPost => 'Otvori objavu';

  @override
  String get arInstaHint =>
      'Instagram ne dozvoljava čitanje ove objave. Otvori je, kopiraj opis i vrati se: zalijepit će se sam.';

  @override
  String get arImportHint =>
      'Zalijepi link s TikToka, YouTubea ili web stranice, ili tekst recepta. Na Instagramu kopiraj opis objave i zalijepi ga ovdje.';

  @override
  String get arLinkOrText => 'Link ili tekst recepta';

  @override
  String get arRecipeText => 'Tekst recepta';

  @override
  String get paste => 'Zalijepi';

  @override
  String get arImportBtn => 'Uvezi';

  @override
  String get arNeedLink => 'Zalijepi link ili cijeli tekst recepta.';

  @override
  String get arImported => 'Recept je uvezen. Provjeri ga prije čuvanja.';

  @override
  String get arImportLinkError => 'Nisam mogao uvesti recept s tog linka';

  @override
  String get arImportError => 'Uvoz nije uspio';

  @override
  String get arPickMealType => 'Izaberi barem jednu vrstu obroka.';

  @override
  String get arVideoNotUrl =>
      'Link videa ne izgleda kao URL, ali ga ipak čuvamo.';

  @override
  String get arRecalculated => 'Kalorije i makroi preračunati iz sastojaka.';

  @override
  String arPhotoFailed(String error) {
    return 'Recept je sačuvan, ali fotografija nije otpremljena: $error';
  }

  @override
  String get arSaveError => 'Greška pri čuvanju';

  @override
  String get arReadingVideo => 'Čitam recept iz videa…';

  @override
  String get arCompleting => 'Dovršavam recept…';

  @override
  String get arAddPhoto => 'Dodaj fotografiju (neobavezno)';

  @override
  String get arTitleField => 'Naslov';

  @override
  String get arTitleRequired => 'Daj mu naslov';

  @override
  String get arDescription => 'Opis (neobavezno)';

  @override
  String get arVideoLink => 'Link videa (neobavezno)';

  @override
  String get arMealTypes => 'Vrsta obroka (možeš izabrati više)';

  @override
  String get arAuto => 'Auto';

  @override
  String get arServingsHelper => 'Za koliko je';

  @override
  String get arGramsServing => 'Grami / porcija';

  @override
  String get arNutritionTitle => 'Nutritivne vrijednosti (po porciji)';

  @override
  String get arCooking => 'Kuhanje';

  @override
  String get arPrepMin => 'Priprema (min)';

  @override
  String get arCookMin => 'Kuhanje (min)';

  @override
  String get arAppliance => 'Glavni uređaj';

  @override
  String get arFreezable => 'Može se zamrznuti';

  @override
  String get arAddIngredient => 'Dodaj sastojak';

  @override
  String get arStepsTitle => 'Koraci pripreme';

  @override
  String get arStepsHint => 'Upiši korake, jedan po redu…';

  @override
  String get arSaveChanges => 'Sačuvaj izmjene';

  @override
  String get arSaveRecipe => 'Sačuvaj recept';

  @override
  String get arIngredient => 'Sastojak';

  @override
  String get tskWhoDid => 'Ko je uradio zadatak?';

  @override
  String get tskTheHome => 'domaćinstvo';

  @override
  String tskPointsFor(int points, String who) {
    return '+$points bodova za $who';
  }

  @override
  String tskPointsForPantry(int points, String who, int count) {
    return '+$points bodova za $who. $count proizvoda u ostavu';
  }

  @override
  String tskYou(String name) {
    return '$name (ti)';
  }

  @override
  String get tskThisMember => 'ovog člana';

  @override
  String get tskResetPoints => 'Resetuj bodove';

  @override
  String tskResetAsk(String name) {
    return 'Bodovi za $name bit će postavljeni na 0. Ovo se ne može poništiti. Sigurno?';
  }

  @override
  String get tskReset => 'Resetuj';

  @override
  String tskResetDone(String name) {
    return 'Bodovi za $name resetovani.';
  }

  @override
  String get tskDeleteTitle => 'Obrisati zadatak?';

  @override
  String tskDeleteAsk(String title) {
    return '\"$title\" će biti obrisan.';
  }

  @override
  String tskClaimed(String title) {
    return '\"$title\" je tvoj';
  }

  @override
  String get tskDone => 'Urađeno';

  @override
  String get tskToTomorrow => 'Prebaci na sutra';

  @override
  String get tskToNextWeek => 'Prebaci na sljedeću sedmicu';

  @override
  String get tskTitle => 'Zadaci';

  @override
  String get tskEmptyTitle => 'Još nema zadataka';

  @override
  String get tskEmptyHint => 'Dodaj prvi.';

  @override
  String get tskNew => 'Novi zadatak';

  @override
  String get tskAnyone => 'Bilo ko';

  @override
  String get tskRotates => 'Naizmjenično';

  @override
  String get tskRotatesHint => 'Kad se uradi, prelazi na sljedeću osobu';

  @override
  String tskTurnOf(String name) {
    return 'Red je na $name';
  }

  @override
  String get tskForToday => 'Za danas';

  @override
  String get tskUpcoming => 'Narednih dana';

  @override
  String get tskPoolEmpty => 'Ništa u zajedničkom. Sve ima vlasnika.';

  @override
  String get tskSwipeToClaim => 'Prevuci ulijevo da ga preuzmeš.';

  @override
  String get tskNothingDone => 'Danas još ništa nije urađeno.';

  @override
  String get tskAll => 'Sve';

  @override
  String get tskMine => 'Moji';

  @override
  String get tskAllDoneToday => 'Danas je sve urađeno';

  @override
  String get tskNextBelow => 'Sljedeće je ispod.';

  @override
  String get tskNothingLeft => 'Ništa nije ostalo.';

  @override
  String get tskScoreboard => 'Rezultat';

  @override
  String get tskPointsPerPerson => 'Bodovi po osobi';

  @override
  String get tskNoPoints => 'Još nema bodova';

  @override
  String get tskNoPointsHint => 'Završavaj zadatke da skupljaš bodove.';

  @override
  String get tskSomeDays => 'Neki dani';

  @override
  String get tskOnce => 'Jednom';

  @override
  String get tskNothingToday => 'Ništa za danas';

  @override
  String get tskAllDone => 'Sve urađeno';

  @override
  String tskLeft(int count) {
    return 'Preostalo: $count';
  }

  @override
  String tskOverdueCount(int count) {
    return 'Kasni: $count';
  }

  @override
  String tskMarkDone(String title) {
    return 'Označi $title kao urađeno';
  }

  @override
  String tskClaim(String title) {
    return 'Preuzmi $title';
  }

  @override
  String get tskOverdue => 'Kasni';

  @override
  String tskPts(int points) {
    return '$points b.';
  }

  @override
  String tskView(String view) {
    String _temp0 = intl.Intl.selectLogic(view, {
      'pending': 'Na čekanju',
      'pool': 'Nedodijeljeno',
      'other': 'Urađeno',
    });
    return '$_temp0';
  }

  @override
  String get tskOtherDay => 'Drugi dan';

  @override
  String get tskEdit => 'Uredi zadatak';

  @override
  String get tskNameHint => 'Naziv zadatka';

  @override
  String get tskOrTypeAnother => 'Ili upiši drugi';

  @override
  String get tskWhen => 'Kada';

  @override
  String get tomorrow => 'Sutra';

  @override
  String get tskNoDate => 'Bez datuma';

  @override
  String get tskRepeats => 'Ponavlja se';

  @override
  String get tskWho => 'Ko';

  @override
  String get tskMe => 'Ja';

  @override
  String get tskAddPersonHint =>
      'Da ga dodijeliš nekome, dodaj tu osobu u Dom (čak i bez računa).';

  @override
  String get tskDetails => 'Detalji';

  @override
  String get tskNoTime => 'Bez vremena';

  @override
  String get tskRemoveTime => 'Ukloni vrijeme';

  @override
  String tskFreeAt(String time) {
    return 'Slobodno u $time';
  }

  @override
  String get tskNotes => 'Bilješke';

  @override
  String get tskPoints => 'Bodovi';

  @override
  String get tskAdd => 'Dodaj zadatak';

  @override
  String get arcTitle => 'Dodaj recept';

  @override
  String get arcLinkTitle => 'Zalijepi link videa';

  @override
  String get arcLinkSub => 'Sa TikToka ili YouTubea, ili tekst s Instagrama';

  @override
  String get arcNameTitle => 'Upiši naziv';

  @override
  String get arcNameSub => 'Dopunjava se sastojcima, koracima i makroima';

  @override
  String get arcIdeasTitle => 'Ideje za tebe';

  @override
  String get arcIdeasSub => 'Prema tvom marketu, cilju i budžetu';

  @override
  String get arcManualTitle => 'Ručno';

  @override
  String get arcManualSub => 'Sam popuni svako polje';

  @override
  String get arcCodeTitle => 'Sa kodom';

  @override
  String get arcCodeSub => 'Sačuvaj recept koji su ti podijelili';

  @override
  String get arcCodeDialog => 'Kod recepta';

  @override
  String get search => 'Traži';

  @override
  String get arcNoCode => 'Nema recepta s tim kodom';

  @override
  String arcIngredientsAsk(int count) {
    return '$count sastojaka. Sačuvati u tvoje recepte?';
  }

  @override
  String get arcSaved => 'Recept sačuvan';

  @override
  String get nutLoadError => 'Greška pri učitavanju profila';

  @override
  String get nutSaved => 'Profil sačuvan';

  @override
  String get nutSaveError => 'Greška pri spremanju';

  @override
  String get nutBirthDate => 'Datum rođenja';

  @override
  String get nutTitle => 'Moj nutritivni profil';

  @override
  String get nutDiary => 'Dnevnik kalorija';

  @override
  String get nutWizard => 'Podesi korak po korak';

  @override
  String get nutWizardSub =>
      'Asistent ti postavi nekoliko pitanja i izračuna tvoj cilj.';

  @override
  String get nutHowCook => 'Kako kuhaš?';

  @override
  String get nutDaily => 'Svaki dan';

  @override
  String get nutDailySub => 'Kuham svaki dan';

  @override
  String get nutBatch => 'Kuhanje unaprijed';

  @override
  String get nutBatchSub => 'Kuham jednom za više dana';

  @override
  String get nutAmounts => 'Količine';

  @override
  String get nutPractical => 'Praktične';

  @override
  String get nutPracticalSub => 'Pakovanja iz marketa';

  @override
  String get nutExact => 'Tačne';

  @override
  String get nutExactSub => 'Na gram';

  @override
  String get nutSex => 'Spol';

  @override
  String get nutFemale => 'Žensko';

  @override
  String get nutMale => 'Muško';

  @override
  String get nutSelect => 'Odaberi…';

  @override
  String nutAge(int age) {
    return '($age god.)';
  }

  @override
  String get nutHeight => 'Visina (cm)';

  @override
  String get nutWeight => 'Težina (kg)';

  @override
  String get nutActivityLevel => 'Nivo aktivnosti';

  @override
  String get nutGoalLabel => 'Cilj';

  @override
  String nutActivity(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'sedentary': 'Sjedilački (malo ili nimalo vježbe)',
      'light': 'Lagano (1-3 dana/sedmično)',
      'moderate': 'Umjereno (3-5 dana/sedmično)',
      'active': 'Aktivno (6-7 dana/sedmično)',
      'other': 'Vrlo aktivno (intenzivna vježba ili fizički posao)',
    });
    return '$_temp0';
  }

  @override
  String nutGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Smršati',
      'gain': 'Udebljati se',
      'other': 'Održati težinu',
    });
    return '$_temp0';
  }

  @override
  String get nutSplit => 'Raspodjela kalorija po obroku';

  @override
  String nutTotal(int pct) {
    return 'Ukupno: $pct%';
  }

  @override
  String get nutSplitHint =>
      'Stavi 0% za obroke koje preskačeš. Zbir treba biti 100%.';

  @override
  String get nutAtHome => 'Obroci kod kuće';

  @override
  String get nutAtHomeHint =>
      'Označi dane kad jedeš svaki obrok kod kuće. Ako jedeš vani (npr. na poslu), odznači taj dan i neće se računati.';

  @override
  String get nutShare => 'Podijeli moj profil s domaćinstvom';

  @override
  String get nutShareSub => 'Ako je isključeno, tvoj profil je privatan.';

  @override
  String get nutSave => 'Sačuvaj profil';

  @override
  String get nutIncomplete =>
      'Unesi spol, datum rođenja, visinu i težinu da izračunaš dnevne kalorije i makroe.';

  @override
  String get nutDailyTarget => 'Tvoj dnevni cilj (otprilike)';

  @override
  String nutKcalDay(int kcal) {
    return '$kcal kcal / dan';
  }

  @override
  String nutPerMeal(int kcal, int meals) {
    return '≈ $kcal kcal po obroku ($meals obroka)';
  }

  @override
  String get ecoBudgetTitle => 'Mjesečni budžet';

  @override
  String ecoAmount(String symbol) {
    return 'Iznos ($symbol)';
  }

  @override
  String get ecoDeleteTicket => 'Obrisati račun?';

  @override
  String get ecoDeleteTicketSub => 'Više se neće računati u tvoje troškove.';

  @override
  String ecoRedeemed(String title) {
    return 'Iskoristio/la si \"$title\"';
  }

  @override
  String get ecoRedeemFail =>
      'Nije moguće iskoristiti. Možda nemaš dovoljno bodova.';

  @override
  String get ecoNewReward => 'Nova nagrada';

  @override
  String get ecoRewardTitle => 'Naslov';

  @override
  String get ecoRewardDesc => 'Opis (neobavezno)';

  @override
  String get ecoRewardCost => 'Cijena u bodovima';

  @override
  String get ecoTitle => 'Troškovi i računi';

  @override
  String get ecoStats => 'Statistika kupovine';

  @override
  String get ecoScan => 'Skeniraj račun';

  @override
  String ecoTicketsOf(String month) {
    return 'Računi za $month';
  }

  @override
  String get ecoPointsBalance => 'Stanje bodova';

  @override
  String get ecoPointsBalanceSub => 'Stanje svakog člana za nagrade.';

  @override
  String get ecoNoPoints => 'Još nema bodova za podjelu';

  @override
  String get ecoNoPointsSub => 'Završavajte kućne zadatke da skupite bodove.';

  @override
  String get ecoRewards => 'Nagrade';

  @override
  String ecoBalance(int points) {
    return 'Tvoje stanje: $points b.';
  }

  @override
  String get ecoRedeem => 'Iskoristi';

  @override
  String get ecoNoRewards => 'Još nema nagrada';

  @override
  String get ecoNoRewardsSub => 'Napravi prvu dugmetom \"Nova nagrada\".';

  @override
  String get ecoTotalSpent => 'Ukupno zabilježeni trošak';

  @override
  String ecoTicketCount(int count) {
    return 'Ukupno računa: $count';
  }

  @override
  String get ecoThisMonth => 'Ovaj mjesec';

  @override
  String ecoBudget(String amount) {
    return 'Budžet: $amount';
  }

  @override
  String get ecoSetBudget => 'Postavi budžet';

  @override
  String ecoOver(String amount) {
    return 'Prekoračio/la si budžet za $amount';
  }

  @override
  String ecoLeft(String amount) {
    return 'Preostalo ti je $amount';
  }

  @override
  String get ecoLastMonths => 'Troškovi zadnjih mjeseci';

  @override
  String ecoBudgetPerMonth(String amount) {
    return 'Budžet: $amount mjesečno';
  }

  @override
  String get ecoBudgetShort => 'Budžet';

  @override
  String get ecoNoTrend =>
      'Još nema troškova u zadnjim mjesecima.\nSkeniraj račune da ovdje vidiš trend.';

  @override
  String get ecoTicket => 'Račun';

  @override
  String get ecoNoTickets => 'Još nema računa ovaj mjesec.\nSkeniraj prvi.';

  @override
  String get stOthers => 'Ostalo';

  @override
  String get stNoCategory => 'Bez kategorije';

  @override
  String get stThisWeek => 'Ova';

  @override
  String get stTitle => 'Tvoji podaci';

  @override
  String get stSpendByMonth => 'Troškovi po mjesecu';

  @override
  String get stForecastFooter => 'Svijetlo: koliko fali do prognoze';

  @override
  String get stNoSpend => 'Skeniraj račun da vidiš troškove po mjesecima.';

  @override
  String get stWhereSpend => 'Na šta trošiš ovaj mjesec';

  @override
  String get stNoTicketsMonth => 'Još nema računa ovaj mjesec.';

  @override
  String get stTopProducts => 'Šta najviše kupuješ';

  @override
  String get stTopProductsFooter => 'Broj puta na računima u zadnja 3 mjeseca';

  @override
  String get stTopProductsEmpty => 'Pojavit će se kad skeniraš račune.';

  @override
  String get stPantry => 'Tvoja ostava';

  @override
  String get stMealsHome => 'Obroci kod kuće';

  @override
  String get stPerWeek => 'Po sedmici';

  @override
  String stMealsOut(int count) {
    return 'Po sedmici · $count van kuće';
  }

  @override
  String get stMealsEmpty =>
      'Planiraj obroke da vidiš koliko ih jedete kod kuće.';

  @override
  String get stTasksDone => 'Urađeni zadaci';

  @override
  String get stTasksFooter => 'Po sedmici i ko je najviše uradio ovaj mjesec';

  @override
  String get stTasksEmpty => 'Završeni zadaci pojavit će se ovdje.';

  @override
  String get stSoFar => 'Potrošeno ovaj mjesec';

  @override
  String get stForecast => 'Prognoza: ';

  @override
  String stMoreThanAvg(int pct) {
    return ', $pct% više od tvog prosjeka';
  }

  @override
  String stLessThanAvg(int pct) {
    return ', $pct% manje od tvog prosjeka';
  }

  @override
  String get stTickets => 'Računi';

  @override
  String get stExpired => 'Isteklo';

  @override
  String get stExpiringSoon => 'Uskoro ističe';

  @override
  String get stFresh => 'Dobro';

  @override
  String stOverForecast(String amount) {
    return 'Ovim tempom prekoračit ćeš budžet za $amount';
  }

  @override
  String stForecastTip(String amount) {
    return 'Prognoza $amount';
  }

  @override
  String get pwPickOption => 'Odaberi opciju za nastavak.';

  @override
  String get pwPickBirth => 'Odaberi datum rođenja.';

  @override
  String get pwBadHeight => 'Unesi ispravnu visinu u centimetrima.';

  @override
  String get pwBadWeight => 'Unesi ispravnu težinu u kilogramima.';

  @override
  String get pwCompleteStep => 'Završi ovaj korak za nastavak.';

  @override
  String get pwStart => 'Počni koristiti PrezHome';

  @override
  String get pwSeeGoal => 'Vidi moj cilj';

  @override
  String get pwFinish => 'Završi';

  @override
  String get pwIntroTitle => 'Upoznajmo se';

  @override
  String get pwIntroSub =>
      'Nekoliko brzih pitanja da prilagodimo PrezHome tebi. Možeš promijeniti kad hoćeš.';

  @override
  String get pwTrackKcal => 'Želim pratiti kalorije';

  @override
  String get pwTrackKcalSub => 'Planirani obroci se sami upisuju kad prođu.';

  @override
  String get pwOnlyHome => 'Samo organizirati dom';

  @override
  String get pwOnlyHomeSub => 'Bez težine i mjera.';

  @override
  String get pwSex => 'Tvoj spol';

  @override
  String get pwSexSub => 'Koristimo ga za precizniji izračun metabolizma.';

  @override
  String get pwPickDate => 'Odaberi datum';

  @override
  String get pwBirthTitle => 'Kada si rođen/a?';

  @override
  String get pwBirthSub =>
      'Godine nam pomažu da preciznije izračunamo kalorije.';

  @override
  String pwAgeYears(int age) {
    return '$age godina';
  }

  @override
  String get pwHeightTitle => 'Koliko si visok/a?';

  @override
  String get pwHeightSub => 'Unesi visinu u centimetrima.';

  @override
  String get pwWeightTitle => 'Koliko težiš?';

  @override
  String get pwWeightSub => 'Unesi trenutnu težinu u kilogramima.';

  @override
  String get pwActivityTitle => 'Tvoj nivo aktivnosti';

  @override
  String get pwActivitySub => 'Odaberi šta najbolje opisuje tvoju sedmicu.';

  @override
  String get pwGoalTitle => 'Koji je tvoj cilj?';

  @override
  String get pwGoalSub => 'Prilagodit ćemo kalorije onome što želiš postići.';

  @override
  String pwGoalDesc(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Blagi deficit za postepeno mršavljenje.',
      'gain': 'Blagi suficit za zdravo dobijanje mase.',
      'other': 'Zadržati trenutnu težinu i osjećati se dobro.',
    });
    return '$_temp0';
  }

  @override
  String get pwDietTitle => 'Kako se hraniš?';

  @override
  String get pwDietSub => 'Recepti će se prilagoditi tvojoj ishrani.';

  @override
  String pwDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegetariana': 'Vegetarijanska',
      'vegana': 'Veganska',
      'pescetariana': 'Peskaterijanska',
      'baja_carbo': 'Malo ugljikohidrata',
      'sin_gluten': 'Bez glutena',
      'other': 'Sve',
    });
    return '$_temp0';
  }

  @override
  String get pwAllergiesTitle => 'Alergije ili netolerancije';

  @override
  String get pwOptional => 'Neobavezno.';

  @override
  String pwAllergy(String allergy) {
    String _temp0 = intl.Intl.selectLogic(allergy, {
      'frutossecos': 'orašasti plodovi',
      'lactosa': 'laktoza',
      'gluten': 'gluten (celijakija)',
      'huevo': 'jaja',
      'marisco': 'plodovi mora',
      'soja': 'soja',
      'other': 'riba',
    });
    return '$_temp0';
  }

  @override
  String get pwCuisinesTitle => 'Šta voliš jesti?';

  @override
  String get pwCuisinesSub => 'Odaberi koliko želiš.';

  @override
  String pwCuisine(String cuisine) {
    String _temp0 = intl.Intl.selectLogic(cuisine, {
      'casera': 'Domaća kuhinja',
      'mediterranea': 'Mediteranska',
      'ligera': 'Lagana',
      'rapida': 'Brzo i jednostavno',
      'italiana': 'Italijanska',
      'asiatica': 'Azijska',
      'mexicana': 'Meksička',
      'other': 'Iz cijelog svijeta',
    });
    return '$_temp0';
  }

  @override
  String get pwAppliancesTitle => 'Šta imaš u kuhinji?';

  @override
  String get pwAppliancesSub =>
      'Plan će koristiti samo recepte koje možeš napraviti.';

  @override
  String appliance(String appliance) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Rerna',
      'stovetop': 'Tava',
      'pot': 'Lonac',
      'airfryer': 'Air fryer',
      'microwave': 'Mikrovalna',
      'blender': 'Blender',
      'other': 'Ništa',
    });
    return '$_temp0';
  }

  @override
  String get pwDislikedTitle => 'Sastojci koje ne voliš';

  @override
  String get pwDislikedSub => 'Odvojeni zarezima. Neobavezno.';

  @override
  String get pwDislikedHint => 'luk, korijander...';

  @override
  String get pwCookTimeTitle => 'Koliko vremena želiš kuhati?';

  @override
  String get pwCookTimeSub =>
      'Tako prilagođavam recepte tvom ritmu. Možeš ostaviti prazno.';

  @override
  String pwCookTime(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Brzo (manje od 20 min)',
      'elaborado': 'Složeno (volim kuhati)',
      'other': 'Normalno',
    });
    return '$_temp0';
  }

  @override
  String pwCookTimeDesc(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Jela gotova za kratko vrijeme.',
      'elaborado': 'Uživam kuhati polako.',
      'other': 'Balans između brzog i složenog.',
    });
    return '$_temp0';
  }

  @override
  String get pwCookStyleTitle => 'Kako najradije kuhaš?';

  @override
  String get pwChangeAnytime => 'Možeš promijeniti kad hoćeš.';

  @override
  String cookStyle(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Unaprijed',
      'mixed': 'Kombinovano',
      'other': 'Svaki dan',
    });
    return '$_temp0';
  }

  @override
  String cookStyleSub(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Kuham unaprijed za više dana',
      'mixed': 'Kombinujem kuhanje unaprijed i svakodnevno',
      'other': 'Kuham svaki dan svježe',
    });
    return '$_temp0';
  }

  @override
  String get pwModulesTitle => 'Šta želiš uključiti?';

  @override
  String get pwModulesSub => 'Ono što isključiš neće se prikazivati.';

  @override
  String homeModule(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Način bodova',
      'tasks': 'Zadaci',
      'other': 'Kuhanje unaprijed',
    });
    return '$_temp0';
  }

  @override
  String homeModuleDesc(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Osvajaj bodove i nagrade za zadatke.',
      'tasks': 'Organizuj kućne zadatke.',
      'other': 'Kuhaj unaprijed i planiraj pripremu.',
    });
    return '$_temp0';
  }

  @override
  String get pwAllSet => 'Sve je spremno';

  @override
  String get pwAllSetSub =>
      'Recepti, plan i kupovina se prilagođavaju onome što si rekao/la.';

  @override
  String get pwDailyGoal => 'Tvoj dnevni cilj';

  @override
  String get pwKcalDay => 'kcal / dan';

  @override
  String get pwEstimate =>
      'Ovo je početna procjena. Planirani obroci će se sami upisati u dnevnik kad prođu.';

  @override
  String get phCantAnalyze => 'Nije moguće analizirati obrok';

  @override
  String phAnalyzeError(String error) {
    return 'Greška pri analizi fotografije: $error';
  }

  @override
  String get phAnalyzeFail => 'Greška pri analizi fotografije';

  @override
  String get phAddOne => 'Dodaj barem jednu namirnicu s nazivom.';

  @override
  String get phTitle => 'Upiši fotografijom';

  @override
  String get phLooking => 'Gledam tanjir…';

  @override
  String get phStartTitle => 'Fotografiši svoj tanjir';

  @override
  String get phStartSub =>
      'Prepoznajemo namirnice i kalorije. Možeš ispraviti prije spremanja.';

  @override
  String get takePhoto => 'Uslikaj';

  @override
  String get phReview => 'Provjeri i ispravi prepoznato';

  @override
  String get phApprox => 'Kalorije su približne.';

  @override
  String get phMealType => 'Obrok (neobavezno)';

  @override
  String get phNoType => 'Bez vrste';

  @override
  String get day => 'Dan';

  @override
  String get phNothing => 'Nijedna namirnica nije prepoznata. Dodaj ručno.';

  @override
  String phFoods(int count) {
    return 'Namirnice ($count)';
  }

  @override
  String get phAddFood => 'Dodaj namirnicu';

  @override
  String get phFood => 'Namirnica';

  @override
  String get phGrams => 'g (otpr.)';

  @override
  String get phP => 'P (g)';

  @override
  String get phC => 'UH (g)';

  @override
  String get phF => 'M (g)';

  @override
  String get total => 'Ukupno';

  @override
  String kcalAmount(int kcal) {
    return '$kcal kcal';
  }

  @override
  String get phSave => 'Spremi u dnevnik';

  @override
  String get stkOpenError => 'Nije moguće otvoriti račun';

  @override
  String get stkReadError => 'Nije moguće pročitati račun';

  @override
  String get stkSlow =>
      'Račun se predugo čita. Pokušaj ponovo ili s oštrijom fotografijom.';

  @override
  String get stkScanError => 'Greška pri skeniranju';

  @override
  String get stkPantryError => 'Račun je spremljen, ali ostava nije ažurirana';

  @override
  String stkCrossed(int count) {
    return 'Precrtano s liste: $count';
  }

  @override
  String get stkEdit => 'Uredi račun';

  @override
  String get stkReading => 'Čitam račun…';

  @override
  String get stkStartTitle => 'Skeniraj račun iz kupovine';

  @override
  String get stkStartSub =>
      'Izvlačimo proizvode i cijene. Možeš provjeriti poslije.';

  @override
  String get stkReview => 'Provjeri i ispravi šta treba';

  @override
  String get stkRemember => 'Tvoje ispravke će se zapamtiti za sljedeći put.';

  @override
  String get stkStore => 'Prodavnica';

  @override
  String get date => 'Datum';

  @override
  String get stkAddPantry => 'Dodaj u ostavu';

  @override
  String get stkAddPantrySub => 'Svaki proizvod ide na svoje mjesto';

  @override
  String stkProducts(int count) {
    return 'Proizvodi ($count)';
  }

  @override
  String stkRaw(String name) {
    return 'Račun: \"$name\"';
  }

  @override
  String get category => 'Kategorija';

  @override
  String get stkQty => 'Kol.';

  @override
  String get stkSave => 'Spremi račun';

  @override
  String foodCategory(String cat) {
    String _temp0 = intl.Intl.selectLogic(cat, {
      'verdura': 'Povrće',
      'fruta': 'Voće',
      'carne': 'Meso',
      'pescado': 'Riba',
      'lacteos': 'Mliječni proizvodi',
      'preparados': 'Gotova jela',
      'panaderia': 'Pekara',
      'cereales': 'Tjestenina, riža i mahunarke',
      'conservas': 'Konzerve',
      'congelados': 'Smrznuto',
      'dulces': 'Slatkiši i grickalice',
      'bebidas': 'Pića',
      'especias': 'Začini i dodaci',
      'higiene': 'Higijena',
      'limpieza': 'Čišćenje',
      'hogar': 'Domaćinstvo',
      'other': 'Ostalo',
    });
    return '$_temp0';
  }

  @override
  String get cookMode => 'Način kuhanja';

  @override
  String get bpMeanwhile => 'U međuvremenu';

  @override
  String bpTapers(String title) {
    return 'Posude · $title';
  }

  @override
  String get bpBatchCook => 'Kuhanje unaprijed';

  @override
  String get bpStart => 'Počni korak po korak';

  @override
  String bpHeroTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recepata odjednom',
      few: '$count recepta odjednom',
      one: '1 recept odjednom',
    );
    return '$_temp0';
  }

  @override
  String bpSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count koraka',
      few: '$count koraka',
      one: '1 korak',
    );
    return '$_temp0';
  }

  @override
  String get bpStepsTitle => 'Kako ide kuhanje';

  @override
  String get bpCooking => 'Šta ćeš kuhati';

  @override
  String get cmTimer => 'Tajmer';

  @override
  String cmIngredientsReady(int done, int total) {
    return '$done od $total spremno';
  }

  @override
  String get bpEmpty => 'Trenutno nema ništa za kuhati';

  @override
  String get bpEmptySub =>
      'Kad budeš imao/la planirane recepte, ovdje ću pripremiti plan da sve skuhaš odjednom.';

  @override
  String get bpNeed => 'Šta ti treba';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get ready => 'Gotovo';

  @override
  String get pause => 'Pauza';

  @override
  String get start => 'Pokreni';

  @override
  String get reset => 'Resetuj';

  @override
  String cmStep(int n) {
    return 'Korak $n';
  }

  @override
  String get cmTime => 'Vrijeme je';

  @override
  String get cmSeeStep => 'Vidi korak';

  @override
  String get ok => 'U redu';

  @override
  String get cmMicPermission => 'Za glas dozvoli mikrofon u Postavkama.';

  @override
  String get ingredients => 'Sastojci';

  @override
  String get cmExit => 'Izađi iz načina kuhanja';

  @override
  String get cmHandsFreeOff => 'Isključi bez ruku';

  @override
  String get cmHandsFree => 'Bez ruku';

  @override
  String get cmVoiceHint =>
      'Reci «dalje», «ponovi», «koliko soli?» ili «tajmer 10 minuta»';

  @override
  String get cmStop => 'Zaustavi';

  @override
  String cmStepOf(int n, int total) {
    return 'Korak $n od $total';
  }

  @override
  String get cmTimerRunning => 'Tajmer radi';

  @override
  String get cmThen => 'Zatim';

  @override
  String get cmBeforeStart => 'Prije nego počneš';

  @override
  String get cmPrepTitle => 'Pripremi sastojke';

  @override
  String get cmLetsGo => 'Počni kuhati';

  @override
  String get cmAllSteps => 'Svi koraci';

  @override
  String get shopSugDue => 'Vrijeme je';

  @override
  String get shopSugOut => 'Nedostaje kod kuće';

  @override
  String get shopOutAtHome => 'Potrošeno kod kuće';

  @override
  String get shopGridView => 'Prikaz u mreži';

  @override
  String get shopGridHint => 'Velike fotografije, dvije u redu';

  @override
  String get shopShowSuggestions => 'Prikaži prijedloge';

  @override
  String get shopSuggestionsHint =>
      'Šta treba dokupiti i šta je potrošeno kod kuće';

  @override
  String get shopShowPrices => 'Prikaži cijene';

  @override
  String shopEveryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Svakih $n dana',
      one: 'Svaki dan',
    );
    return '$_temp0';
  }

  @override
  String get slNewList => 'Nova lista';

  @override
  String get slMyLists => 'Moje liste';

  @override
  String get slActive => 'Aktivna';

  @override
  String get slNewCat => 'Nova kategorija';

  @override
  String get slRenameCat => 'Preimenuj kategoriju';

  @override
  String get slCategories => 'Kategorije';

  @override
  String get slAddCat => 'Dodaj kategoriju';

  @override
  String get slNoCats => 'Još nema kategorija. Dodaj prvu dugmetom ispod.';

  @override
  String get rename => 'Preimenuj';

  @override
  String ppDayMeals(String day, int count) {
    return '$day, obroka: $count';
  }

  @override
  String ppFastTime(String time) {
    return '$time · Post';
  }

  @override
  String get ppEatOut => '· Vani';

  @override
  String mealAdd(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Dodaj doručak',
      'lunch': 'Dodaj ručak',
      'snack': 'Dodaj užinu',
      'dinner': 'Dodaj večeru',
      'dessert': 'Dodaj desert',
      'other': 'Dodaj obrok',
    });
    return '$_temp0';
  }

  @override
  String get ppFromFreezer => 'Iz zamrzivača';

  @override
  String ppServings(int count) {
    return 'Porcija: $count';
  }

  @override
  String get ppFresh => 'Tek napravljeno';

  @override
  String ppFridge(String days) {
    return 'Frižider · $days';
  }

  @override
  String ppFreezer(String days) {
    return 'Zamrzivač · $days';
  }

  @override
  String get ppTapersAuto => 'Posude se same dodaju u Moja kuhinja';

  @override
  String drGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Gubitak masti',
      'gain': 'Izgradnja mišića',
      'protein': 'Visokoproteinski',
      'other': 'Održavanje',
    });
    return '$_temp0';
  }

  @override
  String drDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'veg': 'Vegetarijanska',
      'vegan': 'Veganska',
      'quick': 'Brza',
      'lowcarb': 'Malo ugljikohidrata',
      'other': 'Bez ograničenja',
    });
    return '$_temp0';
  }

  @override
  String drFreeOf(String allergen) {
    String _temp0 = intl.Intl.selectLogic(allergen, {
      'gluten': 'Bez glutena (celijakija)',
      'lactosa': 'Bez laktoze',
      'huevo': 'Bez jaja',
      'marisco': 'Bez morskih plodova',
      'soja': 'Bez soje',
      'other': 'Bez orašastih plodova',
    });
    return '$_temp0';
  }

  @override
  String get drAnyType => 'Bilo šta';

  @override
  String get drNoIdeas => 'Nisu stigle ideje';

  @override
  String get drSaved => 'Sačuvano u tvojim receptima';

  @override
  String get drSearchSuper => 'Traži supermarket...';

  @override
  String get drNoSuper => 'Nismo pronašli taj supermarket.';

  @override
  String get drTitlePantry => 'Šta da skuham s ovim?';

  @override
  String get drTitle => 'Personalizovane ideje';

  @override
  String get drNewIdeas => 'Nove ideje';

  @override
  String get drWithPantry => 'Sa onim što imam';

  @override
  String get drPantryLoading => 'Gledamo tvoju ostavu…';

  @override
  String get drPantryEmpty =>
      'Tvoja ostava je prazna: dodaj šta imaš kod kuće da dobiješ ideje.';

  @override
  String drPantryUse(int count) {
    return 'Koristićemo $count namirnica iz ostave, počevši od onih kojima prvo ističe rok.';
  }

  @override
  String get drCraving => 'Šta ti se jede?';

  @override
  String get drSupers => 'Supermarketi';

  @override
  String get drSupersHint =>
      'Opcionalno. Ako ne izabereš nijedan, recepti važe za svaki supermarket.';

  @override
  String get drGoalTitle => 'Cilj';

  @override
  String get drDietTitle => 'Ishrana';

  @override
  String drDietLocked(String diet) {
    return 'Koristimo ishranu iz tvog profila: $diet';
  }

  @override
  String get drAllergyTitle => 'Intolerancije i alergije';

  @override
  String get drAllergyHint => 'Nikad se neće pojaviti u receptima.';

  @override
  String get drAppliances => 'Kuhinjski aparati';

  @override
  String get drMaxCost => 'Najveća cijena po porciji';

  @override
  String get drMaxCostHint => 'Opcionalno, npr. 2,50';

  @override
  String get drSearching => 'Tražimo ideje…';

  @override
  String get drSeeIdeas => 'Pogledaj ideje';

  @override
  String drAddedToShop(int count) {
    return 'Dodano na listu za kupovinu: $count';
  }

  @override
  String get drAddFail =>
      'Nije moguće dodati na listu. Provjeri vezu i pokušaj ponovo.';

  @override
  String drProteinShort(String grams) {
    return 'P: ${grams}g';
  }

  @override
  String get drCostTip =>
      'Okvirno: cijene s tvojih računa ili prosječne cijene u supermarketu.';

  @override
  String drPerServing(String price) {
    return '≈ $price/porcija';
  }

  @override
  String get drHave => 'Imaš:';

  @override
  String get drMissing => 'Nedostaje ti:';

  @override
  String get drAddedShort => 'Dodano u kupovinu';

  @override
  String get drAddMissing => 'Dodaj ono što nedostaje';

  @override
  String get drSavedShort => 'Sačuvano';

  @override
  String get drSaveToRecipes => 'Sačuvaj u moje recepte';

  @override
  String taskKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bano': 'Kupatilo',
      'ropa': 'Veš',
      'compra': 'Kupovina',
      'basura': 'Smeće',
      'platos': 'Suđe',
      'limpieza': 'Čišćenje',
      'plantas': 'Biljke',
      'cama': 'Krevet',
      'mascota': 'Ljubimac',
      'cocinar': 'Kuhanje',
      'pagos': 'Plaćanja',
      'mantenimiento': 'Održavanje',
      'other': 'Zadatak',
    });
    return '$_temp0';
  }

  @override
  String taskPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'dishes': 'Oprati suđe',
      'vacuum': 'Usisati',
      'bathroom': 'Očistiti kupatilo',
      'laundry': 'Oprati veš',
      'trash': 'Iznijeti smeće',
      'shopping': 'Kupovina namirnica',
      'plants': 'Zaliti biljke',
      'other': 'Promijeniti posteljinu',
    });
    return '$_temp0';
  }

  @override
  String get recQuick => 'Brzi';

  @override
  String get recLight => 'Lagani';

  @override
  String get recFreezer => 'Za zamrzivač';

  @override
  String get recSearchHint => 'Traži po nazivu ili sastojku';

  @override
  String get recSort => 'Sortiraj';

  @override
  String get recSortRecent => 'Najnoviji';

  @override
  String get recSortAz => 'Od A do Ž';

  @override
  String get recSortFastest => 'Najbrži prvo';

  @override
  String get recSortLightest => 'Najmanje kalorija prvo';

  @override
  String get recClearFilters => 'Ukloni filtere';

  @override
  String get recMore => 'Više';

  @override
  String get recLess => 'Manje';

  @override
  String get planBusyAware => 'Organizuj prema mom kalendaru';

  @override
  String get planBusyAwareHint =>
      'U zauzetim danima brzi recepti ili iz zamrzivača, kuha se najslobodnijeg dana, a zadaci bez vremena idu u slobodan termin. Primjenjuje se pri pravljenju plana.';

  @override
  String get planBusyDay => 'Zauzet dan';

  @override
  String get nutAlternate => 'Svaki drugi dan';

  @override
  String get nutAlternateSub => 'Skuham više i sutradan jedem ostatke';

  @override
  String get planHowYouCook => 'Kako kuhaš';

  @override
  String get planModeDaily => 'Svaki dan';

  @override
  String get planModeAlternate => 'Svaka 2 dana';

  @override
  String get planModeBatch => 'Unaprijed';

  @override
  String get planLeftoverMeals => 'Šta se ponavlja sutradan';

  @override
  String get planLeftover => 'Ostaci od jučer';

  @override
  String get planOldTapersTitle => 'Posude iz starog plana';

  @override
  String planOldTapersBody(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'je $count posuda',
      one: 'je 1 posuda',
    );
    return 'U frižideru $_temp0 koje novi plan više ne koristi: $names. Ukloniti iz Moje kuhinje?';
  }

  @override
  String get planOldTapersKeep => 'Ostavi ih';

  @override
  String get hhCreateError => 'Nije moguće kreirati domaćinstvo';

  @override
  String get hhJoinTitle => 'Pridruži se domaćinstvu';

  @override
  String get hhInviteCode => 'Pozivni kod';

  @override
  String get hhJoin => 'Pridruži se';

  @override
  String get hhCodeFormat => 'Kod ima 8 slova i brojeva';

  @override
  String get hhCodeInvalid => 'Nevažeći ili istekao kod';

  @override
  String get hhCodeCreateError => 'Nije moguće kreirati kod';

  @override
  String get hhThisMember => 'ovog člana';

  @override
  String hhRemoveMemberTitle(String name) {
    return 'Ukloniti $name iz domaćinstva?';
  }

  @override
  String get hhRemoveMemberBody => 'Više neće vidjeti kupovinu, ostavu i plan.';

  @override
  String get hhRemoveError => 'Nije moguće ukloniti';

  @override
  String get hhAddGuestTitle => 'Dodaj osobu bez računa';

  @override
  String get hhAddGuestBody =>
      'Za ukućana koji ne koristi aplikaciju. Možeš mu dodijeliti zadatke i bilježiti urađene.';

  @override
  String get hhAddError => 'Nije moguće dodati';

  @override
  String hhRemoveGuestTitle(String name) {
    return 'Ukloniti $name?';
  }

  @override
  String get hhRemoveGuestBody =>
      'Bodovi će biti obrisani, a zadaci ostaju nedodijeljeni.';

  @override
  String get hhLeaveTitle => 'Napustiti domaćinstvo?';

  @override
  String get hhLeaveBody =>
      'Više nećeš vidjeti podatke. Za povratak ti treba novi kod.';

  @override
  String get hhLeave => 'Napusti';

  @override
  String get hhLeaveError => 'Nije moguće napustiti domaćinstvo';

  @override
  String get hhNameTitle => 'Naziv domaćinstva';

  @override
  String get hhRenameError => 'Nije moguće preimenovati';

  @override
  String get hhDeleteAccountTitle => 'Obrisati račun?';

  @override
  String get hhDeleteAccountBody =>
      'Brišu se tvoj račun i podaci. Ako si jedina osoba u domaćinstvu, briše se i domaćinstvo. Ovo se ne može poništiti.';

  @override
  String get hhDeleteConfirm => 'Obriši';

  @override
  String get hhDeleteAccountError => 'Nije moguće obrisati račun';

  @override
  String get hhDeleteAccount => 'Obriši moj račun';

  @override
  String get hhMyHome => 'Moj dom';

  @override
  String get hhSignOut => 'Odjava';

  @override
  String get hhNoHome => 'Još ne pripadaš nijednom domaćinstvu.';

  @override
  String get hhCreateHome => 'Kreiraj novo domaćinstvo';

  @override
  String get hhJoinExisting => 'Pridruži se postojećem domaćinstvu';

  @override
  String get hhRename => 'Preimenuj domaćinstvo';

  @override
  String hhPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Domaćinstvo od $count osoba.',
      one: 'Tvoj dom, zasad samo za tebe.',
    );
    return '$_temp0';
  }

  @override
  String hhMembers(int count) {
    return 'Članovi ($count)';
  }

  @override
  String get hhAdmin => 'Administrator';

  @override
  String get hhRemoveFromHome => 'Ukloni iz domaćinstva';

  @override
  String get hhYou => 'Ti';

  @override
  String get hhNoAccount => 'Bez računa';

  @override
  String get hhLeaveHome => 'Napusti domaćinstvo';

  @override
  String get hhSettings => 'Domaćinstvo i postavke';

  @override
  String get modeTitle => 'Kako koristiš PrezHome';

  @override
  String get modeHint =>
      'Odaberi šta želiš vidjeti. Možeš promijeniti kad god hoćeš.';

  @override
  String get modeCustomHint =>
      'Podesio si ga po svom. Odaberi način da se vratiš na jedan od ovih.';

  @override
  String get modeEssential => 'Osnovno';

  @override
  String get modeEssentialSub => 'Kupovina, ostava i šta jesti';

  @override
  String get modeKitchen => 'Kuhinja';

  @override
  String get modeKitchenSub => 'Osnovno, plus kuhanje unaprijed i kalorije';

  @override
  String get modeComplete => 'Potpuno';

  @override
  String get modeCompleteSub => 'Sve: zadaci naizmjenično, bodovi i kuhanje';

  @override
  String get hhAppearance => 'Izgled';

  @override
  String get hhPhoneAlerts => 'Obavještenja na telefonu';

  @override
  String get hhYourData => 'Tvoji podaci';

  @override
  String get hhYourDataSub =>
      'Grafikoni troškova, kupovine, kuhanja i zadataka';

  @override
  String get hhExpenses => 'Troškovi i računi';

  @override
  String get hhExpensesSub => 'Budžet, skenirani računi i troškovi po mjesecu';

  @override
  String get hhYourPlan => 'Tvoj paket';

  @override
  String get hhYourPlanSub => 'Preostala korištenja ovog mjeseca';

  @override
  String get hhNutrition => 'Moj nutritivni profil';

  @override
  String get hhNutritionSub => 'Cilj kalorija, preferencije i asistent';

  @override
  String get hhInvite => 'Pozovi nekoga';

  @override
  String get hhCreateCode => 'Kreiraj kod';

  @override
  String get hhCopy => 'Kopiraj';

  @override
  String get hhCodeCopied => 'Kod kopiran';

  @override
  String hhValidUntil(String date) {
    return 'Važi do $date';
  }

  @override
  String get hhNewCode => 'Novi kod';

  @override
  String get hhChoose => 'Odaberi';

  @override
  String get hhSupersHint =>
      'Recepti će se prilagoditi onome što ima u tvojim marketima. Opcionalno.';

  @override
  String get hhNoSuper => 'Nije odabran market.';

  @override
  String get hhCountryError => 'Nije moguće promijeniti državu';

  @override
  String get hhWhereShop => 'Gdje kupujete?';

  @override
  String get hhPickMany => 'Možeš odabrati više. Opcionalno.';

  @override
  String get hhSaveError => 'Nije moguće sačuvati';

  @override
  String themeMode(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'claro': 'Svijetlo',
      'oscuro': 'Tamno',
      'other': 'Sistem',
    });
    return '$_temp0';
  }

  @override
  String get bcNotFound =>
      'Ne poznajem taj kod. Potraži ga u trgovini ili ga upiši: sljedeći put ću ga prepoznati.';

  @override
  String get bcTitle => 'Skeniraj kod';

  @override
  String get bcSearching => 'Tražim proizvod…';

  @override
  String get bcNoPermission =>
      'Treba mi dozvola za kameru da skeniram kod. Možeš je dati u postavkama telefona.';

  @override
  String get bcCameraError =>
      'Nije moguće otvoriti kameru. Proizvod možeš dodati ručno iz ostave.';

  @override
  String planFeature(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'scan_ticket': 'Skeniranje računa',
      'recipes': 'Ideje i recepti',
      'meal_photo': 'Fotografije obroka i frižidera',
      'other': 'Recepti iz linka',
    });
    return '$_temp0';
  }

  @override
  String puPlanName(String plan) {
    String _temp0 = intl.Intl.selectLogic(plan, {
      'pro': 'Pro paket',
      'other': 'Besplatni paket',
    });
    return '$_temp0';
  }

  @override
  String get puExplain =>
      'Ostava, kupovina, zadaci i plan nemaju ograničenje. Ovo ti je preostalo ovog mjeseca; obnavlja se 1. u mjesecu. Ako nešto ne uspije, ne računa se.';

  @override
  String get puGoPro => 'Pređi na Pro';

  @override
  String puLeft(int left, int limit) {
    return 'Preostalo $left od $limit';
  }

  @override
  String get psTitle => 'Statistika kupovine';

  @override
  String get psMostBought => 'Šta najviše kupuješ';

  @override
  String get psMostSpent => 'Na šta najviše trošiš';

  @override
  String get psPriciest => 'Najskuplji (po komadu)';

  @override
  String get psHistory => 'Tvoja historija kupovine';

  @override
  String psTotal(String amount) {
    return 'Ukupno zabilježeno: $amount';
  }

  @override
  String get psNoPrices => 'Još nema dovoljno podataka o cijenama.';

  @override
  String get psEmptyTitle => 'Još nema statistike';

  @override
  String get psEmptyBody =>
      'Skeniraj račune i ovdje ćeš vidjeti šta najviše kupuješ, na šta najviše trošiš i najskuplje proizvode.';

  @override
  String get meals => 'Obroci';

  @override
  String get mcNoHome => 'Ne pripadaš nijednom domaćinstvu.';

  @override
  String mcPrep(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'compra': 'Kupovina',
      'cocina': 'Kuhanje',
      'other': 'Izvaditi',
    });
    return '$_temp0';
  }

  @override
  String get mcPlanIt => 'Isplaniraj';

  @override
  String get mcSeeInPlan => 'Vidi u planu';

  @override
  String get mcNothing => 'Ništa planirano za ovaj dan.';

  @override
  String get tasks => 'Zadaci';

  @override
  String proPeriod(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'annual': 'Godišnje',
      'sixMonth': 'Svakih 6 mjeseci',
      'threeMonth': 'Svaka 3 mjeseca',
      'twoMonth': 'Svaka 2 mjeseca',
      'monthly': 'Mjesečno',
      'weekly': 'Sedmično',
      'lifetime': 'Zauvijek',
      'other': 'Pro',
    });
    return '$_temp0';
  }

  @override
  String get proAlready => 'Već imaš Pro';

  @override
  String get proMoreUses => 'Više korištenja svakog mjeseca';

  @override
  String get proRestSame =>
      'Ostalo ostaje isto: bez ograničenja i za cijelo domaćinstvo.';

  @override
  String get proFree => 'Besplatno';

  @override
  String get proSoon => 'Pro će uskoro biti dostupan.';

  @override
  String get proNothingToRestore => 'Nema kupovina za vraćanje.';

  @override
  String get proRestore => 'Vrati kupovine';

  @override
  String get proRenews =>
      'Obnavlja se automatski. Možeš otkazati bilo kada u prodavnici.';

  @override
  String get proTerms => 'Uslovi';

  @override
  String get proPrivacy => 'Privatnost';

  @override
  String get aiSaveError => 'Greška pri spremanju';

  @override
  String get aiStoreProduct => 'Proizvod iz marketa';

  @override
  String get aiRemoveProduct => 'Ukloni proizvod';

  @override
  String get aiEditTitle => 'Uredi proizvod';

  @override
  String get aiAddTitle => 'Dodaj u ostavu';

  @override
  String get aiChangePhoto => 'Promijeni fotografiju';

  @override
  String get aiProductType => 'Vrsta proizvoda';

  @override
  String get aiWhatIsIt => 'Šta je to?';

  @override
  String aiDishKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'ingredient': 'Sastojak za kuhanje',
      'base': 'Gotova osnova',
      'other': 'Gotovo jelo',
    });
    return '$_temp0';
  }

  @override
  String get aiSearchStore => 'Traži u marketu';

  @override
  String get aiSearchStoreLong => 'Pronađi proizvod iz marketa sa slikom';

  @override
  String get aiQuickAdd => 'Dodaj uobičajene jednim dodirom';

  @override
  String get aiLocation => 'Lokacija';

  @override
  String get aiCategory => 'Kategorija';

  @override
  String get aiQuantity => 'Količina';

  @override
  String get aiUnit => 'Jedinica';

  @override
  String get aiServings => 'Porcije (opcionalno)';

  @override
  String get aiFrozenDate => 'Datum zamrzavanja';

  @override
  String get aiFrozenOn => 'Zamrznuto (opcionalno)';

  @override
  String get aiWillEstimate => 'Izračunat ćemo koliko traje u zamrzivaču.';

  @override
  String aiBestBefore(String date) {
    return 'Najbolje upotrijebiti do $date (otprilike).';
  }

  @override
  String get aiExpiryDate => 'Rok trajanja';

  @override
  String get aiExpires => 'Ističe';

  @override
  String get aiExpiresApprox => 'Ističe (otprilike)';

  @override
  String get aiNotToList => 'Ne dodaj u kupovinu';

  @override
  String get aiStaplesSub => 'Osnovne stvari koje uvijek imaš';

  @override
  String get aiSaveChanges => 'Sačuvaj izmjene';

  @override
  String get aiSaveNew => 'Sačuvaj u ostavu';

  @override
  String get kzMyKitchen => 'Moja kuhinja';

  @override
  String kzSoonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uskoro ističe',
      one: '1 uskoro ističe',
    );
    return '$_temp0';
  }

  @override
  String kzExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count isteklo',
      one: '1 isteklo',
    );
    return '$_temp0';
  }

  @override
  String get kzEmpty => 'Prazno';

  @override
  String get kzAllGood => 'Sve u redu';

  @override
  String get phStore => 'Odaberi proizvod iz marketa';

  @override
  String get phCamera => 'Fotografiši';

  @override
  String get phGallery => 'Odaberi iz galerije';

  @override
  String get phError => 'Nije moguće promijeniti fotografiju';

  @override
  String get psStoreTitle => 'Proizvodi iz marketa';

  @override
  String psStoreTitleOf(String store) {
    return 'Proizvodi iz $store';
  }

  @override
  String get psHint => 'Mlijeko, grčki jogurt, deterdžent…';

  @override
  String get psTypeHint => 'Upiši proizvod i dodirni traži.';

  @override
  String get psThrottled => 'Previše pretraga zaredom. Pokušaj za minutu.';

  @override
  String get psOffline => 'Nema internet veze. Svejedno ga možeš dodati.';

  @override
  String get psDown =>
      'Pretraga proizvoda trenutno ne radi. Pokušaj kasnije ili ga svejedno dodaj.';

  @override
  String get psNotInStore => 'Nije u marketu. Svejedno ga možeš dodati.';

  @override
  String psNoResultsIn(String store) {
    return 'Nema rezultata u $store. Ovi su iz drugih marketa.';
  }

  @override
  String psNotYet(String store) {
    return 'Još nemamo proizvode iz $store. Ovi su iz drugih marketa.';
  }

  @override
  String get psOffData => 'Podaci sa Open Food Facts.';

  @override
  String psMemberPrice(String price) {
    return '$price uz Lidl Plus';
  }

  @override
  String psPriceFrom(String date) {
    return 'od $date';
  }

  @override
  String psAddAsIs(String q) {
    return 'Dodaj \"$q\" bez odabira proizvoda';
  }

  @override
  String get offlineExplain =>
      'Kupovina i ostava rade dalje; poslat će se kad se veza vrati.';

  @override
  String get offlineNow => 'Trenutno bez veze';

  @override
  String streakMilestone(int days) {
    return '$days dana zaredom!';
  }

  @override
  String streakMilestoneSub(int next) {
    return 'Cilj ostvaren. Sljedeći: $next dana.';
  }

  @override
  String streakDoneSub(int next) {
    return 'Danas se računa. Sljedeći cilj: $next dana.';
  }

  @override
  String get streakKeepSub => 'Označi zadatak ili upiši obrok da nastaviš.';

  @override
  String get streakStart => 'Započni svoj niz';

  @override
  String get streakStartSub => 'Danas označi zadatak ili upiši obrok.';

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dana zaredom',
      one: '1 dan zaredom',
    );
    return '$_temp0';
  }

  @override
  String get syncSaved => 'Sačuvano. Sinhronizovat će se kad se veza vrati.';

  @override
  String get fzTitle => 'Spremiti porcije u zamrzivač?';

  @override
  String get fzSave => 'Spremi u zamrzivač';

  @override
  String get notNow => 'Ne sada';

  @override
  String get fastIn => 'Post';

  @override
  String get fastCanEat => 'Možeš jesti';

  @override
  String fastLeft(String left, String time) {
    return 'Još $left · Jedeš u $time';
  }

  @override
  String fastUntil(String time) {
    return 'Do $time';
  }

  @override
  String get shWeekReady =>
      'Tvoja sedmica je spremna: ručkovi, večere i lista za kupovinu';

  @override
  String get comingSoon => 'Uskoro';

  @override
  String psSummary(int distinct, int lines) {
    return '$distinct različitih proizvoda · $lines kupovina';
  }

  @override
  String get errNoConnection =>
      'Izgleda da nema veze. Pokušaj ponovo za trenutak.';

  @override
  String get errBadLogin => 'E-mail ili lozinka nisu tačni.';

  @override
  String get errConfirmEmail =>
      'Potvrdi e-mail (provjeri inbox) i pokušaj ponovo.';

  @override
  String get errSession => 'Sesija je istekla. Prijavi se ponovo.';

  @override
  String get errPermission => 'Nemaš dozvolu za ovo u ovom domaćinstvu.';

  @override
  String get errRateLimit => 'Previše zahtjeva zaredom. Pokušaj kasnije.';

  @override
  String get errExists => 'To već postoji.';

  @override
  String get errUpload => 'Slika nije učitana. Probaj manju.';

  @override
  String get errGeneric => 'Nešto nije uspjelo. Pokušaj ponovo.';

  @override
  String get errBadQuantity => 'Unesi ispravnu količinu.';

  @override
  String get errRecipeComplete => 'Recept nije moguće dovršiti';

  @override
  String get errRecipeImport => 'Nije moguće uvesti recept s tog linka';

  @override
  String get someone => 'Neko';

  @override
  String get reward => 'Nagrada';

  @override
  String remKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tasks': 'Zadaci sa vremenom',
      'notes': 'Bilješke s podsjetnikom',
      'kitchen': 'Zamrzivač i kuhanje',
      'expiry': 'Proizvodi kojima ističe rok',
      'other': 'Sedmica doma',
    });
    return '$_temp0';
  }

  @override
  String remTaskOne(String title) {
    return 'Na redu: $title';
  }

  @override
  String remTaskMany(int count) {
    return '$count zadataka na redu';
  }

  @override
  String get remTaskOneBody => 'Kad završiš, označi ga i osvoji bodove.';

  @override
  String remTaskManyBody(String list) {
    return '$list. Označi ih kad završiš i osvoji bodove.';
  }

  @override
  String remExpiryOne(String name) {
    return 'Sutra ističe: $name';
  }

  @override
  String remExpiryMany(int count) {
    return 'Sutra ističe $count proizvoda';
  }

  @override
  String get remExpiryBody =>
      'Skuhaj danas s tim ili zamrzni ono što nećeš iskoristiti.';

  @override
  String remStreakMilestone(int days) {
    return 'Danas dostižeš $days dana';
  }

  @override
  String get remStreakMilestoneBody =>
      'Označi zadatak ili upiši obrok i proslavi.';

  @override
  String remStreakDays(int days) {
    return '$days dana s domom u redu';
  }

  @override
  String get remStreakDaysBody =>
      'Označi zadatak ili upiši obrok da ne izgubiš niz.';

  @override
  String get remHowIsHome => 'Kako je danas u kući?';

  @override
  String get remHowIsHomeBody =>
      'Jedan potez je dovoljan za još jedan dan niza.';

  @override
  String get remStreakAlive => 'Tvoj niz još traje';

  @override
  String get remStreakAliveBody =>
      'Upiši šta si jeo ili označi zadatak prije spavanja.';

  @override
  String listAnd(String head, String last) {
    return '$head i $last';
  }

  @override
  String listMore(String items, int count) {
    return '$items i još $count';
  }

  @override
  String get planMovedLater => 'Ostavljam za drugi put';

  @override
  String get planTheDish => 'jelo';

  @override
  String planMovedTo(String recipe, String day) {
    return '$recipe premješteno na $day';
  }

  @override
  String weekday(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'ponedjeljak',
      '2': 'utorak',
      '3': 'srijeda',
      '4': 'četvrtak',
      '5': 'petak',
      '6': 'subota',
      'other': 'nedjelja',
    });
    return '$_temp0';
  }

  @override
  String weekdayShortName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'pon',
      '2': 'uto',
      '3': 'sri',
      '4': 'čet',
      '5': 'pet',
      '6': 'sub',
      'other': 'ned',
    });
    return '$_temp0';
  }

  @override
  String get prepShopTitle => 'Obaviti kupovinu';

  @override
  String prepShopLine(String day) {
    return 'Za kuhanje unaprijed u $day';
  }

  @override
  String get prepCookTitle => 'Kuhanje unaprijed';

  @override
  String get prepAutoTapers => 'Posude se same upisuju u Moju kuhinju';

  @override
  String get prepThawTitle => 'Iz zamrzivača u frižider';

  @override
  String prepThawLine(String recipe, int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posude',
      one: '1 posuda',
    );
    return '$recipe: $_temp0 za $day';
  }

  @override
  String get taperFresh => 'svježe pripremljeno';

  @override
  String taperFridge(String days) {
    return 'frižider za $days';
  }

  @override
  String taperFreezer(String days) {
    return 'zamrzivač za $days';
  }

  @override
  String stepPrepare(String recipe) {
    return 'Pripremi $recipe';
  }

  @override
  String stepUseAppliance(String appliance, String recipes) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Upali rernu',
      'stovetop': 'Upali ringlu',
      'pot': 'Upali lonac',
      'airfryer': 'Upali air fryer',
      'microwave': 'Upali mikrotalasnu',
      'blender': 'Upali blender',
      'other': 'Koristi $appliance',
    });
    return '$_temp0 za $recipes';
  }

  @override
  String comidasTab(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'plan': 'Plan',
      'recipes': 'Recepti',
      'other': 'Dnevnik',
    });
    return '$_temp0';
  }

  @override
  String bannerExpiring(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uskoro ističe',
    );
    return '$_temp0';
  }

  @override
  String get bannerIdeas => 'Ideje';

  @override
  String get bannerHide => 'Sakrij do sutra';

  @override
  String get loading => 'Učitavanje';

  @override
  String get mascot => 'Maskota';

  @override
  String voiceStep(int n) {
    return 'Korak $n.';
  }

  @override
  String voiceTime(String what) {
    return 'Vrijeme je. $what.';
  }

  @override
  String get voiceLastStep => 'To je zadnji korak.';

  @override
  String get voiceNoTime => 'Ovaj korak nema vrijeme.';

  @override
  String voiceTimer(int minutes) {
    return 'Tajmer od $minutes minuta.';
  }

  @override
  String get voiceNoTimers => 'Nema tajmera.';

  @override
  String get voiceStopped => 'Zaustavljeno.';

  @override
  String get voiceNoIngredients => 'Nema liste sastojaka.';

  @override
  String unitOne(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'komad',
      'diente': 'čen',
      'loncha': 'šnita',
      'lata': 'konzerva',
      'bote': 'tegla',
      'bolsa': 'kesa',
      'comida': 'obrok',
      'cucharada': 'kašika',
      'cucharadita': 'kašičica',
      'pizca': 'prstohvat',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitMany(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'komada',
      'diente': 'čena',
      'loncha': 'šnita',
      'lata': 'konzerve',
      'bote': 'tegle',
      'bolsa': 'kese',
      'comida': 'obroka',
      'cucharada': 'kašike',
      'cucharadita': 'kašičice',
      'pizca': 'prstohvata',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitShort(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'kom',
      'cucharada': 'kaš.',
      'cucharadita': 'kašič.',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitToTaste(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'a_ojo': 'od oka',
      'other': 'po ukusu',
    });
    return '$_temp0';
  }

  @override
  String aiItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'hogar': 'Dom/Čišćenje',
      'other': 'Hrana',
    });
    return '$_temp0';
  }

  @override
  String aiKindShort(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'prep': 'Pripremljeno',
      'dish': 'Gotovo jelo',
      'other': 'Sastojak',
    });
    return '$_temp0';
  }

  @override
  String get settingsTitle => 'Postavke';

  @override
  String get hhSettingsSub => 'Način korištenja, izgled, obavijesti i država';

  @override
  String get hhCustomizeHomeSub => 'Kartice i prečice na Danas';

  @override
  String get tskWeekShare => 'Podjela sedmice';

  @override
  String get tskWeekShareEmpty => 'Ove sedmice još niko nije uradio zadatke.';

  @override
  String get tskYourTurn => 'Tvoj red';

  @override
  String get tskYouShort => 'Ti';

  @override
  String get shopInStore => 'Način prodavnice';

  @override
  String shopInStoreAt(String store) {
    return 'Ti si u $store';
  }

  @override
  String get planCookNow => 'Vrijeme za kuhanje';

  @override
  String get planEaten => 'Pojedeno';

  @override
  String get rdToShopping => 'U kupovinu';

  @override
  String get rdInList => 'Na listi';

  @override
  String get shopCompare => 'Uporedi prodavnice';

  @override
  String get shopCompareTitle => 'Gdje je najjeftinije?';

  @override
  String get shopCompareCheapest => 'Najjeftinije';

  @override
  String shopCompareFound(int found, int total) {
    return '$found od $total proizvoda';
  }

  @override
  String shopCompareCommon(int count) {
    return 'Upoređeno na $count proizvoda koje imaju sve prodavnice';
  }

  @override
  String get shopComparePartial => 'Malo proizvoda';

  @override
  String get shopComparePartialWhy =>
      'Njihova stranica gotovo da ne objavljuje cijene. Skeniraj račun odande da vidiš svoje.';

  @override
  String get shopCompareFromTickets => 'Cijena s računa';

  @override
  String get shopCompareSetMain => 'Kupuj ovdje';

  @override
  String get shopCompareIsMain => 'Tvoja prodavnica';

  @override
  String get shopCompareNote =>
      'Cijene sa stranice svake prodavnice (ažuriraju se ponedjeljkom) i sa skeniranih računa. U prodavnici se mogu razlikovati.';

  @override
  String get shopCompareEmpty =>
      'Tvoje proizvode nismo našli ni u jednoj prodavnici.';

  @override
  String get shopCompareError => 'Poređenje nije uspjelo.';

  @override
  String get shopCompareRetry => 'Pokušaj ponovo';

  @override
  String shopCompareMissing(String names) {
    return 'Nije pronađeno: $names';
  }

  @override
  String get shopCompareOneStore => '1 trgovina';

  @override
  String get shopCompareTwoStores => 'Podijeli na 2';

  @override
  String shopCompareSplitSave(String amount) {
    return 'Ušteda ≈ $amount';
  }

  @override
  String get shopCompareSplitSame => 'Ista cijena u 1 ili 2 trgovine';

  @override
  String shopCompareSplitCombined(String total) {
    return 'Ukupno za obje: ≈ $total';
  }

  @override
  String get shopCompareSplitOnlyHere => 'Samo ovdje';

  @override
  String shopCompareMissingOne(String name) {
    return 'nema $name';
  }

  @override
  String shopCompareMissingMany(int count) {
    return 'nedostaje $count';
  }

  @override
  String get shopCompareNotHere => 'Nema podataka';

  @override
  String get shopCompareNotCounted => 'van ukupnog';

  @override
  String shopCompareSplitMissing(String names) {
    return 'Ostaju na ovoj listi: $names';
  }

  @override
  String get shopCompareSplitBtn => 'Podijeli u 2 liste';

  @override
  String shopCompareSplitDone(
    String storeA,
    int countA,
    String storeB,
    int countB,
  ) {
    return 'Lista podijeljena: $storeA ($countA) i $storeB ($countB)';
  }

  @override
  String get shopCompareScopeNearby => 'U blizini';

  @override
  String get shopCompareScopeMine => 'Tvoje trgovine';

  @override
  String get shopCompareScopeAll => 'Sve';

  @override
  String get shopCompareLocating => 'Tražim trgovine u tvojoj zoni…';

  @override
  String shopCompareNearbyCount(int count) {
    return '$count trgovina u zoni';
  }

  @override
  String get shopCompareChangePlace => 'Promijeni zonu';

  @override
  String get shopCompareUseGps => 'Koristi moju lokaciju';

  @override
  String get shopComparePlaceHint => 'Grad ili poštanski broj';

  @override
  String get shopCompareSearch => 'Traži';

  @override
  String get shopCompareLocationDenied =>
      'Nema pristupa lokaciji. Upiši grad ili poštanski broj:';

  @override
  String get shopComparePlaceNotFound =>
      'Nismo pronašli tu zonu. Probaj drugi grad ili poštanski broj.';

  @override
  String shopCompareNearbyNoCatalog(String names) {
    return 'Također u blizini (bez online kataloga): $names. Skeniraj račun da dodaš cijene.';
  }

  @override
  String shopCompareNearbyEmpty(String place) {
    return 'U $place još nemamo cijena za usporedbu ove liste.';
  }

  @override
  String get shopCompareShowAll => 'Prikaži sve trgovine';

  @override
  String get hhDetectNearby => 'Otkrij u mojoj zoni';

  @override
  String hhDetectedIn(String place) {
    return 'Pronađeno u $place';
  }

  @override
  String get tskCatchUp => 'Sustigni';

  @override
  String get tskCatchUpExplain =>
      'Zadaci koji se ponavljaju prelaze na sljedeći put, a jednokratni na danas. Ne označavaju se kao urađeni i ne donose bodove.';

  @override
  String get tskCaughtUp => 'Gotovo, sve je ažurno';

  @override
  String get captureTitle => 'Zabilježi';

  @override
  String get captureToShopping => 'Kupovina';

  @override
  String get captureToPantry => 'Kod kuće';

  @override
  String get captureToTask => 'Zadatak';

  @override
  String get captureHintShopping => 'Mlijeko, hljeb i jaja';

  @override
  String get captureHintPantry => 'Ono što si upravo kupio';

  @override
  String get captureHintTask => 'Pozvati vodoinstalatera';

  @override
  String get captureSave => 'Zabilježi';

  @override
  String captureDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zabilježeno',
      one: 'Zabilježeno',
    );
    return '$_temp0';
  }

  @override
  String get onbFoodTitle => 'Ima li nešto što se kod kuće ne smije jesti?';

  @override
  String get onbFoodHint =>
      'Plan obroka to nikad neće predložiti. Možeš to promijeniti u profilu.';

  @override
  String get onbFoodNone => 'Jedemo sve';

  @override
  String get onbFoodAllergies => 'Alergije ili netolerancije';

  @override
  String get onbFoodDiet => 'Prehrana';

  @override
  String get onbFoodVeg => 'Vegetarijanska';

  @override
  String get onbFoodVegan => 'Veganska';

  @override
  String rdAllergyWarn(String allergen) {
    return 'Sadrži $allergen, a neko kod kuće to ne smije jesti.';
  }

  @override
  String rdDietWarn(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegana': 'veganska',
      'pescetariana': 'peskatarijanska',
      'other': 'vegetarijanska',
    });
    return 'Ne odgovara prehrani u kući ($_temp0).';
  }

  @override
  String remDefrostOne(String name) {
    return 'Izvadi $name iz zamrzivača';
  }

  @override
  String remDefrostMany(int count) {
    return 'Izvadi $count jela iz zamrzivača';
  }

  @override
  String get remDefrostBody =>
      'Ostavi ga večeras u frižideru i sutra će biti spremno.';

  @override
  String get remBatchTomorrow => 'Sutra je dan za kuhanje unaprijed';

  @override
  String remBatchTomorrowBody(int servings) {
    return '$servings porcija. Provjeri imaš li sve prije spavanja.';
  }

  @override
  String get shopShareList => 'Pošalji listu';

  @override
  String shopShareTitle(String name) {
    return 'Lista za kupovinu: $name';
  }

  @override
  String get shopShareFooter => 'Napravljeno u PrezHome';

  @override
  String get shopShareCopied => 'Lista kopirana: zalijepi je gdje želiš';

  @override
  String get hhSendInvite => 'Pošalji pozivnicu';

  @override
  String hhInviteMessage(String code) {
    return 'Pridruži se našem domu u PrezHome! Tako dijelimo plan obroka, listu za kupovinu i zadatke.\n\n1. Instaliraj PrezHome i napravi račun.\n2. Kopiraj ovu poruku i dodirni \"Pozvan/a sam u dom\": kod će se sam upisati.\n\nKod: $code';
  }

  @override
  String homeDefrostTomorrow(String names) {
    return 'Za sutra izvadi iz zamrzivača: $names';
  }

  @override
  String get homeDefrostTomorrowSub =>
      'Večeras u frižider i sutra će biti spremno';

  @override
  String homeOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zakašnjelih zadataka',
      one: '1 zakašnjeli zadatak',
    );
    return '$_temp0';
  }

  @override
  String get homeOverdueSub =>
      'Ponavljajući prelaze na sljedeći put, a jednokratni na danas';

  @override
  String homeTomorrowTag(String meal) {
    return 'Sutra · $meal';
  }

  @override
  String get homeYouHaveAll => 'Imaš sve kod kuće';

  @override
  String homePutFor(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'lunch': 'Za današnji ručak',
      'other': 'Za današnju večeru',
    });
    return '$_temp0';
  }

  @override
  String get homeNextWeekEmpty => 'Sljedeća sedmica je prazna';

  @override
  String get homeNextWeekSub =>
      'Popunit ću je onim što vam se najviše svidjelo i pripremiti listu.';

  @override
  String get homeNextWeekGo => 'Pripremi je';

  @override
  String get winsTitle => 'Tvoj mjesec kod kuće';

  @override
  String get winsRescued => 'iskorišteno prije isteka';

  @override
  String get winsThrown => 'bačeno';

  @override
  String get winsMeals => 'obroka kod kuće';

  @override
  String get winsTasks => 'urađenih zadataka';

  @override
  String winsThrownLess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proizvoda manje bačeno nego prošli mjesec',
      one: '1 proizvod manje bačen nego prošli mjesec',
    );
    return '$_temp0';
  }

  @override
  String get winsEmpty =>
      'Kad koristiš ostavu, plan i zadatke, ovdje ćeš vidjeti svoj mjesec.';

  @override
  String get proHeadline => 'Više pomoći za ono što ti oduzima najviše vremena';

  @override
  String get proHeadlineSub =>
      'Čita više računa, izvlači više recepata iz linkova i fotografija i predlaže više ideja svaki mjesec. Jedna pretplata vrijedi za cijelo domaćinstvo.';

  @override
  String pantryShelf(String shelf) {
    String _temp0 = intl.Intl.selectLogic(shelf, {
      'preparados': 'Jela i gotova hrana',
      'verduraFruta': 'Voće i povrće',
      'carnePescado': 'Meso i riba',
      'lacteos': 'Mliječni proizvodi i jaja',
      'bebidas': 'Pića',
      'panCereales': 'Hljeb, tjestenina i riža',
      'conservas': 'Konzerve',
      'dulces': 'Slatkiši i grickalice',
      'otros': 'Ostalo',
      'other': '$shelf',
    });
    return '$_temp0';
  }

  @override
  String homeDoneOf(int done, int total) {
    return '$done od $total gotovo';
  }

  @override
  String get shopPackSizeEdit => 'Veličina pakovanja…';

  @override
  String shopPackSizeTitle(String name) {
    return 'Koliko ima u svakom pakovanju: $name?';
  }

  @override
  String get shopPackSizeHint =>
      'Na primjer, 570 g, ili 2 kom u kutiji od 2 kolača. Lista za kupovinu će brojati cijela pakovanja, a ostava će oduzeti samo ono što svaki recept potroši.';

  @override
  String get shopLeaveStore => 'Izađi iz načina prodavnice';

  @override
  String shopAllBoughtAsk(int count) {
    return 'Označiti svih $count proizvoda kao kupljene?';
  }

  @override
  String get shopAllBoughtAskHint => 'Prebacit će se u korpu.';

  @override
  String get panLevelHalf => 'Pola';

  @override
  String get panLevelLow => 'Pri kraju';

  @override
  String get planShowWeek => 'Prikaži sedmicu';

  @override
  String get planShowDay => 'Prikaži dan';

  @override
  String get compraSubList => 'Lista';

  @override
  String get compraSubHome => 'Kod kuće';

  @override
  String get shopSaveToHome => 'Spremi kod kuće';

  @override
  String shopSaveToHomeCount(int count) {
    return 'Spremi kod kuće ($count)';
  }

  @override
  String get stkAlreadyInPantryNotice =>
      'Nedavno si već spremio/la ovu kupovinu kod kuće. Podrazumijevano ćemo spremiti samo cijene da se ne duplira.';

  @override
  String get panSearchHint => 'Traži kod kuće…';

  @override
  String get panSearchEmpty => 'Ne nalazim ništa s tim imenom.';

  @override
  String get panUseSoonTitle => 'Potrošiti uskoro';

  @override
  String get panOpenedBadge => 'Otvoreno';

  @override
  String panPackLabel(String size) {
    return 'Pakovanje $size';
  }

  @override
  String get panMoveZone => 'Premjesti zonu';

  @override
  String panMovedTo(String zone) {
    return 'Premješteno u $zone';
  }

  @override
  String get panThawToFridge => 'U frižider';

  @override
  String get captureVoiceTooltip => 'Glasovni unos';

  @override
  String get captureVoiceListening => 'Slušam…';

  @override
  String get captureBarcode => 'Barkod';

  @override
  String get captureTicket => 'Račun';

  @override
  String get captureRecipe => 'Recept';

  @override
  String get captureMeal => 'Šta sam pojeo';

  @override
  String get mealQuickTitle => 'Zapiši šta sam pojeo';

  @override
  String get mealQuickHint => 'Keks, 2 tosta s uljem…';

  @override
  String get mealQuickSave => 'Zapiši';

  @override
  String get mealQuickPhoto => 'Fotografijom';

  @override
  String get mealQuickRepeat => 'Uobičajeno';

  @override
  String mealQuickDone(String name, String kcal) {
    return 'Zapisano: $name · $kcal kcal';
  }

  @override
  String mealQuickDoneNoKcal(String name) {
    return 'Zapisano: $name. Nisam uspio izračunati kalorije; dodaj ih iz dnevnika.';
  }

  @override
  String get mealQuickError => 'Nije moguće zapisati. Pokušaj ponovo.';

  @override
  String get onbCountryLabel => 'Država';

  @override
  String get onbPickCountry => 'Odaberi državu';

  @override
  String get onbSummaryTitle => 'Ovako izgleda tvoj dom';

  @override
  String get recFilterReady => 'Sa onim što imam';

  @override
  String recPantryReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Možeš odmah napraviti $count svojih recepata',
      few: 'Možeš odmah napraviti $count svoja recepta',
      one: 'Možeš odmah napraviti 1 svoj recept',
    );
    return '$_temp0';
  }

  @override
  String get rdCookedIt => 'Skuhano';

  @override
  String get rdCookedShort => 'Gotovo';

  @override
  String get pcTitle => 'Prijatno!';

  @override
  String get pcDeductTitle => 'Oduzmi iz Kod kuće';

  @override
  String pcDeductSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sastojaka će biti ažurirano',
      few: '$count sastojka će biti ažurirana',
      one: '1 sastojak će biti ažuriran',
    );
    return '$_temp0';
  }

  @override
  String get pcNoIngredients => 'Nema sastojaka za oduzimanje u Kod kuće.';

  @override
  String get pcAddFromPantry => 'Dodaj nešto iz ostave';

  @override
  String get pcEditHint =>
      'Dodirni količine ako si potrošila nešto drugo: aplikacija će to naučiti.';

  @override
  String get pcLearnNote =>
      'Dobro. Sljedeći put kad kuhaš ovaj recept uradit ću ovako.';

  @override
  String get pcNotUsed => 'Ne dira se';

  @override
  String get pcPickTitle => 'Šta si još koristila?';

  @override
  String get pcSearchPantry => 'Traži u ostavi';

  @override
  String pcMoreItems(int count) {
    return 'i još $count';
  }

  @override
  String get pcLeftoversTitle => 'Ima li ostataka?';

  @override
  String get pcLeftoversHint => 'Spremi ih kao gotovo jelo u Kod kuće';

  @override
  String get pcFridgeLabel => 'Frižider (posuda)';

  @override
  String get pcFridgeHint => 'Traje ~3 dana';

  @override
  String get pcFreezerLabel => 'Zamrzivač';

  @override
  String get pcFreezerGreat => 'Odlično za zamrzavanje';

  @override
  String get pcFreezerHint => 'Spremno za drugi dan';

  @override
  String pcServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porcija',
      few: '$count porcije',
      one: '1 porcija',
      zero: '0',
    );
    return '$_temp0';
  }

  @override
  String get pcConfirm => 'Spremi u Kod kuće';

  @override
  String get pcJustClose => 'Gotovo';

  @override
  String pcSummaryDeducted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sastojaka oduzeto',
      few: '$count sastojka oduzeta',
      one: '1 sastojak oduzet',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFridge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porcija u frižideru',
      few: '$count porcije u frižideru',
      one: '1 porcija u frižideru',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFreezer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porcija u zamrzivaču',
      few: '$count porcije u zamrzivaču',
      one: '1 porcija u zamrzivaču',
    );
    return '$_temp0';
  }

  @override
  String get pcUndone => 'Promjene poništene';

  @override
  String get arImportFromPhoto => 'Učitaj snimak ekrana ili foto';

  @override
  String get arImportPhotoHint =>
      'Ako je recept samo na ekranu ili papiru, učitaj snimak ekrana.';

  @override
  String get hhPacks => 'Uobičajena pakovanja';

  @override
  String get hhPacksSub =>
      'Koliko ima u svakom pakovanju koje uvijek kupuješ isto: slanutak 570 g, mlijeko 1 L. Kupovina broji cijela pakovanja, a Kod kuće oduzima koliko troši svaki recept.';

  @override
  String get packsEmpty =>
      'Još nema sačuvanih pakovanja. Dodaj ona koja uvijek kupuješ iste veličine.';

  @override
  String get packsAdd => 'Dodaj pakovanje';

  @override
  String get packsNameHint => 'Proizvod (npr. slanutak)';

  @override
  String get hhLearned => 'Šta je aplikacija naučila';

  @override
  String get hhLearnedShort => 'Pakovanja po prodavnici i šta trošiš kad kuhaš';

  @override
  String get hhLearnedSub =>
      'Šta je aplikacija naučila o tome kako kupuješ i kuhaš. Dodirni da promijeniš ili obriši i aplikacija će ponovo sama računati.';

  @override
  String get learnedWhichStore => 'U kojoj prodavnici?';

  @override
  String get learnedAnyStore => 'U bilo kojoj prodavnici';

  @override
  String get learnedCooking => 'Pri kuhanju';

  @override
  String get learnedCookingSub =>
      'Ono što si ispravila u «Oduzmi iz Kod kuće». Koristi se svaki put kad kuhaš taj recept, i pri oduzimanju plana.';

  @override
  String learnedPerRecipe(String amount) {
    return '$amount po receptu';
  }

  @override
  String get learnedCounting => 'Kako brojiš';

  @override
  String get learnedCountingSub =>
      'Ono što si izabrala u «Brojati u» na listi za kupovinu.';

  @override
  String get learnedZones => 'Gdje ga držiš';

  @override
  String get learnedZonesSub =>
      'Proizvodi koje si premjestila. Sljedeći put kad dođu kući ići će tamo (posude i jela se ne računaju).';

  @override
  String get learnedExpiry => 'Koliko ti traju';

  @override
  String get learnedExpirySub =>
      'Koliko traju proizvodi kad si ispravila datum, računajući od dana kad dođu kući.';

  @override
  String learnedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      one: '1 dan',
    );
    return '$_temp0';
  }

  @override
  String get learnedEmpty =>
      'Još ništa nije naučila. Kad promijeniš pakovanje u kupovini ili ispraviš šta izlazi iz ostave nakon kuhanja, pojavit će se ovdje.';

  @override
  String packsForStore(String store) {
    return 'U $store';
  }

  @override
  String get hhPacksShort => 'Slanutak 570 g, mlijeko 1 L…';

  @override
  String get captureToNote => 'Bilješka';

  @override
  String get captureHintNote => 'Šta god ti padne na pamet';

  @override
  String get inboxTitle => 'Za srediti';

  @override
  String get inboxHint =>
      'Ono što si zapisao/la sa +. Dodirni da pošalješ u kupovinu, napraviš zadatak ili dobiješ podsjetnik.';

  @override
  String get inboxEmptyTitle => 'Ništa za srediti';

  @override
  String get inboxEmptyHint => 'Zapiši bilo šta sa + i kasnije odluči šta je.';

  @override
  String get inboxToShopping => 'U kupovinu';

  @override
  String get inboxToTask => 'Napravi zadatak';

  @override
  String get inboxRemind => 'Podsjeti me…';

  @override
  String get inboxDone => 'Gotovo (obriši)';

  @override
  String get inboxToShoppingDone => 'Dodano u kupovinu';

  @override
  String get inboxToTaskDone => 'Sada je zadatak';

  @override
  String inboxPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stvari za srediti',
      one: '1 stvar za srediti',
    );
    return '$_temp0';
  }

  @override
  String get inboxPendingSub => 'Ono što si zapisao/la sa +';

  @override
  String get remNoteBody => 'Zapisao/la si ovo za sada.';

  @override
  String planEveryMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Svakih $months mjeseci',
      one: 'Svaki mjesec',
    );
    return '$_temp0';
  }

  @override
  String planEveryYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Svakih $years godina',
      one: 'Svake godine',
    );
    return '$_temp0';
  }

  @override
  String maintPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'fridge': 'Očistiti frižider',
      'washer': 'Očistiti veš mašinu',
      'filters': 'Očistiti filtere',
      'oven': 'Očistiti rernu',
      'mattress': 'Okrenuti madrac',
      'curtains': 'Oprati zavjese',
      'boiler': 'Servis bojlera',
      'other': 'Tehnički pregled auta',
    });
    return '$_temp0';
  }

  @override
  String get tskMaintTitle => 'Održavanje doma';

  @override
  String get tskMaintHint =>
      'Ono što dolazi svakih nekoliko mjeseci. Podsjetit ćemo te kad dođe vrijeme.';

  @override
  String get tskMaintSuggest => 'Dodaj jednim dodirom';

  @override
  String tskMaintNext(String date) {
    return 'Na redu $date';
  }

  @override
  String get tskMaintAsk => 'Kada si to zadnji put uradio/la?';

  @override
  String get tskMaintDueNow => 'Sad je na redu';

  @override
  String get tskMaintDueNowSub => 'Pojavit će se danas u tvojim zadacima';

  @override
  String get tskMaintRecent => 'Uradio/la sam nedavno';

  @override
  String tskMaintRecentSub(String when) {
    return 'Opet $when';
  }

  @override
  String get tskMaintAdded => 'Dodano u održavanje';

  @override
  String get tskMaintHide => 'Sakrij prijedloge';

  @override
  String tskMaintMore(int count) {
    return 'Prikaži još $count';
  }

  @override
  String get pcDiaryTitle => 'Upiši u moj dnevnik';

  @override
  String pcDiarySub(int kcal) {
    return '1 porcija · $kcal kcal, u trenutni obrok';
  }

  @override
  String get pcDiaryOnly => 'Upiši u dnevnik';

  @override
  String get pcSummaryDiary => 'Upisano u tvoj dnevnik';

  @override
  String get hhLookTitle => 'Stil';

  @override
  String hhLookName(String look) {
    String _temp0 = intl.Intl.selectLogic(look, {
      'calida': 'Topla kuhinja',
      'other': 'Klasični',
    });
    return '$_temp0';
  }

  @override
  String warmMinutes(int n) {
    return '$n min';
  }

  @override
  String warmServings(int n) {
    return '$n porcija';
  }

  @override
  String get warmCookNow => 'Kuhaj sada';

  @override
  String get warmSeePlan => 'Pogledaj plan';

  @override
  String get warmToBuy => 'Za kupiti';

  @override
  String get warmUseUp => 'Potroši odmah';

  @override
  String get warmTasks => 'Zadaci na čekanju';

  @override
  String warmDoneToday(int n) {
    return '$n urađeno danas';
  }

  @override
  String get warmNothingPlanned => 'Još ništa';

  @override
  String get gsTitle => 'Pretraga';

  @override
  String get gsHint => 'Recepti, proizvodi, zadaci…';

  @override
  String get gsTip =>
      'Pretraži listu, ono što imaš kod kuće, recepte i zadatke.';

  @override
  String get gsClear => 'Obriši';

  @override
  String gsSection(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'shopping': 'Na listi',
      'pantry': 'Kod kuće',
      'recipe': 'Recepti',
      'other': 'Zadaci',
    });
    return '$_temp0';
  }

  @override
  String gsNothing(String q) {
    return 'Nema ništa za „$q“.';
  }

  @override
  String gsAddToList(String q) {
    return 'Dodaj „$q“ na listu';
  }

  @override
  String gsAdded(String q) {
    return '„$q“ je na listi';
  }

  @override
  String get gsAddFailed => 'Nije uspjelo. Pokušaj ponovo.';

  @override
  String get gsBought => 'u korpi';

  @override
  String wToBuy(int n) {
    return '$n za kupiti';
  }

  @override
  String wTasks(int n) {
    return 'Zadaci na čekanju: $n';
  }

  @override
  String get wsTitle => 'Tvoja sedmica kod kuće';

  @override
  String get wsClose => 'Zatvori pregled';

  @override
  String get wsMeals => 'obroka kod kuće';

  @override
  String get wsSpent => 'po računima';

  @override
  String get wsRescued => 'iskorišteno na vrijeme';

  @override
  String get wsTasks => 'urađenih zadataka';

  @override
  String wsThrownLess(int n) {
    return 'Bačeno manje nego prošle sedmice: $n';
  }

  @override
  String get wsNothingThrown => 'Ove sedmice ništa nije bačeno.';

  @override
  String wsThrown(int n) {
    return 'Bačeno: $n';
  }

  @override
  String get colTitle => 'Moja kolekcija';

  @override
  String colIntro(int won, int total) {
    return 'Imaš $won od $total. Svaka puna sedmica kuće (6 od 7 dana sređeno) vas približava novoj ilustraciji.';
  }

  @override
  String colWon(int n) {
    return 'Osvojeno sa $n punih sedmica';
  }

  @override
  String colLocked(int n, int left) {
    return 'Sa $n punih sedmica. Fali još $left.';
  }

  @override
  String colDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sedmica',
      few: '$n sedmice',
      one: '1 sedmica',
    );
    return '$_temp0';
  }

  @override
  String get colWonShort => 'Osvojeno';

  @override
  String colMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Fali $n sedmica',
      one: 'Fali 1 sedmica',
    );
    return '$_temp0';
  }

  @override
  String get wtTitle => 'Tvoja težina';

  @override
  String get wtEmpty => 'Upiši je s vremena na vrijeme i vidi kako se mijenja.';

  @override
  String wtChange(String kg) {
    return '$kg kg za mjesec';
  }

  @override
  String get wtAdd => 'Upiši';

  @override
  String get wtDialogTitle => 'Tvoja težina danas';

  @override
  String get wtInvalid => 'Upiši težinu između 20 i 400 kg';

  @override
  String planKcalOf(int kcal, int target) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return '$kcalString od $targetString kcal';
  }

  @override
  String get planKcalHint =>
      'Kalorije jedne porcije planiranog u odnosu na dnevni cilj';

  @override
  String get sxTitle => 'Zajednički troškovi';

  @override
  String get sxTile => 'Zajednički troškovi';

  @override
  String get sxTileSub => 'Ko je šta platio i ko kome duguje';

  @override
  String get sxYou => 'Ti';

  @override
  String get sxAdd => 'Dodaj trošak';

  @override
  String get sxEmpty =>
      'Upišite šta ko plaća za kuću i aplikacija će vam reći kako da budete kvit.';

  @override
  String get sxPending => 'Neizmireno';

  @override
  String get sxEven => 'Kvit ste';

  @override
  String get sxToSettle => 'Da budete kvit';

  @override
  String sxTotal(String total, int n) {
    return '$total podijeljeno jednako na $n osoba';
  }

  @override
  String sxOwes(String from, String amount, String to) {
    return '$from daje $amount osobi $to';
  }

  @override
  String get sxSettle => 'Izmiri račune';

  @override
  String get sxSettleTitle => 'Izmiriti račune?';

  @override
  String get sxSettleBody =>
      'Izvršite plaćanja iznad. Svi neizmireni troškovi bit će označeni kao izmireni.';

  @override
  String sxPaidBy(String name, String date) {
    return 'Platio/la $name · $date';
  }

  @override
  String get sxDelete => 'Obriši trošak';

  @override
  String get sxAmount => 'Iznos';

  @override
  String get sxAmountInvalid => 'Upiši iznos veći od 0';

  @override
  String get sxConcept => 'Opis';

  @override
  String get sxConceptHint => 'Namirnice, struja, internet…';

  @override
  String get sxDefaultConcept => 'Trošak za kuću';

  @override
  String get sxWhoPaid => 'Ko je platio?';

  @override
  String get pushChannel => 'Obavijesti doma';

  @override
  String get pushShoppingTitle => 'Ide u kupovinu';

  @override
  String pushShoppingBody(String who) {
    return '$who ide u market. Fali li nešto? Dodaj na listu.';
  }

  @override
  String get pushTaskTitle => 'Imaš novi zadatak';

  @override
  String pushTaskBody(String who, String task) {
    return '$who ti je dodijelio/la: $task';
  }

  @override
  String get pushShopAction => 'Javi ukućanima da ideš u kupovinu';

  @override
  String get pushShopSent => 'Poslano. Šta dodaju pojavit će se na listi.';

  @override
  String get pushShopNobody =>
      'Niko drugi u kući još nema uključene obavijesti.';

  @override
  String get pushNotReady => 'Obavijesti još nisu uključene.';

  @override
  String get pushShopFailed => 'Nije uspjelo. Pokušaj ponovo.';

  @override
  String get kindReady => 'Gotovo jelo';

  @override
  String get kindFromFreezer => 'Iz zamrzivača';

  @override
  String get kindNoCook => 'Bez kuhanja';

  @override
  String get kindSeeRecipe => 'Pogledaj recept';

  @override
  String get kindNow => 'Sada';

  @override
  String get kindDone => 'Gotovo';

  @override
  String get kindNoCookSwitch => 'Ne treba kuhati';

  @override
  String get kindNoCookSwitchSub =>
      'Kao kafa ili jogurt: ne pojavljuje se u načinu kuhanja ni u kuhanju unaprijed.';

  @override
  String get ncAction => 'Danas mi se ne da';

  @override
  String get ncTitle => 'Šta ti se onda jede?';

  @override
  String get ncBody =>
      'Ovo već imaš spremno. Današnji recept prelazi na prvi slobodan dan u sedmici.';

  @override
  String get ncDishes => 'Već spremljeno kod kuće';

  @override
  String get ncFrozen => 'U zamrzivaču, treba odmrznuti';

  @override
  String get ncFridge => 'U frižideru';

  @override
  String get ncReady => 'Tvoja gotova jela';

  @override
  String get ncAtHome => 'Imaš kod kuće';

  @override
  String get ncNotAtHome => 'Nema više kod kuće';

  @override
  String get ncQuick => 'Nešto brzo';

  @override
  String get ncNothing =>
      'Nema ostataka, gotovih jela ni brzih recepata. Gotova jela koja sačuvaš u planu pojavit će se ovdje.';

  @override
  String get ncOut => 'Danas jedemo vani';

  @override
  String get ncDoneNoMove => 'Gotovo, danas se ne kuha.';

  @override
  String ncDoneMoved(String title, String day) {
    return 'Gotovo. $title prelazi na $day.';
  }

  @override
  String get recUsual => 'Uvijek iste';

  @override
  String get apTitle => 'Dodaj u plan';

  @override
  String get apDay => 'Dan';

  @override
  String get apMeal => 'Obrok';

  @override
  String get apToday => 'Danas';

  @override
  String get apTomorrow => 'Sutra';

  @override
  String get apAdd => 'Dodaj u plan';

  @override
  String apDone(String meal, String day) {
    return 'Dodano: $meal, $day.';
  }

  @override
  String get recReadyMeals => 'Tvoja gotova jela';

  @override
  String get recReadyRemove => 'Ukloni iz gotovih jela';

  @override
  String get rlTitle => 'Da sačuvam u tvoja gotova jela?';

  @override
  String get rlBody =>
      'Ovo si kupila/kupio već gotovo. Ako sačuvaš, predložit ću ti to danima kad ti se ne kuha.';

  @override
  String get rlYes => 'Sačuvaj';

  @override
  String get rlNo => 'Ne sada';

  @override
  String get pgStepRecipes => 'Gledam tvoje recepte i šta imaš kod kuće…';

  @override
  String get pgStepWeek => 'Raspoređujem obroke u sedmici…';

  @override
  String get pgStepShopping => 'Pripremam listu za kupovinu…';

  @override
  String pgEmpty(int count, String meals) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obroka su ostala prazna',
      one: '1 obrok je ostao prazan',
    );
    return '$_temp0 jer nedostaju recepti za: $meals.';
  }

  @override
  String get pgEmptyAction => 'Ideje';

  @override
  String warmOverdue(int count) {
    return '$count kasni';
  }

  @override
  String get hiTitle => 'Podaci o kući';

  @override
  String get hiTile => 'Podaci o kući';

  @override
  String get hiTileSub => 'Wi-Fi, korisni kontakti i garancije';

  @override
  String get hiIntro =>
      'Ono što svi u kući trebaju imati pri ruci. Vidi cijelo domaćinstvo.';

  @override
  String get hiWifi => 'Wi-Fi';

  @override
  String get hiContacts => 'Kontakti';

  @override
  String get hiAppliances => 'Aparati';

  @override
  String get hiNotes => 'Bilješke';

  @override
  String get hiAdd => 'Dodaj';

  @override
  String get hiEdit => 'Uredi';

  @override
  String get hiDelete => 'Obriši';

  @override
  String get hiSave => 'Sačuvaj';

  @override
  String get hiDeleted => 'Obrisano';

  @override
  String get hiCopied => 'Kopirano';

  @override
  String get hiCopy => 'Kopiraj';

  @override
  String get hiCopyKey => 'Kopiraj lozinku';

  @override
  String get hiShareWifi => 'Podijeli Wi-Fi s gostom';

  @override
  String get hiCall => 'Pozovi';

  @override
  String get hiWifiNetwork => 'Mreža';

  @override
  String get hiWifiKey => 'Lozinka';

  @override
  String get hiFieldWho => 'Ko (stanodavac, vodoinstalater…)';

  @override
  String get hiFieldAppliance => 'Aparat';

  @override
  String get hiFieldTitle => 'Naslov';

  @override
  String get hiFieldModel => 'Marka, model ili gdje je račun';

  @override
  String get hiFieldNote => 'Bilješka';

  @override
  String get hiFieldPhone => 'Telefon';

  @override
  String get hiFieldWarranty => 'Garancija do…';

  @override
  String hiWarrantyUntil(String date) {
    return 'Garancija do $date';
  }

  @override
  String hiWarrantyExpired(String date) {
    return 'Garancija je istekla $date';
  }

  @override
  String get hiSugWifi => 'Kućni Wi-Fi';

  @override
  String get hiSugLandlord => 'Stanodavac';

  @override
  String get hiSugPlumber => 'Vodoinstalater';

  @override
  String get hiSugInsurance => 'Osiguranje kuće';

  @override
  String get hiSugBuilding => 'Upravnik zgrade';

  @override
  String get hiSugWasher => 'Veš mašina';

  @override
  String get hiSugFridge => 'Frižider';

  @override
  String get hiSugBoiler => 'Kotao';

  @override
  String get hiSugBins => 'Dani odvoza smeća';

  @override
  String get dxTile => 'Preuzmi moje podatke';

  @override
  String get dxTileSub =>
      'Recepti, ostava, plan, kupovina i više u jednoj datoteci';

  @override
  String get dxWorking => 'Pripremam tvoje podatke…';

  @override
  String get dxError => 'Nije moguće preuzeti tvoje podatke';

  @override
  String get fsFacts => 'Zanimljivosti';

  @override
  String get stTabMoney => 'Novac';

  @override
  String get stTabKitchen => 'Kuhinja';

  @override
  String get fsSecMoney => 'Novac i kupovina';

  @override
  String get fsSecKitchen => 'Kuhinja i ostava';

  @override
  String get fsSecHome => 'Kuća';

  @override
  String get fsSecYou => 'Ti';

  @override
  String get fsSecYouNote => 'Samo ti ovo vidiš';

  @override
  String get fsFactBoughtCaption => 'Kupljeno ovaj mjesec';

  @override
  String fsFactStoreShare(int count) {
    return '$count od 10 računa';
  }

  @override
  String get fsFactShopDay => 'Tvoj dan za kupovinu';

  @override
  String fsFactRecord(String place) {
    return 'Rekordni račun · $place';
  }

  @override
  String fsFactTopRecipe(int count) {
    return 'Najčešće jelo · $count puta';
  }

  @override
  String get fsFactRescued => 'Spašeno prije isteka ovaj mjesec';

  @override
  String fsFactStreak(int best) {
    return 'Dana zaredom · tvoj rekord: $best';
  }

  @override
  String fsDayPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Ujutro',
      'afternoon': 'Popodne',
      'other': 'Navečer',
    });
    return '$_temp0';
  }

  @override
  String fsFactDayPart(int count) {
    return '$count od 10 zadataka';
  }

  @override
  String get fsFactDistinct => 'Različitih proizvoda za 6 mjeseci';

  @override
  String get fsFactKcal => 'Kcal dnevno u prosjeku';

  @override
  String fsFactWeight(String date) {
    return 'Od $date';
  }

  @override
  String get fsByStore => 'Po supermarketu';

  @override
  String fsByStoreFooter(String avg, int count) {
    return 'Prosječan račun $avg · $count računa za 6 mjeseci';
  }

  @override
  String get fsShopDays => 'Kojim danom kupuješ';

  @override
  String get fsShopDaysFooter => 'Računi po danu u sedmici, 6 mjeseci';

  @override
  String get fsPrices => 'Cijene koje se mijenjaju';

  @override
  String get fsPricesFooter => 'Ista prodavnica, od prve do zadnje kupovine';

  @override
  String fsPriceSince(String before, String now, String date) {
    return '$before → $now · od $date';
  }

  @override
  String get fsCheaper => 'Gdje je jeftinije';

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
  String get fsCheaperFooter => 'Zadnja cijena u svakoj prodavnici';

  @override
  String get fsBoughtMonth => 'Do sada kupljeno ovaj mjesec';

  @override
  String get fsBoughtFooter => 'Komada na tvojim računima';

  @override
  String get fsTopRecipes => 'Šta najviše jedete';

  @override
  String fsTopRecipesFooter(int now, int before) {
    return 'Različita jela: $now ovaj mjesec, $before prošli';
  }

  @override
  String get fsTopRecipesEmpty =>
      'Planiraj obroke i vidjet ćeš vaša omiljena jela.';

  @override
  String get fsWaste => 'Iskorišteno i bačeno';

  @override
  String get fsRescued => 'Iskorišteno';

  @override
  String get fsThrown => 'Bačeno';

  @override
  String fsMostThrown(String list) {
    return 'Najviše se baca: $list';
  }

  @override
  String get fsWasteFooter => 'Iskorišteno: potrošeno pred istek roka';

  @override
  String get fsTaskTop => 'Najčešći zadaci';

  @override
  String get fsTaskTopFooter => 'Puta u zadnja 3 mjeseca';

  @override
  String get fsTaskWhen => 'Kada se rade zadaci';

  @override
  String get fsMorning => 'Jutro';

  @override
  String get fsAfternoon => 'Popodne';

  @override
  String get fsNight => 'Veče';

  @override
  String fsTaskWhenFooter(String day) {
    return 'Najaktivniji dan: $day';
  }

  @override
  String get fsActivity => 'Tvoja aktivnost';

  @override
  String get fsActivityFooter => 'Urađeni zadaci i upisani obroci, 12 sedmica';

  @override
  String fsActivityA11y(int days, int weeks) {
    return '$days aktivnih dana u $weeks sedmica';
  }

  @override
  String get fsStreakNow => 'Niz';

  @override
  String get fsStreakBest => 'Najbolji niz';

  @override
  String get fsDaysActive => 'Aktivni dani';

  @override
  String fsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      one: '1 dan',
    );
    return '$_temp0';
  }

  @override
  String get fsKcal => 'Tvoje kalorije';

  @override
  String get fsKcalFooter => 'Zadnjih 30 dana';

  @override
  String get fsKcalAvg => 'Prosjek';

  @override
  String get fsKcalLogged => 'Upisano';

  @override
  String get fsKcalOnTarget => 'U cilju';

  @override
  String get fsGoal => 'Cilj';

  @override
  String fsMacros(int p, int c, int f) {
    return 'Proteini $p % · Ugljikohidrati $c % · Masti $f %';
  }

  @override
  String fsTopFoods(String list) {
    return 'Najčešće upisuješ: $list';
  }

  @override
  String get fsWeight => 'Tvoja težina';

  @override
  String fsWeightChange(String change, String date) {
    return '$change od $date';
  }

  @override
  String get tskSplitTitle => 'Podjela sedmice';

  @override
  String get tskSplitBalanced => 'Uravnoteženo';

  @override
  String get tskSplitUneven => 'Malo neravnomjerno';

  @override
  String tskSplitCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadataka',
      few: '$count zadatka',
      one: '1 zadatak',
    );
    return '$name · $_temp0';
  }

  @override
  String tskDoneOf(int done, int total) {
    return '$done od $total gotovo';
  }

  @override
  String tskMaintInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Za $days dana',
      few: 'Za $days dana',
      one: 'Sutra',
      zero: 'Danas',
    );
    return '$_temp0';
  }

  @override
  String get warmInList => 'na listi';

  @override
  String get warmAllDone => 'sve urađeno';

  @override
  String get warmTapToPlan => 'Dodirni za planiranje';

  @override
  String get hhOwnStores => 'Tvoje lokalne radnje';

  @override
  String get hhOwnStoresHint =>
      'Piljara, mesnica, pijaca… Ako skeniraš račun iz nove radnje, sama se dodaje.';

  @override
  String get hhOwnStoreName => 'Naziv (npr. Piljara Maja)';

  @override
  String get hhOwnStoreAdd => 'Dodaj';

  @override
  String get lsTitle => 'Podaci o radnji';

  @override
  String get lsAddress => 'Adresa';

  @override
  String get lsFindAddress => 'Nađi adresu';

  @override
  String get lsHere => 'Ovdje sam';

  @override
  String get lsOpenMaps => 'Otvori na mapi';

  @override
  String get lsPhoto => 'Slika radnje';

  @override
  String get lsPhotoAdd => 'Dodaj sliku';

  @override
  String get lsPhotoChange => 'Promijeni sliku';

  @override
  String get lsPhotoRemove => 'Ukloni sliku';

  @override
  String get lsShared => 'Prikaži drugima koji traže radnje u blizini';

  @override
  String get lsSharedHint =>
      'Vide se samo naziv i lokacija, nikad ko je dodao. Ako dijeliš cijene, njeni računi pomažu drugima (uvijek anonimno).';

  @override
  String get lsOnMap => 'Na mapi';

  @override
  String get lsNoPlace => 'Još bez lokacije';

  @override
  String get lsNotFound => 'Nismo našli tu adresu';

  @override
  String get lsRemove => 'Ukloni radnju';

  @override
  String stkNewStore(String name) {
    return '«$name» dodano u tvoje radnje';
  }

  @override
  String get hhSharePrices => 'Dijeli cijene s mojih računa';

  @override
  String get hhSharePricesHint =>
      'Pomaže da svi imaju svježe cijene, uključujući lokalne radnje. Anonimno je: koristi se samo prosjek kad 3 ili više domaćinstava kupe isto.';

  @override
  String get stEditName => 'Promijeni ime';

  @override
  String get stNameHint => 'Ovako će te vidjeti ukućani';

  @override
  String get stNameSaved => 'Ime sačuvano';

  @override
  String get stSecApp => 'Aplikacija';

  @override
  String get stSecAlerts => 'Obavijesti';

  @override
  String get stSecHome => 'Tvoj dom';

  @override
  String get stSecData => 'Tvoji podaci';

  @override
  String get stSecAccount => 'Račun';

  @override
  String get stSecHelp => 'Pomoć';

  @override
  String get stLanguage => 'Jezik';

  @override
  String get stLanguageAuto => 'Jezik telefona';

  @override
  String get stSupport => 'Piši podršci';

  @override
  String get stSupportSub => 'Pitanja, greške ili ideje';

  @override
  String get stPersonalTitle => 'Tvoja prehrana';

  @override
  String get stPrivacy => 'Privatnost';

  @override
  String get stPrivacySub => 'Koje podatke aplikacija čuva i zašto';

  @override
  String get stTerms => 'Uslovi korištenja';

  @override
  String get stTermsSub => 'Pravila za korištenje PrezHome i Pro';

  @override
  String stkCartLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count u korpi, nisu na računu',
      one: 'Još 1 u korpi, nije na računu',
    );
    return '$_temp0';
  }

  @override
  String get stkCartLeftHint => 'Možda su na računu pod drugim imenom.';

  @override
  String get stkCartLeftDrop => 'Već su na računu';

  @override
  String get stkCartLeftSave => 'Spremi i njih';

  @override
  String get stkCartLeftKeep => 'Ostavi';

  @override
  String get hwTitle => 'Sedmica kuće';

  @override
  String hwDaysDone(int n) {
    return '$n od 7';
  }

  @override
  String get hwTodayDone => 'Danas se računa. Sa 6 dana sedmica je puna.';

  @override
  String get hwTodayPending => 'Označi zadatak ili zapiši obrok danas.';

  @override
  String get hwComplete => 'Sedmica je puna! Pogledaj svoju kolekciju.';

  @override
  String get aisleFruitVeg => 'Voće i povrće';

  @override
  String get aisleMeatFish => 'Meso i riba';

  @override
  String get aisleDairy => 'Mliječni proizvodi';

  @override
  String get aisleReady => 'Gotova jela';

  @override
  String get aisleBakery => 'Pekara';

  @override
  String get aisleFrozen => 'Smrznuto';

  @override
  String get aisleTins => 'Konzerve';

  @override
  String get aislePastaCereal => 'Tjestenina i žitarice';

  @override
  String get aisleSweets => 'Slatkiši i grickalice';

  @override
  String get aisleDrinks => 'Pića';

  @override
  String get aisleHygiene => 'Higijena';

  @override
  String get aisleCleaning => 'Čišćenje i dom';

  @override
  String get aisleSpices => 'Začini';

  @override
  String get aisleOther => 'Bez kategorije';

  @override
  String zoneItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proizvoda',
      few: '$count proizvoda',
      one: '1 proizvod',
    );
    return '$_temp0';
  }

  @override
  String get bpToFreezer => 'U zamrzivač';

  @override
  String get bpToFridge => 'U frižider';

  @override
  String get bpSameDay => 'Pripremaš isti dan';

  @override
  String get bpTodayShort => 'danas';

  @override
  String bpFreshLine(String days, int minutes) {
    return '$days · $minutes min';
  }

  @override
  String get keepFreezer => 'Zamrzivač';

  @override
  String get keepFridge => 'Frižider';

  @override
  String get keepFresh => 'Isti dan';

  @override
  String get keepCardTitle => 'Za kuhanje unaprijed';

  @override
  String get keepChange => 'Promijeni';

  @override
  String get keepSheetTitle => 'Gdje ide svaki dio';

  @override
  String get keepSheetHint =>
      'Ono što ovdje odabereš koristi se za raspodjelu posuda.';

  @override
  String keepFreezesBetter(String part) {
    return '$part (još bolje)';
  }

  @override
  String keepFridgeOnly(String part, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dana',
      few: '$days dana',
      one: '$days dan',
    );
    return '$part ($_temp0)';
  }

  @override
  String keepFreshPart(String part, int minutes) {
    return '$part ($minutes min)';
  }

  @override
  String get keepTipPotato =>
      'Krompir bude zrnast kad se zamrzne: dodaj ga pri podgrijavanju.';

  @override
  String get keepTipBoiledEgg =>
      'Kuhano jaje postane gumenasto: dodaj ga pri serviranju.';

  @override
  String get keepTipCreamSauce =>
      'Vrhnje ili jogurt se mogu zgrušati: miješaj dok zagrijavaš.';

  @override
  String get keepTipMayo => 'S majonezom se ne zamrzava.';

  @override
  String get keepTipCrispy => 'Prženo gubi hrskavost: isprži isti dan.';

  @override
  String get keepTipRawVeg => 'Sirovo pripremi isti dan da ostane svježe.';

  @override
  String get keepTipPasta => 'Skuhaj tjesteninu dok se ostalo zagrijava.';

  @override
  String get keepTipRice =>
      'Kuhana riža traje jedan dan u frižideru: skuhaj je dok se ostalo zagrijava.';

  @override
  String get kindFromTaper => 'Iz posude';

  @override
  String homeMakeFresh(String part, int minutes) {
    return 'Pripremi $part ($minutes min)';
  }

  @override
  String thawRateLine(String name) {
    return 'Odmrznuto: $name — kako je ispalo?';
  }

  @override
  String thawRateTitle(String name) {
    return '$name: kako je ispalo?';
  }

  @override
  String get thawRateHint =>
      'Bilo je iz zamrzivača. Tvoj odgovor pomaže da sljedeći put bude spremljeno tamo gdje je najbolje.';

  @override
  String get thawRateGood => 'Odlično, kao tek skuhano';

  @override
  String get thawRateBad => 'Onako, bolje ne zamrzavati';

  @override
  String thawRateSaved(String name) {
    return 'Zabilježeno: $name će ići u frižider.';
  }

  @override
  String get planStarterRecipes => 'Počni s domaćim receptima';

  @override
  String get shopPlanEmpty =>
      'Plan nema obroka za naredne dane. Napravi ga u Obroci i lista za kupovinu se sama popuni.';

  @override
  String stkFromList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sa tvoje liste: $count proizvoda',
      one: 'Sa tvoje liste: 1 proizvod',
    );
    return '$_temp0';
  }

  @override
  String get stkFromListHint =>
      'Precrtaju se s liste kad sačuvaš. Odznači ono što želiš zadržati.';

  @override
  String stkFromListLeft(String qty) {
    return 'Na listi ostaje $qty';
  }

  @override
  String get stkPackSize => 'Veličina';

  @override
  String get stkPackSizeHint =>
      'Npr. 500 g ili 1,5 L. Zapamtit ću za sljedeći put';

  @override
  String get rdAddIngredients => 'Dodaj sastojke';

  @override
  String get hhSecHouse => 'Kuća';

  @override
  String get hhSecNumbers => 'Novac i brojevi';

  @override
  String get hhSecPrices => 'Cijene';

  @override
  String get stSecForYou => 'Za tebe';

  @override
  String get stSecLook => 'Izgled';

  @override
  String get cmDoneTitle => 'Prijatno!';

  @override
  String cmDoneSub(int steps, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps koraka',
      one: '1 korak',
    );
    return '$_temp0 za $minutes min';
  }

  @override
  String get cmDoneSave => 'Zapiši i ažuriraj ostavu';

  @override
  String get cmDoneLater => 'Ne sada';

  @override
  String get cmFinish => 'Završi';

  @override
  String get swSaveWeek => 'Sačuvaj ovu sedmicu';

  @override
  String get swSavedWeeks => 'Sačuvane sedmice';

  @override
  String swDefaultName(String date) {
    return 'Sedmica od $date';
  }

  @override
  String get swNameHint => 'Npr. Zimska sedmica';

  @override
  String swSaved(String name) {
    return '„$name“ sačuvana. Nalazi se u ⋯ > Sačuvane sedmice.';
  }

  @override
  String get swEmpty =>
      'Još nijedna. Kad ti se sedmica svidi: ⋯ > Sačuvaj ovu sedmicu.';

  @override
  String get swPickHint =>
      'Dodirni jednu da je staviš u ovu sedmicu. Zatim ručno promijeni šta želiš.';

  @override
  String swMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obroka',
      one: '1 obrok',
    );
    return '$_temp0';
  }

  @override
  String swApplyTitle(String name) {
    return 'Stavi „$name“';
  }

  @override
  String get swApplyHint =>
      'Ova sedmica već ima obroke. Popuniti samo praznine ili zamijeniti sve? Obroci koji se ponavljaju ostaju.';

  @override
  String get swFillEmpty => 'Samo praznine';

  @override
  String get swReplace => 'Zamijeni';

  @override
  String get swNothingToAdd => 'Nije bilo slobodnih mjesta za tu sedmicu.';

  @override
  String get phPortion => 'Koliko je pojedeno?';

  @override
  String recAutoName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'winter': 'Zimska jela',
      'summer': 'Ljetna jela',
      'spoon': 'Supe i variva',
      'beef': 'Sa junetinom',
      'chicken': 'Sa piletinom',
      'pork': 'Sa svinjetinom',
      'fish': 'Riba i plodovi mora',
      'legumes': 'Mahunarke',
      'pasta': 'Tjestenina',
      'rice': 'Jela s rižom',
      'oven': 'Iz rerne',
      'airfryer': 'Air fryer',
      'other': 'Ostalo',
    });
    return '$_temp0';
  }

  @override
  String get recAutoTag => 'Automatski';

  @override
  String get recYourBook => 'Tvoja kuharica';

  @override
  String get recViewList => 'Lista';

  @override
  String get recViewPhotos => 'Slike';

  @override
  String get recSortUsual => 'Najčešće';

  @override
  String get recFilterTitle => 'Filtriraj recepte';

  @override
  String get recFilterDone => 'Gotovo';

  @override
  String get recOrganize => 'Organizuj';

  @override
  String get recOrganizeTitle => 'Organizuj kuharicu';

  @override
  String get recOrganizeHint =>
      'Povuci da promijeniš redoslijed i sakrij ono što ne koristiš. Isto je za cijelo domaćinstvo.';

  @override
  String get recOrganizeAutoHint =>
      'Automatske sekcije aplikacija puni sama. Da sam biraš, pretvori je u svoju iz njenog menija.';

  @override
  String recSecOwnSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recepata',
      one: '1 recept',
    );
    return '$_temp0 · tvoja';
  }

  @override
  String recSecAutoSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recepata',
      one: '1 recept',
    );
    return 'Automatski · $_temp0';
  }

  @override
  String get recSecOutOfSeason => 'Automatski · van sezone';

  @override
  String recSuggestText(int count, String name) {
    return 'Imaš $count recepata za „$name“. Da ih spojimo u tvoju sekciju?';
  }

  @override
  String get recSuggestCreate => 'Napravi sekciju';

  @override
  String get recSuggestLater => 'Ne sada';

  @override
  String get recNewSection => 'Nova sekcija';

  @override
  String get recSectionNameHint => 'Bakini recepti, Variva…';

  @override
  String get recSectionName => 'Naziv sekcije';

  @override
  String get recSaveIn => 'Sačuvaj u…';

  @override
  String get recSaveInHint => 'Može biti u više njih odjednom.';

  @override
  String get recSaveInNone =>
      'Još nemaš svoje sekcije. Napravi prvu, npr. „Bakini recepti“.';

  @override
  String recAlsoAuto(String names) {
    return 'Već se pojavljuje u: $names.';
  }

  @override
  String get recDone => 'Gotovo';

  @override
  String get recSecRename => 'Preimenuj';

  @override
  String get recSecAddRecipes => 'Dodaj recepte';

  @override
  String get recSecPlan => 'Planiraj s ovima';

  @override
  String get recSecMakeOwn => 'Neka bude moja';

  @override
  String get recSecHide => 'Sakrij sekciju';

  @override
  String get recSecDelete => 'Obriši sekciju';

  @override
  String recSecDeleteConfirm(String name) {
    return 'Obrisati sekciju „$name“? Recepti ostaju.';
  }

  @override
  String recSecRemoveFrom(String name) {
    return 'Ukloni iz „$name“';
  }

  @override
  String get recSecEmpty =>
      'Još nema recepata. Dodaj ih ovdje ili iz recepta sa „Sačuvaj u…“.';

  @override
  String recPickTitle(String name) {
    return 'Dodaj u „$name“';
  }

  @override
  String recPickSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sačuvaj $count recepata',
      one: 'Sačuvaj 1 recept',
      zero: 'Sačuvaj',
    );
    return '$_temp0';
  }

  @override
  String recPlanFocusTitle(String name) {
    return 'Ponovo napraviti plan s prednošću za „$name“?';
  }

  @override
  String get recPlanFocusBody =>
      'Biraš koliko dugo, a plan uzima uglavnom ove recepte. Ostali popunjavaju praznine.';

  @override
  String get recPlanFocusGo => 'Izaberi datume';

  @override
  String planFocusOn(String name) {
    return 'S prednošću za „$name“';
  }

  @override
  String get recShowSection => 'Prikaži';

  @override
  String get recHideSection => 'Sakrij';

  @override
  String get recSecMenu => 'Opcije sekcije';

  @override
  String get ppTitle => 'Fotografija frižidera';

  @override
  String get ppMenu => 'Fotografija frižidera ili ostave';

  @override
  String get ppMenuHint => 'Provjeriš prije spremanja';

  @override
  String get ppStartTitle => 'Fotografiši frižider ili ostavu';

  @override
  String get ppStartSub =>
      'Dobiješ popis onoga što se vidi. Biraš šta, koliko i gdje.';

  @override
  String get ppLooking => 'Gledam šta ima…';

  @override
  String get ppCantRead => 'Fotografija se nije mogla pročitati';

  @override
  String get ppSaveError => 'Nije spremljeno';

  @override
  String get ppReview => 'Provjeri šta se vidi';

  @override
  String get ppReviewSub =>
      'Nešto može nedostajati ili biti pogrešno nazvano, a datumi su približni.';

  @override
  String get ppPlace => 'Fotografija je od';

  @override
  String get ppNothing => 'Nijedan proizvod nije prepoznat. Dodaj ih ručno.';

  @override
  String get ppAddRow => 'Dodaj proizvod';

  @override
  String get ppChangeZone => 'Promijeni gdje se čuva';

  @override
  String get ppChangeDate => 'Promijeni datum';

  @override
  String get ppNoDate => 'Bez datuma';

  @override
  String get ppHave => 'Već imaš';

  @override
  String get ppName => 'Proizvod';

  @override
  String get ppLess => 'Jedan manje';

  @override
  String get ppMore => 'Jedan više';

  @override
  String ppExpires(String date) {
    return 'do $date';
  }

  @override
  String ppBestBefore(String date) {
    return 'zamrznuto, do $date';
  }

  @override
  String ppSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spremi proizvode: $count',
      one: 'Spremi 1 proizvod',
    );
    return '$_temp0';
  }

  @override
  String ppAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spremljeno proizvoda: $count',
      one: '1 proizvod spremljen',
    );
    return '$_temp0';
  }

  @override
  String get bwMenu => 'Uravnotežena sedmica po mjeri';

  @override
  String get bwTitle => 'Uravnotežena sedmica';

  @override
  String get bwExplain =>
      'Pripremit ću ovu sedmicu s novim receptima za ukućane: dob, cilj, kalorije, alergije i ono što ne volite. Mahunarke, riba i jaja raspoređeni, i povrće svaki dan.\n\nZamjenjuje obroke ove sedmice (ponavljajući ostaju) i ponovo pravi listu za kupovinu. Troši 1 sedmicu po mjeri ovog mjeseca.';

  @override
  String get bwGo => 'Pripremi';

  @override
  String get bwWorking => 'Pripremam uravnoteženu sedmicu… traje do minute.';

  @override
  String bwDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obroka u tvojoj sedmici',
      one: '1 obrok u tvojoj sedmici',
    );
    return '$_temp0';
  }

  @override
  String get bwDoneHint =>
      'Ovo su novi recepti: ne pojavljuju se u Receptima dok ih ne zadržiš iz samog recepta. Ručno promijeni obrok koji želiš.';

  @override
  String get bwTrialHint =>
      'Novi recept iz tvoje uravnotežene sedmice. Zadržati?';

  @override
  String get bwKeep => 'Zadrži';

  @override
  String get bwKept => 'Sačuvano u tvojim receptima';

  @override
  String get phEditFood => 'Ispravi namirnicu';

  @override
  String get phLess => '10 g manje';

  @override
  String get phMore => '10 g više';

  @override
  String get onbMe => 'Ti';

  @override
  String onbMeNamed(String name) {
    return '$name (ti)';
  }

  @override
  String get onbMeHint => 'Dodirni da upišeš svoje ime';

  @override
  String get onbAddPerson => 'Dodaj nekoga';

  @override
  String get onbPersonName => 'Ime';

  @override
  String get onbYourName => 'Tvoje ime';

  @override
  String get onbRemovePerson => 'Ukloni';

  @override
  String get onbBornIn => 'Kada je rođen/a?';

  @override
  String ageGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Beba (do 3 godine)',
      'child': 'Dijete (3 do 12)',
      'teen': 'Tinejdžer',
      'other': 'Odrasla osoba',
    });
    return '$_temp0';
  }

  @override
  String ageGroupShort(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Beba',
      'child': 'Dijete',
      'teen': 'Tinejdžer',
      'other': 'Odrasla osoba',
    });
    return '$_temp0';
  }

  @override
  String ageMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mjeseci',
      one: '1 mjesec',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godina',
      one: '1 godina',
    );
    return '$_temp0';
  }

  @override
  String get onbYou => 'Ti';

  @override
  String get onbNewPerson => 'Još neko u kući';

  @override
  String get onbAgeTitle => 'Dob';

  @override
  String ageGroupRange(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Do 3 godine',
      'child': 'Od 3 do 12',
      'teen': 'Od 12 do 17',
      'other': '18 i više',
    });
    return '$_temp0';
  }

  @override
  String get onbCookTimeTitle => 'Radnim danima za kuhanje imate';

  @override
  String get onbAppliancesTitle => 'U kuhinji imate';

  @override
  String get onbSummaryEditHint => 'Dodirni red da ga promijeniš.';

  @override
  String get onbSumGoalsNone => 'Pomalo od svega';

  @override
  String get onbSumGoalsSub => 'Ono što želiš izbaciti iz glave';

  @override
  String get onbSumBasicKitchen => 'Ringla i lonac';

  @override
  String get onbSumFoodSub => 'Ono što se ne jede kod kuće';

  @override
  String get onbSumNoStores => 'Nije odabran supermarket';

  @override
  String get fsTitle => 'Prvi koraci';

  @override
  String get fsSubtitle => 'Taman toliko da ti aplikacija pomaže od danas.';

  @override
  String fsProgress(int done, int total) {
    return '$done od $total';
  }

  @override
  String get fsHide => 'Sakrij';

  @override
  String get fsPlan => 'Pogledaj sedmicu obroka';

  @override
  String get fsPlanSub => 'Promijeni ono što ti se ne jede.';

  @override
  String get fsList => 'Pregledaj listu za kupovinu';

  @override
  String get fsListSub => 'Pravi se iz plana. Ukloni ono što već imaš.';

  @override
  String get fsPantry => 'Pogledaj šta imaš kod kuće';

  @override
  String get fsPantrySub => 'Zapiši šta imaš da ne kupuješ dvaput.';

  @override
  String get fsInvite => 'Pozovi ukućane';

  @override
  String get fsInviteSub => 'Dijelit ćete plan, listu i zadatke.';

  @override
  String get hintComidas =>
      'Ovo je tvoja sedmica. Dodirni obrok da ga promijeniš ili vidiš recept.';

  @override
  String get hintCompra =>
      'Ono što označiš ide u korpu. Kod kuće dodirni „Spremi kod kuće“ i prelazi u Kod kuće.';

  @override
  String get hintTareas =>
      'Dodirni zadatak da ga označiš urađenim. Oni koji se ponavljaju vraćaju se sami.';

  @override
  String get hintOk => 'Razumijem';

  @override
  String get tourSkip => 'Preskoči';

  @override
  String get tourNext => 'Dalje';

  @override
  String get tourBack => 'Nazad';

  @override
  String get tourDone => 'Počni';

  @override
  String get tourHoyTitle => 'Danas';

  @override
  String get tourHoyBody =>
      'Tvoj dan na prvi pogled: šta se jede, šta treba uraditi i šta uskoro ističe.';

  @override
  String get tourComidaTitle => 'Obroci';

  @override
  String get tourComidaBody =>
      'Tvoja sedmica obroka. Dodirni obrok da ga promijeniš, vidiš recept ili kuhaš korak po korak.';

  @override
  String get tourListaTitle => 'Lista za kupovinu';

  @override
  String get tourListaBody =>
      'Sama se puni iz plana. Što označiš ide u korpu, a kad spremiš, prelazi u Kod kuće.';

  @override
  String get tourEnCasaTitle => 'Kod kuće';

  @override
  String get tourEnCasaBody =>
      'Šta imaš, po zonama, i kad ističe, da ne kupuješ dvaput.';

  @override
  String get tourTareasTitle => 'Dom';

  @override
  String get tourTareasBody =>
      'Zadaci i sve o domu: ljubimci, računi, biljke ili auto. Ono što se ponavlja vraća se samo.';

  @override
  String get tourMasTitle => 'Dugme +';

  @override
  String get tourMasBody =>
      'Zapiši bilo šta s bilo kojeg ekrana: nešto što fali, zadatak, račun ili fotografiju jela.';

  @override
  String get tourCasaTitle => 'I još, kad god želiš';

  @override
  String tourCasaBody(
    String home,
    String extras,
    String settings,
    String help,
  ) {
    return 'Ljubimci, računi, biljke ili auto uključuju se u $home > $extras. Ova tura je u $settings > $help.';
  }

  @override
  String get stTour => 'Pogledaj turu aplikacije';

  @override
  String get stTourSub => 'Brzi pregled svake kartice';

  @override
  String get pqTitle => 'Mališani';

  @override
  String get pqAgeTitle => 'Pazi u ovom uzrastu';

  @override
  String get pqDoctor =>
      'Opći vodič prema AEP i AESAN. Ako nisi siguran, pitaj pedijatra.';

  @override
  String pqRule(String rule) {
    String _temp0 = intl.Intl.selectLogic(rule, {
      'milkOnly':
          'Do 6 mjeseci samo mlijeko (majčino ili formula). Pedijatar će reći kada početi s ostalim.',
      'honey': 'Bez meda prije prve godine.',
      'saltSugar': 'Bez dodane soli i šećera do prve godine.',
      'cowMilk': 'Kravlje mlijeko još ne kao piće (do prve godine).',
      'leafy': 'Bez špinata i blitve prije prve godine.',
      'bigFish':
          'Bez sabljarke, morskog psa, plavoperajne tune i štuke do 3. godine.',
      'bigFishLimit':
          'Sabljarka, morski pas, plavoperajna tuna ili štuka: najviše 50 g sedmično do 12. godine.',
      'nuts':
          'Orašasti plodovi samo mljeveni ili kao krema, nikad cijeli, do 5. godine.',
      'other':
          'Grožđe, čeri paradajz i masline uvijek sjeći uzdužno na četvrtine.',
    });
    return '$_temp0';
  }

  @override
  String get pqFoodsTitle => 'Nove namirnice';

  @override
  String pqTriedCount(int n, int total) {
    return '$n od $total probano';
  }

  @override
  String get pqFoodsHint =>
      'Dodirni ono što je već probao i odmah vidiš šta fali.';

  @override
  String pqFoodGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'allergen': 'Alergeni',
      'veg': 'Povrće',
      'fruit': 'Voće',
      'other': 'I još',
    });
    return '$_temp0';
  }

  @override
  String get pqAllergenHint => 'Jedan po jedan, s nekoliko dana između novih.';

  @override
  String pqFood(String food) {
    String _temp0 = intl.Intl.selectLogic(food, {
      'egg': 'Jaje',
      'fish': 'Bijela riba',
      'gluten': 'Gluten (hljeb, tjestenina)',
      'dairy': 'Obični jogurt',
      'peanut': 'Krema od kikirikija',
      'nuts': 'Mljeveni orašasti plodovi',
      'soy': 'Soja',
      'sesame': 'Susam (tahini)',
      'zucchini': 'Tikvica',
      'carrot': 'Mrkva',
      'pumpkin': 'Bundeva',
      'broccoli': 'Brokula',
      'potato': 'Krompir',
      'greenBeans': 'Mahune',
      'banana': 'Banana',
      'pear': 'Kruška',
      'apple': 'Jabuka',
      'avocado': 'Avokado',
      'orange': 'Narandža',
      'strawberry': 'Jagode',
      'chicken': 'Piletina',
      'beef': 'Junetina',
      'lentils': 'Sočivo',
      'chickpeas': 'Slanutak',
      'rice': 'Riža',
      'other': 'Zob',
    });
    return '$_temp0';
  }

  @override
  String get pqBabyTitle => 'Stvari za bebu';

  @override
  String get pqBabyHint =>
      'Ono što nestane bez upozorenja. Jedan dodir i ide na listu.';

  @override
  String pqBabyItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'diapers': 'Pelene',
      'wipes': 'Vlažne maramice',
      'formula': 'Mliječna formula',
      'other': 'Krema za pelene',
    });
    return '$_temp0';
  }

  @override
  String get pqAddToList => 'Na listu';

  @override
  String get pqInList => 'Na listi';

  @override
  String pqAdded(String name) {
    return '$name dodano na listu';
  }

  @override
  String get pqOpen => 'Otvori Mališani';

  @override
  String get stDrawings => 'Crteži na svakodnevnim ekranima';

  @override
  String get stDrawingsSub =>
      'Mačka i crteži (Danas, Obroci, Kupovina, Dom). Bez njih, jednostavnije.';

  @override
  String homeDayRing(int done, int total) {
    return 'Danas urađeno $done od $total zadataka';
  }

  @override
  String get homeDayRingToday => 'danas';

  @override
  String get onbStyleTitle => 'Kako želiš da izgleda?';

  @override
  String get onbStyleDrawings => 'S crtežima';

  @override
  String get onbStyleDrawingsSub => 'Danas i kupovina, ilustrovano';

  @override
  String get onbStyleSober => 'Jednostavno';

  @override
  String get onbStyleSoberSub => 'Čisto, samo ono bitno';

  @override
  String get onbStyleHint => 'Možeš to promijeniti bilo kad u Postavkama.';

  @override
  String get dlyTitle => 'Svakodnevno';

  @override
  String get dlyTileSub =>
      'Šta praviš ili uzimate svaki dan: kefir, hljeb, kafa…';

  @override
  String get dlyEmpty =>
      'Zapiši šta praviš ili uzimate svaki dan. Aplikacija to sama prati: skida iz Kod kuće, upisuje u dnevnik i javlja u kupovini prije nego što nestane.';

  @override
  String get dlyAdd => 'Dodaj';

  @override
  String get dlyNew => 'Novo';

  @override
  String get dlyName => 'Šta je';

  @override
  String get dlyNameHint => 'Kefir, hljeb, kafa…';

  @override
  String get dlyMade => 'Ja pravim';

  @override
  String get dlyBought => 'Kupujem';

  @override
  String get dlyRecipe => 'Recept';

  @override
  String get dlyRecipeNone => 'Bez recepta';

  @override
  String get dlyRecipeHint =>
      'Kad označiš da je gotovo, troši sastojke iz Kod kuće';

  @override
  String get dlySearchRecipe => 'Traži recept';

  @override
  String get dlyEvery => 'Koliko često praviš';

  @override
  String dlyEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count dana',
      few: 'Svaka $count dana',
      one: 'Svaki dan',
    );
    return '$_temp0';
  }

  @override
  String get dlyLess => 'Manje';

  @override
  String get dlyMore => 'Više';

  @override
  String get dlyBatch => 'Koliko ispadne svaki put';

  @override
  String get dlyUnit => 'Kako brojiš';

  @override
  String get dlyPortion => 'Koliko svaka osoba uzme dnevno';

  @override
  String get dlyWho => 'Ko uzima';

  @override
  String get dlyMeal => 'Kada';

  @override
  String get dlyMe => 'Ja';

  @override
  String get dlyDiary => 'Upiši u moj dnevnik';

  @override
  String get dlyDiarySub => 'Svaki dan, u svoje vrijeme';

  @override
  String get dlyKcal => 'Po porciji';

  @override
  String get dlyActive => 'Aktivno';

  @override
  String get dlyActiveSub => 'Isključi ako napraviš pauzu na neko vrijeme';

  @override
  String get dlyPaused => 'Pauzirano';

  @override
  String dlyEach(String qty) {
    return '$qty po osobi';
  }

  @override
  String dlyPeople(int count) {
    return '$count osoba';
  }

  @override
  String dlyDeleteQ(String name) {
    return 'Obrisati $name?';
  }

  @override
  String get dlyDone => 'Gotovo';

  @override
  String get dlyDue => 'Na redu je danas';

  @override
  String get dlyMadeToday => 'Urađeno danas';

  @override
  String dlyNext(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na redu za $count dana',
      few: 'Na redu za $count dana',
      one: 'Na redu sutra',
    );
    return '$_temp0';
  }

  @override
  String dlyMadeSnack(String name) {
    return '$name: gotovo';
  }

  @override
  String dlyUsed(String list) {
    return 'Potrošeno: $list';
  }

  @override
  String dlyToFridge(String qty) {
    return '$qty u frižider';
  }

  @override
  String dlyShopFor(String name) {
    return 'Za pripremu: $name';
  }

  @override
  String get dlyShopDaily => 'Uzimate svaki dan';

  @override
  String get dlyFromRecipe => 'Pravim svaki dan';

  @override
  String get xtTile => 'Još stvari za dom';

  @override
  String get xtTileSub => 'Kućni ljubimci, računi i putovanja';

  @override
  String get xtTileAll => 'Izaberi koje rubrike se vide';

  @override
  String get xtSheetTitle => 'Šta još ima u tvom domu?';

  @override
  String get xtSheetSub =>
      'Uključi samo ono što koristiš. Isključivanje ništa ne briše.';

  @override
  String get xtPets => 'Kućni ljubimci';

  @override
  String get xtPetsSub => 'Hrana, veterinar i vakcine';

  @override
  String get xtBills => 'Računi i ugovori';

  @override
  String get xtBillsSub => 'Struja, voda, osiguranja i obnove';

  @override
  String get xtTodayLabel => 'Za dom';

  @override
  String xtTodayMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'još $count',
      one: 'još 1',
    );
    return '$_temp0';
  }

  @override
  String get xtDueToday => 'Danas';

  @override
  String get xtDueTomorrow => 'Sutra';

  @override
  String xtDueIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Za $count dana',
      few: 'Za $count dana',
      one: 'Sutra',
    );
    return '$_temp0';
  }

  @override
  String xtFoodLow(String pet) {
    return 'Hrana: $pet';
  }

  @override
  String petKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'dog': 'Pas',
      'cat': 'Mačka',
      'bird': 'Ptica',
      'fish': 'Ribe',
      'rodent': 'Glodar',
      'other': 'Drugo',
    });
    return '$_temp0';
  }

  @override
  String get petAdd => 'Dodaj ljubimca';

  @override
  String petDeleteQ(String name) {
    return 'Obrisati $name?';
  }

  @override
  String get petDeleteBody => 'Brišu se i sve stavke njege.';

  @override
  String get petEmptyTitle => 'Ko još živi u kući?';

  @override
  String get petEmptyMsg =>
      'Zapiši hranu, veterinara i vakcine. Podsjetit ćemo te kad dođe vrijeme.';

  @override
  String get petName => 'Ime';

  @override
  String get petBirth => 'Datum rođenja (opcionalno)';

  @override
  String get petFood => 'Hrana';

  @override
  String get petFoodHint => 'Granule, konzerve, pijesak…';

  @override
  String get petFoodDays => 'Koliko dana traje jedno pakovanje?';

  @override
  String petFoodRunsOut(String date) {
    return 'Nestaje otprilike $date';
  }

  @override
  String get petFoodOut => 'Uskoro nestaje';

  @override
  String get petToShopping => 'Na listu';

  @override
  String petAddedToShopping(String food) {
    return '$food dodano na listu za kupovinu';
  }

  @override
  String get petAddFood => 'Hrana';

  @override
  String get petAddVet => 'Veterinar';

  @override
  String get petVet => 'Veterinar';

  @override
  String get petVetName => 'Klinika ili veterinar';

  @override
  String get petCall => 'Pozovi';

  @override
  String get petCareAdd => 'Njega';

  @override
  String careAddFor(String name) {
    return 'Šta treba za $name?';
  }

  @override
  String get careHint => 'Unesi datume koje ti kaže veterinar.';

  @override
  String get careWhat => 'Šta je na redu';

  @override
  String get careRhythm => 'Ponavlja se';

  @override
  String get careOnce => 'Jednom';

  @override
  String get careYear => 'Svake godine';

  @override
  String careEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count mjeseci',
      few: 'Svaka $count mjeseca',
      one: 'Svaki mjesec',
    );
    return '$_temp0';
  }

  @override
  String get careNextPick => 'Kad je na redu?';

  @override
  String careNextOn(String date) {
    return 'Na redu $date';
  }

  @override
  String careDueOn(String date) {
    return 'Na redu $date';
  }

  @override
  String careOverdue(String date) {
    return 'Bilo na redu $date';
  }

  @override
  String get careDone => 'Gotovo';

  @override
  String careDoneSnack(String title, String date) {
    return '$title, gotovo. Sljedeće: $date';
  }

  @override
  String careDoneOnce(String title) {
    return '$title, gotovo';
  }

  @override
  String get careRabies => 'Vakcina protiv bjesnila';

  @override
  String get careVaccineDog => 'Polivalentna vakcina';

  @override
  String get careVaccineCat => 'Trovalentna vakcina';

  @override
  String get careDewormIn => 'Čišćenje od parazita';

  @override
  String get careDewormOut => 'Ampula ili ogrlica';

  @override
  String get careCheckup => 'Pregled kod veterinara';

  @override
  String get careGrooming => 'Šišanje i njega';

  @override
  String billKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'power': 'Struja',
      'water': 'Voda',
      'gas': 'Plin',
      'internet': 'Internet',
      'mobile': 'Mobitel',
      'home_insurance': 'Osiguranje doma',
      'car_insurance': 'Auto osiguranje',
      'health_insurance': 'Zdravstveno osiguranje',
      'life_insurance': 'Životno osiguranje',
      'rent': 'Kirija',
      'mortgage': 'Hipoteka',
      'subscription': 'Pretplata',
      'other': 'Ostalo',
    });
    return '$_temp0';
  }

  @override
  String get billOther => 'Ostalo';

  @override
  String get billChangeKind => 'Promijeni vrstu';

  @override
  String get billCompany => 'Kompanija';

  @override
  String get billAmount => 'Iznos';

  @override
  String billEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count mjeseci',
      few: 'Svaka $count mjeseca',
      one: 'Mjesečno',
    );
    return '$_temp0';
  }

  @override
  String get billYear => 'Godišnje';

  @override
  String get billRenewPick => 'Datum obnove (opcionalno)';

  @override
  String billRenews(String date) {
    return 'Obnavlja se $date';
  }

  @override
  String billRenewsSoon(String date) {
    return 'Obnavlja se $date: provjeri isplati li se i dalje';
  }

  @override
  String get billNotice => 'Podsjeti me ranije';

  @override
  String billNoticeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      few: '$count dana',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String get billPhone => 'Telefon podrške';

  @override
  String get billRef => 'Broj ugovora ili korisnika';

  @override
  String get billCopyRef => 'Kopiraj broj ugovora';

  @override
  String get billMonthly => 'Fiksno mjesečno';

  @override
  String billYearly(String amount) {
    return 'Oko $amount godišnje';
  }

  @override
  String get billEmptyTitle => 'Sve što plaćaš, pri ruci';

  @override
  String get billEmptyMsg =>
      'Zapiši svaki račun i kad se obnavlja. Podsjetit ćemo te ranije da provjeriš isplati li se ostati.';

  @override
  String billDeleteQ(String name) {
    return 'Obrisati $name?';
  }

  @override
  String remCare(String title, String pet) {
    return '$title ($pet): na redu danas';
  }

  @override
  String get remCareBody =>
      'Kad završiš, označi i podsjetit ćemo te sljedeći put.';

  @override
  String remFood(String pet) {
    return '$pet: ponestaje hrane';
  }

  @override
  String remFoodBody(String food) {
    return 'Dodaj na listu za kupovinu: $food.';
  }

  @override
  String remRenewal(String what, String date) {
    return '$what se obnavlja $date';
  }

  @override
  String get remRenewalBody =>
      'Pravo vrijeme da provjeriš isplati li se ostati ili promijeniti.';

  @override
  String get onbPetsTitle => 'Imamo kućne ljubimce';

  @override
  String get onbPetsHint => 'Podsjećamo te na hranu, veterinara i njegu.';

  @override
  String get xtTrips => 'Idemo na put';

  @override
  String get xtTripsSub => 'Pauziraj plan i pripremi kuću';

  @override
  String get awWhen => 'Kad krećete?';

  @override
  String get awEmptyTitle => 'Idete na put na nekoliko dana?';

  @override
  String get awEmptyMsg =>
      'Unesi datume: plan neće dodavati obroke tih dana, vidjet ćeš šta ističe prije povratka i imat ćeš spisak za zatvaranje kuće.';

  @override
  String awLeaveIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Krećete za $count dana',
      few: 'Krećete za $count dana',
      one: 'Krećete sutra',
    );
    return '$_temp0';
  }

  @override
  String get awLeaveTomorrow => 'Krećete sutra';

  @override
  String get awLeaveToday => 'Krećete danas';

  @override
  String awAwayUntil(String date) {
    return 'Na putu do $date';
  }

  @override
  String awRange(String from, String until, int nights) {
    return 'Od $from do $until · $nights dana';
  }

  @override
  String get awWhatChanges =>
      'Tih dana plan ne dodaje obroke i nema podsjetnika za kuhanje ni rokove trajanja.';

  @override
  String get awChangeDates => 'Promijeni datume';

  @override
  String get awCancel => 'Ne idemo ipak';

  @override
  String get awCancelQ => 'Ukloniti putovanje?';

  @override
  String get awCancelBody => 'Plan ponovo računa na te dane.';

  @override
  String get awBeforeLeaving => 'Potrošiti ili zamrznuti prije polaska';

  @override
  String get awNothingExpires => 'Ništa ne ističe prije povratka.';

  @override
  String awExpiresOn(String date) {
    return 'Ističe $date';
  }

  @override
  String get awToFreezer => 'U zamrzivač';

  @override
  String awFrozen(String name) {
    return '$name prebačeno u zamrzivač';
  }

  @override
  String get awCloseHouse => 'Za zatvaranje kuće';

  @override
  String awChecklistCount(int done, int total) {
    return 'Urađeno $done od $total';
  }

  @override
  String get awAddItem => 'Dodaj na listu';

  @override
  String get awPaused => 'Plan i podsjetnici na pauzi';

  @override
  String awChk(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'fridge': 'Potrošiti ili zamrznuti ono što ističe',
      'trash': 'Iznijeti smeće',
      'plants': 'Zaliti biljke ili zamoliti nekoga',
      'pets': 'Ko pazi na kućne ljubimce',
      'windows': 'Zatvoriti prozore i spustiti roletne',
      'plugs': 'Isključiti iz struje što ne treba',
      'heating': 'Ugasiti grijanje ili klimu',
      'water': 'Zatvoriti ventil za vodu i plin',
      'keys': 'Ostaviti ključeve osobi od povjerenja',
      'other': 'Nešto drugo',
    });
    return '$_temp0';
  }

  @override
  String get remTripTomorrow => 'Sutra krećete';

  @override
  String get remTripTomorrowBody => 'Pregledaj listu za zatvaranje kuće.';

  @override
  String get remTripBack => 'Danas se vraćate kući';

  @override
  String get remTripBackBody => 'Pogledaj šta ima kod kuće i obavi kupovinu.';

  @override
  String get xtGuests => 'Gosti';

  @override
  String get xtGuestsSub => 'Meni za sve, kupovina i zadaci';

  @override
  String get xtPlants => 'Biljke';

  @override
  String get xtPlantsSub => 'Zalijevanje i prihrana u Zadacima';

  @override
  String get xtCar => 'Auto';

  @override
  String get xtCarSub => 'Tehnički pregled, servis, gume i porez';

  @override
  String carEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count godina',
      few: 'Svake $count godine',
      one: 'Svake godine',
    );
    return '$_temp0';
  }

  @override
  String carDeleteQ(String name) {
    return 'Ukloniti $name?';
  }

  @override
  String get carDeleteBody =>
      'Brišu se i njegovi pregledi. Osiguranje ostaje u Računima.';

  @override
  String carInsuranceRenews(String date) {
    return 'Osiguranje · obnavlja se $date';
  }

  @override
  String carCareKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'itv': 'Tehnički pregled',
      'service': 'Servis',
      'tyres': 'Zamjena guma',
      'tax': 'Porez / registracija',
      'other': 'Nešto drugo',
    });
    return '$_temp0';
  }

  @override
  String get carCareOther => 'Nešto drugo';

  @override
  String get carAdd => 'Dodaj auto';

  @override
  String get carEmptyTitle => 'Da ne propustiš tehnički pregled';

  @override
  String get carEmptyMsg =>
      'Dodaj auto i podsjetit ćemo te na tehnički pregled, servis, gume i porez na vrijeme.';

  @override
  String get carName => 'Kako ga zovete';

  @override
  String get carNameHint => 'Auto, kombi, motor…';

  @override
  String get carPlate => 'Registarske tablice (opcionalno)';

  @override
  String carCareAddFor(String name) {
    return 'Obaveza za $name';
  }

  @override
  String get carItvHint =>
      'Unesi datum s naljepnice ili saobraćajne. Pravila zavise od države i starosti auta.';

  @override
  String get carCareHint =>
      'Postavi kad je na redu i koliko često. Podsjetit ćemo te tog dana i na Danas.';

  @override
  String get carAmount => 'Koliko obično košta (opcionalno)';

  @override
  String plantMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'i još $count',
      one: 'i još 1',
    );
    return '$_temp0';
  }

  @override
  String get plantAnd => 'i';

  @override
  String plantWaterTask(String names) {
    return 'Zaliti: $names';
  }

  @override
  String plantFeedTask(String names) {
    return 'Prihraniti: $names';
  }

  @override
  String plantWaterEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zalijevanje svakih $count dana',
      few: 'Zalijevanje svaka $count dana',
      one: 'Zalijevanje svaki dan',
    );
    return '$_temp0';
  }

  @override
  String plantFeedEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prihrana svakih $count dana',
      few: 'Prihrana svaka $count dana',
      one: 'Prihrana svaki dan',
    );
    return '$_temp0';
  }

  @override
  String plantEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count dana',
      few: 'Svaka $count dana',
      one: 'Svaki dan',
    );
    return '$_temp0';
  }

  @override
  String get plantAdd => 'Dodaj biljku';

  @override
  String get plantEmptyTitle => 'Da nijedna ne ostane žedna';

  @override
  String get plantEmptyMsg =>
      'Zapiši svoje biljke i koliko često se zalijevaju. Zadaci za zalijevanje i prihranu sami se pojavljuju u Zadacima.';

  @override
  String get plantTasksTitle => 'U Zadacima';

  @override
  String get plantTasksHint =>
      'Biljke koje se zalijevaju istim ritmom idu u jedan zadatak.';

  @override
  String get plantPresetHint =>
      'Izaberi vrstu biljke i postavit ćemo uobičajeno zalijevanje. Možeš ga promijeniti.';

  @override
  String plantKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'pothos': 'Potos',
      'monstera': 'Monstera',
      'ficus': 'Fikus',
      'calathea': 'Kalateja',
      'orchid': 'Orhideja',
      'snake': 'Svekrvin jezik',
      'succulent': 'Sukulent',
      'cactus': 'Kaktus',
      'herbs': 'Začinsko bilje',
      'other': 'Ostalo',
    });
    return '$_temp0';
  }

  @override
  String get plantName => 'Naziv';

  @override
  String get plantRoom => 'Gdje stoji (opcionalno)';

  @override
  String get plantRoomHint => 'Dnevni boravak, balkon…';

  @override
  String get plantWater => 'Zalijevanje';

  @override
  String get plantFeed => 'Prihrana';

  @override
  String get plantNoFeed => 'Bez prihrane';

  @override
  String get plantTaskNote =>
      'Zimi obično traže manje vode: promijeni kad god želiš.';

  @override
  String guSavedSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Meni u planu za $count osoba',
      few: 'Meni u planu za $count osobe',
      one: 'Meni u planu za 1 osobu',
    );
    return '$_temp0';
  }

  @override
  String get guToShopping => 'Dodaj šta fali u kupovinu';

  @override
  String get guNothingMissing => 'Sve već imaš kod kuće ili na listi';

  @override
  String guAddedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proizvoda dodano u kupovinu',
      few: '$count proizvoda dodana u kupovinu',
      one: '$count proizvod dodan u kupovinu',
    );
    return '$_temp0';
  }

  @override
  String guDeleteQ(String title) {
    return 'Otkazati «$title»?';
  }

  @override
  String get guDeleteBody =>
      'Uklanjaju se jela iz plana i zadaci koji još nisu urađeni.';

  @override
  String guMeal(String meal) {
    String _temp0 = intl.Intl.selectLogic(meal, {
      'breakfast': 'Doručak',
      'lunch': 'Ručak',
      'dinner': 'Večera',
      'snack': 'Užina',
      'other': 'Obrok',
    });
    return '$_temp0';
  }

  @override
  String guPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoba',
      few: '$count osobe',
      one: '$count osoba',
    );
    return '$_temp0';
  }

  @override
  String get guCancel => 'Otkaži';

  @override
  String get guNoMenu => 'Još bez menija';

  @override
  String guTasksDone(int done, int total) {
    return '$done od $total zadataka urađeno';
  }

  @override
  String get guAddMenu => 'Postavi meni';

  @override
  String get guAdd => 'Dolaze gosti';

  @override
  String get guEmptyTitle => 'Dolaze li gosti na jelo?';

  @override
  String get guEmptyMsg =>
      'Unesi kad i koliko vas je, izaberi meni i sve ćemo ubaciti u plan, s onim što fali za kupovinu i zadacima prije i poslije.';

  @override
  String get guAddDish => 'Dodaj jelo';

  @override
  String guDefaultTitle(String meal) {
    return '$meal s gostima';
  }

  @override
  String guTask(String key, String event) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Pospremiti kuću za: $event',
      'drinks': 'Kupiti piće i led za: $event',
      'table': 'Postaviti sto za: $event',
      'cook': 'Kuhati za: $event',
      'dishes': 'Raspremiti i oprati suđe poslije: $event',
      'leftovers': 'Spremiti ostatke poslije: $event',
      'other': '$event',
    });
    return '$_temp0';
  }

  @override
  String guTaskChip(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Očistiti dan ranije',
      'drinks': 'Piće i led',
      'table': 'Postaviti sto',
      'cook': 'Kuhati',
      'dishes': 'Raspremiti i oprati',
      'leftovers': 'Spremiti ostatke',
      'other': 'Drugo',
    });
    return '$_temp0';
  }

  @override
  String get guTitle => 'Šta je';

  @override
  String get guTitleHint => 'Večera s rodbinom, rođendan…';

  @override
  String get guHowMany => 'Koliko vas je';

  @override
  String get guHowManyHint => 'Uključujući ukućane';

  @override
  String get guLess => 'Jedan manje';

  @override
  String get guMore => 'Jedan više';

  @override
  String get guMenu => 'Meni';

  @override
  String guMenuHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ide u plan za taj dan za $count osoba.',
      few: 'Ide u plan za taj dan za $count osobe.',
      one: 'Ide u plan za taj dan za $count osobu.',
    );
    return '$_temp0';
  }

  @override
  String get guTasks => 'Zadaci';

  @override
  String get guTasksHint =>
      'Upisuju se u Zadacima na odgovarajući dan: dan ranije, taj dan ili dan poslije.';

  @override
  String xtGuestsDue(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoba',
      few: '$count osobe',
      one: '$count osoba',
    );
    return '$title · $_temp0';
  }

  @override
  String get remCarBody =>
      'Označi kao urađeno u Auto i podsjetit ćemo te sljedeći put.';

  @override
  String remCarSoon(String title, String car) {
    return 'Za sedmicu: $title ($car)';
  }

  @override
  String get remCarSoonBody => 'Pravo vrijeme da zakažeš termin.';

  @override
  String remGuests(String title) {
    return 'Sutra: $title';
  }

  @override
  String remGuestsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Za $count osoba. Provjeri meni, kupovinu i zadatke.',
      few: 'Za $count osobe. Provjeri meni, kupovinu i zadatke.',
      one: 'Za $count osobu. Provjeri meni, kupovinu i zadatke.',
    );
    return '$_temp0';
  }

  @override
  String get medTitle => 'Kućna apoteka';

  @override
  String get medExtraSub =>
      'Lijekovi, rokovi trajanja i podsjetnici za uzimanje';

  @override
  String get medZoneSub => 'Lijekovi i flasteri';

  @override
  String get medNoDateHint =>
      'Zapiši datum s kutije i javit će ti prije nego što istekne';

  @override
  String medRemoved(String name) {
    return '$name uklonjeno iz kućne apoteke';
  }

  @override
  String medLeft(String n) {
    return 'Preostalo: $n';
  }

  @override
  String get medNoneLeft => 'Nema više';

  @override
  String medRunningLow(String name) {
    return 'Pri kraju: $name';
  }

  @override
  String medAddedToShopping(String name) {
    return '$name, na listi (Apoteka)';
  }

  @override
  String get medReminderOn => 'Podsjetnik sačuvan. Samo ga ti vidiš';

  @override
  String get medReminderOff => 'Podsjetnik uklonjen';

  @override
  String medExpired(String month) {
    return 'Isteklo $month';
  }

  @override
  String medExpires(String month) {
    return 'Ističe $month';
  }

  @override
  String get medNoDate => 'Bez datuma';

  @override
  String medReminderTip(String times) {
    return 'Podsjetnik u $times';
  }

  @override
  String get medActions => 'Opcije';

  @override
  String get medTakeOne => 'Potroši 1';

  @override
  String get medRemind => 'Podsjetnik za uzimanje';

  @override
  String get medRemindEdit => 'Promijeni podsjetnik';

  @override
  String get medAdd => 'Dodaj lijek';

  @override
  String get medEmptyTitle => 'Kućna apoteka pri ruci';

  @override
  String get medEmptyMsg =>
      'Zapiši šta imaš kod kuće i javit će ti prije nego što istekne ili nestane.';

  @override
  String get medAll => 'Sve';

  @override
  String get medForAll => 'Za sve';

  @override
  String get medExpiredNote =>
      'Lijekove kojima je istekao rok odnesi u apoteku: tamo ih preuzimaju.';

  @override
  String get medNoAdvice =>
      'Aplikacija ne daje medicinske savjete. Prati upute svog ljekara ili farmaceuta.';

  @override
  String medCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lijekova',
      few: '$count lijeka',
      one: '$count lijek',
    );
    return '$_temp0';
  }

  @override
  String medCountExpired(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count isteklo',
      few: '$count istekla',
      one: '$count istekao',
    );
    return '$_temp0';
  }

  @override
  String medCountSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uskoro ističe',
      few: '$count uskoro ističu',
      one: '$count uskoro ističe',
    );
    return '$_temp0';
  }

  @override
  String medCountLow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pri kraju',
      few: '$count pri kraju',
      one: '$count pri kraju',
    );
    return '$_temp0';
  }

  @override
  String get medAllGood => 'Sve u roku';

  @override
  String get medName => 'Naziv';

  @override
  String medForm(String form) {
    String _temp0 = intl.Intl.selectLogic(form, {
      'pills': 'Tablete',
      'syrup': 'Sirup',
      'sachets': 'Kesice',
      'drops': 'Kapi',
      'cream': 'Krema',
      'spray': 'Sprej',
      'inhaler': 'Inhalator',
      'firstaid': 'Prva pomoć',
      'other': 'Ostalo',
    });
    return '$_temp0';
  }

  @override
  String get medPickExpiry => 'Rok trajanja';

  @override
  String get medFor => 'Za koga';

  @override
  String get medHowMany => 'Koliko je ostalo';

  @override
  String get medUnitsLeft => 'Preostalo';

  @override
  String get medPackUnits => 'U kutiji ima';

  @override
  String get medLowAt => 'Upozori kad ostane';

  @override
  String get medNotes => 'Bilješke';

  @override
  String get medExpiryTitle => 'Ističe';

  @override
  String get medExpiryHint => 'Na kutiji piše kao EXP ili Rok upotrebe';

  @override
  String get medRemindTitle => 'Podsjetnik za uzimanje';

  @override
  String get medRemindPrivate => 'Samo ga ti vidiš';

  @override
  String get medRemindTimes => 'U koliko sati';

  @override
  String get medRemindAddTime => 'Dodaj vrijeme';

  @override
  String get medDose => 'Šta uzimaš (opcionalno)';

  @override
  String get medRemindNoEnd => 'Bez datuma završetka';

  @override
  String medRemindUntil(String date) {
    return 'Do $date';
  }

  @override
  String get medRemindRemove => 'Ukloni podsjetnik';

  @override
  String medNotifTitle(String name) {
    return 'Vrijeme za: $name';
  }

  @override
  String get medNotifBody => 'Tvoj podsjetnik za uzimanje';

  @override
  String medToCabinet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stvari iz apoteke u kućnu apoteku',
      few: '$count stvari iz apoteke u kućnu apoteku',
      one: '$count stvar iz apoteke u kućnu apoteku',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoCamera => 'Fotografija kutije';

  @override
  String get medPhotoCameraSub => 'Čita naziv, količinu i rok trajanja';

  @override
  String get medPhotoGallery => 'Izaberi sliku';

  @override
  String get medWriteIt => 'Upiši ručno';

  @override
  String get medPhotoNone => 'Na slici se ne prepoznaje nijedan lijek';

  @override
  String get medPhotoReading => 'Čitam kutiju…';

  @override
  String medPhotoSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spremljeno u kućnu apoteku',
      few: '$count spremljena u kućnu apoteku',
      one: '$count spremljen u kućnu apoteku',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoReview => 'Provjeri šta je pročitano';

  @override
  String get medPhotoReviewSub => 'Dodirni da ispraviš prije spremanja.';

  @override
  String medPhotoSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spremi $count',
      one: 'Spremi 1',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoAdds => 'Već ga imaš: dodaje se';

  @override
  String medPhotoBox(String n) {
    return 'Sadrži $n';
  }

  @override
  String get medPhotoNoDate => 'Bez datuma: provjeri na kutiji';

  @override
  String get homeNumbersTitle => 'Tvoji brojevi';

  @override
  String get homeNumbersSub => 'Sedmica doma, kalorije i potrošnja';

  @override
  String get shopSyncPlan => 'Ažuriraj prema planu';

  @override
  String get casaAddMore => 'Dodaj još';

  @override
  String get casaYourHome => 'Tvoj dom';

  @override
  String get casaToDo => 'Za uraditi';

  @override
  String get planChipAi => 'Uz AI';

  @override
  String get planChipMonth => 'Mjesec';

  @override
  String get planChipSaved => 'Moje sedmice';

  @override
  String get frzTitle => 'Moj zamrzivač';

  @override
  String frzReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porcija spremno',
      one: '1 porcija spremna',
    );
    return '$_temp0';
  }

  @override
  String frzLegendDishes(int count) {
    return '$count u jelima';
  }

  @override
  String frzLegendKits(int count) {
    return '$count u kesama';
  }

  @override
  String frzLegendCombos(int count) {
    return '$count za složiti';
  }

  @override
  String get frzEmptyTitle => 'Zamrzivač radi za tebe';

  @override
  String get frzEmptyMsg =>
      'Čuvaj gotova jela, marinirano meso spremno za tavu i sjeckane sastojke poput luka na jednom mjestu.';

  @override
  String get frzSessionTitle => 'Sesija pripreme';

  @override
  String get frzSessionHint => 'Složena prema tvom vremenu i onome što fali';

  @override
  String get frzWeek => 'Ove sedmice vadiš';

  @override
  String get frzThawNight => 'U frižider večer prije';

  @override
  String get frzCombos => 'Složi obrok';

  @override
  String get frzCombosHint => 's onim što imaš';

  @override
  String frzComboCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dovoljno za $count obroka',
      one: 'Dovoljno za 1 obrok',
    );
    return '$_temp0';
  }

  @override
  String get frzComboOwn => 'Složi drugi';

  @override
  String get frzUseSoon => 'Potroši prvo';

  @override
  String frzSince(String date) {
    return 'Od $date';
  }

  @override
  String get frzToPlan => 'U plan';

  @override
  String get frzDishes => 'Gotova jela';

  @override
  String get frzKits => 'Kese za kuhanje';

  @override
  String get frzPieces => 'Za kombinovanje';

  @override
  String frzRole(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'kit': 'Kesa za kuhanje',
      'wrapped': 'Umotano, jedno po jedno',
      'base': 'Prilog',
      'protein': 'Protein',
      'sauce': 'Sos',
      'veg': 'Povrće',
      'chopped': 'Sjeckano povrće',
      'other': 'Gotovo jelo',
    });
    return '$_temp0';
  }

  @override
  String frzBags(int bags, int portions) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags kese',
      one: '1 kesa',
    );
    return '$_temp0 · $portions porcija';
  }

  @override
  String frzPortions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porcija',
      one: '1 porcija',
    );
    return '$_temp0';
  }

  @override
  String frzOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I još $count kupljenih proizvoda, u Kod kuće',
      one: 'I još 1 kupljen proizvod, u Kod kuće',
    );
    return '$_temp0';
  }

  @override
  String frzEntrySub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porcija spremno',
      one: '1 porcija spremna',
      zero: 'Jela, marinade i sastojci',
    );
    return '$_temp0';
  }

  @override
  String get frzComboSub => 'Izaberi po jedno. Sve je iz tvog zamrzivača.';

  @override
  String get frzComboNone => 'Bez';

  @override
  String get frzComboNeed =>
      'Za obrok ti treba prilog (riža, tjestenina) i protein u zamrzivaču.';

  @override
  String get frzComboNow => 'Za sada';

  @override
  String get frzComboFridge => 'U frižider za sutra';

  @override
  String get frzComboDoneNow => 'Gotovo: skinuto iz zamrzivača';

  @override
  String get frzComboDoneFridge => 'Obrok u frižideru za sutra';

  @override
  String frzComboFacts(int kcal, int protein) {
    return '$kcal kcal · $protein g proteina';
  }

  @override
  String get frzComboMicro => 'Oko 5 min u mikrovalnoj';

  @override
  String get frzAnd => 'i';

  @override
  String frzSessionSub(int minutes) {
    return 'Oko $minutes min';
  }

  @override
  String frzSessionSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obroka riješeno za sedmicu',
      one: '1 obrok riješen za sedmicu',
    );
    return '$_temp0';
  }

  @override
  String frzBestDay(String day) {
    return 'Najbolje $day: tvoj najslobodniji dan';
  }

  @override
  String get frzTime30 => '30 min';

  @override
  String get frzTime60 => '1 sat';

  @override
  String get frzTime120 => '2 sata';

  @override
  String get frzProcessor => 'Imam multipraktik';

  @override
  String get frzOut => 'Šta dobiješ';

  @override
  String get frzOrder => 'Ovim redom';

  @override
  String frzStepCook(String title, int minutes) {
    return 'Stavi da se kuha: $title ($minutes min)';
  }

  @override
  String frzStepChop(String list) {
    return 'Sjeckaj sve odjednom: $list';
  }

  @override
  String frzStepChopProc(String list) {
    return 'Sameljaj sve odjednom u multipraktiku: $list';
  }

  @override
  String frzStepFill(String title, int bags) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: 'Napuni $bags kese',
      one: 'Napuni 1 kesu',
    );
    return '$_temp0: $title';
  }

  @override
  String get frzStepCool =>
      'Ostavi kuhano da se ohladi, najviše 1 sat vani, i podijeli na porcije';

  @override
  String get frzStepLabel =>
      'Spljošti kese i u zamrzivač: aplikacija bilježi datume';

  @override
  String get frzNew => 'Novo';

  @override
  String frzShopping(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na listu ($count)',
      one: 'Na listu (1)',
      zero: 'Imaš sve',
    );
    return '$_temp0';
  }

  @override
  String frzShoppingDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stvari na listi',
      one: '1 stvar na listi',
    );
    return '$_temp0';
  }

  @override
  String get frzDone => 'Gotovo, u zamrzivač';

  @override
  String frzDoneMsg(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novih stvari u zamrzivaču',
      one: '1 nova stvar u zamrzivaču',
    );
    return '$_temp0';
  }

  @override
  String get frzSessionEmpty => 'U tom vremenu ništa ne stane. Probaj s više.';

  @override
  String frzOutKit(int bags, int per) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags kese',
      one: '1 kesa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      per,
      locale: localeName,
      other: '$per porcije po kesi',
      one: '1 porcija po kesi',
    );
    return '$_temp0 · $_temp1 · kuha se drugi dan';
  }

  @override
  String get frzRemove => 'Ukloni';

  @override
  String get frzFill => 'Napuni kese';

  @override
  String frzNoCookTime(int minutes) {
    return '$minutes min · bez kuhanja';
  }

  @override
  String get frzLater => 'Na dan kuhanja';

  @override
  String get frzToday => 'Danas';

  @override
  String frzCookMinutes(int minutes) {
    return '$minutes min kuhanja';
  }

  @override
  String get frzPrepare => 'Pripremi i zamrzni';

  @override
  String get frzPrepareTitle => 'Koliko porcija ide u zamrzivač?';

  @override
  String frzBagSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kese od $count porcije',
      one: 'Kese od 1 porcije',
    );
    return '$_temp0';
  }

  @override
  String get frzPrepared => 'Zamrznuto. Nađi u Moj zamrzivač.';

  @override
  String get frzEditorLabel => 'Za zamrzivač';

  @override
  String get frzEditorHint =>
      'Kesa se puni sirova i kuha drugi dan; dio se kombinuje u obroke.';

  @override
  String get frzEditorNone => 'Ne';

  @override
  String get frzRecipesSection => 'Za zamrzivač';

  @override
  String get frzPieceHint => 'Dijeli se na porcije za obroke';

  @override
  String get frzRestock => 'Zamrzivač se prazni';

  @override
  String get frzActionPlan => 'Stavi u plan';

  @override
  String get frzActionRecipe => 'Pogledaj recept';

  @override
  String get frzWrapped => 'Umotano, jedno po jedno';

  @override
  String get frzNoThaw => 'U rernu ili mikrovalnoj, bez odmrzavanja';

  @override
  String frzStepWrap(String title, int count) {
    return 'Umotaj jedno po jedno u foliju: $title ($count)';
  }

  @override
  String get frzWrappedHint => 'Jedno po osobi; grije se bez odmrzavanja';

  @override
  String frzUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komada',
      one: '1 komad',
    );
    return '$_temp0';
  }

  @override
  String get frzGroupReady => 'Gotova jela';

  @override
  String get frzGroupReadyHint => 'Podgrij i jedi';

  @override
  String get frzGroupSemi => 'Spremno za kuhanje';

  @override
  String get frzGroupSemiHint => 'Marinade i sirove kese';

  @override
  String get frzGroupIng => 'Sastojci i baze';

  @override
  String get frzGroupIngHint => 'Sjeckani luk, baza, sosevi i prilozi';

  @override
  String get frzFilterAll => 'Sve';

  @override
  String get frzOthersTitle => 'Ostalo u zamrzivaču';

  @override
  String get frzOthersHint => 'Iz Kod kuće · dodirni za razvrstavanje';

  @override
  String get frzAdd => 'Dodaj';

  @override
  String get frzAddTitle => 'Dodaj u zamrzivač';

  @override
  String get frzAddNameHint => 'Npr. Grah, marinirana piletina, sjeckani luk…';

  @override
  String get frzAddSave => 'Sačuvaj u zamrzivač';

  @override
  String get frzAddSaved => 'Sačuvano u Moj zamrzivač';

  @override
  String get frzActionUse => 'Iskoristi 1';

  @override
  String get frzActionUsed => 'Skinuto iz zamrzivača';

  @override
  String get frzActionAddOne => 'Dodaj još 1';

  @override
  String get frzActionMove => 'Vrsta u zamrzivaču';

  @override
  String get frzActionDelete => 'Ukloni iz zamrzivača';

  @override
  String get frzIdeasTitle => 'Ideje za pripremu';

  @override
  String get frzPickMore => 'Dodaj drugu ideju';

  @override
  String get frzPickerTitle => 'Izaberi šta pripremaš';

  @override
  String get frzPreviewIngredients => 'Sastojci';

  @override
  String get frzPreviewSteps => 'Kako pripremiti';

  @override
  String get frzPreviewRecipeNote =>
      'Kad sačuvaš u zamrzivač, bit će dodano i u tvoje recepte.';

  @override
  String get frzShoppingSheetTitle => 'Sastojci koji fale';

  @override
  String frzShoppingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodaj $count na kupovinu',
      one: 'Dodaj 1 na kupovinu',
    );
    return '$_temp0';
  }

  @override
  String get adTitle => 'Prilagodi recept';

  @override
  String get adEntryHint => 'Zamijeni sastojke, prehranu ili ljutinu';

  @override
  String adEntryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fali ti $count: zamijeni onim što imaš',
      few: 'Fale ti $count: zamijeni onim što imaš',
      one: 'Fali ti $count: zamijeni onim što imaš',
    );
    return '$_temp0';
  }

  @override
  String get adMissingTitle => 'Nemam';

  @override
  String get adMissingHint => 'Zamijenit ću ga nečim što imaš kod kuće.';

  @override
  String get adGoalsTitle => 'Neka bude';

  @override
  String adGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'vegetarian': 'Vegetarijanski',
      'vegan': 'Veganski',
      'glutenFree': 'Bez glutena',
      'lactoseFree': 'Bez laktoze',
      'lighter': 'Laganiji',
      'moreProtein': 'Više proteina',
      'lessSpicy': 'Manje ljuto',
      'quicker': 'Brži',
      'kids': 'Za mališane',
      'cheaper': 'Jeftiniji',
      'other': 'Drugo',
    });
    return '$_temp0';
  }

  @override
  String get adNote => 'Još nešto (opcionalno)';

  @override
  String get adGo => 'Prilagodi';

  @override
  String get adCost => 'Troši 1 korištenje ovog mjeseca.';

  @override
  String get adWorking => 'Prilagođavam recept…';

  @override
  String get adResultTitle => 'Ovako izgleda';

  @override
  String get adIngredients => 'Vidi sve sastojke';

  @override
  String get adSaveNew => 'Sačuvaj kao novi recept';

  @override
  String get adReplace => 'Zamijeni ovaj recept';

  @override
  String get adReplaceTitle => 'Zamijeniti recept?';

  @override
  String get adReplaceBody =>
      'Sadašnja verzija se gubi. Da sačuvaš obje, spremi ga kao novi recept.';

  @override
  String get adSavedNew => 'Sačuvano kao novi recept';

  @override
  String get adReplaced => 'Recept promijenjen';

  @override
  String get ptTitle => 'Spremne sedmice';

  @override
  String get ptHint =>
      'Novi recepti za ukućane. Mijenja obroke ove sedmice (ponavljajući ostaju) i ponovo pravi listu za kupovinu. Troši 1 korištenje ovog mjeseca.';

  @override
  String ptName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Uravnotežena',
      'cheap': 'Povoljna',
      'quick': 'Brza',
      'protein': 'Bogata proteinima',
      'veggie': 'Vegetarijanska',
      'light': 'Lagana',
      'noOven': 'Bez rerne',
      'lunchbox': 'Za ponijeti',
      'kids': 'Za mališane',
      'pantry': 'Od onog kod kuće',
      'other': 'Sedmica',
    });
    return '$_temp0';
  }

  @override
  String ptBlurb(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Mahunarke, riba i povrće lijepo raspoređeni',
      'cheap': 'Sezonski i bez bacanja viška',
      'quick': 'Sve gotovo za 30 minuta ili manje',
      'protein': '30 g ili više po obroku',
      'veggie': 'Bez mesa i ribe',
      'light': 'Manje kalorija i lagane večere',
      'noOven': 'Tava, lonac ili mikrovalna',
      'lunchbox': 'Jela koja dobro podnose nošenje',
      'kids': 'Jela koja djeca vole',
      'pantry': 'Potroši ono što imaš i kupi malo',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String ptWorking(String name) {
    return 'Pripremam sedmicu «$name»… traje do minut.';
  }

  @override
  String roomName(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Kuhinja',
      'bathroom': 'Kupatilo',
      'bedroom': 'Spavaća soba',
      'living': 'Dnevni boravak',
      'laundry': 'Vešeraj',
      'outside': 'Terasa i dvorište',
      'other': 'Cijela kuća',
    });
    return '$_temp0';
  }

  @override
  String get roomSection => 'Po prostorijama';

  @override
  String get roomOther => 'Druga prostorija';

  @override
  String get roomPick => 'Koja prostorija?';

  @override
  String roomDueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count za danas',
      one: '1 za danas',
    );
    return '$_temp0';
  }

  @override
  String roomDoneOf(int done, int total) {
    return '$done od $total danas';
  }

  @override
  String get roomUpToDate => 'Sve sređeno';

  @override
  String roomOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kasni',
      few: '$count kasne',
      one: '$count kasni',
    );
    return '$_temp0';
  }

  @override
  String get roomTasks => 'Zadaci';

  @override
  String get roomNoTasks => 'Ovdje još nema zadataka.';

  @override
  String get roomNewTask => 'Novi zadatak ovdje';

  @override
  String repasoTitle(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Sređivanje kuhinje',
      'bathroom': 'Sređivanje kupatila',
      'bedroom': 'Sređivanje spavaće sobe',
      'living': 'Sređivanje dnevnog boravka',
      'laundry': 'Sređivanje vešeraja',
      'outside': 'Sređivanje terase',
      'other': 'Sređivanje kuće',
    });
    return '$_temp0';
  }

  @override
  String repasoSteps(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen':
          'Pospremiti radnu ploču: suđe u mašinu, sve na svoje mjesto|Obrisati šporet|Prebrisati radnu ploču i sto|Isprazniti i posušiti sudoper|Iznijeti smeće ako je puno|Pomesti pod',
      'bathroom':
          'Prozračiti|Pospremiti: peškire na mjesto, veš u korpu|Umivaonik i česma|Ogledalo|WC šolja|Tuš ili kada: pokupiti vodu brisačem|Pomesti i oprati pod',
      'bedroom':
          'Otvoriti zavjese i prozračiti|Namjestiti krevet|Noćni ormarići: čaše u kuhinju, papiri u smeće, prebrisati površinu|Složiti odjeću: prljavu u korpu|Komoda: raščistiti i prebrisati|Obrisati prašinu',
      'living':
          'Prozračiti|Pospremiti: sve na svoje mjesto|Jastuci i deke na mjesto|Sto: raščistiti i prebrisati|Obrisati prašinu|Usisati',
      'laundry':
          'Uključiti ili prostrijeti veš|Složiti i spremiti suhi veš|Očistiti filter sušilice|Srediti sredstva za pranje',
      'outside': 'Pospremiti|Zaliti biljke|Obrisati sto i stolice|Pomesti',
      'other': 'Prozračiti|Pospremiti|Obrisati prašinu|Usisati',
    });
    return '$_temp0';
  }

  @override
  String repasoInfo(int steps, int minutes) {
    return '$steps koraka · oko $minutes min';
  }

  @override
  String get repasoStart => 'Počni sređivanje';

  @override
  String get repasoAdd => 'Dodaj sređivanje';

  @override
  String get repasoAddHint =>
      'Kratka lista da prostorija bude uredna za par minuta. Možeš mijenjati korake.';

  @override
  String repasoAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sređeno prije $days dana',
      few: 'Sređeno prije $days dana',
      one: 'Sređeno jučer',
      zero: 'Sređeno danas',
    );
    return '$_temp0';
  }

  @override
  String get repasoNever => 'Još nije sređeno';

  @override
  String repasoLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ostalo $count',
      few: 'Ostala $count',
      one: 'Ostao 1',
      zero: 'Sve gotovo',
    );
    return '$_temp0';
  }

  @override
  String get repasoFinish => 'Završi sređivanje';

  @override
  String get repasoFinishEarly => 'Završi i ako je nešto ostalo';

  @override
  String get tskWhere => 'Gdje?';

  @override
  String get tskSteps => 'Koraci sređivanja';

  @override
  String get tskStepsHint =>
      'Jedan po redu. «Noćni ormarić: čaše u kuhinju» dodaje detalj.';

  @override
  String tskStepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count koraka',
      few: '$count koraka',
      one: '$count korak',
    );
    return '$_temp0';
  }

  @override
  String get hiDocuments => 'Dokumenti';

  @override
  String get hiFieldDocument => 'Dokument';

  @override
  String get hiFieldLocation => 'Gdje je original';

  @override
  String get hiFieldBackup => 'Gdje je kopija';

  @override
  String get hiFieldExpiry => 'Datum isteka';

  @override
  String hiExpires(String date) {
    return 'Ističe $date';
  }

  @override
  String hiExpired(String date) {
    return 'Istekao $date';
  }

  @override
  String hiCopyAt(String where) {
    return 'Kopija: $where';
  }

  @override
  String hiDocGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'identity': 'Lični dokumenti',
      'health': 'Zdravstvo',
      'money': 'Novac i osiguranja',
      'home': 'Kuća i auto',
      'other': 'Ostalo',
    });
    return '$_temp0';
  }

  @override
  String hiDocPreset(String doc) {
    String _temp0 = intl.Intl.selectLogic(doc, {
      'dni': 'Lična karta',
      'passport': 'Pasoš',
      'license': 'Vozačka dozvola',
      'health': 'Zdravstvena knjižica',
      'family': 'Vjenčani i rodni listovi',
      'deeds': 'Vlasnički list',
      'car': 'Saobraćajna dozvola',
      'other': 'Dokument',
    });
    return '$_temp0';
  }

  @override
  String docDueText(String title) {
    return '$title ističe';
  }

  @override
  String remDoc(String title, String date) {
    return '$title ističe $date';
  }

  @override
  String get remDocBody => 'Zakaži produženje na vrijeme.';

  @override
  String kidSnackProduct(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'bocadillo': 'Pecivo za sendvič',
      'sandwich': 'Tost hljeb',
      'fruta': 'Voće',
      'yogur': 'Tečni jogurt',
      'galletas': 'Keks',
      'york': 'Kuhana šunka',
      'pavo': 'Pureća prsa',
      'queso': 'Sir u listićima',
      'serrano': 'Pršut',
      'tortilla': 'Jaja',
      'other': 'Suha kobasica',
    });
    return '$_temp0';
  }

  @override
  String kidSnackItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'bocadillo': 'Sendvič u pecivu',
      'sandwich': 'Tost sendvič',
      'fruta': 'Voće',
      'yogur': 'Jogurt',
      'other': 'Keks',
    });
    return '$_temp0';
  }

  @override
  String kidFilling(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Kuhana šunka',
      'pavo': 'Puretina',
      'queso': 'Sir',
      'serrano': 'Pršut',
      'tortilla': 'Omlet',
      'other': 'Suha kobasica',
    });
    return '$_temp0';
  }

  @override
  String kidSandwichItem(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Sendviči sa šunkom',
      'pavo': 'Sendviči s puretinom',
      'queso': 'Sendviči sa sirom',
      'serrano': 'Sendviči s pršutom',
      'tortilla': 'Sendviči s omletom',
      'chorizo': 'Sendviči sa suhom kobasicom',
      'other': 'Sendviči',
    });
    return '$_temp0';
  }

  @override
  String get kidSchoolTitle => 'Školski ručak';

  @override
  String kidHolidaysUntil(String date) {
    return 'Na raspustu do $date';
  }

  @override
  String get kidHolidaysHint =>
      'Bez školskog ručka, užine i aktivnosti do tog dana.';

  @override
  String get kidHolidaysEnd => 'Škola je počela';

  @override
  String get kidSnackTitle => 'Užina za školu';

  @override
  String get kidSnackDays => 'Koji dani';

  @override
  String get kidSnackWhat => 'Šta nosi';

  @override
  String get kidSnackFillings => 'Punjenje';

  @override
  String kidFrozenCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zamrznutih sendviča',
      few: '$n zamrznuta sendviča',
      one: '$n zamrznuti sendvič',
      zero: 'Nema zamrznutih sendviča',
    );
    return '$_temp0';
  }

  @override
  String get kidFrozenAdd => 'Dodaj';

  @override
  String get kidFrozenHow =>
      'Zamotaj ih jedan po jedan, bez zelene salate, paradajza i majoneze. Traju mjesec dana. Izvadi jedan ujutro i do odmora je spreman.';

  @override
  String get kidFrozenSave => 'Spremi u zamrzivač';

  @override
  String kidFrozenSaved(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sendviča u zamrzivaču',
      few: '$n sendviča u zamrzivaču',
      one: '$n sendvič u zamrzivaču',
    );
    return '$_temp0';
  }

  @override
  String get kidHowMany => 'Koliko';

  @override
  String get kidActivitiesTitle => 'Vannastavne aktivnosti';

  @override
  String get kidActivitiesEmpty =>
      'Pojavljuju se na Danas kad dođe taj dan, s onim što treba ponijeti.';

  @override
  String get kidActivityAdd => 'Dodaj aktivnost';

  @override
  String get kidActivityName => 'Šta je';

  @override
  String get kidActivityDays => 'Koji dani';

  @override
  String get kidActivityTime => 'U koliko sati';

  @override
  String get kidActivityNoTime => 'Bez vremena';

  @override
  String get kidActivityBring => 'Šta treba ponijeti (opcionalno)';

  @override
  String kidActivityDelete(String name) {
    return 'Obrisati $name?';
  }

  @override
  String kidActivitySuggest(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'natacion': 'Plivanje',
      'futbol': 'Fudbal',
      'ingles': 'Engleski',
      'musica': 'Muzika',
      'baile': 'Ples',
      'other': 'Džudo',
    });
    return '$_temp0';
  }

  @override
  String kidActivityLine(String name, String kid, String time) {
    return '$name ($kid) u $time';
  }

  @override
  String kidActivityLineNoTime(String name, String kid) {
    return 'Danas: $name ($kid)';
  }

  @override
  String kidActivityBringLine(String what) {
    return 'Ponijeti: $what';
  }

  @override
  String kidSandwichToday(String names) {
    return 'Izvadi sendvič iz zamrzivača ($names)';
  }

  @override
  String kidSandwichTomorrow(String names) {
    return 'Sutra: sendvič iz zamrzivača ($names)';
  }

  @override
  String get kidSandwichTaken => 'Izvađeno iz zamrzivača';

  @override
  String kidSnackToday(String names, String what) {
    return 'Užina ($names): $what';
  }

  @override
  String get kidPlanSnack => 'Užina za školu';

  @override
  String kidPlanCanteen(String names) {
    return 'Školski ručak: $names';
  }

  @override
  String remSandwich(String names) {
    return 'Izvadi sendvič ($names)';
  }

  @override
  String get remSandwichBody =>
      'Iz zamrzivača u ruksak: bit će spreman do odmora.';

  @override
  String remActivityBody(String what) {
    return 'Ne zaboravi: $what';
  }

  @override
  String kidSnackWith(String item, String filling) {
    return '$item ($filling)';
  }

  @override
  String get kidOther => 'Drugo…';

  @override
  String get kidOtherSnack => 'Šta još nosi?';

  @override
  String get kidOtherFilling => 'Drugo punjenje';

  @override
  String kidSandwichCustom(String filling) {
    return 'Sendviči ($filling)';
  }

  @override
  String get kidFrozenSheetTitle => 'Zamrznuti sendviči';

  @override
  String get kidWeekTitle => 'Sedmični raspored';

  @override
  String get kidWeekHint => 'Dodirni dan da ga promijeniš';

  @override
  String get kidAtHome => 'Kod kuće';

  @override
  String get kidSnackShort => 'Užina';

  @override
  String get kidSnackNone => 'Ne nosi užinu';

  @override
  String get kidTapToSet => 'Dodirni da izabereš';

  @override
  String get kidSnackStop => 'Ne nosi ništa';

  @override
  String get kidHolidaysTitle => 'Raspust';

  @override
  String get kidSchoolOn => 'Ima škole';

  @override
  String get kidHolidaysTap => 'Dodirni ako je na raspustu';

  @override
  String shopCartCount(int count) {
    return '$count u korpi';
  }

  @override
  String get shopCompareShort => 'Uporedi';

  @override
  String get tskStartTypical => 'Počni s uobičajenim';

  @override
  String get savedSharesTitle => 'Sačuvani recepti';

  @override
  String get savedSharesHint =>
      'Sačuvani su preko Dijeli bez napuštanja aplikacije. Uvezi ih kad želiš.';

  @override
  String get savedSharesLater => 'Kasnije';

  @override
  String get kidCanteenAsk => 'Da li jede u školskoj kantini radnim danima?';

  @override
  String get kidCanteenWeekdays => 'Da, od ponedjeljka do petka';

  @override
  String get kidCanteenNever => 'Ne, kod kuće';

  @override
  String get shopRangeTitle => 'Za koliko dana?';

  @override
  String get shopRangeHint =>
      'Lista donosi ono što traže planirani obroci tih dana.';

  @override
  String get shopRangeTwo => 'Danas i sutra';

  @override
  String get shopRangeThree => 'Sljedeća 3 dana';

  @override
  String get shopRangeWeek => 'Cijela sedmica';

  @override
  String get avPhotoGallery => 'Tvoja fotografija';

  @override
  String get avPhotoCamera => 'Uslikaj';

  @override
  String get hiFieldOwner => 'Čije je?';

  @override
  String get hiOwnerHome => 'Od kuće';

  @override
  String hiOwnerOf(String name) {
    return 'Od: $name';
  }

  @override
  String get billPayDay => 'Dan naplate';

  @override
  String get billPayDayNone => 'Bez fiksnog dana';

  @override
  String billPaysOn(int day) {
    return 'Naplaćuje se $day. u mjesecu';
  }

  @override
  String modPetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ljubimaca',
      one: '1 ljubimac',
    );
    return '$_temp0';
  }

  @override
  String get modPetsSub => 'Hrana, vakcine i veterinar, pri ruci';

  @override
  String modCarsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count auta',
      one: '1 auto',
    );
    return '$_temp0';
  }

  @override
  String get modCarsSub => 'Tehnički, osiguranje i servis bez iznenađenja';

  @override
  String modGuestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obroka s gostima',
      one: '1 obrok s gostima',
      zero: 'Ništa na vidiku',
    );
    return '$_temp0';
  }

  @override
  String get modGuestsSub => 'Meni, kupovina i zadaci za svaki obrok';

  @override
  String modBillsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count računa i ugovora',
      one: '1 račun ili ugovor',
    );
    return '$_temp0';
  }

  @override
  String get modBillsSub => 'Šta plaćaš i kad se obnavlja';

  @override
  String get warmNothingSoon => 'sve u roku';

  @override
  String get casaAlsoForHome => 'Još za tvoj dom';

  @override
  String get casaTurnOn => 'Uključi';

  @override
  String get casaManage => 'Dodaj ili ukloni odjeljke';

  @override
  String get loginCheckEmailTitle => 'Provjeri e-mail';

  @override
  String loginCheckEmailBody(String email) {
    return 'Poslali smo ti link na $email. Otvori ga na ovom telefonu i bit ćeš prijavljen/a.';
  }

  @override
  String get loginCheckEmailDone => 'Potvrdio/la sam';

  @override
  String get loginEmailResend => 'Pošalji e-mail ponovo';

  @override
  String get loginEmailResent => 'Poslali smo ga ponovo.';

  @override
  String planPastEmpty(String meals) {
    return 'Prošlo bez unosa: $meals';
  }

  @override
  String get planPastEmptyAdd => 'Unesi';

  @override
  String get planFillThisDay => 'Popuni ovaj dan';

  @override
  String planFillDays(int count) {
    return 'Popuni ovih $count dana';
  }

  @override
  String tskSplitFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadataka bez osobe',
      one: '1 zadatak bez osobe',
    );
    return '$_temp0';
  }

  @override
  String get tskSplitDo => 'Podijeli';

  @override
  String tskSplitDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadataka podijeljeno ravnomjerno',
      one: '1 zadatak podijeljen',
    );
    return '$_temp0';
  }

  @override
  String homeFreezeFirst(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zamrzni odmah: $names. Ističu prije dana u planu',
      one: 'Zamrzni odmah: $names. Ističe prije dana u planu',
    );
    return '$_temp0';
  }

  @override
  String get homeFreezeFirstSub => 'Stavi u zamrzivač i izvadi dan ranije';

  @override
  String get homeJoinName => 'Tvoje ime';

  @override
  String get homeJoinNameNeeded => 'Reci nam svoje ime da ukućani znaju ko si';

  @override
  String get cmTimeUp => 'Vrijeme je isteklo';

  @override
  String get cmResume => 'Nastavi kuhati';

  @override
  String get cmLateAlarm =>
      'Dok je telefon zaključan, može zazvoniti sa zakašnjenjem.';

  @override
  String get cmAllow => 'Dozvoli';

  @override
  String get cmLess => 'Manje vremena';

  @override
  String get cmMore => 'Više vremena';

  @override
  String voiceLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Još $minutes minuta',
      few: 'Još $minutes minute',
      one: 'Još $minutes minuta',
    );
    return '$_temp0.';
  }

  @override
  String get cmNextShort => 'Dalje';

  @override
  String cmSetTimer(int minutes) {
    return 'Postavi $minutes min';
  }

  @override
  String get homeCookedDone => 'Već skuhano';

  @override
  String get pcPlanDeducted =>
      'Plan je to već oduzeo iz Kod kuće u vrijeme obroka.';

  @override
  String get fsTasks => 'Dodaj kućne zadatke';

  @override
  String get fsTasksSub => 'Počni s uobičajenim i ukloni one koje ne radite.';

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
