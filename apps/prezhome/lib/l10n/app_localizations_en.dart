// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String avTitle(String name) {
    return 'Choose $name\'s picture';
  }

  @override
  String get avPick => 'Profile picture';

  @override
  String get avSub => 'Shown in tasks, the split and the scoreboard';

  @override
  String get avUseInitial => 'Initial';

  @override
  String avChange(String name) {
    return 'Change $name\'s picture';
  }

  @override
  String tabLabel(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'inicio': 'Today',
      'comidas': 'Meals',
      'compra': 'Shopping',
      'despensa': 'Pantry',
      'tareas': 'Home',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get country => 'Country';

  @override
  String get countryHint => 'Currency, supermarkets and reference prices';

  @override
  String get continueLabel => 'Continue';

  @override
  String get back => 'Back';

  @override
  String get oneMoment => 'One moment…';

  @override
  String get retry => 'Try again';

  @override
  String get loginAccountCreated => 'Account created. Welcome to PrezHome';

  @override
  String get loginConfirmEmailSent =>
      'We\'ve sent you an email to confirm your account. Open it on this phone and you\'ll be signed in.';

  @override
  String get loginAuthError => 'Sign-in error';

  @override
  String loginProviderError(String provider) {
    return 'Couldn\'t sign in with $provider';
  }

  @override
  String get loginResetNeedsEmail =>
      'Enter your email first and I\'ll send you a link to reset your password.';

  @override
  String get loginResetSent =>
      'I\'ve sent you an email to reset your password.';

  @override
  String get loginResetError => 'Couldn\'t send the email';

  @override
  String get loginWelcomeBack => 'Welcome back';

  @override
  String get loginCreateAccount => 'Create your account';

  @override
  String get loginTagline => 'PrezHome, your home organised';

  @override
  String loginContinueWith(String provider) {
    return 'Continue with $provider';
  }

  @override
  String get loginOrEmail => 'or with your email';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginEmailInvalid => 'Enter a valid email';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginShowPassword => 'Show password';

  @override
  String get loginHidePassword => 'Hide password';

  @override
  String get loginPasswordShort => 'At least 6 characters';

  @override
  String get loginForgot => 'Forgot your password?';

  @override
  String get loginSignIn => 'Sign in';

  @override
  String get loginSignUp => 'Sign up';

  @override
  String get loginNoAccount => 'No account? Sign up';

  @override
  String get loginHaveAccount => 'Already have an account? Sign in';

  @override
  String get homeCodeFormat =>
      'The code has 8 letters and numbers (for example ABCD-EFGH).';

  @override
  String get homeSetupError => 'Couldn\'t set up the home';

  @override
  String get homeLastStep => 'Last step: your home';

  @override
  String get homeCreateHint =>
      'Create it now and, whenever you like, invite the people you live with from Today.';

  @override
  String get homeCreate => 'Create my home';

  @override
  String get homeInvited => 'I\'ve been invited to a home';

  @override
  String get homeInviteCode => 'Invitation code';

  @override
  String get homeJoin => 'Join a home';

  @override
  String get sessionLoadError => 'Couldn\'t load your profile.';

  @override
  String get onbSectionHome => 'Your home';

  @override
  String get onbPeopleTitle => 'Who lives at home?';

  @override
  String get onbPeopleHint =>
      'Include anyone who won\'t use the app. It sets portions, chores and the kids\' space.';

  @override
  String get onbSectionGoals => 'What keeps you busy';

  @override
  String get onbGoalsTitle => 'What would you like off your mind?';

  @override
  String get onbGoalsHint =>
      'Pick as many as you like. The rest will stay hidden.';

  @override
  String get onbPickOne => 'Pick at least one';

  @override
  String onbContinueCount(int count) {
    return 'Continue ($count)';
  }

  @override
  String get onbSectionKitchen => 'In the kitchen';

  @override
  String get onbCookingTitle => 'How do you cook?';

  @override
  String get onbCookingHint =>
      'So we know whether to plan batches and the freezer.';

  @override
  String get onbSectionShopping => 'Shopping';

  @override
  String get onbShopTitle => 'Where do you shop?';

  @override
  String get onbShopHint =>
      'The first one will be your main supermarket: we will look for your shopping list products there.';

  @override
  String get onbSkipSeeHome => 'Skip and see my home';

  @override
  String get onbSeeHome => 'See my home';

  @override
  String get onbSlogan => 'A tidy home, a calm mind.';

  @override
  String get onbStart => 'Get started';

  @override
  String get onbHaveAccount => 'I already have an account';

  @override
  String get onbOneLess => 'One fewer';

  @override
  String get onbOneMore => 'One more';

  @override
  String onbPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: 'Just me',
    );
    return '$_temp0';
  }

  @override
  String get onbProfileBadge => 'Your home profile';

  @override
  String onbProfileName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo': 'Solo',
      'duo': 'The duo',
      'tribu': 'The tribe',
      'other': 'The family',
    });
    return '$_temp0';
  }

  @override
  String onbProfileDescription(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo':
          'The whole home depends on you. PrezHome remembers what you have, what\'s about to expire and what\'s due, so you don\'t have to.',
      'duo':
          'Two people, one home. PrezHome shares the load where you can both see it, so nobody keeps track of everything in their head.',
      'familia':
          'Everyone with their own schedule, tastes and things to do. PrezHome plans meals, shopping and chores with all of you in mind, and reminds each person of their part.',
      'other':
          'Lots of mouths and lots going on. PrezHome plans meals, shopping and chores for everyone, and reminds each person of their part.',
    });
    return '$_temp0';
  }

  @override
  String get onbLoadToday => 'Mental load today';

  @override
  String get onbLoadWithApp => 'With PrezHome';

  @override
  String onbLoad(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'heavy',
      'medium': 'medium',
      'other': 'light',
    });
    return '$_temp0';
  }

  @override
  String get onbCreateAccount => 'Create my account';

  @override
  String onbFeature(String f) {
    String _temp0 = intl.Intl.selectLogic(f, {
      'compra': 'Shopping list',
      'comidas': 'What we eat',
      'despensa': 'Pantry and expiry dates',
      'tareas': 'Home and chores',
      'other': 'Home spending',
    });
    return '$_temp0';
  }

  @override
  String goalLabel(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'What we eat',
      'compra': 'Shopping',
      'despensa': 'What\'s at home',
      'tareas': 'Household chores',
      'lote': 'Batch cooking',
      'other': 'Home spending',
    });
    return '$_temp0';
  }

  @override
  String goalHint(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Meal plan and recipes',
      'compra': 'A list that writes itself',
      'despensa': 'Pantry, fridge and expiry dates',
      'tareas': 'Fair sharing and reminders',
      'lote': 'Containers and freezer organised',
      'other': 'Budget and receipts',
    });
    return '$_temp0';
  }

  @override
  String cookingLabel(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Every day',
      'lote': 'In batches',
      'mixto': 'A bit of both',
      'other': 'Hardly ever',
    });
    return '$_temp0';
  }

  @override
  String cookingHint(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'I cook as I go',
      'lote': 'I prep several days at once',
      'mixto': 'Some days in batches',
      'other': 'I eat out or grab something quick',
    });
    return '$_temp0';
  }

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Good morning',
      'afternoon': 'Good afternoon',
      'other': 'Good evening',
    });
    return '$_temp0';
  }

  @override
  String get homeCustomize => 'Customise Today';

  @override
  String get homeYourData => 'Your data';

  @override
  String get homeYourHome => 'Your home';

  @override
  String homeTodayTag(String meal) {
    return 'Today · $meal';
  }

  @override
  String mealType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Breakfast',
      'lunch': 'Lunch',
      'snack': 'Snack',
      'dinner': 'Dinner',
      'dessert': 'Dessert',
      'drink': 'Drink',
      'other': 'Meal',
    });
    return '$_temp0';
  }

  @override
  String get homeEatingOut => 'Eating out';

  @override
  String get homeWhatToEat => 'What are we eating today?';

  @override
  String get homeNothingPlanned => 'Nothing planned for today yet.';

  @override
  String get homePlan => 'Plan';

  @override
  String get homeWithWhatIHave => 'With what I have';

  @override
  String get homeExpiring => 'Expiring';

  @override
  String homeTasksToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chores today',
      one: 'Chore today',
    );
    return '$_temp0';
  }

  @override
  String get homeInShopping => 'On the list';

  @override
  String get homeShortcuts => 'Shortcuts';

  @override
  String get homeForToday => 'For today';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeYourDay => 'Your day';

  @override
  String get homeNextUp => 'Up next';

  @override
  String get homeNextDone => 'Done';

  @override
  String get homeNextLater => 'Later';

  @override
  String get homeNextOpen => 'Open';

  @override
  String homeDefrost(String names) {
    return 'Take out of the freezer: $names';
  }

  @override
  String homeExpiringLine(String names) {
    return 'Expiring soon: $names';
  }

  @override
  String homeExpiredLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expired items',
      one: '1 expired item',
    );
    return '$_temp0';
  }

  @override
  String homeExpiredShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expired',
      one: '1 expired',
    );
    return '$_temp0';
  }

  @override
  String homeMoreTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'and $count more chores',
      one: 'and 1 more chore',
    );
    return '$_temp0';
  }

  @override
  String homeShoppingLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items on the shopping list',
      one: '1 item on the shopping list',
    );
    return '$_temp0';
  }

  @override
  String get homeAllDone => 'The house is up to date';

  @override
  String get homeAllDoneSub => 'Nothing left to do today.';

  @override
  String homePoints(int points) {
    return '$points pts';
  }

  @override
  String homePointsSnack(int points) {
    return '+$points points';
  }

  @override
  String get homeToday => 'Today';

  @override
  String get homeTomorrow => 'Tomorrow';

  @override
  String get homeCaloriesTitle => 'Work out your calorie goal';

  @override
  String get homeCaloriesHint =>
      'Answer a few quick questions and I\'ll tailor PrezHome to you.';

  @override
  String homeOf(String total) {
    return 'of $total';
  }

  @override
  String get homeCaloriesToday => 'Today\'s calories';

  @override
  String homeKcal(int kcal) {
    return '$kcal kcal';
  }

  @override
  String homeKcalLeft(int kcal) {
    return '$kcal kcal left';
  }

  @override
  String homeKcalOver(int kcal) {
    return '$kcal kcal over';
  }

  @override
  String get homeMonthSpend => 'This month\'s spending';

  @override
  String homeMoneyLeft(String amount) {
    return '$amount left';
  }

  @override
  String homeMoneyOver(String amount) {
    return '$amount over budget';
  }

  @override
  String get save => 'Save';

  @override
  String get homeCardsSection => 'Cards (drag to reorder)';

  @override
  String get homeQuickSection => 'Quick actions';

  @override
  String get homeQuickHint =>
      'Choose the shortcuts you\'ll see at the top of Today.';

  @override
  String dashCard(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'meals': 'Today\'s meals',
      'calories': 'Today\'s calories',
      'tasks': 'Chores',
      'other': 'This month\'s spending',
    });
    return '$_temp0';
  }

  @override
  String quickAction(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'add_inventory': 'Add to pantry',
      'scan_ticket': 'Scan receipt',
      'shopping': 'Shopping list',
      'add_recipe': 'New recipe',
      'meal_plan': 'Weekly plan',
      'other': 'Calorie diary',
    });
    return '$_temp0';
  }

  @override
  String get shopPickStore => 'Choose supermarket';

  @override
  String get shopStoreModeOn => 'I\'m at the store';

  @override
  String get shopStoreModeOff => 'Leave store mode';

  @override
  String get shopAddFromPlan => 'Add this week\'s plan';

  @override
  String get shopListOptions => 'List options';

  @override
  String get shopAllInCart => 'Everything\'s in the cart';

  @override
  String shopPending(int pending, int done) {
    return '$pending to buy · $done in the cart';
  }

  @override
  String shopUnpriced(int count) {
    return ' · $count without price';
  }

  @override
  String get shopAddProduct => 'Add product';

  @override
  String get shopSearchStore => 'Search the supermarket';

  @override
  String get shopAddDetailed => 'Add with details';

  @override
  String get moreOptions => 'More options';

  @override
  String get less => 'Less';

  @override
  String get more => 'More';

  @override
  String shopAdded(String name) {
    return '$name, added';
  }

  @override
  String shopAdd(String name) {
    return 'Add $name';
  }

  @override
  String get shopLiveOffline =>
      'No live connection right now; it will update when you reload.';

  @override
  String get couldNotUpdate => 'Couldn\'t update';

  @override
  String shopSavedToPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products saved at home',
      one: '1 product saved at home',
    );
    return '$_temp0';
  }

  @override
  String get shopRemoveFromList => 'Remove from list';

  @override
  String shopRemovedOne(String name) {
    return 'Removed \"$name\"';
  }

  @override
  String get couldNotChangePhoto => 'Couldn\'t change the photo';

  @override
  String get shopAddToList => 'Add to list';

  @override
  String get shopTypeFood => 'Food';

  @override
  String get shopTypeHome => 'Home/Cleaning';

  @override
  String get name => 'Name';

  @override
  String get product => 'Product';

  @override
  String get quantity => 'Quantity';

  @override
  String get unit => 'Unit';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get nameEmpty => 'The name can\'t be empty.';

  @override
  String get couldNotAdd => 'Couldn\'t add';

  @override
  String get shopPlanAllAtHome =>
      'You already have everything from the plan at home';

  @override
  String shopAddedFromPlan(int count) {
    return 'Added $count products from the plan';
  }

  @override
  String get shopListTitle => 'Shopping list';

  @override
  String get shopMainList => 'Main list';

  @override
  String get couldNotCreateList => 'Couldn\'t create the list';

  @override
  String get shopRecipesUseStore =>
      'Your list products will be looked up in this supermarket. Recipes work with any store.';

  @override
  String get shopStoreSaveError =>
      'Couldn\'t save the supermarket. Please try again.';

  @override
  String get shopGroupByAisle => 'Group by aisle';

  @override
  String get shopGroupHint => 'Vegetables, meat, cleaning…';

  @override
  String get shopShowPhotos => 'Show product photos';

  @override
  String get shopShowIcons => 'Show drawings when there is no photo';

  @override
  String get shopMyLists => 'My lists';

  @override
  String get categories => 'Categories';

  @override
  String get shopFinish => 'Finish shopping';

  @override
  String shopFinishCount(int count) {
    return 'Finish shopping ($count)';
  }

  @override
  String get shopScanTicket => 'Scan receipt';

  @override
  String get shopAllBought => 'All to cart';

  @override
  String get shopToBuy => 'To buy';

  @override
  String get shopUsual => 'The usual';

  @override
  String get shopInCart => 'In the cart';

  @override
  String shopRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Removed $count products',
      one: 'Removed 1 product',
    );
    return '$_temp0';
  }

  @override
  String get couldNotRemove => 'Couldn\'t remove';

  @override
  String get undo => 'Undo';

  @override
  String get couldNotUndo => 'Couldn\'t undo';

  @override
  String get shopToCart => 'To cart';

  @override
  String get shopFromPlan => 'From the plan';

  @override
  String get shopCountIn => 'Count in';

  @override
  String get shopCountPack => 'Store packs';

  @override
  String get shopCountPiece => 'Pieces';

  @override
  String get shopCountWeight => 'Weight or volume';

  @override
  String get shopPackNotFound =>
      'Couldn\'t find this product\'s pack at your store';

  @override
  String shopPackNeed(String need) {
    return 'for $need';
  }

  @override
  String get changePhoto => 'Change photo';

  @override
  String get shopEmptyTitle => 'Your list is empty';

  @override
  String get shopEmptyHint => 'Type what you need above or bring in the plan.';

  @override
  String get shopFromPlanAction => 'From the plan';

  @override
  String get shopDoneTitle => 'Shopping done';

  @override
  String get shopDoneHint => 'You\'ve got everything on the list. Nice work!';

  @override
  String panUsedInOne(String meal) {
    return 'Removed what you used in $meal';
  }

  @override
  String panUsedInMany(int count) {
    return 'Removed what you used in $count planned meals';
  }

  @override
  String get view => 'View';

  @override
  String get couldNotDelete => 'Couldn\'t delete';

  @override
  String panNoLongerShop(String name) {
    return '$name won\'t show up in shopping anymore.';
  }

  @override
  String panBackToShop(String name) {
    return '$name will show up in shopping again.';
  }

  @override
  String panCouldNotMarkOut(String name) {
    return 'Couldn\'t mark $name as run out';
  }

  @override
  String panMarkedOut(String name) {
    return 'I\'ve marked $name as run out.';
  }

  @override
  String panOutNotAdded(String name) {
    return '$name is marked as run out, but I couldn\'t add it to shopping';
  }

  @override
  String panAlreadyInList(String name) {
    return '$name is already on your shopping list.';
  }

  @override
  String panAddedToShop(String name) {
    return 'I\'ve added $name to shopping';
  }

  @override
  String get panAddManual => 'Add manually';

  @override
  String get panScanBarcode => 'Scan barcode';

  @override
  String get panFreezeDish => 'Cooked dish to the freezer';

  @override
  String get panFreezeDishHint => 'Pick the recipe and how many servings';

  @override
  String get panSaveRecipeFirst => 'Save a recipe first.';

  @override
  String get panWhichDish => 'Which dish are you freezing?';

  @override
  String get panHowManyServings => 'How many servings are you freezing?';

  @override
  String get panTitle => 'Pantry and fridge';

  @override
  String get panAddTooltip => 'Add to pantry';

  @override
  String get panLoadError => 'Couldn\'t load the inventory';

  @override
  String get panEmptyTitle => 'Your pantry is empty';

  @override
  String get panEmptyHint =>
      'Add what you have at home, or tick off your shopping and it\'ll show up here.';

  @override
  String get panAddProduct => 'Add product';

  @override
  String get panWhatToCook => 'What can I cook with this?';

  @override
  String panReviewTitle(int position, int total) {
    return 'Quick check · $position of $total';
  }

  @override
  String panReviewAsk(String name) {
    return 'Still good: $name?';
  }

  @override
  String panReviewExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return 'Expired $_temp0 ago';
  }

  @override
  String get panReviewOk => 'Still good';

  @override
  String get panReviewUsed => 'Used up';

  @override
  String get panReviewThrown => 'Binned';

  @override
  String get panExpiringHeader => 'Expired and about to expire';

  @override
  String get panNothingHere => 'Nothing here.';

  @override
  String kitchenZone(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'nevera': 'Fridge',
      'congelador': 'Freezer',
      'despensa': 'Pantry',
      'bebidas': 'Drinks',
      'especias': 'Seasonings',
      'limpieza': 'Cleaning',
      'hogar': 'Miscellaneous',
      'other': '$zone',
    });
    return '$_temp0';
  }

  @override
  String get kitchenReview => 'Review';

  @override
  String expiryGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'expired': 'Expired',
      'week': 'This week',
      'later': 'Later',
      'other': 'No date',
    });
    return '$_temp0';
  }

  @override
  String panExpiredAgo(int days) {
    return 'Expired $days days ago';
  }

  @override
  String get panExpiredYesterday => 'Expired yesterday';

  @override
  String get panExpiresToday => 'Expires today';

  @override
  String get panExpiresTomorrow => 'Expires tomorrow';

  @override
  String panExpiresIn(int days) {
    return 'Expires in $days days';
  }

  @override
  String panDays(int days) {
    return '$days days';
  }

  @override
  String get panNotBought => 'Not bought';

  @override
  String get panConsumed => 'Used up';

  @override
  String get panToShopping => 'To shopping';

  @override
  String panCouldNotAddToShop(String name) {
    return 'Couldn\'t add $name to shopping';
  }

  @override
  String panExpiredDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expired items deleted',
      one: 'Expired item deleted',
    );
    return '$_temp0';
  }

  @override
  String get panMyKitchen => 'My kitchen';

  @override
  String get panUsedHistory => 'What\'s been used';

  @override
  String get panNothingExpired => 'Nothing expired';

  @override
  String panDeleteExpired(int count) {
    return 'Delete expired ($count)';
  }

  @override
  String panEmptyZone(String where) {
    return 'Empty $where';
  }

  @override
  String panEmptyAsk(String where) {
    return 'Empty $where?';
  }

  @override
  String panWillDelete(int count) {
    return '$count products will be deleted.';
  }

  @override
  String get panEmpty => 'Empty';

  @override
  String panDeleted(int count) {
    return '$count products deleted';
  }

  @override
  String get edit => 'Edit';

  @override
  String get panShopAgain => 'Add to shopping again';

  @override
  String get panDontShop => 'Don\'t add to shopping';

  @override
  String get panStapleHint => 'For basics you always have';

  @override
  String get panWillAddToShop => 'I\'ll add it to shopping';

  @override
  String get delete => 'Delete';

  @override
  String panDeleteAsk(String name) {
    return 'Delete $name?';
  }

  @override
  String panConsumedOn(String name, String day) {
    return '$name, used up $day';
  }

  @override
  String get todayLower => 'today';

  @override
  String get yesterdayLower => 'yesterday';

  @override
  String panOnDate(int day, int month) {
    return 'on $month/$day';
  }

  @override
  String get panWhen => 'When?';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get panOtherDay => 'Another day';

  @override
  String get panWhichDay => 'Which day?';

  @override
  String get panHowMany => 'How many?';

  @override
  String panAll(String qty) {
    return 'All ($qty)';
  }

  @override
  String get couldNotLoad => 'Couldn\'t load';

  @override
  String get panNothingYet => 'Nothing yet.';

  @override
  String get panWhenCooking => 'When cooking';

  @override
  String get planHowLong => 'For how long?';

  @override
  String get thisWeek => 'This week';

  @override
  String planWeeks(int count) {
    return '$count weeks';
  }

  @override
  String get planMonth4 => 'A month (4 weeks)';

  @override
  String get planPickDates => 'Pick dates';

  @override
  String get planDates => 'Plan dates';

  @override
  String get planMaxTwoMonths => 'Two months at most at a time.';

  @override
  String planCostEstimate(String amount) {
    return 'This plan will cost about $amount in ingredients.';
  }

  @override
  String get planReadyAllHome =>
      'Plan ready. You already have everything you need at home';

  @override
  String planListReady(int count) {
    return 'Plan ready. Shopping list with $count products';
  }

  @override
  String get planBackInPlan => 'It\'s back in the plan';

  @override
  String planEntryTitle(String meal, String recipe) {
    return '$meal · $recipe';
  }

  @override
  String get planNoRecipe => 'No recipe';

  @override
  String get planChangeRecipe => 'Change recipe';

  @override
  String get planWhoEats => 'Who\'s eating';

  @override
  String get planMarkHome => 'Mark as at home';

  @override
  String get planMarkOut => 'Mark as eating out';

  @override
  String get planStopRepeat => 'Stop repeating';

  @override
  String get planStopRepeatHint => 'Removes the next times';

  @override
  String get planRepeat => 'Repeat';

  @override
  String get planRepeatHint => 'Every day, every week… or forever';

  @override
  String get planRemove => 'Remove from plan';

  @override
  String planRepeatTitle(String meal) {
    return 'Repeat $meal';
  }

  @override
  String get planHowOften => 'How often?';

  @override
  String planEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Every $days days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String planEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Every $weeks weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String get planUntilWhen => 'Until when?';

  @override
  String get planForever => 'Forever';

  @override
  String planMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String get planRepeatDone =>
      'Done. You\'ll see it in the plan in the coming weeks; if a day already has something else, that stays.';

  @override
  String get planWhoAtHome => 'Who\'s eating at home?';

  @override
  String get planCalendarPermission =>
      'Allow calendar access in your phone settings';

  @override
  String get planInFast => 'Falls during the fast';

  @override
  String get planSettings => 'Plan settings';

  @override
  String get planBatchCook => 'I batch cook';

  @override
  String get planBatchCookHint => 'Shopping day, cooking day and containers';

  @override
  String get planAddDish => 'Add another dish';

  @override
  String get planAutoDessert => 'Automatic dessert';

  @override
  String get planAutoDessertHint => 'The plan adds a dessert to these meals';

  @override
  String get planBoughtReady => 'Store-bought';

  @override
  String get planBoughtReadyHint => 'A ready-made product, no cooking';

  @override
  String get planYourReady => 'Your ready meals';

  @override
  String get planReadySearch => 'Search the supermarket';

  @override
  String get planReadyEmpty =>
      'You have no trusted ready meals yet. Find them in the supermarket catalog.';

  @override
  String get planReadyMain => 'Dish';

  @override
  String get planReadyDessert => 'Dessert';

  @override
  String get planReadyKcal => 'Calories per serving (optional)';

  @override
  String get planReadyRemove => 'Remove from your ready meals';

  @override
  String get planTimes => 'Times';

  @override
  String get planFasting => 'Intermittent fasting';

  @override
  String get no => 'No';

  @override
  String planEatWindow(String from, String to) {
    return 'You eat from $from to $to. It moves with dinner time.';
  }

  @override
  String get planCalendar => 'Calendar';

  @override
  String get planToCalendar => 'Send to calendar';

  @override
  String get planCalendarLinked => 'Calendar connected';

  @override
  String get planCalendarHint =>
      'Meals and timed tasks, in your phone calendar (Google, Outlook…)';

  @override
  String get planCalendarUpdates => 'Updates when you open the plan';

  @override
  String get remove => 'Remove';

  @override
  String get planPickRecipe => 'Pick a recipe';

  @override
  String get planDayFull => 'That day already has all its meals.';

  @override
  String get planWhichMeal => 'Which meal are you adding?';

  @override
  String get planTitle => 'Weekly plan';

  @override
  String get planNoHome => 'You\'re not part of any household.';

  @override
  String get planMake => 'Make plan';

  @override
  String get planRemake => 'Redo plan';

  @override
  String get planNeedRecipes => 'Add some recipes first';

  @override
  String get planNeedRecipesHint =>
      'The planner spreads your recipes across the week. Save a few in Recipes, or start with some home-cooked ones and I\'ll plan the week and the shopping.';

  @override
  String get planPrevWeek => 'Previous week';

  @override
  String get planNextWeekLabel => 'Next week';

  @override
  String get planLastWeek => 'Last week';

  @override
  String get planWeek => 'Week';

  @override
  String get planBackToToday => 'Back to today';

  @override
  String get planNextWeek => 'Next week';

  @override
  String get planDay => 'Day';

  @override
  String get planMonthCalendar => 'Month calendar';

  @override
  String get planNoPlanYet => 'No plan for this week yet.';

  @override
  String get recipe => 'Recipe';

  @override
  String get planCookMode => 'Cooking mode';

  @override
  String get planCookWeek => 'Cook the whole week in one go';

  @override
  String get planBatch => 'Batch cooking';

  @override
  String planCookDays(int days, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days cooking days',
      one: '1 cooking day',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: '$recipes recipes',
      one: '1 recipe',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get planBatchEmpty =>
      'Once the plan is made I\'ll tell you when to shop, when to cook and what goes in the fridge or freezer.';

  @override
  String get planCookedToFreezer => 'Cooked · to the freezer';

  @override
  String planFrozen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dishes saved in the freezer.',
      one: 'Saved in the freezer with its photo.',
    );
    return '$_temp0';
  }

  @override
  String get planEnergyLow => 'Little';

  @override
  String get planEnergyNormal => 'Normal';

  @override
  String get planEnergyHigh => 'A lot';

  @override
  String get planEnergyHint =>
      'With \"little\" the plan picks quick recipes and uses your freezer and ready meals.';

  @override
  String get planHowMuchCook => 'How much to cook';

  @override
  String planServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings',
      one: '1 serving',
    );
    return '$_temp0';
  }

  @override
  String get close => 'Close';

  @override
  String get planSearchRecipe => 'Search recipe...';

  @override
  String get planNoMatch => 'No matching recipes.';

  @override
  String get diaDeleteError => 'Couldn\'t delete the meal.';

  @override
  String get diaManual => 'Manually';

  @override
  String get diaManualHint => 'Type the name and calories';

  @override
  String get diaFromRecipe => 'From a recipe';

  @override
  String get diaFromRecipeHint => 'Log one of your recipes as a meal';

  @override
  String get diaWithPhoto => 'With a photo';

  @override
  String get diaWithPhotoHint =>
      'Take a photo of the dish and we\'ll work out the calories';

  @override
  String get diaAddManual => 'Add manually';

  @override
  String get diaKcalField => 'Calories (kcal)';

  @override
  String get diaMealTypeOptional => 'Meal type (optional)';

  @override
  String get diaNoType => 'No type';

  @override
  String get diaProteinG => 'Protein (g)';

  @override
  String get diaCarbsG => 'Carbs (g)';

  @override
  String get diaFatG => 'Fat (g)';

  @override
  String get diaNeedNameKcal => 'Enter at least a name and the calories.';

  @override
  String get diaSaveError => 'Couldn\'t save the meal.';

  @override
  String get diaRecipesLoadError => 'Couldn\'t load the recipes.';

  @override
  String get diaNoRecipes => 'You don\'t have any recipes to log yet.';

  @override
  String diaKcalPerServing(int kcal) {
    return '$kcal kcal per serving';
  }

  @override
  String get diaNoKcal => 'No calories recorded';

  @override
  String get diaServings => 'Servings';

  @override
  String get diaServingsError => 'Enter a number of servings above 0.';

  @override
  String get diaLog => 'Log';

  @override
  String get diaRecipeLogError => 'Couldn\'t log the recipe.';

  @override
  String get diaTitle => 'My diary';

  @override
  String get diaAddMeal => 'Add meal';

  @override
  String get previous => 'Previous';

  @override
  String get next => 'Next';

  @override
  String get diaDayCalories => 'Calories today';

  @override
  String diaOfTarget(int kcal) {
    return 'of $kcal kcal';
  }

  @override
  String get diaNoTarget =>
      'Complete your profile to set a daily calorie goal and see how much you have left each day.';

  @override
  String get diaCompleteProfile => 'Complete my profile';

  @override
  String get diaOthers => 'Other';

  @override
  String get diaMeal => 'Meal';

  @override
  String get diaLast7 => 'Your last 7 days';

  @override
  String diaTargetPerDay(int kcal) {
    return 'Goal: $kcal kcal a day';
  }

  @override
  String get diaTarget => 'Goal';

  @override
  String get diaTodaySplit => 'Today\'s split';

  @override
  String get diaNoMacros => 'No macros logged today yet.';

  @override
  String get diaProtein => 'Protein';

  @override
  String get diaCarbs => 'Carbs';

  @override
  String get diaFat => 'Fat';

  @override
  String get diaAteThePlan => 'Did you eat what was planned?';

  @override
  String diaAskLine(String day, String meal, String name, int kcal) {
    return '$day, $meal: $name · $kcal kcal';
  }

  @override
  String get yes => 'Yes';

  @override
  String get diaAnswerError => 'Couldn\'t save the answer.';

  @override
  String get diaAskFirst => 'Ask me before logging the plan';

  @override
  String get diaAskOn => 'We\'ll ask whether you ate each planned meal.';

  @override
  String get diaAskOff =>
      'Planned meals are logged automatically once their time has passed.';

  @override
  String get diaSettingError => 'Couldn\'t save the setting.';

  @override
  String get diaEmpty =>
      'You haven\'t logged anything this day yet.\nAdd your first meal.';

  @override
  String get diaKcalLeft => 'kcal left today';

  @override
  String get diaKcalLeftPast => 'kcal were left';

  @override
  String get diaKcalOver => 'kcal over';

  @override
  String get diaKcalLogged => 'kcal logged';

  @override
  String get diaKcalAverage => 'kcal a day on average';

  @override
  String get diaEatenToday => 'Eaten today';

  @override
  String get diaUsual => 'Your usuals';

  @override
  String get diaFewer => 'Fewer servings';

  @override
  String get diaMore => 'More servings';

  @override
  String get diaLogMeal => 'Log a meal';

  @override
  String diaLogged(String name) {
    return 'Logged: $name';
  }

  @override
  String get diaMacrosAverage => 'Daily average';

  @override
  String get recUnfavorite => 'Remove from favourites';

  @override
  String get recFavorite => 'Mark as favourite';

  @override
  String get recDelete => 'Delete recipe';

  @override
  String get recDeleteAsk => 'Delete recipe?';

  @override
  String recRemoveAsk(String name) {
    return '\"$name\" and its ingredients will be deleted.';
  }

  @override
  String recDeleted(String name) {
    return '\"$name\" deleted.';
  }

  @override
  String get recTitle => 'Recipes';

  @override
  String get recNew => 'New recipe';

  @override
  String get recLoadError => 'I couldn\'t load the recipes';

  @override
  String get recEmptyTitle => 'No recipes yet';

  @override
  String get recEmptyHint =>
      'Create the first one or ask for ideas with what you have.';

  @override
  String get recIdeas => 'Ideas with what I have';

  @override
  String get recNoResults => 'No results';

  @override
  String recCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes',
      one: '1 recipe',
    );
    return '$_temp0';
  }

  @override
  String get recWhatToCook => 'What can I cook with what I have?';

  @override
  String get recPantryIdeas => 'Ideas with what\'s in your pantry';

  @override
  String get recAll => 'All';

  @override
  String get recFavorites => 'Favourites';

  @override
  String get recReadyNow => 'Ready to cook';

  @override
  String get recHaveAll => 'You have it all';

  @override
  String get recMissingOne => '1 missing';

  @override
  String get recOther => 'Other';

  @override
  String recSeeAll(int count) {
    return 'See all $count';
  }

  @override
  String get recNoFilter =>
      'No recipes with this filter.\nTry another category.';

  @override
  String get clear => 'Clear';

  @override
  String recNoMatch(String query) {
    return 'No recipes match\n\"$query\".';
  }

  @override
  String get rdPhoto => 'Recipe photo';

  @override
  String get rdAutoPhoto => 'Find another photo automatically';

  @override
  String get rdAutoPhotoHint => 'Searches for a new image by name';

  @override
  String get rdGallery => 'Choose from gallery';

  @override
  String get rdAiPhoto => 'Create dish photo';

  @override
  String get rdAiPhotoHint =>
      'Creates a new photo of the dish. Uses 1 created photo this month';

  @override
  String get rdAiPhotoWorking => 'Creating the photo of the dish…';

  @override
  String get rdAiPhotoError => 'Couldn\'t create the photo';

  @override
  String get rdNoBetterPhoto => 'I haven\'t found a better photo for now';

  @override
  String get rdRemovePhoto => 'Remove photo';

  @override
  String get rdRemovePhotoHint => 'The dish illustration will show instead';

  @override
  String get rdUploadError => 'Couldn\'t upload the photo';

  @override
  String rdShareText(String title, String code) {
    return 'Here\'s my $title recipe on PrezHome. In the app, go to Recipes, tap Add recipe and then With a code: $code';
  }

  @override
  String get rdSavedFreezer => 'Saved in the freezer.';

  @override
  String get couldNotSave => 'Couldn\'t save';

  @override
  String get rdVideoError => 'Couldn\'t open the video link';

  @override
  String get rdWatchVideo => 'Watch video';

  @override
  String get share => 'Share';

  @override
  String get rdEdit => 'Edit recipe';

  @override
  String get rdMinutes => 'Minutes';

  @override
  String get rdKcalServing => 'Kcal/serving';

  @override
  String get rdPerServingShort => 'per serving';

  @override
  String rdServingWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Servings',
      one: 'Serving',
    );
    return '$_temp0';
  }

  @override
  String get rdFreezable => 'Freezable';

  @override
  String get rdIngredients => 'Ingredients';

  @override
  String get rdStepsWord => 'Steps';

  @override
  String rdSteps(int count) {
    return 'Steps ($count)';
  }

  @override
  String get rdNutrition => 'Nutrition';

  @override
  String get rdNoIngredients => 'No ingredients recorded.';

  @override
  String rdOriginal(String servings) {
    return 'Original recipe: $servings';
  }

  @override
  String rdForHome(String servings) {
    return 'For your household today: $servings';
  }

  @override
  String get rdHaveAll => 'You have everything at home';

  @override
  String rdHaveSome(int have, int total) {
    return 'You have $have of $total at home';
  }

  @override
  String rdMissing(int count) {
    return '$count missing';
  }

  @override
  String get rdCook => 'Cook';

  @override
  String rdAddNToShop(int count) {
    return 'Add $count to shopping';
  }

  @override
  String get rdAtHome => 'At home';

  @override
  String get rdLacking => 'Missing';

  @override
  String get rdNoSteps =>
      'This recipe has no steps. You can add them by editing it.';

  @override
  String get rdPerServingTitle => 'Per serving';

  @override
  String get rdNoNutrition => 'No nutrition data.';

  @override
  String rdPerServing(String amount) {
    return '$amount per serving';
  }

  @override
  String rdTotal(String amount) {
    return '≈ $amount total';
  }

  @override
  String get rdApproxCost =>
      'Approximate cost. Scan receipts to fine-tune it with your real prices.';

  @override
  String get rdStartCooking => 'Start cooking';

  @override
  String rdAddedMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count products to shopping',
      one: 'Added to the shopping list',
    );
    return '$_temp0';
  }

  @override
  String get rdNeedProfile =>
      'Complete a nutrition profile to see how many grams and calories each person gets.';

  @override
  String get rdMember => 'Member';

  @override
  String get rdAdjustSplit =>
      'Adjust the calorie split per meal in the profile for this type of recipe.';

  @override
  String get rdByProfile => 'Based on each person\'s profile';

  @override
  String get rdByProfileHint => 'Amount and calories per person for this meal.';

  @override
  String get arWriteName => 'Type the name';

  @override
  String get arWriteNameHint => 'Type the name or paste a whole recipe…';

  @override
  String get arGenerate => 'Generate';

  @override
  String get arFilled => 'Recipe filled in. Check it before saving.';

  @override
  String get arFillError => 'Couldn\'t complete the recipe';

  @override
  String get arImport => 'Import recipe';

  @override
  String get arPasteRecipe => 'Paste the recipe';

  @override
  String get arOpenPost => 'Open the post';

  @override
  String get arInstaHint =>
      'Instagram doesn\'t let apps read this post. Open it, copy the caption and come back: it pastes itself.';

  @override
  String get arImportHint =>
      'Paste the TikTok, YouTube or website link, or the recipe text. On Instagram, copy the post\'s caption and paste it here.';

  @override
  String get arLinkOrText => 'Recipe link or text';

  @override
  String get arRecipeText => 'Recipe text';

  @override
  String get paste => 'Paste';

  @override
  String get arImportBtn => 'Import';

  @override
  String get arNeedLink => 'Paste a link or the full recipe text.';

  @override
  String get arImported => 'Recipe imported. Check it before saving.';

  @override
  String get arImportLinkError =>
      'I couldn\'t import the recipe from that link';

  @override
  String get arImportError => 'Couldn\'t import';

  @override
  String get arPickMealType => 'Pick at least one meal type.';

  @override
  String get arVideoNotUrl =>
      'The video link doesn\'t look like a URL, but we\'ll save it anyway.';

  @override
  String get arRecalculated =>
      'Calories and macros recalculated from the ingredients.';

  @override
  String arPhotoFailed(String error) {
    return 'Recipe saved, but the photo couldn\'t be uploaded: $error';
  }

  @override
  String get arSaveError => 'Error while saving';

  @override
  String get arReadingVideo => 'Reading the recipe from the video…';

  @override
  String get arCompleting => 'Completing the recipe…';

  @override
  String get arAddPhoto => 'Add photo (optional)';

  @override
  String get arTitleField => 'Title';

  @override
  String get arTitleRequired => 'Give it a title';

  @override
  String get arDescription => 'Description (optional)';

  @override
  String get arVideoLink => 'Video link (optional)';

  @override
  String get arMealTypes => 'Meal type (you can pick several)';

  @override
  String get arAuto => 'Auto';

  @override
  String get arServingsHelper => 'How many it serves';

  @override
  String get arGramsServing => 'Grams / serving';

  @override
  String get arNutritionTitle => 'Nutrition facts (per serving)';

  @override
  String get arCooking => 'Cooking';

  @override
  String get arPrepMin => 'Prep (min)';

  @override
  String get arCookMin => 'Cooking (min)';

  @override
  String get arAppliance => 'Main appliance';

  @override
  String get arFreezable => 'Freezable';

  @override
  String get arAddIngredient => 'Add ingredient';

  @override
  String get arStepsTitle => 'Preparation steps';

  @override
  String get arStepsHint => 'Write the steps, one per line…';

  @override
  String get arSaveChanges => 'Save changes';

  @override
  String get arSaveRecipe => 'Save recipe';

  @override
  String get arIngredient => 'Ingredient';

  @override
  String get tskWhoDid => 'Who did the task?';

  @override
  String get tskTheHome => 'the household';

  @override
  String tskPointsFor(int points, String who) {
    return '+$points points for $who';
  }

  @override
  String tskPointsForPantry(int points, String who, int count) {
    return '+$points points for $who. $count products to the pantry';
  }

  @override
  String tskYou(String name) {
    return '$name (you)';
  }

  @override
  String get tskThisMember => 'this member';

  @override
  String get tskResetPoints => 'Reset points';

  @override
  String tskResetAsk(String name) {
    return '$name\'s points will be set to 0. This can\'t be undone. Are you sure?';
  }

  @override
  String get tskReset => 'Reset';

  @override
  String tskResetDone(String name) {
    return '$name\'s points reset.';
  }

  @override
  String get tskDeleteTitle => 'Delete task?';

  @override
  String tskDeleteAsk(String title) {
    return '\"$title\" will be deleted.';
  }

  @override
  String tskClaimed(String title) {
    return '\"$title\" is yours';
  }

  @override
  String get tskDone => 'Done';

  @override
  String get tskToTomorrow => 'Move to tomorrow';

  @override
  String get tskToNextWeek => 'Move to next week';

  @override
  String get tskTitle => 'Tasks';

  @override
  String get tskEmptyTitle => 'No tasks yet';

  @override
  String get tskEmptyHint => 'Add the first one.';

  @override
  String get tskNew => 'New task';

  @override
  String get tskAnyone => 'Anyone';

  @override
  String get tskRotates => 'Take turns';

  @override
  String get tskRotatesHint => 'When done, it passes to the next person';

  @override
  String tskTurnOf(String name) {
    return '$name\'s turn';
  }

  @override
  String get tskForToday => 'For today';

  @override
  String get tskUpcoming => 'Coming days';

  @override
  String get tskPoolEmpty => 'Nothing in the pool. Everything has an owner.';

  @override
  String get tskSwipeToClaim => 'Swipe left to claim it.';

  @override
  String get tskNothingDone => 'Nothing done yet today.';

  @override
  String get tskAll => 'All';

  @override
  String get tskMine => 'Mine';

  @override
  String get tskAllDoneToday => 'Everything\'s done today';

  @override
  String get tskNextBelow => 'Next up, below.';

  @override
  String get tskNothingLeft => 'Nothing left to do.';

  @override
  String get tskScoreboard => 'Scoreboard';

  @override
  String get tskPointsPerPerson => 'Points per person';

  @override
  String get tskNoPoints => 'No points yet';

  @override
  String get tskNoPointsHint => 'Complete tasks to start adding up.';

  @override
  String get tskSomeDays => 'Some days';

  @override
  String get tskOnce => 'Once';

  @override
  String get tskNothingToday => 'Nothing for today';

  @override
  String get tskAllDone => 'All done';

  @override
  String tskLeft(int count) {
    return '$count left';
  }

  @override
  String tskOverdueCount(int count) {
    return '$count overdue';
  }

  @override
  String tskMarkDone(String title) {
    return 'Mark $title as done';
  }

  @override
  String tskClaim(String title) {
    return 'Claim $title';
  }

  @override
  String get tskOverdue => 'Overdue';

  @override
  String tskPts(int points) {
    return '$points pts';
  }

  @override
  String tskView(String view) {
    String _temp0 = intl.Intl.selectLogic(view, {
      'pending': 'To do',
      'pool': 'Unassigned',
      'other': 'Done',
    });
    return '$_temp0';
  }

  @override
  String get tskOtherDay => 'Another day';

  @override
  String get tskEdit => 'Edit task';

  @override
  String get tskNameHint => 'Task name';

  @override
  String get tskOrTypeAnother => 'Or type another';

  @override
  String get tskWhen => 'When';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get tskNoDate => 'No date';

  @override
  String get tskRepeats => 'Repeats';

  @override
  String get tskWho => 'Who';

  @override
  String get tskMe => 'Me';

  @override
  String get tskAddPersonHint =>
      'To assign it to someone, add that person in Home (even without an account).';

  @override
  String get tskDetails => 'Details';

  @override
  String get tskNoTime => 'No time';

  @override
  String get tskRemoveTime => 'Remove time';

  @override
  String tskFreeAt(String time) {
    return 'Free at $time';
  }

  @override
  String get tskNotes => 'Notes';

  @override
  String get tskPoints => 'Points';

  @override
  String get tskAdd => 'Add task';

  @override
  String get arcTitle => 'Add recipe';

  @override
  String get arcLinkTitle => 'Paste a video link';

  @override
  String get arcLinkSub => 'From TikTok or YouTube, or the Instagram text';

  @override
  String get arcNameTitle => 'Type the name';

  @override
  String get arcNameSub => 'Filled in with ingredients, steps and macros';

  @override
  String get arcIdeasTitle => 'Ideas for you';

  @override
  String get arcIdeasSub => 'Based on your supermarket, goal and budget';

  @override
  String get arcManualTitle => 'By hand';

  @override
  String get arcManualSub => 'Fill in each field yourself';

  @override
  String get arcCodeTitle => 'With a code';

  @override
  String get arcCodeSub => 'Save a recipe someone shared with you';

  @override
  String get arcCodeDialog => 'Recipe code';

  @override
  String get search => 'Search';

  @override
  String get arcNoCode => 'No recipe with that code';

  @override
  String arcIngredientsAsk(int count) {
    return '$count ingredients. Save it to your recipes?';
  }

  @override
  String get arcSaved => 'Recipe saved';

  @override
  String get nutLoadError => 'Couldn\'t load the profile';

  @override
  String get nutSaved => 'Profile saved';

  @override
  String get nutSaveError => 'Couldn\'t save';

  @override
  String get nutBirthDate => 'Date of birth';

  @override
  String get nutTitle => 'My nutrition profile';

  @override
  String get nutDiary => 'Calorie diary';

  @override
  String get nutWizard => 'Set up step by step';

  @override
  String get nutWizardSub =>
      'An assistant asks you a few questions and works out your goal.';

  @override
  String get nutHowCook => 'How do you cook?';

  @override
  String get nutDaily => 'Day by day';

  @override
  String get nutDailySub => 'I cook every day';

  @override
  String get nutBatch => 'Batch cooking';

  @override
  String get nutBatchSub => 'I cook once for several days';

  @override
  String get nutAmounts => 'Amounts';

  @override
  String get nutPractical => 'Practical';

  @override
  String get nutPracticalSub => 'Supermarket pack sizes';

  @override
  String get nutExact => 'Exact';

  @override
  String get nutExactSub => 'To the gram';

  @override
  String get nutSex => 'Sex';

  @override
  String get nutFemale => 'Female';

  @override
  String get nutMale => 'Male';

  @override
  String get nutSelect => 'Select…';

  @override
  String nutAge(int age) {
    return '($age years)';
  }

  @override
  String get nutHeight => 'Height (cm)';

  @override
  String get nutWeight => 'Weight (kg)';

  @override
  String get nutActivityLevel => 'Activity level';

  @override
  String get nutGoalLabel => 'Goal';

  @override
  String nutActivity(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'sedentary': 'Sedentary (little or no exercise)',
      'light': 'Light (1-3 days/week)',
      'moderate': 'Moderate (3-5 days/week)',
      'active': 'Active (6-7 days/week)',
      'other': 'Very active (hard exercise or physical job)',
    });
    return '$_temp0';
  }

  @override
  String nutGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Lose weight',
      'gain': 'Gain weight',
      'other': 'Maintain weight',
    });
    return '$_temp0';
  }

  @override
  String get nutSplit => 'Calories per meal';

  @override
  String nutTotal(int pct) {
    return 'Total: $pct%';
  }

  @override
  String get nutSplitHint =>
      'Set 0% for meals you skip. The total should be 100%.';

  @override
  String get nutAtHome => 'Meals at home';

  @override
  String get nutAtHomeHint =>
      'Tick the days you have each meal at home. If you eat out (e.g. at work), untick that day and it won\'t count.';

  @override
  String get nutShare => 'Share my profile with the household';

  @override
  String get nutShareSub => 'If off, your profile is private.';

  @override
  String get nutSave => 'Save profile';

  @override
  String get nutIncomplete =>
      'Fill in sex, date of birth, height and weight to work out your daily calories and macros.';

  @override
  String get nutDailyTarget => 'Your daily target (approx.)';

  @override
  String nutKcalDay(int kcal) {
    return '$kcal kcal / day';
  }

  @override
  String nutPerMeal(int kcal, int meals) {
    return '≈ $kcal kcal per meal ($meals meals)';
  }

  @override
  String get ecoBudgetTitle => 'Monthly budget';

  @override
  String ecoAmount(String symbol) {
    return 'Amount ($symbol)';
  }

  @override
  String get ecoDeleteTicket => 'Delete receipt?';

  @override
  String get ecoDeleteTicketSub => 'It will no longer count in your spending.';

  @override
  String ecoRedeemed(String title) {
    return 'You redeemed \"$title\"';
  }

  @override
  String get ecoRedeemFail =>
      'Couldn\'t redeem. You may not have enough points.';

  @override
  String get ecoNewReward => 'New reward';

  @override
  String get ecoRewardTitle => 'Title';

  @override
  String get ecoRewardDesc => 'Description (optional)';

  @override
  String get ecoRewardCost => 'Cost in points';

  @override
  String get ecoTitle => 'Spending and receipts';

  @override
  String get ecoStats => 'Shopping stats';

  @override
  String get ecoScan => 'Scan receipt';

  @override
  String ecoTicketsOf(String month) {
    return 'Receipts for $month';
  }

  @override
  String get ecoPointsBalance => 'Points balance';

  @override
  String get ecoPointsBalanceSub => 'Each member\'s balance to redeem rewards.';

  @override
  String get ecoNoPoints => 'No points to share yet';

  @override
  String get ecoNoPointsSub => 'Complete household tasks to fill the balance.';

  @override
  String get ecoRewards => 'Rewards';

  @override
  String ecoBalance(int points) {
    return 'Your balance: $points pts';
  }

  @override
  String get ecoRedeem => 'Redeem';

  @override
  String get ecoNoRewards => 'No rewards yet';

  @override
  String get ecoNoRewardsSub =>
      'Create the first one with the \"New reward\" button.';

  @override
  String get ecoTotalSpent => 'Total spending recorded';

  @override
  String ecoTicketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receipts in total',
      one: '1 receipt in total',
    );
    return '$_temp0';
  }

  @override
  String get ecoThisMonth => 'This month';

  @override
  String ecoBudget(String amount) {
    return 'Budget: $amount';
  }

  @override
  String get ecoSetBudget => 'Set budget';

  @override
  String ecoOver(String amount) {
    return 'You\'re $amount over budget';
  }

  @override
  String ecoLeft(String amount) {
    return '$amount left';
  }

  @override
  String get ecoLastMonths => 'Spending in recent months';

  @override
  String ecoBudgetPerMonth(String amount) {
    return 'Budget: $amount a month';
  }

  @override
  String get ecoBudgetShort => 'Budget';

  @override
  String get ecoNoTrend =>
      'No spending recorded in recent months yet.\nScan receipts to see your trend here.';

  @override
  String get ecoTicket => 'Receipt';

  @override
  String get ecoNoTickets => 'No receipts this month yet.\nScan the first one.';

  @override
  String get stOthers => 'Others';

  @override
  String get stNoCategory => 'No category';

  @override
  String get stThisWeek => 'This';

  @override
  String get stTitle => 'Your data';

  @override
  String get stSpendByMonth => 'Spending by month';

  @override
  String get stForecastFooter => 'Lighter: what\'s left to reach the forecast';

  @override
  String get stNoSpend => 'Scan a receipt to see your spending month by month.';

  @override
  String get stWhereSpend => 'Where your money goes this month';

  @override
  String get stNoTicketsMonth => 'No receipts this month yet.';

  @override
  String get stTopProducts => 'What you buy most';

  @override
  String get stTopProductsFooter =>
      'Times on your receipts in the last 3 months';

  @override
  String get stTopProductsEmpty => 'Shows up once you scan receipts.';

  @override
  String get stPantry => 'Your pantry';

  @override
  String get stMealsHome => 'Meals at home';

  @override
  String get stPerWeek => 'Per week';

  @override
  String stMealsOut(int count) {
    return 'Per week · $count eaten out';
  }

  @override
  String get stMealsEmpty => 'Plan meals to see how many you eat at home.';

  @override
  String get stTasksDone => 'Tasks done';

  @override
  String get stTasksFooter => 'Per week, and who did the most this month';

  @override
  String get stTasksEmpty => 'Tasks you complete will show up here.';

  @override
  String get stSoFar => 'Spent so far this month';

  @override
  String get stForecast => 'Forecast: ';

  @override
  String stMoreThanAvg(int pct) {
    return ', $pct% above your average';
  }

  @override
  String stLessThanAvg(int pct) {
    return ', $pct% below your average';
  }

  @override
  String get stTickets => 'Receipts';

  @override
  String get stExpired => 'Expired';

  @override
  String get stExpiringSoon => 'Expiring soon';

  @override
  String get stFresh => 'Fine';

  @override
  String stOverForecast(String amount) {
    return 'At this rate you\'ll be $amount over budget';
  }

  @override
  String stForecastTip(String amount) {
    return 'Forecast $amount';
  }

  @override
  String get pwPickOption => 'Pick an option to continue.';

  @override
  String get pwPickBirth => 'Select your date of birth.';

  @override
  String get pwBadHeight => 'Enter a valid height in centimetres.';

  @override
  String get pwBadWeight => 'Enter a valid weight in kilos.';

  @override
  String get pwCompleteStep => 'Complete this step to continue.';

  @override
  String get pwStart => 'Start using PrezHome';

  @override
  String get pwSeeGoal => 'See my goal';

  @override
  String get pwFinish => 'Finish';

  @override
  String get pwIntroTitle => 'Let\'s get to know you';

  @override
  String get pwIntroSub =>
      'A few quick questions to tailor PrezHome to you. You can change it any time.';

  @override
  String get pwTrackKcal => 'I want to track calories';

  @override
  String get pwTrackKcalSub =>
      'Planned meals log themselves once they\'re past.';

  @override
  String get pwOnlyHome => 'Just organise the home';

  @override
  String get pwOnlyHomeSub => 'No weight or measurements.';

  @override
  String get pwSex => 'Your sex';

  @override
  String get pwSexSub =>
      'We use it to estimate your metabolism more accurately.';

  @override
  String get pwPickDate => 'Select date';

  @override
  String get pwBirthTitle => 'When were you born?';

  @override
  String get pwBirthSub => 'Your age helps us fine-tune the calorie estimate.';

  @override
  String pwAgeYears(int age) {
    return '$age years old';
  }

  @override
  String get pwHeightTitle => 'How tall are you?';

  @override
  String get pwHeightSub => 'Enter your height in centimetres.';

  @override
  String get pwWeightTitle => 'How much do you weigh?';

  @override
  String get pwWeightSub => 'Enter your current weight in kilos.';

  @override
  String get pwActivityTitle => 'Your activity level';

  @override
  String get pwActivitySub => 'Pick the option that best describes your week.';

  @override
  String get pwGoalTitle => 'What\'s your goal?';

  @override
  String get pwGoalSub =>
      'We\'ll adjust your calories to what you want to achieve.';

  @override
  String pwGoalDesc(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'A gentle deficit to lose weight bit by bit.',
      'gain': 'A gentle surplus to gain mass healthily.',
      'other': 'Keep your current weight and feel good.',
    });
    return '$_temp0';
  }

  @override
  String get pwDietTitle => 'How do you eat?';

  @override
  String get pwDietSub => 'Recipes will adapt to your diet.';

  @override
  String pwDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegetariana': 'Vegetarian',
      'vegana': 'Vegan',
      'pescetariana': 'Pescatarian',
      'baja_carbo': 'Low carb',
      'sin_gluten': 'Gluten-free',
      'other': 'Everything',
    });
    return '$_temp0';
  }

  @override
  String get pwAllergiesTitle => 'Allergies or intolerances';

  @override
  String get pwOptional => 'Optional.';

  @override
  String pwAllergy(String allergy) {
    String _temp0 = intl.Intl.selectLogic(allergy, {
      'frutossecos': 'nuts',
      'lactosa': 'lactose',
      'gluten': 'gluten (coeliac)',
      'huevo': 'egg',
      'marisco': 'shellfish',
      'soja': 'soy',
      'other': 'fish',
    });
    return '$_temp0';
  }

  @override
  String get pwCuisinesTitle => 'What do you like to eat?';

  @override
  String get pwCuisinesSub => 'Pick as many as you like.';

  @override
  String pwCuisine(String cuisine) {
    String _temp0 = intl.Intl.selectLogic(cuisine, {
      'casera': 'Classic home cooking',
      'mediterranea': 'Mediterranean',
      'ligera': 'Light',
      'rapida': 'Quick and easy',
      'italiana': 'Italian',
      'asiatica': 'Asian',
      'mexicana': 'Mexican',
      'other': 'From around the world',
    });
    return '$_temp0';
  }

  @override
  String get pwAppliancesTitle => 'What\'s in your kitchen?';

  @override
  String get pwAppliancesSub => 'The plan will only use recipes you can make.';

  @override
  String appliance(String appliance) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Oven',
      'stovetop': 'Frying pan',
      'pot': 'Pot',
      'airfryer': 'Air fryer',
      'microwave': 'Microwave',
      'blender': 'Blender',
      'other': 'None',
    });
    return '$_temp0';
  }

  @override
  String get pwDislikedTitle => 'Ingredients you don\'t like';

  @override
  String get pwDislikedSub => 'Comma-separated. Optional.';

  @override
  String get pwDislikedHint => 'onion, coriander...';

  @override
  String get pwCookTimeTitle => 'How long do you want to cook?';

  @override
  String get pwCookTimeSub =>
      'So recipes match your pace. You can leave it blank.';

  @override
  String pwCookTime(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Quick (under 20 min)',
      'elaborado': 'Elaborate (I enjoy cooking)',
      'other': 'Normal',
    });
    return '$_temp0';
  }

  @override
  String pwCookTimeDesc(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Dishes done in no time.',
      'elaborado': 'I enjoy cooking slowly.',
      'other': 'A balance between quick and elaborate.',
    });
    return '$_temp0';
  }

  @override
  String get pwCookStyleTitle => 'How do you prefer to cook?';

  @override
  String get pwChangeAnytime => 'You can change it any time.';

  @override
  String cookStyle(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Batch',
      'mixed': 'Mixed',
      'other': 'Daily',
    });
    return '$_temp0';
  }

  @override
  String cookStyleSub(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'I cook in batches for several days',
      'mixed': 'I mix batches and day-to-day cooking',
      'other': 'I cook something fresh every day',
    });
    return '$_temp0';
  }

  @override
  String get pwModulesTitle => 'What do you want to turn on?';

  @override
  String get pwModulesSub => 'Anything you turn off won\'t be shown.';

  @override
  String homeModule(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Points mode',
      'tasks': 'Tasks',
      'other': 'Batch cooking',
    });
    return '$_temp0';
  }

  @override
  String homeModuleDesc(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Earn points and rewards for your tasks.',
      'tasks': 'Organise household tasks.',
      'other': 'Cook in batches and plan your prep.',
    });
    return '$_temp0';
  }

  @override
  String get pwAllSet => 'All set';

  @override
  String get pwAllSetSub =>
      'Recipes, plan and shopping adapt to what you told us.';

  @override
  String get pwDailyGoal => 'Your daily goal';

  @override
  String get pwKcalDay => 'kcal / day';

  @override
  String get pwEstimate =>
      'This is a starting estimate. Planned meals will log themselves in your diary once they\'re past.';

  @override
  String get phCantAnalyze => 'Couldn\'t analyse the meal';

  @override
  String phAnalyzeError(String error) {
    return 'Couldn\'t analyse the photo: $error';
  }

  @override
  String get phAnalyzeFail => 'Couldn\'t analyse the photo';

  @override
  String get phAddOne => 'Add at least one food with a name.';

  @override
  String get phTitle => 'Log with a photo';

  @override
  String get phLooking => 'Looking at your plate…';

  @override
  String get phStartTitle => 'Take a photo of your plate';

  @override
  String get phStartSub =>
      'We work out the foods and their calories. You can correct it before saving.';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get phReview => 'Check and fix what was detected';

  @override
  String get phApprox => 'Calories are approximate.';

  @override
  String get phMealType => 'Meal (optional)';

  @override
  String get phNoType => 'None';

  @override
  String get day => 'Day';

  @override
  String get phNothing => 'No food was recognised. Add them by hand.';

  @override
  String phFoods(int count) {
    return 'Foods ($count)';
  }

  @override
  String get phAddFood => 'Add food';

  @override
  String get phFood => 'Food';

  @override
  String get phGrams => 'g (approx.)';

  @override
  String get phP => 'P (g)';

  @override
  String get phC => 'C (g)';

  @override
  String get phF => 'F (g)';

  @override
  String get total => 'Total';

  @override
  String kcalAmount(int kcal) {
    return '$kcal kcal';
  }

  @override
  String get phSave => 'Save to diary';

  @override
  String get stkOpenError => 'Couldn\'t open the receipt';

  @override
  String get stkReadError => 'Couldn\'t read the receipt';

  @override
  String get stkSlow =>
      'The receipt is taking too long. Try again or with a sharper photo.';

  @override
  String get stkScanError => 'Scan failed';

  @override
  String get stkPantryError =>
      'The receipt was saved, but the pantry couldn\'t be updated';

  @override
  String stkCrossed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items ticked off the list',
      one: '1 item ticked off the list',
    );
    return '$_temp0';
  }

  @override
  String get stkEdit => 'Edit receipt';

  @override
  String get stkReading => 'Reading the receipt…';

  @override
  String get stkStartTitle => 'Scan your shopping receipt';

  @override
  String get stkStartSub =>
      'We pull out products and prices. You can review it afterwards.';

  @override
  String get stkReview => 'Check and fix anything needed';

  @override
  String get stkRemember => 'Your corrections will be remembered next time.';

  @override
  String get stkStore => 'Store';

  @override
  String get date => 'Date';

  @override
  String get stkAddPantry => 'Add to pantry';

  @override
  String get stkAddPantrySub => 'Each product goes to its spot';

  @override
  String stkProducts(int count) {
    return 'Products ($count)';
  }

  @override
  String stkRaw(String name) {
    return 'Receipt: \"$name\"';
  }

  @override
  String get category => 'Category';

  @override
  String get stkQty => 'Qty';

  @override
  String get stkSave => 'Save receipt';

  @override
  String foodCategory(String cat) {
    String _temp0 = intl.Intl.selectLogic(cat, {
      'verdura': 'Vegetables',
      'fruta': 'Fruit',
      'carne': 'Meat',
      'pescado': 'Fish',
      'lacteos': 'Dairy',
      'preparados': 'Ready meals',
      'panaderia': 'Bakery',
      'cereales': 'Pasta, rice and pulses',
      'conservas': 'Tinned food',
      'congelados': 'Frozen',
      'dulces': 'Sweets and snacks',
      'bebidas': 'Drinks',
      'especias': 'Spices and condiments',
      'higiene': 'Personal care',
      'limpieza': 'Cleaning',
      'hogar': 'Household',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get cookMode => 'Cooking mode';

  @override
  String get bpMeanwhile => 'Meanwhile';

  @override
  String bpTapers(String title) {
    return 'Containers · $title';
  }

  @override
  String get bpBatchCook => 'Batch cooking';

  @override
  String get bpStart => 'Start step by step';

  @override
  String bpHeroTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes in one go',
      one: '1 recipe in one go',
    );
    return '$_temp0';
  }

  @override
  String bpSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '1 step',
    );
    return '$_temp0';
  }

  @override
  String get bpStepsTitle => 'How the batch goes';

  @override
  String get bpCooking => 'What you\'ll cook';

  @override
  String get cmTimer => 'Timer';

  @override
  String cmIngredientsReady(int done, int total) {
    return '$done of $total ready';
  }

  @override
  String get bpEmpty => 'Nothing to cook right now';

  @override
  String get bpEmptySub =>
      'Once you have recipes planned, I\'ll put together a cooking plan here so you can do it all in one go.';

  @override
  String get bpNeed => 'What you need';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get ready => 'Done';

  @override
  String get pause => 'Pause';

  @override
  String get start => 'Start';

  @override
  String get reset => 'Reset';

  @override
  String cmStep(int n) {
    return 'Step $n';
  }

  @override
  String get cmTime => 'Time\'s up';

  @override
  String get cmSeeStep => 'See step';

  @override
  String get ok => 'OK';

  @override
  String get cmMicPermission =>
      'To use voice, allow the microphone in Settings.';

  @override
  String get ingredients => 'Ingredients';

  @override
  String get cmExit => 'Exit cooking mode';

  @override
  String get cmHandsFreeOff => 'Turn off hands-free';

  @override
  String get cmHandsFree => 'Hands-free';

  @override
  String get cmVoiceHint =>
      'Say “next”, “repeat”, “how much salt?” or “timer 10 minutes”';

  @override
  String get cmStop => 'Stop';

  @override
  String cmStepOf(int n, int total) {
    return 'Step $n of $total';
  }

  @override
  String get cmTimerRunning => 'Timer running';

  @override
  String get cmThen => 'Next';

  @override
  String get cmBeforeStart => 'Before you start';

  @override
  String get cmPrepTitle => 'Get your ingredients ready';

  @override
  String get cmLetsGo => 'Start cooking';

  @override
  String get cmAllSteps => 'All steps';

  @override
  String get shopSugDue => 'Due to buy';

  @override
  String get shopSugOut => 'Out at home';

  @override
  String get shopOutAtHome => 'Out at home';

  @override
  String get shopGridView => 'Grid view';

  @override
  String get shopGridHint => 'Big photos, two per row';

  @override
  String get shopShowSuggestions => 'Show suggestions';

  @override
  String get shopSuggestionsHint =>
      'What\'s due to restock and what ran out at home';

  @override
  String get shopShowPrices => 'Show prices';

  @override
  String shopEveryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Every $n days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String get slNewList => 'New list';

  @override
  String get slMyLists => 'My lists';

  @override
  String get slActive => 'Active';

  @override
  String get slNewCat => 'New category';

  @override
  String get slRenameCat => 'Rename category';

  @override
  String get slCategories => 'Categories';

  @override
  String get slAddCat => 'Add category';

  @override
  String get slNoCats =>
      'No categories yet. Add the first one with the button below.';

  @override
  String get rename => 'Rename';

  @override
  String ppDayMeals(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals',
      one: '1 meal',
    );
    return '$day, $_temp0';
  }

  @override
  String ppFastTime(String time) {
    return '$time · Fasting';
  }

  @override
  String get ppEatOut => '· Eating out';

  @override
  String mealAdd(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Add breakfast',
      'lunch': 'Add lunch',
      'snack': 'Add snack',
      'dinner': 'Add dinner',
      'dessert': 'Add dessert',
      'other': 'Add meal',
    });
    return '$_temp0';
  }

  @override
  String get ppFromFreezer => 'From the freezer';

  @override
  String ppServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serv.',
      one: '1 serving',
    );
    return '$_temp0';
  }

  @override
  String get ppFresh => 'Freshly made';

  @override
  String ppFridge(String days) {
    return 'Fridge · $days';
  }

  @override
  String ppFreezer(String days) {
    return 'Freezer · $days';
  }

  @override
  String get ppTapersAuto =>
      'Meal-prep boxes are added to My kitchen automatically';

  @override
  String drGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Lose fat',
      'gain': 'Build muscle',
      'protein': 'High protein',
      'other': 'Maintain',
    });
    return '$_temp0';
  }

  @override
  String drDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'veg': 'Vegetarian',
      'vegan': 'Vegan',
      'quick': 'Quick',
      'lowcarb': 'Low carb',
      'other': 'No restrictions',
    });
    return '$_temp0';
  }

  @override
  String drFreeOf(String allergen) {
    String _temp0 = intl.Intl.selectLogic(allergen, {
      'gluten': 'Gluten-free (coeliac)',
      'lactosa': 'Lactose-free',
      'huevo': 'Egg-free',
      'marisco': 'Shellfish-free',
      'soja': 'Soy-free',
      'other': 'Nut-free',
    });
    return '$_temp0';
  }

  @override
  String get drAnyType => 'Any';

  @override
  String get drNoIdeas => 'No ideas came back';

  @override
  String get drSaved => 'Saved to your recipes';

  @override
  String get drSearchSuper => 'Search supermarket...';

  @override
  String get drNoSuper => 'We couldn\'t find that supermarket.';

  @override
  String get drTitlePantry => 'What can I cook with this?';

  @override
  String get drTitle => 'Personalised ideas';

  @override
  String get drNewIdeas => 'New ideas';

  @override
  String get drWithPantry => 'With what I have';

  @override
  String get drPantryLoading => 'Checking your pantry…';

  @override
  String get drPantryEmpty =>
      'Your pantry is empty: add what you have at home to get ideas with it.';

  @override
  String drPantryUse(int count) {
    return 'We\'ll use $count items from your pantry, starting with what expires first.';
  }

  @override
  String get drCraving => 'What do you fancy?';

  @override
  String get drSupers => 'Supermarkets';

  @override
  String get drSupersHint =>
      'Optional. If you don\'t pick any, the recipes work for any supermarket.';

  @override
  String get drGoalTitle => 'Goal';

  @override
  String get drDietTitle => 'Diet';

  @override
  String drDietLocked(String diet) {
    return 'We use the diet from your profile: $diet';
  }

  @override
  String get drAllergyTitle => 'Intolerances and allergies';

  @override
  String get drAllergyHint => 'They\'ll never appear in the recipes.';

  @override
  String get drAppliances => 'Appliances';

  @override
  String get drMaxCost => 'Maximum cost per serving';

  @override
  String get drMaxCostHint => 'Optional, e.g. 2.50';

  @override
  String get drSearching => 'Looking for ideas…';

  @override
  String get drSeeIdeas => 'See ideas';

  @override
  String drAddedToShop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count items to the shopping list',
      one: 'Added to the shopping list',
    );
    return '$_temp0';
  }

  @override
  String get drAddFail =>
      'Couldn\'t add to the shopping list. Check your connection and try again.';

  @override
  String drProteinShort(String grams) {
    return 'P: ${grams}g';
  }

  @override
  String get drCostTip =>
      'Approximate: prices from your receipts or, if none, average supermarket prices.';

  @override
  String drPerServing(String price) {
    return '≈ $price/serving';
  }

  @override
  String get drHave => 'You have:';

  @override
  String get drMissing => 'You need:';

  @override
  String get drAddedShort => 'Added to shopping';

  @override
  String get drAddMissing => 'Add what\'s missing';

  @override
  String get drSavedShort => 'Saved';

  @override
  String get drSaveToRecipes => 'Save to my recipes';

  @override
  String taskKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bano': 'Bathroom',
      'ropa': 'Laundry',
      'compra': 'Shopping',
      'basura': 'Trash',
      'platos': 'Dishes',
      'limpieza': 'Cleaning',
      'plantas': 'Plants',
      'cama': 'Bed',
      'mascota': 'Pet',
      'cocinar': 'Cooking',
      'pagos': 'Payments',
      'mantenimiento': 'Maintenance',
      'other': 'Task',
    });
    return '$_temp0';
  }

  @override
  String taskPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'dishes': 'Do the dishes',
      'vacuum': 'Vacuum',
      'bathroom': 'Clean the bathroom',
      'laundry': 'Do the laundry',
      'trash': 'Take out the trash',
      'shopping': 'Do the shopping',
      'plants': 'Water the plants',
      'other': 'Change the sheets',
    });
    return '$_temp0';
  }

  @override
  String get recQuick => 'Quick';

  @override
  String get recLight => 'Light';

  @override
  String get recFreezer => 'Freezable';

  @override
  String get recSearchHint => 'Search by name or ingredient';

  @override
  String get recSort => 'Sort';

  @override
  String get recSortRecent => 'Newest';

  @override
  String get recSortAz => 'A to Z';

  @override
  String get recSortFastest => 'Quickest first';

  @override
  String get recSortLightest => 'Fewest calories first';

  @override
  String get recClearFilters => 'Clear filters';

  @override
  String get recMore => 'More';

  @override
  String get recLess => 'Less';

  @override
  String get planBusyAware => 'Plan around my calendar';

  @override
  String get planBusyAwareHint =>
      'Busy days get quick or frozen meals, batch cooking goes to the freest day and tasks without a time go into a free slot. Applies when you make the plan.';

  @override
  String get planBusyDay => 'Busy day';

  @override
  String get nutAlternate => 'Every other day';

  @override
  String get nutAlternateSub =>
      'I cook extra and eat the leftovers the next day';

  @override
  String get planHowYouCook => 'How you cook';

  @override
  String get planModeDaily => 'Daily';

  @override
  String get planModeAlternate => 'Every 2 days';

  @override
  String get planModeBatch => 'Batch';

  @override
  String get planLeftoverMeals => 'What repeats the next day';

  @override
  String get planLeftover => 'Yesterday\'s leftovers';

  @override
  String get planOldTapersTitle => 'Containers from the old plan';

  @override
  String planOldTapersBody(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count containers',
      one: '1 container',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'are',
      one: 'is',
    );
    return '$_temp0 in the fridge $_temp1 no longer in the new plan: $names. Remove them from My kitchen?';
  }

  @override
  String get planOldTapersKeep => 'Keep them';

  @override
  String get hhCreateError => 'Couldn\'t create the home';

  @override
  String get hhJoinTitle => 'Join a home';

  @override
  String get hhInviteCode => 'Invite code';

  @override
  String get hhJoin => 'Join';

  @override
  String get hhCodeFormat => 'The code has 8 letters and numbers';

  @override
  String get hhCodeInvalid => 'Invalid or expired code';

  @override
  String get hhCodeCreateError => 'Couldn\'t create the code';

  @override
  String get hhThisMember => 'this member';

  @override
  String hhRemoveMemberTitle(String name) {
    return 'Remove $name from the home?';
  }

  @override
  String get hhRemoveMemberBody =>
      'They\'ll stop seeing the shopping, pantry and plan.';

  @override
  String get hhRemoveError => 'Couldn\'t remove';

  @override
  String get hhAddGuestTitle => 'Add person without account';

  @override
  String get hhAddGuestBody =>
      'For someone at home who doesn\'t use the app. You can assign them tasks and log the ones they do.';

  @override
  String get hhAddError => 'Couldn\'t add';

  @override
  String hhRemoveGuestTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get hhRemoveGuestBody =>
      'Their points will be deleted and their tasks left unassigned.';

  @override
  String get hhLeaveTitle => 'Leave the home?';

  @override
  String get hhLeaveBody =>
      'You\'ll stop seeing its data. To come back you\'ll need a new code.';

  @override
  String get hhLeave => 'Leave';

  @override
  String get hhLeaveError => 'Couldn\'t leave the home';

  @override
  String get hhNameTitle => 'Home name';

  @override
  String get hhRenameError => 'Couldn\'t rename';

  @override
  String get hhDeleteAccountTitle => 'Delete your account?';

  @override
  String get hhDeleteAccountBody =>
      'Your account and data will be deleted. If you\'re the only person in the home, the whole home too. This can\'t be undone.';

  @override
  String get hhDeleteConfirm => 'Delete';

  @override
  String get hhDeleteAccountError => 'Couldn\'t delete the account';

  @override
  String get hhDeleteAccount => 'Delete my account';

  @override
  String get hhMyHome => 'My home';

  @override
  String get hhSignOut => 'Sign out';

  @override
  String get hhNoHome => 'You don\'t belong to a home yet.';

  @override
  String get hhCreateHome => 'Create a new home';

  @override
  String get hhJoinExisting => 'Join an existing home';

  @override
  String get hhRename => 'Rename home';

  @override
  String hhPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A home of $count people.',
      one: 'Your home, just you for now.',
    );
    return '$_temp0';
  }

  @override
  String hhMembers(int count) {
    return 'Members ($count)';
  }

  @override
  String get hhAdmin => 'Admin';

  @override
  String get hhRemoveFromHome => 'Remove from home';

  @override
  String get hhYou => 'You';

  @override
  String get hhNoAccount => 'No account';

  @override
  String get hhLeaveHome => 'Leave home';

  @override
  String get hhSettings => 'Home and settings';

  @override
  String get modeTitle => 'How you use PrezHome';

  @override
  String get modeHint =>
      'Choose what you want to see. You can change it anytime.';

  @override
  String get modeCustomHint =>
      'You\'ve set it up your own way. Pick a mode to go back to one of these.';

  @override
  String get modeEssential => 'Essential';

  @override
  String get modeEssentialSub => 'Shopping, pantry and what to eat';

  @override
  String get modeKitchen => 'Kitchen';

  @override
  String get modeKitchenSub => 'The essentials plus batch cooking and calories';

  @override
  String get modeComplete => 'Complete';

  @override
  String get modeCompleteSub => 'Everything: shared chores, points and cooking';

  @override
  String get hhAppearance => 'Appearance';

  @override
  String get hhPhoneAlerts => 'Phone notifications';

  @override
  String get hhYourData => 'Your data';

  @override
  String get hhYourDataSub =>
      'Charts for spending, shopping, cooking and tasks';

  @override
  String get hhExpenses => 'Spending and receipts';

  @override
  String get hhExpensesSub => 'Budget, scanned receipts and monthly spending';

  @override
  String get hhYourPlan => 'Your plan';

  @override
  String get hhYourPlanSub => 'Uses left this month';

  @override
  String get hhNutrition => 'My nutrition profile';

  @override
  String get hhNutritionSub => 'Calorie goal, preferences and assistant';

  @override
  String get hhInvite => 'Invite someone';

  @override
  String get hhCreateCode => 'Create code';

  @override
  String get hhCopy => 'Copy';

  @override
  String get hhCodeCopied => 'Code copied';

  @override
  String hhValidUntil(String date) {
    return 'Valid until $date';
  }

  @override
  String get hhNewCode => 'New code';

  @override
  String get hhChoose => 'Choose';

  @override
  String get hhSupersHint =>
      'Recipes will adapt to what your supermarkets sell. Optional.';

  @override
  String get hhNoSuper => 'No supermarket chosen.';

  @override
  String get hhCountryError => 'Couldn\'t change the country';

  @override
  String get hhWhereShop => 'Where do you shop?';

  @override
  String get hhPickMany => 'You can pick several. Optional.';

  @override
  String get hhSaveError => 'Couldn\'t save';

  @override
  String themeMode(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'claro': 'Light',
      'oscuro': 'Dark',
      'other': 'System',
    });
    return '$_temp0';
  }

  @override
  String get bcNotFound =>
      'I don\'t know that code. Look it up in the store or type it: next time I\'ll recognise it.';

  @override
  String get bcTitle => 'Scan barcode';

  @override
  String get bcSearching => 'Looking up the product…';

  @override
  String get bcNoPermission =>
      'I need camera permission to scan the code. You can grant it in your phone settings.';

  @override
  String get bcCameraError =>
      'Couldn\'t open the camera. You can add the product by hand from the pantry.';

  @override
  String planFeature(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'scan_ticket': 'Scan receipts',
      'recipes': 'Ideas and recipes',
      'meal_photo': 'Photos of meals, the fridge and medicines',
      'other': 'Recipes from a link',
    });
    return '$_temp0';
  }

  @override
  String puPlanName(String plan) {
    String _temp0 = intl.Intl.selectLogic(plan, {
      'pro': 'Pro plan',
      'other': 'Free plan',
    });
    return '$_temp0';
  }

  @override
  String get puExplain =>
      'Pantry, shopping, tasks and the plan have no limit. This is what you have left this month; it resets on the 1st. If something fails, it doesn\'t count.';

  @override
  String get puGoPro => 'Go Pro';

  @override
  String puLeft(int left, int limit) {
    return '$left of $limit left';
  }

  @override
  String get psTitle => 'Shopping stats';

  @override
  String get psMostBought => 'What you buy most';

  @override
  String get psMostSpent => 'Where you spend most';

  @override
  String get psPriciest => 'Most expensive (per unit)';

  @override
  String get psHistory => 'Your shopping history';

  @override
  String psTotal(String amount) {
    return 'Total recorded spending: $amount';
  }

  @override
  String get psNoPrices => 'Not enough price data yet.';

  @override
  String get psEmptyTitle => 'No stats yet';

  @override
  String get psEmptyBody =>
      'Scan your receipts and you\'ll see what you buy most, where you spend most and the priciest products.';

  @override
  String get meals => 'Meals';

  @override
  String get mcNoHome => 'You don\'t belong to a home.';

  @override
  String mcPrep(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'compra': 'Shopping',
      'cocina': 'Cook',
      'other': 'Take out',
    });
    return '$_temp0';
  }

  @override
  String get mcPlanIt => 'Plan it';

  @override
  String get mcSeeInPlan => 'See in plan';

  @override
  String get mcNothing => 'Nothing planned this day.';

  @override
  String get tasks => 'Tasks';

  @override
  String proPeriod(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'annual': 'Yearly',
      'sixMonth': 'Every 6 months',
      'threeMonth': 'Every 3 months',
      'twoMonth': 'Every 2 months',
      'monthly': 'Monthly',
      'weekly': 'Weekly',
      'lifetime': 'Lifetime',
      'other': 'Pro',
    });
    return '$_temp0';
  }

  @override
  String get proAlready => 'You already have Pro';

  @override
  String get proMoreUses => 'More uses every month';

  @override
  String get proRestSame =>
      'Everything else stays the same: unlimited and for the whole home.';

  @override
  String get proFree => 'Free';

  @override
  String get proSoon => 'Pro will be available very soon.';

  @override
  String get proNothingToRestore => 'No purchases to restore.';

  @override
  String get proRestore => 'Restore purchases';

  @override
  String get proRenews =>
      'Renews automatically. Cancel anytime from the store.';

  @override
  String get proTerms => 'Terms';

  @override
  String get proPrivacy => 'Privacy';

  @override
  String get aiSaveError => 'Error saving';

  @override
  String get aiStoreProduct => 'Supermarket product';

  @override
  String get aiRemoveProduct => 'Remove product';

  @override
  String get aiEditTitle => 'Edit product';

  @override
  String get aiAddTitle => 'Add to pantry';

  @override
  String get aiChangePhoto => 'Change photo';

  @override
  String get aiProductType => 'Product type';

  @override
  String get aiWhatIsIt => 'What is it?';

  @override
  String aiDishKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'ingredient': 'Cooking ingredient',
      'base': 'Ready-made base',
      'other': 'Ready-to-eat dish',
    });
    return '$_temp0';
  }

  @override
  String get aiSearchStore => 'Search the supermarket';

  @override
  String get aiSearchStoreLong => 'Find the supermarket product with photo';

  @override
  String get aiQuickAdd => 'Add the usual ones with one tap';

  @override
  String get aiLocation => 'Location';

  @override
  String get aiCategory => 'Category';

  @override
  String get aiQuantity => 'Quantity';

  @override
  String get aiUnit => 'Unit';

  @override
  String get aiServings => 'Servings it makes (optional)';

  @override
  String get aiFrozenDate => 'Freezing date';

  @override
  String get aiFrozenOn => 'Frozen on (optional)';

  @override
  String get aiWillEstimate =>
      'We\'ll work out how long it keeps in the freezer.';

  @override
  String aiBestBefore(String date) {
    return 'Best before $date (approx.).';
  }

  @override
  String get aiExpiryDate => 'Expiry date';

  @override
  String get aiExpires => 'Expires on';

  @override
  String get aiExpiresApprox => 'Expires on (approx.)';

  @override
  String get aiNotToList => 'Don\'t add to shopping list';

  @override
  String get aiStaplesSub => 'Staples you always have';

  @override
  String get aiSaveChanges => 'Save changes';

  @override
  String get aiSaveNew => 'Save to pantry';

  @override
  String get kzMyKitchen => 'My kitchen';

  @override
  String kzSoonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expiring soon',
      one: '1 expiring soon',
    );
    return '$_temp0';
  }

  @override
  String kzExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expired',
      one: '1 expired',
    );
    return '$_temp0';
  }

  @override
  String get kzEmpty => 'Empty';

  @override
  String get kzAllGood => 'All good';

  @override
  String get phStore => 'Pick supermarket product';

  @override
  String get phCamera => 'Take a photo';

  @override
  String get phGallery => 'Choose from gallery';

  @override
  String get phError => 'Couldn\'t change the photo';

  @override
  String get psStoreTitle => 'Supermarket products';

  @override
  String psStoreTitleOf(String store) {
    return '$store products';
  }

  @override
  String get psHint => 'Milk, Greek yogurt, detergent…';

  @override
  String get psTypeHint => 'Type a product and tap search.';

  @override
  String get psThrottled =>
      'Too many searches in a row. Try again in a minute.';

  @override
  String get psOffline => 'No internet connection. You can still add it.';

  @override
  String get psDown =>
      'Product search isn\'t responding. Try later or add it anyway.';

  @override
  String get psNotInStore =>
      'It\'s not in the supermarket. You can still add it.';

  @override
  String psNoResultsIn(String store) {
    return 'No results in $store. These are from other supermarkets.';
  }

  @override
  String psNotYet(String store) {
    return 'We don\'t have $store products yet. These are from other supermarkets.';
  }

  @override
  String get psOffData => 'Data from Open Food Facts.';

  @override
  String psMemberPrice(String price) {
    return '$price with Lidl Plus';
  }

  @override
  String psPriceFrom(String date) {
    return 'from $date';
  }

  @override
  String psAddAsIs(String q) {
    return 'Add \"$q\" without picking a product';
  }

  @override
  String get offlineExplain =>
      'Shopping and pantry still work; changes sync when you\'re back online.';

  @override
  String get offlineNow => 'Offline right now';

  @override
  String streakMilestone(int days) {
    return '$days days in a row!';
  }

  @override
  String streakMilestoneSub(int next) {
    return 'Milestone reached. Next: $next days.';
  }

  @override
  String streakDoneSub(int next) {
    return 'Today counts. Next milestone: $next days.';
  }

  @override
  String get streakKeepSub => 'Tick off a task or log a meal to keep going.';

  @override
  String get streakStart => 'Start your streak';

  @override
  String get streakStartSub => 'Tick off a task or log a meal today.';

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days in a row',
      one: '1 day in a row',
    );
    return '$_temp0';
  }

  @override
  String get syncSaved => 'Saved. It will sync when the connection is back.';

  @override
  String get fzTitle => 'Save servings in the freezer?';

  @override
  String get fzSave => 'Save in the freezer';

  @override
  String get notNow => 'Not now';

  @override
  String get fastIn => 'Fasting';

  @override
  String get fastCanEat => 'You can eat';

  @override
  String fastLeft(String left, String time) {
    return '$left left · You eat at $time';
  }

  @override
  String fastUntil(String time) {
    return 'Until $time';
  }

  @override
  String get shWeekReady =>
      'Your week is ready: lunches, dinners and shopping list';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String psSummary(int distinct, int lines) {
    return '$distinct different products · $lines purchases';
  }

  @override
  String get errNoConnection =>
      'Looks like there\'s no connection. Try again in a moment.';

  @override
  String get errBadLogin => 'The email or password is wrong.';

  @override
  String get errConfirmEmail =>
      'Confirm your email (check your inbox) and try again.';

  @override
  String get errSession => 'Your session expired. Please sign in again.';

  @override
  String get errPermission =>
      'You don\'t have permission to do this in this home.';

  @override
  String get errRateLimit => 'Too many requests in a row. Try again later.';

  @override
  String get errExists => 'That already exists.';

  @override
  String get errUpload => 'Couldn\'t upload the image. Try a smaller one.';

  @override
  String get errGeneric => 'Something went wrong. Try again.';

  @override
  String get errBadQuantity => 'Enter a valid quantity.';

  @override
  String get errRecipeComplete => 'Couldn\'t complete the recipe';

  @override
  String get errRecipeImport => 'Couldn\'t import the recipe from that link';

  @override
  String get someone => 'Someone';

  @override
  String get reward => 'Reward';

  @override
  String remKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tasks': 'Tasks with a time',
      'notes': 'Notes with a reminder',
      'kitchen': 'Freezer and cooking',
      'expiry': 'Expiring products',
      'house': 'Pets, bills and more',
      'meds': 'Medicine doses',
      'other': 'House week',
    });
    return '$_temp0';
  }

  @override
  String remTaskOne(String title) {
    return 'Time for: $title';
  }

  @override
  String remTaskMany(int count) {
    return '$count tasks due';
  }

  @override
  String get remTaskOneBody => 'When you finish, tick it off to earn points.';

  @override
  String remTaskManyBody(String list) {
    return '$list. Tick them off when done to earn points.';
  }

  @override
  String remExpiryOne(String name) {
    return 'Expires tomorrow: $name';
  }

  @override
  String remExpiryMany(int count) {
    return '$count products expire tomorrow';
  }

  @override
  String get remExpiryBody =>
      'Cook with it today or freeze what you won\'t use.';

  @override
  String remStreakMilestone(int days) {
    return 'You reach $days days today';
  }

  @override
  String get remStreakMilestoneBody =>
      'Tick off a task or log a meal to celebrate.';

  @override
  String remStreakDays(int days) {
    return '$days days of keeping the home on track';
  }

  @override
  String get remStreakDaysBody =>
      'Tick off a task or log a meal to keep your streak.';

  @override
  String get remHowIsHome => 'How\'s the home today?';

  @override
  String get remHowIsHomeBody =>
      'One small thing adds another day to your streak.';

  @override
  String get remStreakAlive => 'Your streak is still alive';

  @override
  String get remStreakAliveBody =>
      'Log what you ate or tick off a task before bed.';

  @override
  String listAnd(String head, String last) {
    return '$head and $last';
  }

  @override
  String listMore(String items, int count) {
    return '$items and $count more';
  }

  @override
  String get planMovedLater => 'I\'ll leave it for another time';

  @override
  String get planTheDish => 'the dish';

  @override
  String planMovedTo(String recipe, String day) {
    return 'Moved $recipe to $day';
  }

  @override
  String weekday(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'Monday',
      '2': 'Tuesday',
      '3': 'Wednesday',
      '4': 'Thursday',
      '5': 'Friday',
      '6': 'Saturday',
      'other': 'Sunday',
    });
    return '$_temp0';
  }

  @override
  String weekdayShortName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'Mon',
      '2': 'Tue',
      '3': 'Wed',
      '4': 'Thu',
      '5': 'Fri',
      '6': 'Sat',
      'other': 'Sun',
    });
    return '$_temp0';
  }

  @override
  String get prepShopTitle => 'Do the shopping';

  @override
  String prepShopLine(String day) {
    return 'To batch cook on $day';
  }

  @override
  String get prepCookTitle => 'Batch cook';

  @override
  String get prepAutoTapers =>
      'Containers are added to My kitchen automatically';

  @override
  String get prepThawTitle => 'From freezer to fridge';

  @override
  String prepThawLine(String recipe, int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count containers',
      one: '1 container',
    );
    return '$recipe: $_temp0 for $day';
  }

  @override
  String get taperFresh => 'freshly made';

  @override
  String taperFridge(String days) {
    return 'fridge for $days';
  }

  @override
  String taperFreezer(String days) {
    return 'freezer for $days';
  }

  @override
  String stepPrepare(String recipe) {
    return 'Prepare $recipe';
  }

  @override
  String stepUseAppliance(String appliance, String recipes) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Turn on the oven',
      'stovetop': 'Turn on the stove',
      'pot': 'Turn on the pot',
      'airfryer': 'Turn on the air fryer',
      'microwave': 'Turn on the microwave',
      'blender': 'Turn on the blender',
      'other': 'Use $appliance',
    });
    return '$_temp0 for $recipes';
  }

  @override
  String comidasTab(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'plan': 'Plan',
      'recipes': 'Recipes',
      'other': 'Diary',
    });
    return '$_temp0';
  }

  @override
  String bannerExpiring(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Expiring soon',
    );
    return '$_temp0';
  }

  @override
  String get bannerIdeas => 'Ideas';

  @override
  String get bannerHide => 'Hide until tomorrow';

  @override
  String get loading => 'Loading';

  @override
  String get mascot => 'Mascot';

  @override
  String voiceStep(int n) {
    return 'Step $n.';
  }

  @override
  String voiceTime(String what) {
    return 'Time\'s up. $what.';
  }

  @override
  String get voiceLastStep => 'It\'s the last step.';

  @override
  String get voiceNoTime => 'This step has no time.';

  @override
  String voiceTimer(int minutes) {
    return '$minutes minute timer.';
  }

  @override
  String get voiceNoTimers => 'No timers.';

  @override
  String get voiceStopped => 'Stopped.';

  @override
  String get voiceNoIngredients => 'No ingredient list.';

  @override
  String unitOne(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'unit',
      'diente': 'clove',
      'loncha': 'slice',
      'lata': 'can',
      'bote': 'jar',
      'bolsa': 'bag',
      'comida': 'meal',
      'cucharada': 'tbsp',
      'cucharadita': 'tsp',
      'pizca': 'pinch',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitMany(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'units',
      'diente': 'cloves',
      'loncha': 'slices',
      'lata': 'cans',
      'bote': 'jars',
      'bolsa': 'bags',
      'comida': 'meals',
      'cucharada': 'tbsp',
      'cucharadita': 'tsp',
      'pizca': 'pinches',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitShort(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'pc',
      'cucharada': 'tbsp',
      'cucharadita': 'tsp',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitToTaste(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'a_ojo': 'by eye',
      'other': 'to taste',
    });
    return '$_temp0';
  }

  @override
  String aiItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'hogar': 'Home/Cleaning',
      'other': 'Food',
    });
    return '$_temp0';
  }

  @override
  String aiKindShort(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'prep': 'Prepared',
      'dish': 'Ready dish',
      'other': 'Ingredient',
    });
    return '$_temp0';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get hhSettingsSub => 'Usage mode, appearance, alerts and country';

  @override
  String get hhCustomizeHomeSub => 'Cards and shortcuts on Today';

  @override
  String get tskWeekShare => 'This week\'s share';

  @override
  String get tskWeekShareEmpty => 'Nobody has done any tasks this week yet.';

  @override
  String get tskYourTurn => 'Your turn';

  @override
  String get tskYouShort => 'You';

  @override
  String get shopInStore => 'Store mode';

  @override
  String shopInStoreAt(String store) {
    return 'You\'re at $store';
  }

  @override
  String get planCookNow => 'Time to cook';

  @override
  String get planEaten => 'Eaten';

  @override
  String get rdToShopping => 'Add to list';

  @override
  String get rdInList => 'On the list';

  @override
  String get shopCompare => 'Compare stores';

  @override
  String get shopCompareTitle => 'Where is it cheapest?';

  @override
  String get shopCompareCheapest => 'Cheapest';

  @override
  String shopCompareFound(int found, int total) {
    return '$found of $total products';
  }

  @override
  String shopCompareCommon(int count) {
    return 'Compared on the $count products every store has';
  }

  @override
  String get shopComparePartial => 'Few products';

  @override
  String get shopComparePartialWhy =>
      'Their website lists almost no prices. Scan a receipt from there to see yours.';

  @override
  String get shopCompareFromTickets => 'Receipt price';

  @override
  String get shopCompareSetMain => 'Shop here';

  @override
  String get shopCompareIsMain => 'Your store';

  @override
  String get shopCompareNote =>
      'Prices from each store\'s website (updated every Monday) and from scanned receipts. In-store prices may differ.';

  @override
  String get shopCompareEmpty =>
      'We couldn\'t find your products in any store.';

  @override
  String get shopCompareError => 'Couldn\'t compare.';

  @override
  String get shopCompareRetry => 'Try again';

  @override
  String shopCompareMissing(String names) {
    return 'Not found: $names';
  }

  @override
  String get shopCompareOneStore => '1 store';

  @override
  String get shopCompareTwoStores => 'Split in 2';

  @override
  String shopCompareSplitSave(String amount) {
    return 'Save ≈ $amount';
  }

  @override
  String get shopCompareSplitSame => 'Same price split or at 1 store';

  @override
  String shopCompareSplitCombined(String total) {
    return 'Combined total: ≈ $total';
  }

  @override
  String get shopCompareSplitOnlyHere => 'Only here';

  @override
  String shopCompareMissingOne(String name) {
    return 'no $name';
  }

  @override
  String shopCompareMissingMany(int count) {
    return '$count missing';
  }

  @override
  String get shopCompareNotHere => 'No data';

  @override
  String get shopCompareNotCounted => 'not in total';

  @override
  String shopCompareSplitMissing(String names) {
    return 'Kept in this list: $names';
  }

  @override
  String get shopCompareSplitBtn => 'Split into 2 lists';

  @override
  String shopCompareSplitDone(
    String storeA,
    int countA,
    String storeB,
    int countB,
  ) {
    return 'List split: $storeA ($countA) and $storeB ($countB)';
  }

  @override
  String get shopCompareScopeNearby => 'Near you';

  @override
  String get shopCompareScopeMine => 'Your stores';

  @override
  String get shopCompareScopeAll => 'All';

  @override
  String get shopCompareLocating => 'Finding stores near you…';

  @override
  String shopCompareNearbyCount(int count) {
    return '$count stores nearby';
  }

  @override
  String get shopCompareChangePlace => 'Change area';

  @override
  String get shopCompareUseGps => 'Use my location';

  @override
  String get shopComparePlaceHint => 'City or postcode (e.g. Barcelona)';

  @override
  String get shopCompareSearch => 'Search';

  @override
  String get shopCompareLocationDenied =>
      'No location access. Enter a city or postcode:';

  @override
  String get shopComparePlaceNotFound =>
      'Couldn\'t find that area. Try another city or postcode.';

  @override
  String shopCompareNearbyNoCatalog(String names) {
    return 'Also nearby (no online catalog): $names. Scan a receipt from them to include their prices.';
  }

  @override
  String shopCompareNearbyEmpty(String place) {
    return 'We don\'t have prices in $place yet to compare this list.';
  }

  @override
  String get shopCompareShowAll => 'Show all stores';

  @override
  String get hhDetectNearby => 'Detect nearby stores';

  @override
  String hhDetectedIn(String place) {
    return 'Found in $place';
  }

  @override
  String get tskCatchUp => 'Catch up';

  @override
  String get tskCatchUpExplain =>
      'Repeating tasks jump to their next time and one-off tasks move to today. They aren\'t marked done and earn no points.';

  @override
  String get tskCaughtUp => 'Done, you\'re caught up';

  @override
  String get captureTitle => 'Jot down';

  @override
  String get captureToShopping => 'Shopping';

  @override
  String get captureToPantry => 'At home';

  @override
  String get captureToTask => 'Task';

  @override
  String get captureHintShopping => 'Milk, bread and eggs';

  @override
  String get captureHintPantry => 'What you just bought';

  @override
  String get captureHintTask => 'Call the plumber';

  @override
  String get captureSave => 'Save';

  @override
  String captureDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved',
      one: 'Saved',
    );
    return '$_temp0';
  }

  @override
  String get onbFoodTitle => 'Is there anything someone at home can\'t eat?';

  @override
  String get onbFoodHint =>
      'The meal plan will never suggest it. You can change this in your profile.';

  @override
  String get onbFoodNone => 'We eat everything';

  @override
  String get onbFoodAllergies => 'Allergies or intolerances';

  @override
  String get onbFoodDiet => 'Diet';

  @override
  String get onbFoodVeg => 'Vegetarian';

  @override
  String get onbFoodVegan => 'Vegan';

  @override
  String rdAllergyWarn(String allergen) {
    return 'It contains $allergen and someone at home can\'t have it.';
  }

  @override
  String rdDietWarn(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegana': 'vegan',
      'pescetariana': 'pescatarian',
      'other': 'vegetarian',
    });
    return 'It doesn\'t fit your home\'s diet ($_temp0).';
  }

  @override
  String remDefrostOne(String name) {
    return 'Take $name out of the freezer';
  }

  @override
  String remDefrostMany(int count) {
    return 'Take $count dishes out of the freezer';
  }

  @override
  String get remDefrostBody =>
      'Leave it in the fridge tonight and it\'ll be ready tomorrow.';

  @override
  String get remBatchTomorrow => 'Batch cooking day tomorrow';

  @override
  String remBatchTomorrowBody(int servings) {
    return '$servings servings. Check you have everything before bed.';
  }

  @override
  String get shopShareList => 'Send the list';

  @override
  String shopShareTitle(String name) {
    return 'Shopping list: $name';
  }

  @override
  String get shopShareFooter => 'Made with PrezHome';

  @override
  String get shopShareCopied => 'List copied: paste it wherever you like';

  @override
  String get hhSendInvite => 'Send invite';

  @override
  String hhInviteMessage(String code) {
    return 'Join our home on PrezHome! We\'ll share the meal plan, the shopping list and the chores.\n\n1. Install PrezHome and create your account.\n2. Copy this message and tap \"I\'ve been invited to a home\": the code fills in by itself.\n\nCode: $code';
  }

  @override
  String homeDefrostTomorrow(String names) {
    return 'For tomorrow, take out of the freezer: $names';
  }

  @override
  String get homeDefrostTomorrowSub =>
      'Into the fridge tonight and it\'ll be ready tomorrow';

  @override
  String homeOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count overdue tasks',
      one: '1 overdue task',
    );
    return '$_temp0';
  }

  @override
  String get homeOverdueSub =>
      'Repeating ones move to their next time and one-offs to today';

  @override
  String homeTomorrowTag(String meal) {
    return 'Tomorrow · $meal';
  }

  @override
  String get homeYouHaveAll => 'You have everything at home';

  @override
  String homePutFor(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'lunch': 'Have it for lunch',
      'other': 'Have it for dinner',
    });
    return '$_temp0';
  }

  @override
  String get homeNextWeekEmpty => 'Next week is empty';

  @override
  String get homeNextWeekSub =>
      'I\'ll fill it with what you liked most and leave the list ready.';

  @override
  String get homeNextWeekGo => 'Plan it';

  @override
  String get winsTitle => 'Your month at home';

  @override
  String get winsRescued => 'used before they expired';

  @override
  String get winsThrown => 'thrown away';

  @override
  String get winsMeals => 'meals at home';

  @override
  String get winsTasks => 'chores done';

  @override
  String winsThrownLess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fewer products thrown away than last month',
      one: '1 fewer product thrown away than last month',
    );
    return '$_temp0';
  }

  @override
  String get winsEmpty =>
      'Once you use the pantry, the plan and chores, you\'ll see this month\'s progress here.';

  @override
  String get proHeadline => 'More help with what takes most of your time';

  @override
  String get proHeadlineSub =>
      'Read more receipts, get more recipes from links and photos and more ideas every month. One subscription covers the whole household.';

  @override
  String pantryShelf(String shelf) {
    String _temp0 = intl.Intl.selectLogic(shelf, {
      'preparados': 'Meals and prepared',
      'verduraFruta': 'Fruit and veg',
      'carnePescado': 'Meat and fish',
      'lacteos': 'Dairy and eggs',
      'bebidas': 'Drinks',
      'panCereales': 'Bread, pasta and rice',
      'conservas': 'Tins and jars',
      'dulces': 'Sweets and snacks',
      'otros': 'Other',
      'other': '$shelf',
    });
    return '$_temp0';
  }

  @override
  String homeDoneOf(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get shopPackSizeEdit => 'Pack size…';

  @override
  String shopPackSizeTitle(String name) {
    return 'How much is in each pack of $name?';
  }

  @override
  String get shopPackSizeHint =>
      'For example, 570 g, or 2 pcs in a box of 2 lava cakes. The shopping list will count whole packs and the pantry will subtract only what each recipe uses.';

  @override
  String get shopLeaveStore => 'Leave store mode';

  @override
  String shopAllBoughtAsk(int count) {
    return 'Move all $count items to the cart?';
  }

  @override
  String get shopAllBoughtAskHint =>
      'Then save them at home or scan the receipt.';

  @override
  String get panLevelHalf => 'Half left';

  @override
  String get panLevelLow => 'Running low';

  @override
  String get planShowWeek => 'Show the week';

  @override
  String get planShowDay => 'Show the day';

  @override
  String get compraSubList => 'List';

  @override
  String get compraSubHome => 'At home';

  @override
  String get shopSaveToHome => 'Save at home';

  @override
  String shopSaveToHomeCount(int count) {
    return 'Save at home ($count)';
  }

  @override
  String get stkAlreadyInPantryNotice =>
      'You saved this shop at home recently. By default we\'ll only save prices to avoid duplicates.';

  @override
  String get panSearchHint => 'Search at home…';

  @override
  String get panSearchEmpty => 'Nothing matches that name.';

  @override
  String get panUseSoonTitle => 'Use soon';

  @override
  String get panOpenedBadge => 'Opened';

  @override
  String panPackLabel(String size) {
    return 'Pack $size';
  }

  @override
  String get panMoveZone => 'Move zone';

  @override
  String panMovedTo(String zone) {
    return 'Moved to $zone';
  }

  @override
  String get panThawToFridge => 'To fridge';

  @override
  String get captureVoiceTooltip => 'Voice input';

  @override
  String get captureVoiceListening => 'Listening…';

  @override
  String get captureBarcode => 'Barcode';

  @override
  String get captureTicket => 'Receipt';

  @override
  String get captureRecipe => 'Recipe';

  @override
  String get captureMeal => 'What I ate';

  @override
  String get mealQuickTitle => 'Log what I ate';

  @override
  String get mealQuickHint => 'A cookie, 2 slices of toast with oil…';

  @override
  String get mealQuickSave => 'Log it';

  @override
  String get mealQuickPhoto => 'With a photo';

  @override
  String get mealQuickRepeat => 'The usual';

  @override
  String mealQuickDone(String name, String kcal) {
    return 'Logged: $name · $kcal kcal';
  }

  @override
  String mealQuickDoneNoKcal(String name) {
    return 'Logged: $name. Couldn\'t work out the calories; add them from the diary.';
  }

  @override
  String get mealQuickError => 'Couldn\'t log it. Try again.';

  @override
  String get onbCountryLabel => 'Country';

  @override
  String get onbPickCountry => 'Choose your country';

  @override
  String get onbSummaryTitle => 'Your home at a glance';

  @override
  String get recFilterReady => 'With what I have';

  @override
  String recPantryReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You can make $count of your recipes right now',
      one: 'You can make 1 of your recipes right now',
    );
    return '$_temp0';
  }

  @override
  String get rdCookedIt => 'I cooked it';

  @override
  String get rdCookedShort => 'Done';

  @override
  String get pcTitle => 'Enjoy your meal!';

  @override
  String get pcDeductTitle => 'Deduct from At home';

  @override
  String pcDeductSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredients will be updated',
      one: '1 ingredient will be updated',
    );
    return '$_temp0';
  }

  @override
  String get pcNoIngredients => 'No ingredients to deduct from At home.';

  @override
  String get pcAddFromPantry => 'Add something from the pantry';

  @override
  String get pcEditHint =>
      'Tap the amounts if you used something else: the app will learn it.';

  @override
  String get pcLearnNote =>
      'Got it. Next time you cook this recipe I\'ll do it this way.';

  @override
  String get pcNotUsed => 'Not used';

  @override
  String get pcPickTitle => 'What else did you use?';

  @override
  String get pcSearchPantry => 'Search the pantry';

  @override
  String pcMoreItems(int count) {
    return 'and $count more';
  }

  @override
  String get pcLeftoversTitle => 'Any leftovers?';

  @override
  String get pcLeftoversHint => 'Save them as a ready meal in At home';

  @override
  String get pcFridgeLabel => 'Fridge (container)';

  @override
  String get pcFridgeHint => 'Keeps ~3 days';

  @override
  String get pcFreezerLabel => 'Freezer';

  @override
  String get pcFreezerGreat => 'Freezes great';

  @override
  String get pcFreezerHint => 'Ready for another day';

  @override
  String pcServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings',
      one: '1 serving',
      zero: '0',
    );
    return '$_temp0';
  }

  @override
  String get pcConfirm => 'Save to At home';

  @override
  String get pcJustClose => 'Done';

  @override
  String pcSummaryDeducted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredients deducted',
      one: '1 ingredient deducted',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFridge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings in fridge',
      one: '1 serving in fridge',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFreezer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings in freezer',
      one: '1 serving in freezer',
    );
    return '$_temp0';
  }

  @override
  String get pcUndone => 'Changes undone';

  @override
  String get arImportFromPhoto => 'Upload screenshot or photo';

  @override
  String get arImportPhotoHint =>
      'If the recipe only appears on screen or paper, upload a screenshot.';

  @override
  String get hhPacks => 'Usual pack sizes';

  @override
  String get hhPacksSub =>
      'What each pack you always buy holds: chickpeas 570 g, milk 1 L. Shopping counts whole packs and At home subtracts what each recipe uses.';

  @override
  String get packsEmpty =>
      'No pack sizes saved yet. Add the ones you always buy in the same size.';

  @override
  String get packsAdd => 'Add pack size';

  @override
  String get packsNameHint => 'Product (e.g. chickpeas)';

  @override
  String get hhLearned => 'What the app has learned';

  @override
  String get hhLearnedShort => 'Packs per store and what you use when cooking';

  @override
  String get hhLearnedSub =>
      'What the app has learned from how you shop and cook. Tap to change it, or delete it and the app will work it out again.';

  @override
  String get learnedWhichStore => 'Which store?';

  @override
  String get learnedAnyStore => 'Any store';

  @override
  String get learnedCooking => 'When cooking';

  @override
  String get learnedCookingSub =>
      'What you corrected in “Deduct from At home”. Used every time you cook that recipe, also when the plan deducts.';

  @override
  String learnedPerRecipe(String amount) {
    return '$amount per recipe';
  }

  @override
  String get learnedCounting => 'How you count it';

  @override
  String get learnedCountingSub =>
      'What you chose in “Count in” on the shopping list.';

  @override
  String get learnedZones => 'Where you keep it';

  @override
  String get learnedZonesSub =>
      'Products you moved. Next time they come home they\'ll go there (leftover tubs and dishes don\'t count).';

  @override
  String get learnedExpiry => 'How long they last';

  @override
  String get learnedExpirySub =>
      'How long products last when you corrected their date, counting from when they come home.';

  @override
  String learnedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get learnedEmpty =>
      'Nothing learned yet. When you change a pack in the shopping list or correct what leaves the pantry after cooking, it will show here.';

  @override
  String packsForStore(String store) {
    return 'At $store';
  }

  @override
  String get hhPacksShort => 'Chickpeas 570 g, milk 1 L…';

  @override
  String get captureToNote => 'Note';

  @override
  String get captureHintNote => 'Whatever\'s on your mind';

  @override
  String get inboxTitle => 'To sort';

  @override
  String get inboxHint =>
      'What you jotted with +. Tap it to send it to shopping, make it a task or get a reminder.';

  @override
  String get inboxEmptyTitle => 'Nothing to sort';

  @override
  String get inboxEmptyHint =>
      'Jot anything with + and decide later what it is.';

  @override
  String get inboxToShopping => 'To shopping';

  @override
  String get inboxToTask => 'Make it a task';

  @override
  String get inboxRemind => 'Remind me…';

  @override
  String get inboxDone => 'Done (delete)';

  @override
  String get inboxToShoppingDone => 'Sent to shopping';

  @override
  String get inboxToTaskDone => 'It\'s a task now';

  @override
  String inboxPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things to sort',
      one: '1 thing to sort',
    );
    return '$_temp0';
  }

  @override
  String get inboxPendingSub => 'What you jotted with +';

  @override
  String get remNoteBody => 'You noted this for now.';

  @override
  String planEveryMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Every $months months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String planEveryYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Every $years years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String maintPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'fridge': 'Clean the fridge',
      'washer': 'Clean the washing machine',
      'filters': 'Clean the filters',
      'oven': 'Clean the oven',
      'mattress': 'Flip the mattress',
      'curtains': 'Wash the curtains',
      'boiler': 'Boiler service',
      'smoke': 'Test the smoke alarm',
      'radiators': 'Bleed the radiators',
      'heater': 'Check the water heater',
      'other': 'Car inspection',
    });
    return '$_temp0';
  }

  @override
  String get tskMaintTitle => 'Home maintenance';

  @override
  String get tskMaintHint =>
      'Things that come up every few months. We\'ll remind you when they\'re due.';

  @override
  String get tskMaintSuggest => 'Add with one tap';

  @override
  String tskMaintNext(String date) {
    return 'Due $date';
  }

  @override
  String get tskMaintAsk => 'When did you last do it?';

  @override
  String get tskMaintDueNow => 'It\'s due now';

  @override
  String get tskMaintDueNowSub => 'It\'ll show up in today\'s tasks';

  @override
  String get tskMaintRecent => 'I did it recently';

  @override
  String tskMaintRecentSub(String when) {
    return 'Back $when';
  }

  @override
  String get tskMaintAdded => 'Added to maintenance';

  @override
  String get tskMaintHide => 'Hide suggestions';

  @override
  String tskMaintMore(int count) {
    return 'Show $count more';
  }

  @override
  String get pcDiaryTitle => 'Log it in my diary';

  @override
  String pcDiarySub(int kcal) {
    return '1 serving · $kcal kcal, in the current meal';
  }

  @override
  String get pcDiaryOnly => 'Log in my diary';

  @override
  String get pcSummaryDiary => 'Logged in your diary';

  @override
  String get hhLookTitle => 'Style';

  @override
  String hhLookName(String look) {
    String _temp0 = intl.Intl.selectLogic(look, {
      'calida': 'Warm kitchen',
      'other': 'Classic',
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
      other: '$n servings',
      one: '1 serving',
    );
    return '$_temp0';
  }

  @override
  String get warmCookNow => 'Cook now';

  @override
  String get warmSeePlan => 'See the plan';

  @override
  String get warmToBuy => 'To buy';

  @override
  String get warmUseUp => 'Use it up';

  @override
  String get warmTasks => 'Pending tasks';

  @override
  String warmDoneToday(int n) {
    return '$n done today';
  }

  @override
  String get warmNothingPlanned => 'Nothing planned yet';

  @override
  String get gsTitle => 'Search';

  @override
  String get gsHint => 'Recipes, products, tasks…';

  @override
  String get gsTip =>
      'Search your list, what you have at home, your recipes and tasks.';

  @override
  String get gsClear => 'Clear';

  @override
  String gsSection(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'shopping': 'On the list',
      'pantry': 'At home',
      'recipe': 'Recipes',
      'other': 'Tasks',
    });
    return '$_temp0';
  }

  @override
  String gsNothing(String q) {
    return 'Nothing found for “$q”.';
  }

  @override
  String gsAddToList(String q) {
    return 'Add “$q” to the list';
  }

  @override
  String gsAdded(String q) {
    return '“$q” is on the list';
  }

  @override
  String get gsAddFailed => 'Couldn\'t add it. Try again.';

  @override
  String get gsBought => 'in the cart';

  @override
  String wToBuy(int n) {
    return '$n to buy';
  }

  @override
  String wTasks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pending tasks',
      one: '1 pending task',
    );
    return '$_temp0';
  }

  @override
  String get wsTitle => 'Your week at home';

  @override
  String get wsClose => 'Close summary';

  @override
  String get wsMeals => 'meals at home';

  @override
  String get wsSpent => 'on receipts';

  @override
  String get wsRescued => 'used in time';

  @override
  String get wsTasks => 'tasks done';

  @override
  String wsThrownLess(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You threw away $n things less than last week.',
      one: 'You threw away 1 thing less than last week.',
    );
    return '$_temp0';
  }

  @override
  String get wsNothingThrown => 'Nothing was thrown away this week.';

  @override
  String wsThrown(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n things were thrown away.',
      one: '1 thing was thrown away.',
    );
    return '$_temp0';
  }

  @override
  String get colTitle => 'My collection';

  @override
  String colIntro(int won, int total) {
    return 'You have $won of $total. Each complete house week (6 of 7 days on top of things) brings you closer to a new illustration.';
  }

  @override
  String colWon(int n) {
    return 'Won with $n complete weeks';
  }

  @override
  String colLocked(int n, int left) {
    return 'With $n complete weeks. $left to go.';
  }

  @override
  String colDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String get colWonShort => 'Won';

  @override
  String colMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n weeks to go',
      one: '1 week to go',
    );
    return '$_temp0';
  }

  @override
  String get wtTitle => 'Your weight';

  @override
  String get wtEmpty => 'Log it now and then and see how it changes.';

  @override
  String wtChange(String kg) {
    return '$kg kg in a month';
  }

  @override
  String get wtAdd => 'Log';

  @override
  String get wtDialogTitle => 'Your weight today';

  @override
  String get wtInvalid => 'Enter a weight between 20 and 400 kg';

  @override
  String planKcalOf(int kcal, int target) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return '$kcalString of $targetString kcal';
  }

  @override
  String get planKcalHint =>
      'Calories in one serving of what\'s planned, against your daily target. New plans pick dishes that fit it';

  @override
  String get sxTitle => 'Shared expenses';

  @override
  String get sxTile => 'Shared expenses';

  @override
  String get sxTileSub => 'Who paid what and who owes whom';

  @override
  String get sxYou => 'You';

  @override
  String get sxAdd => 'Add expense';

  @override
  String get sxEmpty =>
      'Log what each of you pays for the home and the app tells you how to get even.';

  @override
  String get sxPending => 'Unsettled';

  @override
  String get sxEven => 'You\'re all even';

  @override
  String get sxToSettle => 'To get even';

  @override
  String sxTotal(String total, int n) {
    return '$total split equally between $n people';
  }

  @override
  String sxOwes(String from, String amount, String to) {
    return '$from gives $amount to $to';
  }

  @override
  String get sxSettle => 'Settle up';

  @override
  String get sxSettleTitle => 'Settle up?';

  @override
  String get sxSettleBody =>
      'Make the payments above. All pending expenses will be marked as settled.';

  @override
  String sxPaidBy(String name, String date) {
    return 'Paid by $name · $date';
  }

  @override
  String get sxDelete => 'Delete expense';

  @override
  String get sxAmount => 'Amount';

  @override
  String get sxAmountInvalid => 'Enter an amount above 0';

  @override
  String get sxConcept => 'Description';

  @override
  String get sxConceptHint => 'Groceries, power, internet…';

  @override
  String get sxDefaultConcept => 'Home expense';

  @override
  String get sxWhoPaid => 'Who paid?';

  @override
  String get pushChannel => 'Household alerts';

  @override
  String get pushShoppingTitle => 'Going shopping';

  @override
  String pushShoppingBody(String who) {
    return '$who is going to the shop. Need anything? Add it to the list.';
  }

  @override
  String get pushTaskTitle => 'You have a new task';

  @override
  String pushTaskBody(String who, String task) {
    return '$who gave you: $task';
  }

  @override
  String get pushShopAction => 'Tell the household you\'re going shopping';

  @override
  String get pushShopSent =>
      'Sent. Whatever they add will show up on the list.';

  @override
  String get pushShopNobody => 'Nobody else at home has alerts turned on yet.';

  @override
  String get pushNotReady => 'Alerts aren\'t turned on yet.';

  @override
  String get pushShopFailed => 'Couldn\'t send it. Try again.';

  @override
  String get kindReady => 'Ready-made';

  @override
  String get kindFromFreezer => 'From the freezer';

  @override
  String get kindNoCook => 'No cooking';

  @override
  String get kindSeeRecipe => 'See recipe';

  @override
  String get kindNow => 'Now';

  @override
  String get kindDone => 'Done';

  @override
  String get kindNoCookSwitch => 'No cooking needed';

  @override
  String get kindNoCookSwitchSub =>
      'Like a coffee or a yogurt: it won\'t show up in cook mode or batch cooking.';

  @override
  String get ncAction => 'Not feeling it';

  @override
  String get ncTitle => 'What do you fancy instead?';

  @override
  String get ncBody =>
      'Here\'s what you already have ready. Today\'s recipe moves to the next free day this week.';

  @override
  String get ncDishes => 'Already made at home';

  @override
  String get ncFrozen => 'In the freezer, needs thawing';

  @override
  String get ncFridge => 'In the fridge';

  @override
  String get ncReady => 'Your ready meals';

  @override
  String get ncAtHome => 'You have it at home';

  @override
  String get ncNotAtHome => 'None left at home';

  @override
  String get ncQuick => 'Something quick';

  @override
  String get ncNothing =>
      'No leftovers, ready meals or quick recipes. Ready meals you save in the plan will show up here.';

  @override
  String get ncOut => 'We\'re eating out today';

  @override
  String get ncDoneNoMove => 'Done, no cooking today.';

  @override
  String ncDoneMoved(String title, String day) {
    return 'Done. $title moves to $day.';
  }

  @override
  String get recUsual => 'Your regulars';

  @override
  String get apTitle => 'Add to plan';

  @override
  String get apDay => 'Day';

  @override
  String get apMeal => 'Meal';

  @override
  String get apToday => 'Today';

  @override
  String get apTomorrow => 'Tomorrow';

  @override
  String get apAdd => 'Add to plan';

  @override
  String apDone(String meal, String day) {
    return 'Added to $meal on $day.';
  }

  @override
  String get recReadyMeals => 'Your ready meals';

  @override
  String get recReadyRemove => 'Remove from your ready meals';

  @override
  String get rlTitle => 'Save to your ready meals?';

  @override
  String get rlBody =>
      'You bought these ready-made. If you save them, I\'ll suggest them on days you don\'t feel like cooking.';

  @override
  String get rlYes => 'Save';

  @override
  String get rlNo => 'Not now';

  @override
  String get pgStepRecipes => 'Looking at your recipes and what\'s at home…';

  @override
  String get pgStepWeek => 'Spreading meals across the week…';

  @override
  String get pgStepShopping => 'Getting the shopping list ready…';

  @override
  String pgEmpty(int count, String meals) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals are empty',
      one: '1 meal is empty',
    );
    return '$_temp0 because there aren\'t enough $meals recipes.';
  }

  @override
  String get pgEmptyAction => 'Ideas';

  @override
  String warmOverdue(int count) {
    return '$count overdue';
  }

  @override
  String get hiTitle => 'Home info';

  @override
  String get hiTile => 'Home info';

  @override
  String get hiTileSub => 'Wi-Fi, useful contacts and warranties';

  @override
  String get hiIntro =>
      'What everyone at home needs to have at hand. Shared with the whole household.';

  @override
  String get hiWifi => 'Wi-Fi';

  @override
  String get hiContacts => 'Contacts';

  @override
  String get hiAppliances => 'Appliances';

  @override
  String get hiNotes => 'Notes';

  @override
  String get hiAdd => 'Add';

  @override
  String get hiEdit => 'Edit';

  @override
  String get hiDelete => 'Delete';

  @override
  String get hiSave => 'Save';

  @override
  String get hiDeleted => 'Deleted';

  @override
  String get hiCopied => 'Copied';

  @override
  String get hiCopy => 'Copy';

  @override
  String get hiCopyKey => 'Copy password';

  @override
  String get hiShareWifi => 'Share Wi-Fi with a guest';

  @override
  String get hiCall => 'Call';

  @override
  String get hiWifiNetwork => 'Network';

  @override
  String get hiWifiKey => 'Password';

  @override
  String get hiFieldWho => 'Who (landlord, plumber…)';

  @override
  String get hiFieldAppliance => 'Appliance';

  @override
  String get hiFieldTitle => 'Title';

  @override
  String get hiFieldModel => 'Brand, model or where the receipt is';

  @override
  String get hiFieldNote => 'Note';

  @override
  String get hiFieldPhone => 'Phone';

  @override
  String get hiFieldWarranty => 'Warranty until…';

  @override
  String hiWarrantyUntil(String date) {
    return 'Warranty until $date';
  }

  @override
  String hiWarrantyExpired(String date) {
    return 'Warranty ended on $date';
  }

  @override
  String get hiSugWifi => 'Home Wi-Fi';

  @override
  String get hiSugLandlord => 'Landlord';

  @override
  String get hiSugPlumber => 'Plumber';

  @override
  String get hiSugInsurance => 'Home insurance';

  @override
  String get hiSugBuilding => 'Building manager';

  @override
  String get hiSugWasher => 'Washing machine';

  @override
  String get hiSugFridge => 'Fridge';

  @override
  String get hiSugBoiler => 'Boiler';

  @override
  String get hiSugBins => 'Bin and recycling days';

  @override
  String get dxTile => 'Download my data';

  @override
  String get dxTileSub =>
      'Recipes, pantry, plan, shopping and more in one file';

  @override
  String get dxWorking => 'Preparing your data…';

  @override
  String get dxError => 'Couldn\'t download your data';

  @override
  String get fsFacts => 'Fun facts';

  @override
  String get stTabMoney => 'Money';

  @override
  String get stTabKitchen => 'Kitchen';

  @override
  String get fsSecMoney => 'Money and shopping';

  @override
  String get fsSecKitchen => 'Kitchen and pantry';

  @override
  String get fsSecHome => 'Home';

  @override
  String get fsSecYou => 'You';

  @override
  String get fsSecYouNote => 'Only you can see this';

  @override
  String get fsFactBoughtCaption => 'Bought this month';

  @override
  String fsFactStoreShare(int count) {
    return '$count out of 10 receipts';
  }

  @override
  String get fsFactShopDay => 'Your shopping day';

  @override
  String fsFactRecord(String place) {
    return 'Biggest receipt · $place';
  }

  @override
  String fsFactTopRecipe(int count) {
    return 'Your most eaten · $count times';
  }

  @override
  String get fsFactRescued => 'Saved before expiring this month';

  @override
  String fsFactStreak(int best) {
    return 'Days in a row · your best: $best';
  }

  @override
  String fsDayPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'A morning person',
      'afternoon': 'An afternoon person',
      'other': 'A night owl',
    });
    return '$_temp0';
  }

  @override
  String fsFactDayPart(int count) {
    return '$count out of 10 chores';
  }

  @override
  String get fsFactDistinct => 'Different products in 6 months';

  @override
  String get fsFactKcal => 'Kcal a day on average';

  @override
  String fsFactWeight(String date) {
    return 'Since $date';
  }

  @override
  String get fsByStore => 'By supermarket';

  @override
  String fsByStoreFooter(String avg, int count) {
    return 'Average receipt $avg · $count receipts in 6 months';
  }

  @override
  String get fsShopDays => 'Which day you shop';

  @override
  String get fsShopDaysFooter => 'Receipts by day of the week, 6 months';

  @override
  String get fsPrices => 'Prices on the move';

  @override
  String get fsPricesFooter =>
      'Same store, from your first to your last purchase';

  @override
  String fsPriceSince(String before, String now, String date) {
    return '$before → $now · since $date';
  }

  @override
  String get fsCheaper => 'Where it’s cheaper';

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
  String get fsCheaperFooter => 'Latest price at each store';

  @override
  String get fsBoughtMonth => 'Bought so far this month';

  @override
  String get fsBoughtFooter => 'Units on your receipts';

  @override
  String get fsTopRecipes => 'What you eat most';

  @override
  String fsTopRecipesFooter(int now, int before) {
    return 'Different dishes: $now this month, $before last month';
  }

  @override
  String get fsTopRecipesEmpty => 'Plan meals to see your star dishes.';

  @override
  String get fsWaste => 'Used up and thrown away';

  @override
  String get fsRescued => 'Used up';

  @override
  String get fsThrown => 'Thrown away';

  @override
  String fsMostThrown(String list) {
    return 'Most thrown away: $list';
  }

  @override
  String get fsWasteFooter => 'Used up: eaten when it was about to expire';

  @override
  String get fsTaskTop => 'Most done chores';

  @override
  String get fsTaskTopFooter => 'Times in the last 3 months';

  @override
  String get fsTaskWhen => 'When chores get done';

  @override
  String get fsMorning => 'Morning';

  @override
  String get fsAfternoon => 'Afternoon';

  @override
  String get fsNight => 'Night';

  @override
  String fsTaskWhenFooter(String day) {
    return 'Busiest day: $day';
  }

  @override
  String get fsActivity => 'Your activity';

  @override
  String get fsActivityFooter => 'Chores done and meals logged, 12 weeks';

  @override
  String fsActivityA11y(int days, int weeks) {
    return '$days active days in $weeks weeks';
  }

  @override
  String get fsStreakNow => 'Streak';

  @override
  String get fsStreakBest => 'Best streak';

  @override
  String get fsDaysActive => 'Active days';

  @override
  String fsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get fsKcal => 'Your calories';

  @override
  String get fsKcalFooter => 'Last 30 days';

  @override
  String get fsKcalAvg => 'Average';

  @override
  String get fsKcalLogged => 'Logged';

  @override
  String get fsKcalOnTarget => 'On target';

  @override
  String get fsGoal => 'Goal';

  @override
  String fsMacros(int p, int c, int f) {
    return 'Protein $p % · Carbs $c % · Fat $f %';
  }

  @override
  String fsTopFoods(String list) {
    return 'You log most: $list';
  }

  @override
  String get fsWeight => 'Your weight';

  @override
  String fsWeightChange(String change, String date) {
    return '$change since $date';
  }

  @override
  String get tskSplitTitle => 'This week\'s split';

  @override
  String get tskSplitBalanced => 'Balanced';

  @override
  String get tskSplitUneven => 'A bit uneven';

  @override
  String tskSplitCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks',
      one: '1 task',
    );
    return '$name · $_temp0';
  }

  @override
  String tskDoneOf(int done, int total) {
    return '$done of $total done';
  }

  @override
  String tskMaintInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Due in $days days',
      one: 'Due tomorrow',
      zero: 'Due today',
    );
    return '$_temp0';
  }

  @override
  String get warmInList => 'on the list';

  @override
  String get warmAllDone => 'all done';

  @override
  String get warmTapToPlan => 'Tap to plan';

  @override
  String get hhOwnStores => 'Your local shops';

  @override
  String get hhOwnStoresHint =>
      'Greengrocer, butcher, market… Scan a receipt from a new shop and it\'s added automatically.';

  @override
  String get hhOwnStoreName => 'Name (e.g. Mary\'s Greengrocer)';

  @override
  String get hhOwnStoreAdd => 'Add';

  @override
  String get lsTitle => 'Shop details';

  @override
  String get lsAddress => 'Address';

  @override
  String get lsFindAddress => 'Find address';

  @override
  String get lsHere => 'I\'m here';

  @override
  String get lsOpenMaps => 'Open in Maps';

  @override
  String get lsPhoto => 'Shop photo';

  @override
  String get lsPhotoAdd => 'Add photo';

  @override
  String get lsPhotoChange => 'Change photo';

  @override
  String get lsPhotoRemove => 'Remove photo';

  @override
  String get lsShared => 'Show it to people looking for shops nearby';

  @override
  String get lsSharedHint =>
      'Only the name and location are shown, never who added it. If you share prices, its receipts help others (always anonymous).';

  @override
  String get lsOnMap => 'On the map';

  @override
  String get lsNoPlace => 'No location yet';

  @override
  String get lsNotFound => 'We couldn\'t find that address';

  @override
  String get lsRemove => 'Remove shop';

  @override
  String stkNewStore(String name) {
    return '“$name” added to your shops';
  }

  @override
  String get hhSharePrices => 'Share prices from my receipts';

  @override
  String get hhSharePricesHint =>
      'Helps everyone have up-to-date prices, local shops included. It\'s anonymous: only the average is used when 3 or more homes buy the same thing.';

  @override
  String get stEditName => 'Change your name';

  @override
  String get stNameHint => 'How your household will see you';

  @override
  String get stNameSaved => 'Name saved';

  @override
  String get stSecApp => 'The app';

  @override
  String get stSecAlerts => 'Notifications';

  @override
  String get stSecHome => 'Your home';

  @override
  String get stSecData => 'Your data';

  @override
  String get stSecAccount => 'Account';

  @override
  String get stSecHelp => 'Help';

  @override
  String get stLanguage => 'Language';

  @override
  String get stLanguageAuto => 'Phone language';

  @override
  String get stSupport => 'Contact support';

  @override
  String get stSupportSub => 'Questions, bugs or ideas for the app';

  @override
  String get stPersonalTitle => 'Your eating';

  @override
  String get stPrivacy => 'Privacy';

  @override
  String get stPrivacySub => 'What the app keeps and why';

  @override
  String get stTerms => 'Terms of use';

  @override
  String get stTermsSub => 'The rules for using PrezHome and Pro';

  @override
  String stkCartLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items in the cart aren\'t on the receipt',
      one: '1 item in the cart isn\'t on the receipt',
    );
    return '$_temp0';
  }

  @override
  String get stkCartLeftHint => 'They may be on it under another name.';

  @override
  String get stkCartLeftDrop => 'Already on it';

  @override
  String get stkCartLeftSave => 'Save them too';

  @override
  String get stkCartLeftKeep => 'Leave them';

  @override
  String get hwTitle => 'House week';

  @override
  String hwDaysDone(int n) {
    return '$n of 7';
  }

  @override
  String get hwTodayDone => 'Today counts. 6 days complete the week.';

  @override
  String get hwTodayPending => 'Tick a task or log a meal today.';

  @override
  String get hwComplete => 'Week complete! Check your collection.';

  @override
  String get aisleFruitVeg => 'Fruit and veg';

  @override
  String get aisleMeatFish => 'Meat and fish';

  @override
  String get aisleDairy => 'Dairy';

  @override
  String get aisleReady => 'Ready meals';

  @override
  String get aisleBakery => 'Bakery';

  @override
  String get aisleFrozen => 'Frozen';

  @override
  String get aisleTins => 'Tins and jars';

  @override
  String get aislePastaCereal => 'Pasta and cereals';

  @override
  String get aisleSweets => 'Sweets and snacks';

  @override
  String get aisleDrinks => 'Drinks';

  @override
  String get aisleHygiene => 'Personal care';

  @override
  String get aisleCleaning => 'Cleaning and home';

  @override
  String get aisleSpices => 'Spices and sauces';

  @override
  String get aisleOther => 'Uncategorised';

  @override
  String zoneItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get bpToFreezer => 'To the freezer';

  @override
  String get bpToFridge => 'To the fridge';

  @override
  String get bpSameDay => 'Make it on the day';

  @override
  String get bpTodayShort => 'today';

  @override
  String bpFreshLine(String days, int minutes) {
    return '$days · $minutes min';
  }

  @override
  String get keepFreezer => 'Freezer';

  @override
  String get keepFridge => 'Fridge';

  @override
  String get keepFresh => 'On the day';

  @override
  String get keepCardTitle => 'For batch cooking';

  @override
  String get keepChange => 'Change';

  @override
  String get keepSheetTitle => 'Where each part goes';

  @override
  String get keepSheetHint =>
      'What you choose here is used to plan the containers.';

  @override
  String keepFreezesBetter(String part) {
    return '$part (gets better)';
  }

  @override
  String keepFridgeOnly(String part, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$part ($_temp0)';
  }

  @override
  String keepFreshPart(String part, int minutes) {
    return '$part ($minutes min)';
  }

  @override
  String get keepTipPotato =>
      'Potato turns grainy when frozen: add it when reheating.';

  @override
  String get keepTipBoiledEgg =>
      'Boiled egg turns rubbery: add it when serving.';

  @override
  String get keepTipCreamSauce =>
      'Cream or yogurt may split: stir while reheating.';

  @override
  String get keepTipMayo => 'With mayonnaise it doesn\'t freeze.';

  @override
  String get keepTipCrispy => 'Fried food loses its crunch: fry it on the day.';

  @override
  String get keepTipRawVeg => 'Raw food on the day so it stays fresh.';

  @override
  String get keepTipPasta => 'Cook the pasta while the rest heats up.';

  @override
  String get keepTipRice =>
      'Cooked rice keeps one day in the fridge: make it while the rest heats up.';

  @override
  String get kindFromTaper => 'From the container';

  @override
  String homeMakeFresh(String part, int minutes) {
    return 'Make the $part ($minutes min)';
  }

  @override
  String thawRateLine(String name) {
    return 'Thawed $name: how was it?';
  }

  @override
  String thawRateTitle(String name) {
    return '$name: how was it?';
  }

  @override
  String get thawRateHint =>
      'It came from the freezer. Your answer decides where it goes next time.';

  @override
  String get thawRateGood => 'Good, like freshly made';

  @override
  String get thawRateBad => 'So-so, better not freeze it';

  @override
  String thawRateSaved(String name) {
    return 'Done: $name will go in the fridge.';
  }

  @override
  String get planStarterRecipes => 'Start with home-cooked recipes';

  @override
  String get shopPlanEmpty =>
      'Your plan has no meals for the coming days. Make one in Meals and the shopping list fills itself.';

  @override
  String stkFromList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'From your list: $count items',
      one: 'From your list: 1 item',
    );
    return '$_temp0';
  }

  @override
  String get stkFromListHint =>
      'They\'re crossed off your list when you save. Untick anything you want to keep.';

  @override
  String stkFromListLeft(String qty) {
    return '$qty stays on the list';
  }

  @override
  String get stkPackSize => 'Size';

  @override
  String get stkPackSizeHint =>
      'E.g. 500 g or 1.5 L. I\'ll remember it next time';

  @override
  String get rdAddIngredients => 'Add ingredients';

  @override
  String get hhSecHouse => 'The house';

  @override
  String get hhSecNumbers => 'Money and numbers';

  @override
  String get hhSecPrices => 'Prices';

  @override
  String get stSecForYou => 'For you';

  @override
  String get stSecLook => 'Look and feel';

  @override
  String get cmDoneTitle => 'Dinner\'s ready!';

  @override
  String cmDoneSub(int steps, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps steps',
      one: '1 step',
    );
    return '$_temp0 in $minutes min';
  }

  @override
  String get cmDoneSave => 'Log it and update the pantry';

  @override
  String get cmDoneLater => 'Not now';

  @override
  String get cmFinish => 'Finish';

  @override
  String get swSaveWeek => 'Save this week';

  @override
  String get swSavedWeeks => 'Saved weeks';

  @override
  String swDefaultName(String date) {
    return 'Week of $date';
  }

  @override
  String get swNameHint => 'E.g. Winter week';

  @override
  String swSaved(String name) {
    return '“$name” saved. Find it in ⋯ > Saved weeks.';
  }

  @override
  String get swEmpty =>
      'None saved yet. When you like a week, use ⋯ > Save this week.';

  @override
  String get swPickHint =>
      'Tap one to put it in this week. Then change anything by hand.';

  @override
  String swMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals',
      one: '1 meal',
    );
    return '$_temp0';
  }

  @override
  String swApplyTitle(String name) {
    return 'Use “$name”';
  }

  @override
  String get swApplyHint =>
      'This week already has meals. Fill only the gaps or replace it all? Repeating meals stay.';

  @override
  String get swFillEmpty => 'Only gaps';

  @override
  String get swReplace => 'Replace';

  @override
  String get swNothingToAdd => 'There were no free slots for that week.';

  @override
  String get phPortion => 'How much did you eat?';

  @override
  String recAutoName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'winter': 'Winter dishes',
      'summer': 'Summer dishes',
      'spoon': 'Soups and stews',
      'beef': 'With beef',
      'chicken': 'With chicken',
      'pork': 'With pork',
      'fish': 'Fish and seafood',
      'legumes': 'Legumes',
      'pasta': 'Pasta',
      'rice': 'Rice dishes',
      'oven': 'Oven-baked',
      'airfryer': 'Air fryer',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get recAutoTag => 'Automatic';

  @override
  String get recYourBook => 'Your recipe book';

  @override
  String get recViewList => 'List';

  @override
  String get recViewPhotos => 'Photos';

  @override
  String get recSortUsual => 'Most made';

  @override
  String get recFilterTitle => 'Filter recipes';

  @override
  String get recFilterDone => 'Done';

  @override
  String get recOrganize => 'Organize';

  @override
  String get recOrganizeTitle => 'Organize recipe book';

  @override
  String get recOrganizeHint =>
      'Drag to reorder and hide what you don\'t use. It\'s the same for your whole home.';

  @override
  String get recOrganizeAutoHint =>
      'Automatic sections fill themselves from your recipes. To choose which ones go in, make it yours from its menu.';

  @override
  String recSecOwnSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes',
      one: '1 recipe',
    );
    return '$_temp0 · yours';
  }

  @override
  String recSecAutoSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes',
      one: '1 recipe',
    );
    return 'Automatic · $_temp0';
  }

  @override
  String get recSecOutOfSeason => 'Automatic · out of season';

  @override
  String recSuggestText(int count, String name) {
    return 'You have $count recipes that fit \"$name\". Group them in a section of your own?';
  }

  @override
  String get recSuggestCreate => 'Create section';

  @override
  String get recSuggestLater => 'Not now';

  @override
  String get recNewSection => 'New section';

  @override
  String get recSectionNameHint => 'Grandma\'s recipes, Stews…';

  @override
  String get recSectionName => 'Section name';

  @override
  String get recSaveIn => 'Save to…';

  @override
  String get recSaveInHint => 'It can be in several at once.';

  @override
  String get recSaveInNone =>
      'You don\'t have sections of your own yet. Create the first one, like \"Grandma\'s recipes\".';

  @override
  String recAlsoAuto(String names) {
    return 'It already shows up in: $names.';
  }

  @override
  String get recDone => 'Done';

  @override
  String get recSecRename => 'Rename';

  @override
  String get recSecAddRecipes => 'Add recipes';

  @override
  String get recSecPlan => 'Plan with these';

  @override
  String get recSecMakeOwn => 'Make it mine';

  @override
  String get recSecHide => 'Hide section';

  @override
  String get recSecDelete => 'Delete section';

  @override
  String recSecDeleteConfirm(String name) {
    return 'Delete the section \"$name\"? The recipes stay.';
  }

  @override
  String recSecRemoveFrom(String name) {
    return 'Remove from \"$name\"';
  }

  @override
  String get recSecEmpty =>
      'No recipes yet. Add them here or from each recipe with \"Save to…\".';

  @override
  String recPickTitle(String name) {
    return 'Add to \"$name\"';
  }

  @override
  String recPickSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Save $count recipes',
      one: 'Save 1 recipe',
      zero: 'Save',
    );
    return '$_temp0';
  }

  @override
  String recPlanFocusTitle(String name) {
    return 'Redo the plan giving priority to \"$name\"?';
  }

  @override
  String get recPlanFocusBody =>
      'You choose how long, and the plan uses mostly these recipes. Gaps they don\'t cover are filled with the rest.';

  @override
  String get recPlanFocusGo => 'Choose dates';

  @override
  String planFocusOn(String name) {
    return 'Prioritizing \"$name\"';
  }

  @override
  String get recShowSection => 'Show';

  @override
  String get recHideSection => 'Hide';

  @override
  String get recSecMenu => 'Section options';

  @override
  String get ppTitle => 'Fridge photo';

  @override
  String get ppMenu => 'Photo of the fridge or pantry';

  @override
  String get ppMenuHint => 'Check what it finds before saving';

  @override
  String get ppStartTitle => 'Take a photo of your fridge or pantry';

  @override
  String get ppStartSub =>
      'You get a list of what can be seen. Choose what to save, how many and where.';

  @override
  String get ppLooking => 'Looking at what’s there…';

  @override
  String get ppCantRead => 'Couldn’t read the photo';

  @override
  String get ppSaveError => 'Couldn’t save';

  @override
  String get ppReview => 'Check what was found';

  @override
  String get ppReviewSub =>
      'Something may be missing or misnamed, and dates are approximate.';

  @override
  String get ppPlace => 'The photo is of the';

  @override
  String get ppNothing => 'No products were recognised. Add them by hand.';

  @override
  String get ppAddRow => 'Add product';

  @override
  String get ppChangeZone => 'Change where it’s kept';

  @override
  String get ppChangeDate => 'Change the date';

  @override
  String get ppNoDate => 'No date';

  @override
  String get ppHave => 'Already at home';

  @override
  String get ppName => 'Product';

  @override
  String get ppLess => 'One less';

  @override
  String get ppMore => 'One more';

  @override
  String ppExpires(String date) {
    return 'until $date';
  }

  @override
  String ppBestBefore(String date) {
    return 'frozen, until $date';
  }

  @override
  String ppSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Save $count products at home',
      one: 'Save 1 product at home',
    );
    return '$_temp0';
  }

  @override
  String ppAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products saved at home',
      one: '1 product saved at home',
    );
    return '$_temp0';
  }

  @override
  String get bwMenu => 'Tailored balanced week';

  @override
  String get bwTitle => 'Balanced week';

  @override
  String get bwExplain =>
      'I\'ll plan this week with new recipes made for the people at home: age, goal, calories, allergies and dislikes. Legumes, fish and eggs spread out, and vegetables every day.\n\nIt replaces this week\'s meals (repeating ones stay) and redoes the shopping list. Uses 1 tailored week this month.';

  @override
  String get bwGo => 'Plan it';

  @override
  String get bwWorking =>
      'Planning a balanced week… this takes up to a minute.';

  @override
  String bwDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals in your week',
      one: '1 meal in your week',
    );
    return '$_temp0';
  }

  @override
  String get bwDoneHint =>
      'These are new recipes: they don\'t show in Recipes until you keep them from the recipe itself. Change any meal by hand.';

  @override
  String get bwTrialHint => 'New recipe from your balanced week. Keep it?';

  @override
  String get bwKeep => 'Keep';

  @override
  String get bwKept => 'Saved to your recipes';

  @override
  String get phEditFood => 'Edit food';

  @override
  String get phLess => '10 g less';

  @override
  String get phMore => '10 g more';

  @override
  String get onbMe => 'You';

  @override
  String onbMeNamed(String name) {
    return '$name (you)';
  }

  @override
  String get onbMeHint => 'Tap to add your name';

  @override
  String get onbAddPerson => 'Add someone';

  @override
  String get onbPersonName => 'Name';

  @override
  String get onbYourName => 'Your name';

  @override
  String get onbRemovePerson => 'Remove';

  @override
  String get onbBornIn => 'When were they born?';

  @override
  String ageGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Baby (under 3)',
      'child': 'Child (3 to 12)',
      'teen': 'Teenager',
      'other': 'Adult',
    });
    return '$_temp0';
  }

  @override
  String ageGroupShort(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Baby',
      'child': 'Child',
      'teen': 'Teenager',
      'other': 'Adult',
    });
    return '$_temp0';
  }

  @override
  String ageMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String get onbYou => 'You';

  @override
  String get onbNewPerson => 'Someone else at home';

  @override
  String get onbAgeTitle => 'Age';

  @override
  String ageGroupRange(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Under 3',
      'child': '3 to 12',
      'teen': '12 to 17',
      'other': '18 or older',
    });
    return '$_temp0';
  }

  @override
  String get onbCookTimeTitle => 'On weekdays you have time for';

  @override
  String get onbAppliancesTitle => 'In the kitchen there\'s';

  @override
  String get onbSummaryEditHint => 'Tap any line to change it.';

  @override
  String get onbSumGoalsNone => 'A bit of everything';

  @override
  String get onbSumGoalsSub => 'What you want off your mind';

  @override
  String get onbSumBasicKitchen => 'Hob and pot';

  @override
  String get onbSumFoodSub => 'What isn\'t eaten at home';

  @override
  String get onbSumNoStores => 'No supermarket chosen';

  @override
  String get fsTitle => 'First steps';

  @override
  String get fsSubtitle => 'Just enough to make the app useful from today.';

  @override
  String fsProgress(int done, int total) {
    return '$done of $total';
  }

  @override
  String get fsHide => 'Hide';

  @override
  String get fsPlan => 'Look at your week of meals';

  @override
  String get fsPlanSub => 'Swap anything you don\'t fancy.';

  @override
  String get fsList => 'Check the shopping list';

  @override
  String get fsListSub =>
      'It comes from the plan. Remove what you already have.';

  @override
  String get fsPantry => 'See what you have at home';

  @override
  String get fsPantrySub => 'Note what\'s there so you don\'t buy it twice.';

  @override
  String get fsInvite => 'Invite the people you live with';

  @override
  String get fsInviteSub => 'You\'ll share the plan, list and chores.';

  @override
  String get hintComidas =>
      'Here\'s your week. Tap a meal to swap it or see the recipe.';

  @override
  String get hintCompra =>
      'What you tick goes to the cart. Back home, tap \"Save at home\" to move it to At home.';

  @override
  String get hintTareas =>
      'Tap a chore to mark it done. Repeating ones come back on their own.';

  @override
  String get hintOk => 'Got it';

  @override
  String get tourSkip => 'Skip';

  @override
  String get tourNext => 'Next';

  @override
  String get tourBack => 'Back';

  @override
  String get tourDone => 'Get started';

  @override
  String get tourHoyTitle => 'Today';

  @override
  String get tourHoyBody =>
      'Your day at a glance: what you are eating, what needs doing and what expires soon.';

  @override
  String get tourComidaTitle => 'Meals';

  @override
  String get tourComidaBody =>
      'Your week of meals. Tap one to change it, see the recipe or cook it step by step.';

  @override
  String get tourListaTitle => 'Shopping list';

  @override
  String get tourListaBody =>
      'It fills itself from the plan. What you tick goes to the cart and, when you save, to At home.';

  @override
  String get tourEnCasaTitle => 'At home';

  @override
  String get tourEnCasaBody =>
      'What you have, by zone, and when it expires, so you never buy it twice.';

  @override
  String get tourTareasTitle => 'Home';

  @override
  String get tourTareasBody =>
      'Chores and everything about the home: pets, bills, plants or the car. What repeats comes back on its own.';

  @override
  String get tourMasTitle => 'The + button';

  @override
  String get tourMasBody =>
      'Jot down anything from any screen: something you are out of, a chore, a receipt or a photo of a dish.';

  @override
  String get tourCasaTitle => 'And more, whenever you like';

  @override
  String tourCasaBody(
    String home,
    String extras,
    String settings,
    String help,
  ) {
    return 'Pets, bills, plants or the car can be turned on in $home > $extras. This tour lives in $settings > $help.';
  }

  @override
  String get stTour => 'Take the app tour';

  @override
  String get stTourSub => 'A quick look at each tab';

  @override
  String get pqTitle => 'Little ones';

  @override
  String get pqAgeTitle => 'Watch out at this age';

  @override
  String get pqDoctor =>
      'General guidance from Spanish paediatric and food safety bodies (AEP, AESAN). If in doubt, ask their paediatrician.';

  @override
  String pqRule(String rule) {
    String _temp0 = intl.Intl.selectLogic(rule, {
      'milkOnly':
          'Until 6 months, only milk (breast or formula). Their paediatrician will tell you when to start other foods.',
      'honey': 'No honey before age 1.',
      'saltSugar': 'No added salt or sugar before age 1.',
      'cowMilk': 'Cow\'s milk not as a drink yet (until age 1).',
      'leafy': 'No spinach or chard before age 1.',
      'bigFish': 'No swordfish, shark, bluefin tuna or pike until age 3.',
      'bigFishLimit':
          'Swordfish, shark, bluefin tuna or pike: at most 50 g a week until age 12.',
      'nuts': 'Nuts only ground or as butter, never whole, until age 5.',
      'other':
          'Grapes, cherry tomatoes and olives always cut lengthwise into quarters.',
    });
    return '$_temp0';
  }

  @override
  String get pqFoodsTitle => 'New foods';

  @override
  String pqTriedCount(int n, int total) {
    return '$n of $total tried';
  }

  @override
  String get pqFoodsHint =>
      'Tap what they\'ve already tried to see what\'s left at a glance.';

  @override
  String pqFoodGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'allergen': 'Allergens',
      'veg': 'Vegetables',
      'fruit': 'Fruit',
      'other': 'And also',
    });
    return '$_temp0';
  }

  @override
  String get pqAllergenHint =>
      'One at a time, with a few days between each new one.';

  @override
  String pqFood(String food) {
    String _temp0 = intl.Intl.selectLogic(food, {
      'egg': 'Egg',
      'fish': 'White fish',
      'gluten': 'Gluten (bread, pasta)',
      'dairy': 'Plain yoghurt',
      'peanut': 'Peanut butter',
      'nuts': 'Ground nuts',
      'soy': 'Soy',
      'sesame': 'Sesame (tahini)',
      'zucchini': 'Courgette',
      'carrot': 'Carrot',
      'pumpkin': 'Pumpkin',
      'broccoli': 'Broccoli',
      'potato': 'Potato',
      'greenBeans': 'Green beans',
      'banana': 'Banana',
      'pear': 'Pear',
      'apple': 'Apple',
      'avocado': 'Avocado',
      'orange': 'Orange',
      'strawberry': 'Strawberries',
      'chicken': 'Chicken',
      'beef': 'Beef',
      'lentils': 'Lentils',
      'chickpeas': 'Chickpeas',
      'rice': 'Rice',
      'other': 'Oats',
    });
    return '$_temp0';
  }

  @override
  String get pqBabyTitle => 'Baby things';

  @override
  String get pqBabyHint =>
      'The stuff that runs out without warning. One tap adds it to the list.';

  @override
  String pqBabyItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'diapers': 'Nappies',
      'wipes': 'Baby wipes',
      'formula': 'Formula milk',
      'other': 'Nappy cream',
    });
    return '$_temp0';
  }

  @override
  String get pqAddToList => 'Add to list';

  @override
  String get pqInList => 'On the list';

  @override
  String pqAdded(String name) {
    return '$name added to the list';
  }

  @override
  String get pqOpen => 'Open Little ones';

  @override
  String get stDrawings => 'Drawings in everyday screens';

  @override
  String get stDrawingsSub =>
      'The cat and the drawings (Today, Meals, Shopping, Home). Without them, a plainer look.';

  @override
  String homeDayRing(int done, int total) {
    return '$done of $total tasks done today';
  }

  @override
  String get homeDayRingToday => 'today';

  @override
  String get onbStyleTitle => 'How do you want it to look?';

  @override
  String get onbStyleDrawings => 'With drawings';

  @override
  String get onbStyleDrawingsSub => 'Today and shopping, illustrated';

  @override
  String get onbStyleSober => 'Simple';

  @override
  String get onbStyleSoberSub => 'Clean, just the essentials';

  @override
  String get onbStyleHint => 'You can change it any time in Settings.';

  @override
  String get dlyTitle => 'Every day';

  @override
  String get dlyTileSub => 'What you make or have daily: kefir, bread, coffee…';

  @override
  String get dlyEmpty =>
      'Add what you make or have every day. The app handles it: takes it out of At home, logs it in the diary and reminds you in the shopping list before it runs out.';

  @override
  String get dlyAdd => 'Add';

  @override
  String get dlyNew => 'New';

  @override
  String get dlyName => 'What is it';

  @override
  String get dlyNameHint => 'Kefir, bread, coffee…';

  @override
  String get dlyMade => 'I make it';

  @override
  String get dlyBought => 'I buy it';

  @override
  String get dlyRecipe => 'Recipe';

  @override
  String get dlyRecipeNone => 'No recipe';

  @override
  String get dlyRecipeHint =>
      'When marked done, its ingredients come out of At home';

  @override
  String get dlySearchRecipe => 'Search recipe';

  @override
  String get dlyEvery => 'How often you make it';

  @override
  String dlyEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String get dlyLess => 'Less';

  @override
  String get dlyMore => 'More';

  @override
  String get dlyBatch => 'How much each batch makes';

  @override
  String get dlyUnit => 'How you count it';

  @override
  String get dlyPortion => 'How much each person has a day';

  @override
  String get dlyWho => 'Who has it';

  @override
  String get dlyMeal => 'When';

  @override
  String get dlyMe => 'Me';

  @override
  String get dlyDiary => 'Log it in my diary';

  @override
  String get dlyDiarySub => 'Every day, at its time';

  @override
  String get dlyKcal => 'Per serving';

  @override
  String get dlyActive => 'Active';

  @override
  String get dlyActiveSub => 'Turn it off if you stop for a while';

  @override
  String get dlyPaused => 'Paused';

  @override
  String dlyEach(String qty) {
    return '$qty each';
  }

  @override
  String dlyPeople(int count) {
    return '$count people';
  }

  @override
  String dlyDeleteQ(String name) {
    return 'Delete $name?';
  }

  @override
  String get dlyDone => 'Done';

  @override
  String get dlyDue => 'Make it today';

  @override
  String get dlyMadeToday => 'Done today';

  @override
  String dlyNext(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Due in $count days',
      one: 'Due tomorrow',
    );
    return '$_temp0';
  }

  @override
  String dlyMadeSnack(String name) {
    return '$name: done';
  }

  @override
  String dlyUsed(String list) {
    return 'Used: $list';
  }

  @override
  String dlyToFridge(String qty) {
    return '$qty to the fridge';
  }

  @override
  String dlyShopFor(String name) {
    return 'To make $name';
  }

  @override
  String get dlyShopDaily => 'You have it every day';

  @override
  String get dlyFromRecipe => 'I make it every day';

  @override
  String get xtTile => 'More for your home';

  @override
  String get xtTileSub => 'Pets, bills and trips';

  @override
  String get xtTileAll => 'Choose which sections show';

  @override
  String get xtSheetTitle => 'What else is in your home?';

  @override
  String get xtSheetSub =>
      'Turn on only what you use. Turning it off deletes nothing.';

  @override
  String get xtPets => 'Pets';

  @override
  String get xtPetsSub => 'Food, vet and vaccines';

  @override
  String get xtBills => 'Bills and contracts';

  @override
  String get xtBillsSub => 'Power, water, insurance and renewals';

  @override
  String get xtTodayLabel => 'For the home';

  @override
  String xtTodayMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more',
      one: '1 more',
    );
    return '$_temp0';
  }

  @override
  String get xtDueToday => 'Today';

  @override
  String get xtDueTomorrow => 'Tomorrow';

  @override
  String xtDueIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count days',
      one: 'Tomorrow',
    );
    return '$_temp0';
  }

  @override
  String xtFoodLow(String pet) {
    return '$pet\'s food';
  }

  @override
  String petKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'dog': 'Dog',
      'cat': 'Cat',
      'bird': 'Bird',
      'fish': 'Fish',
      'rodent': 'Rodent',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get petAdd => 'Add pet';

  @override
  String petDeleteQ(String name) {
    return 'Delete $name?';
  }

  @override
  String get petDeleteBody => 'Their care items are deleted too.';

  @override
  String get petEmptyTitle => 'Who else lives at home?';

  @override
  String get petEmptyMsg =>
      'Note their food, vet and vaccines. We\'ll remind you when it\'s time.';

  @override
  String get petName => 'Name';

  @override
  String get petBirth => 'Date of birth (optional)';

  @override
  String get petFood => 'Their food';

  @override
  String get petFoodHint => 'Dry food, cans, litter…';

  @override
  String get petFoodDays => 'How many days does a pack last?';

  @override
  String petFoodRunsOut(String date) {
    return 'Runs out around $date';
  }

  @override
  String get petFoodOut => 'Running out now';

  @override
  String get petToShopping => 'Add to list';

  @override
  String petAddedToShopping(String food) {
    return '$food added to the shopping list';
  }

  @override
  String get petAddFood => 'Their food';

  @override
  String get petAddVet => 'Vet';

  @override
  String get petVet => 'Vet';

  @override
  String get petVetName => 'Clinic or vet';

  @override
  String get petCall => 'Call';

  @override
  String get petCareAdd => 'Care';

  @override
  String careAddFor(String name) {
    return 'What does $name need?';
  }

  @override
  String get careHint => 'Use the dates your vet gives you.';

  @override
  String get careWhat => 'What';

  @override
  String get careRhythm => 'Repeats';

  @override
  String get careOnce => 'Once';

  @override
  String get careYear => 'Every year';

  @override
  String careEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String get careNextPick => 'When is it due?';

  @override
  String careNextOn(String date) {
    return 'Due on $date';
  }

  @override
  String careDueOn(String date) {
    return 'Due on $date';
  }

  @override
  String careOverdue(String date) {
    return 'Was due on $date';
  }

  @override
  String get careDone => 'Done';

  @override
  String careDoneSnack(String title, String date) {
    return '$title done. Next one on $date';
  }

  @override
  String careDoneOnce(String title) {
    return '$title done';
  }

  @override
  String get careRabies => 'Rabies vaccine';

  @override
  String get careVaccineDog => 'Combination vaccine';

  @override
  String get careVaccineCat => 'Cat combination vaccine';

  @override
  String get careDewormIn => 'Deworming';

  @override
  String get careDewormOut => 'Flea and tick treatment';

  @override
  String get careCheckup => 'Vet check-up';

  @override
  String get careGrooming => 'Grooming';

  @override
  String billKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'power': 'Electricity',
      'water': 'Water',
      'gas': 'Gas',
      'internet': 'Internet',
      'mobile': 'Mobile',
      'home_insurance': 'Home insurance',
      'car_insurance': 'Car insurance',
      'health_insurance': 'Health insurance',
      'life_insurance': 'Life insurance',
      'rent': 'Rent',
      'mortgage': 'Mortgage',
      'subscription': 'Subscription',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get billOther => 'Other';

  @override
  String get billChangeKind => 'Change type';

  @override
  String get billCompany => 'Company';

  @override
  String get billAmount => 'Amount';

  @override
  String billEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Monthly',
    );
    return '$_temp0';
  }

  @override
  String get billYear => 'Yearly';

  @override
  String get billRenewPick => 'Renewal date (optional)';

  @override
  String billRenews(String date) {
    return 'Renews on $date';
  }

  @override
  String billRenewsSoon(String date) {
    return 'Renews on $date: check it\'s still worth it';
  }

  @override
  String get billNotice => 'Remind me before';

  @override
  String billNoticeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get billPhone => 'Customer service phone';

  @override
  String get billRef => 'Contract or customer no.';

  @override
  String get billCopyRef => 'Copy contract no.';

  @override
  String get billMonthly => 'Fixed per month';

  @override
  String billYearly(String amount) {
    return 'About $amount a year';
  }

  @override
  String get billEmptyTitle => 'What you pay, at hand';

  @override
  String get billEmptyMsg =>
      'Note each bill and when it renews. We\'ll remind you beforehand so you can check it\'s still worth it.';

  @override
  String billDeleteQ(String name) {
    return 'Delete $name?';
  }

  @override
  String remCare(String title, String pet) {
    return '$title for $pet: due today';
  }

  @override
  String get remCareBody => 'Mark it done and we\'ll remind you next time.';

  @override
  String remFood(String pet) {
    return '$pet is running low on food';
  }

  @override
  String remFoodBody(String food) {
    return 'Add it to the shopping list: $food.';
  }

  @override
  String remRenewal(String what, String date) {
    return '$what renews on $date';
  }

  @override
  String get remRenewalBody => 'Good time to check whether to stay or switch.';

  @override
  String get onbPetsTitle => 'There are pets at home';

  @override
  String get onbPetsHint =>
      'We\'ll remind you of their food, the vet and their care.';

  @override
  String get xtTrips => 'Going away';

  @override
  String get xtTripsSub => 'Pause the plan and get the home ready';

  @override
  String get awWhen => 'When are you leaving?';

  @override
  String get awEmptyTitle => 'Going away for a few days?';

  @override
  String get awEmptyMsg =>
      'Set the dates: the plan won\'t add meals on those days, we\'ll tell you what expires before you\'re back and you\'ll get a checklist to close up the home.';

  @override
  String awLeaveIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You leave in $count days',
      one: 'You leave tomorrow',
    );
    return '$_temp0';
  }

  @override
  String get awLeaveTomorrow => 'You leave tomorrow';

  @override
  String get awLeaveToday => 'You leave today';

  @override
  String awAwayUntil(String date) {
    return 'Away until $date';
  }

  @override
  String awRange(String from, String until, int nights) {
    return '$from to $until · $nights days';
  }

  @override
  String get awWhatChanges =>
      'On those days the plan adds no meals and there are no cooking or expiry reminders.';

  @override
  String get awChangeDates => 'Change dates';

  @override
  String get awCancel => 'We\'re not going';

  @override
  String get awCancelQ => 'Remove the trip?';

  @override
  String get awCancelBody => 'The plan will count on those days again.';

  @override
  String get awBeforeLeaving => 'Use up or freeze before you go';

  @override
  String get awNothingExpires => 'Nothing expires before you\'re back.';

  @override
  String awExpiresOn(String date) {
    return 'Expires on $date';
  }

  @override
  String get awToFreezer => 'To freezer';

  @override
  String awFrozen(String name) {
    return '$name moved to the freezer';
  }

  @override
  String get awCloseHouse => 'To close up the home';

  @override
  String awChecklistCount(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get awAddItem => 'Add to the list';

  @override
  String get awPaused => 'Plan and reminders paused';

  @override
  String awChk(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'fridge': 'Use up or freeze what expires',
      'trash': 'Take out the bins',
      'plants': 'Water the plants or ask someone to',
      'pets': 'Who looks after the pets',
      'windows': 'Close windows and blinds',
      'plugs': 'Unplug what you don\'t need',
      'heating': 'Turn off heating or AC',
      'water': 'Turn off water and gas',
      'keys': 'Leave keys with someone you trust',
      'other': 'Something else',
    });
    return '$_temp0';
  }

  @override
  String get remTripTomorrow => 'You leave tomorrow';

  @override
  String get remTripTomorrowBody =>
      'Go over the checklist to close up the home.';

  @override
  String get remTripBack => 'You\'re back home today';

  @override
  String get remTripBackBody => 'Check what\'s at home and do the shopping.';

  @override
  String get xtGuests => 'Guests';

  @override
  String get xtGuestsSub => 'Menu for everyone, shopping and chores';

  @override
  String get xtPlants => 'Plants';

  @override
  String get xtPlantsSub => 'Watering and feeding in Home';

  @override
  String get xtCar => 'Car';

  @override
  String get xtCarSub => 'MOT, service, tyres and tax';

  @override
  String carEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String carDeleteQ(String name) {
    return 'Remove $name?';
  }

  @override
  String get carDeleteBody =>
      'Its checks are deleted too. The insurance stays in Bills.';

  @override
  String carInsuranceRenews(String date) {
    return 'Insurance · renews on $date';
  }

  @override
  String carCareKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'itv': 'MOT / inspection',
      'service': 'Service',
      'tyres': 'Change tyres',
      'tax': 'Road tax',
      'other': 'Something else',
    });
    return '$_temp0';
  }

  @override
  String get carCareOther => 'Something else';

  @override
  String get carAdd => 'Add car';

  @override
  String get carEmptyTitle => 'Never miss the inspection';

  @override
  String get carEmptyMsg =>
      'Add your car and we\'ll remind you about the inspection, service, tyres and tax before they\'re due.';

  @override
  String get carName => 'What you call it';

  @override
  String get carNameHint => 'The car, the van, the bike…';

  @override
  String get carPlate => 'Plate (optional)';

  @override
  String carCareAddFor(String name) {
    return 'What does $name need?';
  }

  @override
  String get carItvHint =>
      'Use the date on the sticker. Rules depend on the country and the car\'s age.';

  @override
  String get carCareHint =>
      'Set when it\'s due and how often. We\'ll remind you that day and on Today.';

  @override
  String get carAmount => 'What it usually costs (€, optional)';

  @override
  String plantMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'and $count more',
      one: 'and 1 more',
    );
    return '$_temp0';
  }

  @override
  String get plantAnd => 'and';

  @override
  String plantWaterTask(String names) {
    return 'Water: $names';
  }

  @override
  String plantFeedTask(String names) {
    return 'Feed: $names';
  }

  @override
  String plantWaterEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Water every $count days',
      one: 'Water daily',
    );
    return '$_temp0';
  }

  @override
  String plantFeedEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Feed every $count days',
      one: 'Feed daily',
    );
    return '$_temp0';
  }

  @override
  String plantEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Daily',
    );
    return '$_temp0';
  }

  @override
  String get plantAdd => 'Add plant';

  @override
  String get plantEmptyTitle => 'No plant left thirsty';

  @override
  String get plantEmptyMsg =>
      'Add your plants and how often they need water. Watering and feeding chores show up in Home by themselves.';

  @override
  String get plantTasksTitle => 'In Home';

  @override
  String get plantTasksHint =>
      'Plants watered on the same rhythm share one chore.';

  @override
  String get plantPresetHint =>
      'Pick the plant and we\'ll fill in its usual watering. You can change it.';

  @override
  String plantKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'pothos': 'Pothos',
      'monstera': 'Monstera',
      'ficus': 'Ficus',
      'calathea': 'Calathea',
      'orchid': 'Orchid',
      'snake': 'Snake plant',
      'succulent': 'Succulent',
      'cactus': 'Cactus',
      'herbs': 'Herbs',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get plantName => 'Name';

  @override
  String get plantRoom => 'Where it is (optional)';

  @override
  String get plantRoomHint => 'Living room, balcony…';

  @override
  String get plantWater => 'Watering';

  @override
  String get plantFeed => 'Feeding';

  @override
  String get plantNoFeed => 'No feeding';

  @override
  String get plantTaskNote =>
      'Plants usually need less water in winter: change it whenever you like.';

  @override
  String guSavedSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menu in the plan for $count',
      one: 'Menu in the plan for 1',
    );
    return '$_temp0';
  }

  @override
  String get guToShopping => 'Add what\'s missing to shopping';

  @override
  String get guNothingMissing => 'You have everything at home or on the list';

  @override
  String guAddedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items added to shopping',
      one: '1 item added to shopping',
    );
    return '$_temp0';
  }

  @override
  String guDeleteQ(String title) {
    return 'Cancel “$title”?';
  }

  @override
  String get guDeleteBody =>
      'Its dishes leave the plan, and chores not done yet are removed.';

  @override
  String guMeal(String meal) {
    String _temp0 = intl.Intl.selectLogic(meal, {
      'breakfast': 'Breakfast',
      'lunch': 'Lunch',
      'dinner': 'Dinner',
      'snack': 'Snack',
      'other': 'Meal',
    });
    return '$_temp0';
  }

  @override
  String guPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get guCancel => 'Cancel it';

  @override
  String get guNoMenu => 'No menu yet';

  @override
  String guTasksDone(int done, int total) {
    return '$done of $total chores done';
  }

  @override
  String get guAddMenu => 'Set the menu';

  @override
  String get guAdd => 'Guests are coming';

  @override
  String get guEmptyTitle => 'Having people over?';

  @override
  String get guEmptyMsg =>
      'Say when and how many, pick the menu and we\'ll put it in the plan, with what\'s missing for shopping and the chores before and after.';

  @override
  String get guAddDish => 'Add a dish';

  @override
  String guDefaultTitle(String meal) {
    return '$meal with guests';
  }

  @override
  String guTask(String key, String event) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Clean up for $event',
      'drinks': 'Buy drinks and ice for $event',
      'table': 'Set the table for $event',
      'cook': 'Cook for $event',
      'dishes': 'Clear up after $event',
      'leftovers': 'Store the leftovers from $event',
      'other': '$event',
    });
    return '$_temp0';
  }

  @override
  String guTaskChip(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Clean the day before',
      'drinks': 'Drinks and ice',
      'table': 'Set the table',
      'cook': 'Cook',
      'dishes': 'Clear up',
      'leftovers': 'Store leftovers',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get guTitle => 'What it is';

  @override
  String get guTitleHint => 'Dinner with the cousins, Leo\'s birthday…';

  @override
  String get guHowMany => 'How many of you';

  @override
  String get guHowManyHint => 'Counting the household';

  @override
  String get guLess => 'One less';

  @override
  String get guMore => 'One more';

  @override
  String get guMenu => 'Menu';

  @override
  String guMenuHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Goes into that day\'s plan for $count people.',
      one: 'Goes into that day\'s plan for 1 person.',
    );
    return '$_temp0';
  }

  @override
  String get guTasks => 'Chores';

  @override
  String get guTasksHint =>
      'They\'re added to Home on the right day: the day before, the day itself or the day after.';

  @override
  String xtGuestsDue(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$title · $_temp0';
  }

  @override
  String get remCarBody =>
      'Mark it done in Car and we\'ll remind you next time.';

  @override
  String remCarSoon(String title, String car) {
    return 'In a week: $title ($car)';
  }

  @override
  String get remCarSoonBody => 'A good time to book it.';

  @override
  String remGuests(String title) {
    return 'Tomorrow: $title';
  }

  @override
  String remGuestsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'For $count. Check the menu, shopping and chores.',
      one: 'For 1. Check the menu, shopping and chores.',
    );
    return '$_temp0';
  }

  @override
  String get medTitle => 'Medicine cabinet';

  @override
  String get medExtraSub => 'Medicines, expiry dates and dose reminders';

  @override
  String get medZoneSub => 'Medicines and plasters';

  @override
  String get medNoDateHint =>
      'Add the date on the box and you will be told before it expires';

  @override
  String medRemoved(String name) {
    return '$name removed from the cabinet';
  }

  @override
  String medLeft(String n) {
    return '$n left';
  }

  @override
  String get medNoneLeft => 'None left';

  @override
  String medRunningLow(String name) {
    return 'Running low: $name';
  }

  @override
  String medAddedToShopping(String name) {
    return '$name added to the list (Pharmacy)';
  }

  @override
  String get medReminderOn => 'Reminder saved. Only you can see it';

  @override
  String get medReminderOff => 'Reminder removed';

  @override
  String medExpired(String month) {
    return 'Expired $month';
  }

  @override
  String medExpires(String month) {
    return 'Expires $month';
  }

  @override
  String get medNoDate => 'No date';

  @override
  String medReminderTip(String times) {
    return 'Reminder at $times';
  }

  @override
  String get medActions => 'Options';

  @override
  String get medTakeOne => 'Use one';

  @override
  String get medRemind => 'Dose reminder';

  @override
  String get medRemindEdit => 'Change reminder';

  @override
  String get medAdd => 'Add medicine';

  @override
  String get medEmptyTitle => 'Your medicine cabinet';

  @override
  String get medEmptyMsg =>
      'Add what you have at home and get a heads-up before it expires or runs out.';

  @override
  String get medAll => 'All';

  @override
  String get medForAll => 'Shared';

  @override
  String get medExpiredNote =>
      'Take expired medicines to a pharmacy: they collect them.';

  @override
  String get medNoAdvice =>
      'The app gives no medical advice. Follow what your doctor or pharmacist tells you.';

  @override
  String medCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medicines',
      one: '1 medicine',
    );
    return '$_temp0';
  }

  @override
  String medCountExpired(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expired',
      one: '1 expired',
    );
    return '$_temp0';
  }

  @override
  String medCountSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expire soon',
      one: '1 expires soon',
    );
    return '$_temp0';
  }

  @override
  String medCountLow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count running low',
      one: '1 running low',
    );
    return '$_temp0';
  }

  @override
  String get medAllGood => 'All in date';

  @override
  String get medName => 'Name';

  @override
  String medForm(String form) {
    String _temp0 = intl.Intl.selectLogic(form, {
      'pills': 'Pills',
      'syrup': 'Syrup',
      'sachets': 'Sachets',
      'drops': 'Drops',
      'cream': 'Cream',
      'spray': 'Spray',
      'inhaler': 'Inhaler',
      'firstaid': 'First aid',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get medPickExpiry => 'Expiry date';

  @override
  String get medFor => 'For whom';

  @override
  String get medHowMany => 'How much is left';

  @override
  String get medUnitsLeft => 'Left';

  @override
  String get medPackUnits => 'Units per box';

  @override
  String get medLowAt => 'Warn when this many are left';

  @override
  String get medNotes => 'Notes';

  @override
  String get medExpiryTitle => 'Expires';

  @override
  String get medExpiryHint => 'It is on the box as EXP';

  @override
  String get medRemindTitle => 'Dose reminder';

  @override
  String get medRemindPrivate => 'Only you can see it';

  @override
  String get medRemindTimes => 'At what times';

  @override
  String get medRemindAddTime => 'Add time';

  @override
  String get medDose => 'What you take (optional)';

  @override
  String get medRemindNoEnd => 'No end date';

  @override
  String medRemindUntil(String date) {
    return 'Until $date';
  }

  @override
  String get medRemindRemove => 'Remove reminder';

  @override
  String medNotifTitle(String name) {
    return 'Time for: $name';
  }

  @override
  String get medNotifBody => 'Your dose reminder';

  @override
  String medToCabinet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pharmacy items moved to the cabinet',
      one: '1 pharmacy item moved to the cabinet',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoCamera => 'Photo of the box';

  @override
  String get medPhotoCameraSub =>
      'Reads the name, the contents and the expiry date';

  @override
  String get medPhotoGallery => 'Choose a photo';

  @override
  String get medWriteIt => 'Type it in';

  @override
  String get medPhotoNone => 'No medicine can be read in the photo';

  @override
  String get medPhotoReading => 'Reading the box…';

  @override
  String medPhotoSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved to the cabinet',
      one: '1 saved to the cabinet',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoReview => 'Check what was read';

  @override
  String get medPhotoReviewSub => 'Tap one to fix it before saving.';

  @override
  String medPhotoSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Save $count',
      one: 'Save 1',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoAdds => 'Already there: it adds up';

  @override
  String medPhotoBox(String n) {
    return '$n per box';
  }

  @override
  String get medPhotoNoDate => 'No date: check the box';

  @override
  String get homeNumbersTitle => 'Your numbers';

  @override
  String get homeNumbersSub => 'Home week, calories and spending';

  @override
  String get shopSyncPlan => 'Update from plan';

  @override
  String get casaAddMore => 'Add more';

  @override
  String get casaYourHome => 'Your home';

  @override
  String get casaToDo => 'To do';

  @override
  String get planChipAi => 'Ready weeks';

  @override
  String get planChipMonth => 'Month';

  @override
  String get planChipSaved => 'My weeks';

  @override
  String get frzTitle => 'My freezer';

  @override
  String frzReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings ready',
      one: '1 serving ready',
    );
    return '$_temp0';
  }

  @override
  String frzLegendDishes(int count) {
    return '$count in dishes';
  }

  @override
  String frzLegendKits(int count) {
    return '$count in bags';
  }

  @override
  String frzLegendCombos(int count) {
    return '$count to build';
  }

  @override
  String get frzEmptyTitle => 'Make your freezer work for you';

  @override
  String get frzEmptyMsg =>
      'Keep ready-to-heat meals, marinades and pan-ready bags, and chopped ingredients like onion or sofrito in one place.';

  @override
  String get frzSessionTitle => 'Prep session';

  @override
  String get frzSessionHint => 'Built around your time and what is missing';

  @override
  String get frzWeek => 'Taking out this week';

  @override
  String get frzThawNight => 'To the fridge the night before';

  @override
  String get frzCombos => 'Build a lunchbox';

  @override
  String get frzCombosHint => 'with what you have';

  @override
  String frzComboCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Makes $count lunchboxes',
      one: 'Makes 1 lunchbox',
    );
    return '$_temp0';
  }

  @override
  String get frzComboOwn => 'Build another';

  @override
  String get frzUseSoon => 'Use these first';

  @override
  String frzSince(String date) {
    return 'Since $date';
  }

  @override
  String get frzToPlan => 'To the plan';

  @override
  String get frzDishes => 'Ready meals';

  @override
  String get frzKits => 'Bags to cook';

  @override
  String get frzPieces => 'To combine';

  @override
  String frzRole(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'kit': 'Bag to cook',
      'wrapped': 'Wrapped, one by one',
      'base': 'Base',
      'protein': 'Protein',
      'sauce': 'Sauce',
      'veg': 'Vegetables',
      'chopped': 'Chopped veg',
      'other': 'Ready meal',
    });
    return '$_temp0';
  }

  @override
  String frzBags(int bags, int portions) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags bags',
      one: '1 bag',
    );
    return '$_temp0 · $portions servings';
  }

  @override
  String frzPortions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings',
      one: '1 serving',
    );
    return '$_temp0';
  }

  @override
  String frzOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plus $count bought items, in At home',
      one: 'Plus 1 bought item, in At home',
    );
    return '$_temp0';
  }

  @override
  String frzEntrySub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings ready',
      one: '1 serving ready',
      zero: 'Meals, marinades & chopped basics',
    );
    return '$_temp0';
  }

  @override
  String get frzComboSub => 'Pick one of each. It all comes from your freezer.';

  @override
  String get frzComboNone => 'None';

  @override
  String get frzComboNeed =>
      'To build a lunchbox you need a base (rice, pasta) and a protein in the freezer.';

  @override
  String get frzComboNow => 'For now';

  @override
  String get frzComboFridge => 'To the fridge for tomorrow';

  @override
  String get frzComboDoneNow => 'Done: taken out of the freezer';

  @override
  String get frzComboDoneFridge => 'Lunchbox in the fridge for tomorrow';

  @override
  String frzComboFacts(int kcal, int protein) {
    return '$kcal kcal · $protein g protein';
  }

  @override
  String get frzComboMicro => 'About 5 min in the microwave';

  @override
  String get frzAnd => 'and';

  @override
  String frzSessionSub(int minutes) {
    return 'About $minutes min';
  }

  @override
  String frzSessionSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weekday meals sorted',
      one: '1 weekday meal sorted',
    );
    return '$_temp0';
  }

  @override
  String frzBestDay(String day) {
    return 'Best on $day: your freest day';
  }

  @override
  String get frzTime30 => '30 min';

  @override
  String get frzTime60 => '1 hour';

  @override
  String get frzTime120 => '2 hours';

  @override
  String get frzProcessor => 'I have a food processor';

  @override
  String get frzOut => 'What you get';

  @override
  String get frzOrder => 'In this order';

  @override
  String frzStepCook(String title, int minutes) {
    return 'Start cooking $title ($minutes min)';
  }

  @override
  String frzStepChop(String list) {
    return 'Chop it all at once: $list';
  }

  @override
  String frzStepChopProc(String list) {
    return 'Chop it all at once in the processor: $list';
  }

  @override
  String frzStepFill(String title, int bags) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: 'Fill $bags bags',
      one: 'Fill 1 bag',
    );
    return '$_temp0: $title';
  }

  @override
  String get frzStepCool =>
      'Let the cooked food cool, no more than 1 hour out, and portion it';

  @override
  String get frzStepLabel =>
      'Flatten the bags and freeze: the app keeps the dates';

  @override
  String get frzNew => 'New';

  @override
  String frzShopping(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To the list ($count)',
      one: 'To the list (1)',
      zero: 'You have it all',
    );
    return '$_temp0';
  }

  @override
  String frzShoppingDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items added to the list',
      one: '1 item added to the list',
    );
    return '$_temp0';
  }

  @override
  String get frzDone => 'Done, into the freezer';

  @override
  String frzDoneMsg(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new things in your freezer',
      one: '1 new thing in your freezer',
    );
    return '$_temp0';
  }

  @override
  String get frzSessionEmpty => 'Nothing fits in that time. Try more.';

  @override
  String frzOutKit(int bags, int per) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags bags',
      one: '1 bag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      per,
      locale: localeName,
      other: '$per servings per bag',
      one: '1 serving per bag',
    );
    return '$_temp0 · $_temp1 · cook another day';
  }

  @override
  String get frzRemove => 'Remove';

  @override
  String get frzFill => 'Fill the bags';

  @override
  String frzNoCookTime(int minutes) {
    return '$minutes min · no cooking';
  }

  @override
  String get frzLater => 'On the day';

  @override
  String get frzToday => 'Today';

  @override
  String frzCookMinutes(int minutes) {
    return '$minutes min of cooking';
  }

  @override
  String get frzPrepare => 'Prep and freeze';

  @override
  String get frzPrepareTitle => 'How many servings go in the freezer?';

  @override
  String frzBagSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bags of $count servings',
      one: 'Bags of 1 serving',
    );
    return '$_temp0';
  }

  @override
  String get frzPrepared => 'Frozen. You will find it in My freezer.';

  @override
  String get frzEditorLabel => 'For the freezer';

  @override
  String get frzEditorHint =>
      'A bag is filled raw and cooked another day; a piece is combined into lunchboxes.';

  @override
  String get frzEditorNone => 'No';

  @override
  String get frzRecipesSection => 'For the freezer';

  @override
  String get frzPieceHint => 'Portioned to build lunchboxes';

  @override
  String get frzRestock => 'Your freezer is running low';

  @override
  String get frzActionPlan => 'Put it in the plan';

  @override
  String get frzActionRecipe => 'See the recipe';

  @override
  String get frzWrapped => 'Wrapped, one by one';

  @override
  String get frzNoThaw => 'Oven or microwave, straight from frozen';

  @override
  String frzStepWrap(String title, int count) {
    return 'Wrap one by one in cling film or foil: $title ($count)';
  }

  @override
  String get frzWrappedHint => 'One per person; reheat straight from frozen';

  @override
  String frzUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pieces',
      one: '1 piece',
    );
    return '$_temp0';
  }

  @override
  String get frzGroupReady => 'Prepared meals';

  @override
  String get frzGroupReadyHint => 'Heat and eat';

  @override
  String get frzGroupSemi => 'Ready to cook';

  @override
  String get frzGroupSemiHint => 'Marinades & raw bags';

  @override
  String get frzGroupIng => 'Ingredients & bases';

  @override
  String get frzGroupIngHint => 'Chopped onion, sofrito, sauces & bases';

  @override
  String get frzFilterAll => 'All';

  @override
  String get frzOthersTitle => 'Other freezer items';

  @override
  String get frzOthersHint => 'From At home · tap to sort';

  @override
  String get frzAdd => 'Add';

  @override
  String get frzAddTitle => 'Add to freezer';

  @override
  String get frzAddNameHint =>
      'E.g. Lentils, marinated chicken, chopped onion…';

  @override
  String get frzAddSave => 'Save to freezer';

  @override
  String get frzAddSaved => 'Saved to My freezer';

  @override
  String get frzActionUse => 'Use 1';

  @override
  String get frzActionUsed => 'Removed 1 from freezer';

  @override
  String get frzActionAddOne => 'Add 1 more';

  @override
  String get frzActionMove => 'Freezer category';

  @override
  String get frzActionDelete => 'Remove from freezer';

  @override
  String get frzIdeasTitle => 'Prep ideas';

  @override
  String get frzPickMore => 'Add another idea';

  @override
  String get frzPickerTitle => 'Choose what to prep';

  @override
  String get frzPreviewIngredients => 'Ingredients';

  @override
  String get frzPreviewSteps => 'How to prep it';

  @override
  String get frzPreviewRecipeNote =>
      'Saving to the freezer will also add it to your recipes.';

  @override
  String get frzShoppingSheetTitle => 'Missing ingredients';

  @override
  String frzShoppingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count to shopping list',
      one: 'Add 1 to shopping list',
    );
    return '$_temp0';
  }

  @override
  String get adTitle => 'Adapt recipe';

  @override
  String get adEntryHint => 'Swap ingredients, diet or spice';

  @override
  String adEntryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missing: swap them for what you have',
      one: '1 missing: swap it for what you have',
    );
    return '$_temp0';
  }

  @override
  String get adMissingTitle => 'I don\'t have';

  @override
  String get adMissingHint => 'I\'ll swap it for something you have at home.';

  @override
  String get adGoalsTitle => 'Make it';

  @override
  String adGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'vegetarian': 'Vegetarian',
      'vegan': 'Vegan',
      'glutenFree': 'Gluten-free',
      'lactoseFree': 'Lactose-free',
      'lighter': 'Lighter',
      'moreProtein': 'More protein',
      'lessSpicy': 'Less spicy',
      'quicker': 'Quicker',
      'kids': 'For kids',
      'cheaper': 'Cheaper',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get adNote => 'Anything else (optional)';

  @override
  String get adGo => 'Adapt';

  @override
  String get adCost => 'Uses 1 of this month\'s uses.';

  @override
  String get adWorking => 'Adapting the recipe…';

  @override
  String get adResultTitle => 'Here it is';

  @override
  String get adIngredients => 'See all ingredients';

  @override
  String get adSaveNew => 'Save as new recipe';

  @override
  String get adReplace => 'Change this recipe';

  @override
  String get adReplaceTitle => 'Change the recipe?';

  @override
  String get adReplaceBody =>
      'The current version will be lost. To keep both, save it as a new recipe.';

  @override
  String get adSavedNew => 'Saved as a new recipe';

  @override
  String get adReplaced => 'Recipe changed';

  @override
  String get ptTitle => 'Ready weeks';

  @override
  String get ptHint =>
      'New recipes for the people at home. Replaces this week\'s meals (repeating ones stay) and redoes the shopping list. Uses 1 of this month\'s uses.';

  @override
  String ptName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Balanced',
      'cheap': 'Budget',
      'quick': 'Quick',
      'protein': 'High protein',
      'veggie': 'Vegetarian',
      'light': 'Light',
      'noOven': 'No oven',
      'lunchbox': 'Lunchbox',
      'kids': 'For kids',
      'pantry': 'From what you have',
      'other': 'Week',
    });
    return '$_temp0';
  }

  @override
  String ptBlurb(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Pulses, fish and veg well spread',
      'cheap': 'Seasonal, nothing left over',
      'quick': 'Everything in 30 minutes or less',
      'protein': '30 g or more per plate',
      'veggie': 'No meat or fish',
      'light': 'Fewer calories, light dinners',
      'noOven': 'Pan, pot or microwave',
      'lunchbox': 'Meals that travel well',
      'kids': 'Dishes kids enjoy',
      'pantry': 'Use what you have, buy little',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String ptWorking(String name) {
    return 'Preparing the «$name» week… it can take up to a minute.';
  }

  @override
  String roomName(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Kitchen',
      'bathroom': 'Bathroom',
      'bedroom': 'Bedroom',
      'living': 'Living room',
      'laundry': 'Laundry',
      'outside': 'Outside',
      'other': 'Whole home',
    });
    return '$_temp0';
  }

  @override
  String get roomSection => 'By room';

  @override
  String get roomOther => 'Another room';

  @override
  String get roomPick => 'Which room?';

  @override
  String roomDueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count for today',
      one: '1 for today',
    );
    return '$_temp0';
  }

  @override
  String roomDoneOf(int done, int total) {
    return '$done of $total today';
  }

  @override
  String get roomUpToDate => 'All done';

  @override
  String roomOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count overdue',
      one: '1 overdue',
    );
    return '$_temp0';
  }

  @override
  String get roomTasks => 'Tasks';

  @override
  String get roomNoTasks => 'No tasks here yet.';

  @override
  String get roomNewTask => 'New task here';

  @override
  String repasoTitle(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Kitchen reset',
      'bathroom': 'Bathroom reset',
      'bedroom': 'Bedroom reset',
      'living': 'Living room reset',
      'laundry': 'Laundry reset',
      'outside': 'Outside reset',
      'other': 'Home reset',
    });
    return '$_temp0';
  }

  @override
  String repasoSteps(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen':
          'Clear the counter: dishes in the dishwasher, things put away|Wipe the hob|Wipe the counter and table|Empty and dry the sink|Take out the trash if full|Sweep the floor',
      'bathroom':
          'Open the window|Tidy up: towels hung, clothes in the basket|Sink and tap|Mirror|Toilet|Shower or bath: squeegee|Sweep and mop the floor',
      'bedroom':
          'Open curtains and air the room|Make the bed|Nightstands: glasses to the kitchen, papers in the bin, surface wiped|Clothes away: dirty ones in the basket|Dresser: clear and wipe|Dust',
      'living':
          'Open the window|Tidy up: things put away|Cushions and throws in place|Table: clear and wipe|Dust|Vacuum',
      'laundry':
          'Start or hang the laundry|Fold and put away dry clothes|Clean the dryer filter|Tidy the products',
      'outside': 'Tidy up|Water the plants|Wipe the table and chairs|Sweep',
      'other': 'Open the windows|Tidy up|Dust|Vacuum',
    });
    return '$_temp0';
  }

  @override
  String repasoInfo(int steps, int minutes) {
    return '$steps steps · about $minutes min';
  }

  @override
  String get repasoStart => 'Start reset';

  @override
  String get repasoAdd => 'Add reset';

  @override
  String get repasoAddHint =>
      'A short list to get it back in order in a few minutes. You can change the steps.';

  @override
  String repasoAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Reset $days days ago',
      one: 'Reset done yesterday',
      zero: 'Reset done today',
    );
    return '$_temp0';
  }

  @override
  String get repasoNever => 'Not reset yet';

  @override
  String repasoLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count left',
      one: '1 left',
      zero: 'All done',
    );
    return '$_temp0';
  }

  @override
  String get repasoFinish => 'Finish reset';

  @override
  String get repasoFinishEarly => 'Finish anyway';

  @override
  String get tskWhere => 'Where?';

  @override
  String get tskSteps => 'Reset steps';

  @override
  String get tskStepsHint =>
      'One per line. \"Nightstand: glasses to the kitchen\" adds detail.';

  @override
  String tskStepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '1 step',
    );
    return '$_temp0';
  }

  @override
  String get hiDocuments => 'Documents';

  @override
  String get hiFieldDocument => 'Document';

  @override
  String get hiFieldLocation => 'Where the original is';

  @override
  String get hiFieldBackup => 'Where the copy is';

  @override
  String get hiFieldExpiry => 'Expiry date';

  @override
  String hiExpires(String date) {
    return 'Expires $date';
  }

  @override
  String hiExpired(String date) {
    return 'Expired $date';
  }

  @override
  String hiCopyAt(String where) {
    return 'Copy: $where';
  }

  @override
  String hiDocGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'identity': 'Identity',
      'health': 'Health',
      'money': 'Money and insurance',
      'home': 'Home and car',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String hiDocPreset(String doc) {
    String _temp0 = intl.Intl.selectLogic(doc, {
      'dni': 'ID card',
      'passport': 'Passport',
      'license': 'Driving licence',
      'health': 'Health card',
      'family': 'Family book',
      'deeds': 'House deeds',
      'car': 'Car registration',
      'other': 'Document',
    });
    return '$_temp0';
  }

  @override
  String docDueText(String title) {
    return '$title expires';
  }

  @override
  String remDoc(String title, String date) {
    return '$title expires on $date';
  }

  @override
  String get remDocBody => 'Book the renewal in good time.';

  @override
  String kidSnackProduct(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'bocadillo': 'Baguette rolls',
      'sandwich': 'Sliced bread',
      'fruta': 'Fruit',
      'yogur': 'Drinking yogurt',
      'galletas': 'Biscuits',
      'york': 'Cooked ham',
      'pavo': 'Turkey breast',
      'queso': 'Sliced cheese',
      'serrano': 'Cured ham',
      'tortilla': 'Eggs',
      'other': 'Chorizo',
    });
    return '$_temp0';
  }

  @override
  String kidSnackItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'bocadillo': 'Baguette',
      'sandwich': 'Sandwich',
      'fruta': 'Fruit',
      'yogur': 'Yogurt',
      'other': 'Biscuits',
    });
    return '$_temp0';
  }

  @override
  String kidFilling(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Ham',
      'pavo': 'Turkey',
      'queso': 'Cheese',
      'serrano': 'Cured ham',
      'tortilla': 'Omelette',
      'other': 'Chorizo',
    });
    return '$_temp0';
  }

  @override
  String kidSandwichItem(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Ham sandwiches',
      'pavo': 'Turkey sandwiches',
      'queso': 'Cheese sandwiches',
      'serrano': 'Cured ham sandwiches',
      'tortilla': 'Omelette sandwiches',
      'chorizo': 'Chorizo sandwiches',
      'other': 'Sandwiches',
    });
    return '$_temp0';
  }

  @override
  String get kidSchoolTitle => 'School lunch';

  @override
  String kidHolidaysUntil(String date) {
    return 'On holiday until $date';
  }

  @override
  String get kidHolidaysHint =>
      'No school lunch, snack or activities until that day.';

  @override
  String get kidHolidaysEnd => 'School\'s back';

  @override
  String get kidSnackTitle => 'School snack';

  @override
  String get kidSnackDays => 'Which days';

  @override
  String get kidSnackWhat => 'What they take';

  @override
  String get kidSnackFillings => 'Filling';

  @override
  String kidFrozenCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n frozen sandwiches',
      one: '1 frozen sandwich',
      zero: 'No frozen sandwiches',
    );
    return '$_temp0';
  }

  @override
  String get kidFrozenAdd => 'Add';

  @override
  String get kidFrozenHow =>
      'Wrap them one by one, without lettuce, tomato or mayo. They keep for a month. Take one out in the morning and it\'s ready by break time.';

  @override
  String get kidFrozenSave => 'Save in the freezer';

  @override
  String kidFrozenSaved(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sandwiches in the freezer',
      one: '1 sandwich in the freezer',
    );
    return '$_temp0';
  }

  @override
  String get kidHowMany => 'How many';

  @override
  String get kidActivitiesTitle => 'Activities';

  @override
  String get kidActivitiesEmpty =>
      'They show on Today on the day, with what to bring.';

  @override
  String get kidActivityAdd => 'Add activity';

  @override
  String get kidActivityName => 'What is it';

  @override
  String get kidActivityDays => 'Which days';

  @override
  String get kidActivityTime => 'What time';

  @override
  String get kidActivityNoTime => 'No time';

  @override
  String get kidActivityBring => 'What to bring (optional)';

  @override
  String kidActivityDelete(String name) {
    return 'Delete $name?';
  }

  @override
  String kidActivitySuggest(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'natacion': 'Swimming',
      'futbol': 'Football',
      'ingles': 'English',
      'musica': 'Music',
      'baile': 'Dance',
      'other': 'Judo',
    });
    return '$_temp0';
  }

  @override
  String kidActivityLine(String name, String kid, String time) {
    return '$kid\'s $name at $time';
  }

  @override
  String kidActivityLineNoTime(String name, String kid) {
    return '$kid\'s $name today';
  }

  @override
  String kidActivityBringLine(String what) {
    return 'Bring: $what';
  }

  @override
  String kidSandwichToday(String names) {
    return 'Take $names\'s sandwich out of the freezer';
  }

  @override
  String kidSandwichTomorrow(String names) {
    return 'Tomorrow: frozen sandwich for $names';
  }

  @override
  String get kidSandwichTaken => 'Taken out of the freezer';

  @override
  String kidSnackToday(String names, String what) {
    return '$names\'s snack: $what';
  }

  @override
  String get kidPlanSnack => 'School snack';

  @override
  String kidPlanCanteen(String names) {
    return 'School lunch: $names';
  }

  @override
  String remSandwich(String names) {
    return 'Take out $names\'s sandwich';
  }

  @override
  String get remSandwichBody =>
      'From the freezer to the bag: it\'ll be ready by break time.';

  @override
  String remActivityBody(String what) {
    return 'Remember: $what';
  }

  @override
  String kidSnackWith(String item, String filling) {
    return '$item with $filling';
  }

  @override
  String get kidOther => 'Other…';

  @override
  String get kidOtherSnack => 'What else do they take?';

  @override
  String get kidOtherFilling => 'Other filling';

  @override
  String kidSandwichCustom(String filling) {
    return '$filling sandwiches';
  }

  @override
  String get kidFrozenSheetTitle => 'Frozen sandwiches';

  @override
  String get kidWeekTitle => 'Their week';

  @override
  String get kidWeekHint => 'Tap a day to change it';

  @override
  String get kidAtHome => 'At home';

  @override
  String get kidSnackShort => 'School snack';

  @override
  String get kidSnackNone => 'No school snack';

  @override
  String get kidTapToSet => 'Tap to choose';

  @override
  String get kidSnackStop => 'Nothing to take';

  @override
  String get kidHolidaysTitle => 'Holidays';

  @override
  String get kidSchoolOn => 'School is on';

  @override
  String get kidHolidaysTap => 'Tap if they are on holiday';

  @override
  String shopCartCount(int count) {
    return '$count in the cart';
  }

  @override
  String get shopCompareShort => 'Compare';

  @override
  String get tskStartTypical => 'Start with the usual ones';

  @override
  String get savedSharesTitle => 'Recipes you saved';

  @override
  String get savedSharesHint =>
      'You saved these from Share without leaving the app. Import them whenever you like.';

  @override
  String get savedSharesLater => 'Later';

  @override
  String get kidCanteenAsk => 'School lunch on weekdays?';

  @override
  String get kidCanteenWeekdays => 'Yes, on weekdays';

  @override
  String get kidCanteenNever => 'No, at home';

  @override
  String get shopRangeTitle => 'For how many days?';

  @override
  String get shopRangeHint =>
      'The list brings what the planned meals need on those days.';

  @override
  String get shopRangeTwo => 'Today and tomorrow';

  @override
  String get shopRangeThree => 'The next 3 days';

  @override
  String get shopRangeWeek => 'The whole week';

  @override
  String get avPhotoGallery => 'Your photo';

  @override
  String get avPhotoCamera => 'Take photo';

  @override
  String get hiFieldOwner => 'Whose is it?';

  @override
  String get hiOwnerHome => 'The household';

  @override
  String hiOwnerOf(String name) {
    return '$name\'s';
  }

  @override
  String get billPayDay => 'Payment day';

  @override
  String get billPayDayNone => 'No fixed day';

  @override
  String billPaysOn(int day) {
    return 'Charged on day $day';
  }

  @override
  String modPetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pets',
      one: '1 pet',
    );
    return '$_temp0';
  }

  @override
  String get modPetsSub => 'Food, vaccines and vet, all at hand';

  @override
  String modCarsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cars',
      one: '1 car',
    );
    return '$_temp0';
  }

  @override
  String get modCarsSub => 'Inspection, insurance and servicing, no surprises';

  @override
  String modGuestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals with guests',
      one: '1 meal with guests',
      zero: 'Nothing coming up',
    );
    return '$_temp0';
  }

  @override
  String get modGuestsSub => 'Menu, shopping and chores for each meal';

  @override
  String modBillsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bills and contracts',
      one: '1 bill or contract',
    );
    return '$_temp0';
  }

  @override
  String get modBillsSub => 'What you pay and when it renews';

  @override
  String get warmNothingSoon => 'all in date';

  @override
  String get casaAlsoForHome => 'Also for your home';

  @override
  String get casaTurnOn => 'Turn on';

  @override
  String get casaManage => 'Add or remove sections';

  @override
  String get loginCheckEmailTitle => 'Check your email';

  @override
  String loginCheckEmailBody(String email) {
    return 'We\'ve sent a link to $email. Open it on this phone and you\'ll be signed in.';
  }

  @override
  String get loginCheckEmailDone => 'I\'ve confirmed it';

  @override
  String get loginEmailResend => 'Send the email again';

  @override
  String get loginEmailResent => 'We\'ve sent it again.';

  @override
  String planPastEmpty(String meals) {
    return 'Passed with nothing logged: $meals';
  }

  @override
  String get planPastEmptyAdd => 'Log';

  @override
  String get planFillThisDay => 'Fill this day';

  @override
  String planFillDays(int count) {
    return 'Fill these $count days';
  }

  @override
  String tskSplitFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unassigned tasks',
      one: '1 unassigned task',
    );
    return '$_temp0';
  }

  @override
  String get tskSplitDo => 'Share out';

  @override
  String tskSplitDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks shared out evenly',
      one: '1 task shared out',
    );
    return '$_temp0';
  }

  @override
  String homeFreezeFirst(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Freeze them now: $names. They expire before their day in the plan',
      one: 'Freeze it now: $names. It expires before its day in the plan',
    );
    return '$_temp0';
  }

  @override
  String get homeFreezeFirstSub =>
      'Move it to the freezer and take it out the day before';

  @override
  String get homeJoinName => 'Your name';

  @override
  String get homeJoinNameNeeded =>
      'Tell us your name so your household knows who you are';

  @override
  String get cmTimeUp => 'Time\'s up';

  @override
  String get cmResume => 'Keep cooking';

  @override
  String get cmLateAlarm => 'It may ring late while the phone is locked.';

  @override
  String get cmAllow => 'Allow';

  @override
  String get cmLess => 'Less time';

  @override
  String get cmMore => 'More time';

  @override
  String voiceLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes left',
      one: '1 minute left',
    );
    return '$_temp0.';
  }

  @override
  String get cmNextShort => 'Next';

  @override
  String cmSetTimer(int minutes) {
    return 'Set $minutes min';
  }

  @override
  String get homeCookedDone => 'Already cooked';

  @override
  String get pcPlanDeducted =>
      'The plan already took it out of At home at meal time.';

  @override
  String get fsTasks => 'Set up the house chores';

  @override
  String get fsTasksSub =>
      'Start with the usual ones and remove what you don’t do.';

  @override
  String get kidMonToFri => 'Monday to Friday';

  @override
  String get kidEveryDay => 'Every day';

  @override
  String pqFoodsCount(int tried, int total) {
    return '$tried of $total';
  }

  @override
  String get pqFoodsNone => 'None yet';

  @override
  String get pqFoodsDone => 'All tried';
}
