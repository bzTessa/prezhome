import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bs.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bs'),
    Locale('ca'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('pt'),
  ];

  /// No description provided for @avTitle.
  ///
  /// In es, this message translates to:
  /// **'Elige el dibujo de {name}'**
  String avTitle(String name);

  /// No description provided for @avPick.
  ///
  /// In es, this message translates to:
  /// **'Dibujo de perfil'**
  String get avPick;

  /// No description provided for @avSub.
  ///
  /// In es, this message translates to:
  /// **'Se verá en tareas, el reparto y el marcador'**
  String get avSub;

  /// No description provided for @avUseInitial.
  ///
  /// In es, this message translates to:
  /// **'Inicial'**
  String get avUseInitial;

  /// No description provided for @avChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar el dibujo de {name}'**
  String avChange(String name);

  /// Pestaña de la barra inferior
  ///
  /// In es, this message translates to:
  /// **'{tab, select, inicio{Hoy} comidas{Comida} compra{Compra} despensa{Despensa} tareas{Casa} other{}}'**
  String tabLabel(String tab);

  /// No description provided for @country.
  ///
  /// In es, this message translates to:
  /// **'País'**
  String get country;

  /// No description provided for @countryHint.
  ///
  /// In es, this message translates to:
  /// **'Moneda, supermercados y precios de referencia'**
  String get countryHint;

  /// No description provided for @continueLabel.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueLabel;

  /// No description provided for @back.
  ///
  /// In es, this message translates to:
  /// **'Atrás'**
  String get back;

  /// No description provided for @oneMoment.
  ///
  /// In es, this message translates to:
  /// **'Un momento…'**
  String get oneMoment;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @loginAccountCreated.
  ///
  /// In es, this message translates to:
  /// **'Cuenta creada. Te damos la bienvenida a PrezHome'**
  String get loginAccountCreated;

  /// No description provided for @loginConfirmEmailSent.
  ///
  /// In es, this message translates to:
  /// **'Te hemos enviado un correo para confirmar tu cuenta. Ábrelo desde este móvil y entrarás solo.'**
  String get loginConfirmEmailSent;

  /// No description provided for @loginAuthError.
  ///
  /// In es, this message translates to:
  /// **'Error de autenticación'**
  String get loginAuthError;

  /// No description provided for @loginProviderError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo iniciar con {provider}'**
  String loginProviderError(String provider);

  /// No description provided for @loginResetNeedsEmail.
  ///
  /// In es, this message translates to:
  /// **'Escribe primero tu correo y te enviaré el enlace para restablecer tu contraseña.'**
  String get loginResetNeedsEmail;

  /// No description provided for @loginResetSent.
  ///
  /// In es, this message translates to:
  /// **'Te he enviado un correo para restablecer tu contraseña.'**
  String get loginResetSent;

  /// No description provided for @loginResetError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo enviar el correo'**
  String get loginResetError;

  /// No description provided for @loginWelcomeBack.
  ///
  /// In es, this message translates to:
  /// **'Hola de nuevo'**
  String get loginWelcomeBack;

  /// No description provided for @loginCreateAccount.
  ///
  /// In es, this message translates to:
  /// **'Crea tu cuenta'**
  String get loginCreateAccount;

  /// No description provided for @loginTagline.
  ///
  /// In es, this message translates to:
  /// **'PrezHome, tu hogar organizado'**
  String get loginTagline;

  /// No description provided for @loginContinueWith.
  ///
  /// In es, this message translates to:
  /// **'Continuar con {provider}'**
  String loginContinueWith(String provider);

  /// No description provided for @loginOrEmail.
  ///
  /// In es, this message translates to:
  /// **'o con tu correo'**
  String get loginOrEmail;

  /// No description provided for @loginEmail.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get loginEmail;

  /// No description provided for @loginEmailInvalid.
  ///
  /// In es, this message translates to:
  /// **'Introduce un correo válido'**
  String get loginEmailInvalid;

  /// No description provided for @loginPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get loginPassword;

  /// No description provided for @loginShowPassword.
  ///
  /// In es, this message translates to:
  /// **'Mostrar contraseña'**
  String get loginShowPassword;

  /// No description provided for @loginHidePassword.
  ///
  /// In es, this message translates to:
  /// **'Ocultar contraseña'**
  String get loginHidePassword;

  /// No description provided for @loginPasswordShort.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 6 caracteres'**
  String get loginPasswordShort;

  /// No description provided for @loginForgot.
  ///
  /// In es, this message translates to:
  /// **'¿Has olvidado tu contraseña?'**
  String get loginForgot;

  /// No description provided for @loginSignIn.
  ///
  /// In es, this message translates to:
  /// **'Entrar'**
  String get loginSignIn;

  /// No description provided for @loginSignUp.
  ///
  /// In es, this message translates to:
  /// **'Registrarme'**
  String get loginSignUp;

  /// No description provided for @loginNoAccount.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta? Regístrate'**
  String get loginNoAccount;

  /// No description provided for @loginHaveAccount.
  ///
  /// In es, this message translates to:
  /// **'¿Ya tienes cuenta? Inicia sesión'**
  String get loginHaveAccount;

  /// No description provided for @homeCodeFormat.
  ///
  /// In es, this message translates to:
  /// **'El código tiene 8 letras y números (por ejemplo ABCD-EFGH).'**
  String get homeCodeFormat;

  /// No description provided for @homeSetupError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo configurar el hogar'**
  String get homeSetupError;

  /// No description provided for @homeLastStep.
  ///
  /// In es, this message translates to:
  /// **'Último paso: tu hogar'**
  String get homeLastStep;

  /// No description provided for @homeCreateHint.
  ///
  /// In es, this message translates to:
  /// **'Créalo ahora y, cuando quieras, invita a quien viva contigo desde Hoy.'**
  String get homeCreateHint;

  /// No description provided for @homeCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear mi hogar'**
  String get homeCreate;

  /// No description provided for @homeInvited.
  ///
  /// In es, this message translates to:
  /// **'Me han invitado a un hogar'**
  String get homeInvited;

  /// No description provided for @homeInviteCode.
  ///
  /// In es, this message translates to:
  /// **'Código de invitación'**
  String get homeInviteCode;

  /// No description provided for @homeJoin.
  ///
  /// In es, this message translates to:
  /// **'Unirme a un hogar'**
  String get homeJoin;

  /// No description provided for @sessionLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar tu perfil.'**
  String get sessionLoadError;

  /// No description provided for @onbSectionHome.
  ///
  /// In es, this message translates to:
  /// **'Tu hogar'**
  String get onbSectionHome;

  /// No description provided for @onbPeopleTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Quién vive en casa?'**
  String get onbPeopleTitle;

  /// No description provided for @onbPeopleHint.
  ///
  /// In es, this message translates to:
  /// **'También quien no vaya a usar la app. Así salen las raciones, el reparto de tareas y lo de los peques.'**
  String get onbPeopleHint;

  /// No description provided for @onbSectionGoals.
  ///
  /// In es, this message translates to:
  /// **'Lo que te ocupa'**
  String get onbSectionGoals;

  /// No description provided for @onbGoalsTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué quieres quitarte de la cabeza?'**
  String get onbGoalsTitle;

  /// No description provided for @onbGoalsHint.
  ///
  /// In es, this message translates to:
  /// **'Elige todo lo que quieras. Lo demás quedará escondido.'**
  String get onbGoalsHint;

  /// No description provided for @onbPickOne.
  ///
  /// In es, this message translates to:
  /// **'Elige al menos una'**
  String get onbPickOne;

  /// No description provided for @onbContinueCount.
  ///
  /// In es, this message translates to:
  /// **'Continuar ({count})'**
  String onbContinueCount(int count);

  /// No description provided for @onbSectionKitchen.
  ///
  /// In es, this message translates to:
  /// **'En la cocina'**
  String get onbSectionKitchen;

  /// No description provided for @onbCookingTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo cocináis?'**
  String get onbCookingTitle;

  /// No description provided for @onbCookingHint.
  ///
  /// In es, this message translates to:
  /// **'Así sabemos si organizar tandas y congelador.'**
  String get onbCookingHint;

  /// No description provided for @onbSectionShopping.
  ///
  /// In es, this message translates to:
  /// **'La compra'**
  String get onbSectionShopping;

  /// No description provided for @onbShopTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Dónde compras?'**
  String get onbShopTitle;

  /// No description provided for @onbShopHint.
  ///
  /// In es, this message translates to:
  /// **'El primero será tu súper principal: buscaremos ahí los productos de tu lista de la compra.'**
  String get onbShopHint;

  /// No description provided for @onbSkipSeeHome.
  ///
  /// In es, this message translates to:
  /// **'Saltar y ver mi hogar'**
  String get onbSkipSeeHome;

  /// No description provided for @onbSeeHome.
  ///
  /// In es, this message translates to:
  /// **'Ver mi hogar'**
  String get onbSeeHome;

  /// No description provided for @onbSlogan.
  ///
  /// In es, this message translates to:
  /// **'La casa en orden, la cabeza tranquila.'**
  String get onbSlogan;

  /// No description provided for @onbStart.
  ///
  /// In es, this message translates to:
  /// **'Comenzar'**
  String get onbStart;

  /// No description provided for @onbHaveAccount.
  ///
  /// In es, this message translates to:
  /// **'Ya tengo cuenta'**
  String get onbHaveAccount;

  /// No description provided for @onbOneLess.
  ///
  /// In es, this message translates to:
  /// **'Una menos'**
  String get onbOneLess;

  /// No description provided for @onbOneMore.
  ///
  /// In es, this message translates to:
  /// **'Una más'**
  String get onbOneMore;

  /// No description provided for @onbPeopleCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Solo yo} other{{count} personas}}'**
  String onbPeopleCount(int count);

  /// No description provided for @onbProfileBadge.
  ///
  /// In es, this message translates to:
  /// **'Tu perfil de hogar'**
  String get onbProfileBadge;

  /// No description provided for @onbProfileName.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, solo{En solitario} duo{El dúo} tribu{La tribu} other{La familia}}'**
  String onbProfileName(String kind);

  /// No description provided for @onbProfileDescription.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, solo{Toda la casa depende de ti. PrezHome se acuerda de lo que hay, lo que caduca y lo que toca, para que tú no tengas que hacerlo.} duo{Dos personas y una casa. PrezHome reparte la carga a la vista, para que nadie lleve la cuenta de todo en la cabeza.} familia{Cada uno con sus horarios, sus gustos y lo suyo. PrezHome planifica comidas, compra y tareas pensando en todos, y avisa a cada cual de lo que le toca.} other{Muchas bocas y muchas cosas a la vez. PrezHome planifica comidas, compra y tareas para todos, y avisa a cada uno de lo suyo.}}'**
  String onbProfileDescription(String kind);

  /// No description provided for @onbLoadToday.
  ///
  /// In es, this message translates to:
  /// **'Carga mental hoy'**
  String get onbLoadToday;

  /// No description provided for @onbLoadWithApp.
  ///
  /// In es, this message translates to:
  /// **'Con PrezHome'**
  String get onbLoadWithApp;

  /// No description provided for @onbLoad.
  ///
  /// In es, this message translates to:
  /// **'{level, select, high{pesada} medium{media} other{ligera}}'**
  String onbLoad(String level);

  /// No description provided for @onbCreateAccount.
  ///
  /// In es, this message translates to:
  /// **'Crear mi cuenta'**
  String get onbCreateAccount;

  /// No description provided for @onbFeature.
  ///
  /// In es, this message translates to:
  /// **'{f, select, compra{Lista de la compra} comidas{Qué comemos} despensa{Despensa y caducidades} tareas{La casa y sus tareas} other{Gasto de la casa}}'**
  String onbFeature(String f);

  /// No description provided for @goalLabel.
  ///
  /// In es, this message translates to:
  /// **'{g, select, comidas{Qué comemos} compra{La compra} despensa{Lo que hay en casa} tareas{Tareas del hogar} lote{Cocinar en lote} other{El gasto de la casa}}'**
  String goalLabel(String g);

  /// No description provided for @goalHint.
  ///
  /// In es, this message translates to:
  /// **'{g, select, comidas{Plan de comidas y recetas} compra{Lista que se escribe sola} despensa{Despensa, nevera y caducidades} tareas{Reparto justo y recordatorios} lote{Táperes y congelador organizados} other{Presupuesto y tickets}}'**
  String goalHint(String g);

  /// No description provided for @cookingLabel.
  ///
  /// In es, this message translates to:
  /// **'{c, select, diario{Cada día} lote{En lote} mixto{Un poco de todo} other{Casi nunca}}'**
  String cookingLabel(String c);

  /// No description provided for @cookingHint.
  ///
  /// In es, this message translates to:
  /// **'{c, select, diario{Cocino lo del momento} lote{Preparo varios días de una vez} mixto{Algunos días en lote} other{Como fuera o algo rápido}}'**
  String cookingHint(String c);

  /// No description provided for @homeGreeting.
  ///
  /// In es, this message translates to:
  /// **'{part, select, morning{Buenos días} afternoon{Buenas tardes} other{Buenas noches}}'**
  String homeGreeting(String part);

  /// No description provided for @homeCustomize.
  ///
  /// In es, this message translates to:
  /// **'Personalizar Hoy'**
  String get homeCustomize;

  /// No description provided for @homeYourData.
  ///
  /// In es, this message translates to:
  /// **'Tus datos'**
  String get homeYourData;

  /// No description provided for @homeYourHome.
  ///
  /// In es, this message translates to:
  /// **'Tu hogar'**
  String get homeYourHome;

  /// No description provided for @homeTodayTag.
  ///
  /// In es, this message translates to:
  /// **'Hoy · {meal}'**
  String homeTodayTag(String meal);

  /// No description provided for @mealType.
  ///
  /// In es, this message translates to:
  /// **'{type, select, breakfast{Desayuno} lunch{Comida} snack{Merienda} dinner{Cena} dessert{Postre} drink{Bebida} other{Comida}}'**
  String mealType(String type);

  /// No description provided for @homeEatingOut.
  ///
  /// In es, this message translates to:
  /// **'Fuera de casa'**
  String get homeEatingOut;

  /// No description provided for @homeWhatToEat.
  ///
  /// In es, this message translates to:
  /// **'¿Qué comemos hoy?'**
  String get homeWhatToEat;

  /// No description provided for @homeNothingPlanned.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay nada planificado para hoy.'**
  String get homeNothingPlanned;

  /// No description provided for @homePlan.
  ///
  /// In es, this message translates to:
  /// **'Planificar'**
  String get homePlan;

  /// No description provided for @homeWithWhatIHave.
  ///
  /// In es, this message translates to:
  /// **'Con lo que tengo'**
  String get homeWithWhatIHave;

  /// No description provided for @homeExpiring.
  ///
  /// In es, this message translates to:
  /// **'Por caducar'**
  String get homeExpiring;

  /// No description provided for @homeTasksToday.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Tarea hoy} other{Tareas hoy}}'**
  String homeTasksToday(int count);

  /// No description provided for @homeInShopping.
  ///
  /// In es, this message translates to:
  /// **'En la compra'**
  String get homeInShopping;

  /// No description provided for @homeShortcuts.
  ///
  /// In es, this message translates to:
  /// **'Atajos'**
  String get homeShortcuts;

  /// No description provided for @homeForToday.
  ///
  /// In es, this message translates to:
  /// **'Para hoy'**
  String get homeForToday;

  /// No description provided for @homeSeeAll.
  ///
  /// In es, this message translates to:
  /// **'Ver todo'**
  String get homeSeeAll;

  /// No description provided for @homeYourDay.
  ///
  /// In es, this message translates to:
  /// **'Tu día'**
  String get homeYourDay;

  /// No description provided for @homeNextUp.
  ///
  /// In es, this message translates to:
  /// **'Lo siguiente'**
  String get homeNextUp;

  /// No description provided for @homeNextDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get homeNextDone;

  /// No description provided for @homeNextLater.
  ///
  /// In es, this message translates to:
  /// **'Más tarde'**
  String get homeNextLater;

  /// No description provided for @homeNextOpen.
  ///
  /// In es, this message translates to:
  /// **'Ver'**
  String get homeNextOpen;

  /// No description provided for @homeDefrost.
  ///
  /// In es, this message translates to:
  /// **'Saca del congelador: {names}'**
  String homeDefrost(String names);

  /// No description provided for @homeExpiringLine.
  ///
  /// In es, this message translates to:
  /// **'Caduca pronto: {names}'**
  String homeExpiringLine(String names);

  /// No description provided for @homeExpiredLine.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 producto caducado} other{{count} productos caducados}}'**
  String homeExpiredLine(int count);

  /// No description provided for @homeExpiredShort.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 caducado} other{{count} caducados}}'**
  String homeExpiredShort(int count);

  /// No description provided for @homeMoreTasks.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{y 1 tarea más} other{y {count} tareas más}}'**
  String homeMoreTasks(int count);

  /// No description provided for @homeShoppingLine.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 producto en la lista de la compra} other{{count} productos en la lista de la compra}}'**
  String homeShoppingLine(int count);

  /// No description provided for @homeAllDone.
  ///
  /// In es, this message translates to:
  /// **'La casa está al día'**
  String get homeAllDone;

  /// No description provided for @homeAllDoneSub.
  ///
  /// In es, this message translates to:
  /// **'No queda nada pendiente para hoy.'**
  String get homeAllDoneSub;

  /// No description provided for @homePoints.
  ///
  /// In es, this message translates to:
  /// **'{points} pts'**
  String homePoints(int points);

  /// No description provided for @homePointsSnack.
  ///
  /// In es, this message translates to:
  /// **'+{points} puntos'**
  String homePointsSnack(int points);

  /// No description provided for @homeToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get homeToday;

  /// No description provided for @homeTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana'**
  String get homeTomorrow;

  /// No description provided for @homeCaloriesTitle.
  ///
  /// In es, this message translates to:
  /// **'Calcula tu objetivo de calorías'**
  String get homeCaloriesTitle;

  /// No description provided for @homeCaloriesHint.
  ///
  /// In es, this message translates to:
  /// **'Responde unas preguntas rápidas y adaptaré PrezHome a ti.'**
  String get homeCaloriesHint;

  /// No description provided for @homeOf.
  ///
  /// In es, this message translates to:
  /// **'de {total}'**
  String homeOf(String total);

  /// No description provided for @homeCaloriesToday.
  ///
  /// In es, this message translates to:
  /// **'Calorías de hoy'**
  String get homeCaloriesToday;

  /// No description provided for @homeKcal.
  ///
  /// In es, this message translates to:
  /// **'{kcal} kcal'**
  String homeKcal(int kcal);

  /// No description provided for @homeKcalLeft.
  ///
  /// In es, this message translates to:
  /// **'Te quedan {kcal} kcal'**
  String homeKcalLeft(int kcal);

  /// No description provided for @homeKcalOver.
  ///
  /// In es, this message translates to:
  /// **'Te has pasado {kcal} kcal'**
  String homeKcalOver(int kcal);

  /// No description provided for @homeMonthSpend.
  ///
  /// In es, this message translates to:
  /// **'Gasto del mes'**
  String get homeMonthSpend;

  /// No description provided for @homeMoneyLeft.
  ///
  /// In es, this message translates to:
  /// **'Te quedan {amount}'**
  String homeMoneyLeft(String amount);

  /// No description provided for @homeMoneyOver.
  ///
  /// In es, this message translates to:
  /// **'Te has pasado {amount} del presupuesto'**
  String homeMoneyOver(String amount);

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @homeCardsSection.
  ///
  /// In es, this message translates to:
  /// **'Tarjetas (arrastra para ordenar)'**
  String get homeCardsSection;

  /// No description provided for @homeQuickSection.
  ///
  /// In es, this message translates to:
  /// **'Accesos rápidos'**
  String get homeQuickSection;

  /// No description provided for @homeQuickHint.
  ///
  /// In es, this message translates to:
  /// **'Elige los atajos que verás arriba de Hoy.'**
  String get homeQuickHint;

  /// No description provided for @dashCard.
  ///
  /// In es, this message translates to:
  /// **'{id, select, meals{Comidas de hoy} calories{Calorías de hoy} tasks{Tareas} other{Gasto del mes}}'**
  String dashCard(String id);

  /// No description provided for @quickAction.
  ///
  /// In es, this message translates to:
  /// **'{id, select, add_inventory{Añadir a despensa} scan_ticket{Escanear ticket} shopping{Lista de la compra} add_recipe{Nueva receta} meal_plan{Plan semanal} other{Diario de calorías}}'**
  String quickAction(String id);

  /// No description provided for @shopPickStore.
  ///
  /// In es, this message translates to:
  /// **'Elegir supermercado'**
  String get shopPickStore;

  /// No description provided for @shopStoreModeOn.
  ///
  /// In es, this message translates to:
  /// **'Estoy en la tienda'**
  String get shopStoreModeOn;

  /// No description provided for @shopStoreModeOff.
  ///
  /// In es, this message translates to:
  /// **'Salir del modo tienda'**
  String get shopStoreModeOff;

  /// No description provided for @shopAddFromPlan.
  ///
  /// In es, this message translates to:
  /// **'Añadir lo del plan de la semana'**
  String get shopAddFromPlan;

  /// No description provided for @shopListOptions.
  ///
  /// In es, this message translates to:
  /// **'Opciones de la lista'**
  String get shopListOptions;

  /// No description provided for @shopAllInCart.
  ///
  /// In es, this message translates to:
  /// **'Todo en el carro'**
  String get shopAllInCart;

  /// No description provided for @shopPending.
  ///
  /// In es, this message translates to:
  /// **'{pending} por comprar · {done} en el carro'**
  String shopPending(int pending, int done);

  /// No description provided for @shopUnpriced.
  ///
  /// In es, this message translates to:
  /// **' · {count} sin precio'**
  String shopUnpriced(int count);

  /// No description provided for @shopAddProduct.
  ///
  /// In es, this message translates to:
  /// **'Añadir producto'**
  String get shopAddProduct;

  /// No description provided for @shopSearchStore.
  ///
  /// In es, this message translates to:
  /// **'Buscar en el súper'**
  String get shopSearchStore;

  /// No description provided for @shopAddDetailed.
  ///
  /// In es, this message translates to:
  /// **'Añadir con detalles'**
  String get shopAddDetailed;

  /// No description provided for @moreOptions.
  ///
  /// In es, this message translates to:
  /// **'Más opciones'**
  String get moreOptions;

  /// No description provided for @less.
  ///
  /// In es, this message translates to:
  /// **'Menos'**
  String get less;

  /// No description provided for @more.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get more;

  /// No description provided for @shopAdded.
  ///
  /// In es, this message translates to:
  /// **'{name}, añadido'**
  String shopAdded(String name);

  /// No description provided for @shopAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir {name}'**
  String shopAdd(String name);

  /// No description provided for @shopLiveOffline.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión en vivo ahora mismo; se actualizará al recargar.'**
  String get shopLiveOffline;

  /// No description provided for @couldNotUpdate.
  ///
  /// In es, this message translates to:
  /// **'No se pudo actualizar'**
  String get couldNotUpdate;

  /// No description provided for @shopSavedToPantry.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 producto guardado en casa} other{{count} productos guardados en casa}}'**
  String shopSavedToPantry(int count);

  /// No description provided for @shopRemoveFromList.
  ///
  /// In es, this message translates to:
  /// **'Quitar de la lista'**
  String get shopRemoveFromList;

  /// No description provided for @shopRemovedOne.
  ///
  /// In es, this message translates to:
  /// **'Quitado \"{name}\"'**
  String shopRemovedOne(String name);

  /// No description provided for @couldNotChangePhoto.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cambiar la foto'**
  String get couldNotChangePhoto;

  /// No description provided for @shopAddToList.
  ///
  /// In es, this message translates to:
  /// **'Añadir a la lista'**
  String get shopAddToList;

  /// No description provided for @shopTypeFood.
  ///
  /// In es, this message translates to:
  /// **'Comida'**
  String get shopTypeFood;

  /// No description provided for @shopTypeHome.
  ///
  /// In es, this message translates to:
  /// **'Hogar/Limpieza'**
  String get shopTypeHome;

  /// No description provided for @name.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get name;

  /// No description provided for @product.
  ///
  /// In es, this message translates to:
  /// **'Producto'**
  String get product;

  /// No description provided for @quantity.
  ///
  /// In es, this message translates to:
  /// **'Cantidad'**
  String get quantity;

  /// No description provided for @unit.
  ///
  /// In es, this message translates to:
  /// **'Unidad'**
  String get unit;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get add;

  /// No description provided for @nameEmpty.
  ///
  /// In es, this message translates to:
  /// **'El nombre no puede estar vacío.'**
  String get nameEmpty;

  /// No description provided for @couldNotAdd.
  ///
  /// In es, this message translates to:
  /// **'No se pudo añadir'**
  String get couldNotAdd;

  /// No description provided for @shopPlanAllAtHome.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes en casa todo lo del plan'**
  String get shopPlanAllAtHome;

  /// No description provided for @shopAddedFromPlan.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Añadido 1 producto del plan} other{Añadidos {count} productos del plan}}'**
  String shopAddedFromPlan(int count);

  /// No description provided for @shopListTitle.
  ///
  /// In es, this message translates to:
  /// **'Lista de la compra'**
  String get shopListTitle;

  /// No description provided for @shopMainList.
  ///
  /// In es, this message translates to:
  /// **'Lista principal'**
  String get shopMainList;

  /// No description provided for @couldNotCreateList.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la lista'**
  String get couldNotCreateList;

  /// No description provided for @shopRecipesUseStore.
  ///
  /// In es, this message translates to:
  /// **'Los productos de tu lista se buscarán en este súper. Las recetas sirven para cualquiera.'**
  String get shopRecipesUseStore;

  /// No description provided for @shopStoreSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el supermercado. Inténtalo de nuevo.'**
  String get shopStoreSaveError;

  /// No description provided for @shopGroupByAisle.
  ///
  /// In es, this message translates to:
  /// **'Agrupar por pasillo'**
  String get shopGroupByAisle;

  /// No description provided for @shopGroupHint.
  ///
  /// In es, this message translates to:
  /// **'Verduras, carne, limpieza…'**
  String get shopGroupHint;

  /// No description provided for @shopShowPhotos.
  ///
  /// In es, this message translates to:
  /// **'Mostrar fotos de los productos'**
  String get shopShowPhotos;

  /// No description provided for @shopShowIcons.
  ///
  /// In es, this message translates to:
  /// **'Mostrar dibujos cuando no hay foto'**
  String get shopShowIcons;

  /// No description provided for @shopMyLists.
  ///
  /// In es, this message translates to:
  /// **'Mis listas'**
  String get shopMyLists;

  /// No description provided for @categories.
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get categories;

  /// No description provided for @shopFinish.
  ///
  /// In es, this message translates to:
  /// **'Terminar compra'**
  String get shopFinish;

  /// No description provided for @shopFinishCount.
  ///
  /// In es, this message translates to:
  /// **'Terminar compra ({count})'**
  String shopFinishCount(int count);

  /// No description provided for @shopScanTicket.
  ///
  /// In es, this message translates to:
  /// **'Escanear ticket'**
  String get shopScanTicket;

  /// No description provided for @shopAllBought.
  ///
  /// In es, this message translates to:
  /// **'Todo al carrito'**
  String get shopAllBought;

  /// No description provided for @shopToBuy.
  ///
  /// In es, this message translates to:
  /// **'Por comprar'**
  String get shopToBuy;

  /// No description provided for @shopUsual.
  ///
  /// In es, this message translates to:
  /// **'Lo habitual'**
  String get shopUsual;

  /// No description provided for @shopInCart.
  ///
  /// In es, this message translates to:
  /// **'En el carrito'**
  String get shopInCart;

  /// No description provided for @shopRemovedMany.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Quitado 1 producto} other{Quitados {count} productos}}'**
  String shopRemovedMany(int count);

  /// No description provided for @couldNotRemove.
  ///
  /// In es, this message translates to:
  /// **'No se pudo quitar'**
  String get couldNotRemove;

  /// No description provided for @undo.
  ///
  /// In es, this message translates to:
  /// **'Deshacer'**
  String get undo;

  /// No description provided for @couldNotUndo.
  ///
  /// In es, this message translates to:
  /// **'No se pudo deshacer'**
  String get couldNotUndo;

  /// No description provided for @shopToCart.
  ///
  /// In es, this message translates to:
  /// **'Al carrito'**
  String get shopToCart;

  /// No description provided for @shopFromPlan.
  ///
  /// In es, this message translates to:
  /// **'Del plan'**
  String get shopFromPlan;

  /// No description provided for @shopCountIn.
  ///
  /// In es, this message translates to:
  /// **'Contar en'**
  String get shopCountIn;

  /// No description provided for @shopCountPack.
  ///
  /// In es, this message translates to:
  /// **'Envases del súper'**
  String get shopCountPack;

  /// No description provided for @shopCountPiece.
  ///
  /// In es, this message translates to:
  /// **'Piezas'**
  String get shopCountPiece;

  /// No description provided for @shopCountWeight.
  ///
  /// In es, this message translates to:
  /// **'Peso o volumen'**
  String get shopCountWeight;

  /// No description provided for @shopPackNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encuentro el envase de este producto en tu súper'**
  String get shopPackNotFound;

  /// No description provided for @shopPackNeed.
  ///
  /// In es, this message translates to:
  /// **'para {need}'**
  String shopPackNeed(String need);

  /// No description provided for @changePhoto.
  ///
  /// In es, this message translates to:
  /// **'Cambiar foto'**
  String get changePhoto;

  /// No description provided for @shopEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu lista está vacía'**
  String get shopEmptyTitle;

  /// No description provided for @shopEmptyHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe arriba lo que necesitas o trae lo del plan.'**
  String get shopEmptyHint;

  /// No description provided for @shopFromPlanAction.
  ///
  /// In es, this message translates to:
  /// **'Desde el plan'**
  String get shopFromPlanAction;

  /// No description provided for @shopDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'Compra completada'**
  String get shopDoneTitle;

  /// No description provided for @shopDoneHint.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes todo lo de la lista. ¡Buen trabajo!'**
  String get shopDoneHint;

  /// No description provided for @panUsedInOne.
  ///
  /// In es, this message translates to:
  /// **'Quitado lo que usaste en {meal}'**
  String panUsedInOne(String meal);

  /// No description provided for @panUsedInMany.
  ///
  /// In es, this message translates to:
  /// **'Quitado lo que usaste en {count} comidas del plan'**
  String panUsedInMany(int count);

  /// No description provided for @view.
  ///
  /// In es, this message translates to:
  /// **'Ver'**
  String get view;

  /// No description provided for @couldNotDelete.
  ///
  /// In es, this message translates to:
  /// **'No se pudo eliminar'**
  String get couldNotDelete;

  /// No description provided for @panNoLongerShop.
  ///
  /// In es, this message translates to:
  /// **'{name} ya no aparecerá en la compra.'**
  String panNoLongerShop(String name);

  /// No description provided for @panBackToShop.
  ///
  /// In es, this message translates to:
  /// **'{name} volverá a aparecer en la compra.'**
  String panBackToShop(String name);

  /// No description provided for @panCouldNotMarkOut.
  ///
  /// In es, this message translates to:
  /// **'No se pudo marcar {name} como agotado'**
  String panCouldNotMarkOut(String name);

  /// No description provided for @panMarkedOut.
  ///
  /// In es, this message translates to:
  /// **'He marcado {name} como agotado.'**
  String panMarkedOut(String name);

  /// No description provided for @panOutNotAdded.
  ///
  /// In es, this message translates to:
  /// **'{name} quedó agotado, pero no pude añadirlo a la compra'**
  String panOutNotAdded(String name);

  /// No description provided for @panAlreadyInList.
  ///
  /// In es, this message translates to:
  /// **'{name} ya está en tu lista de la compra.'**
  String panAlreadyInList(String name);

  /// No description provided for @panAddedToShop.
  ///
  /// In es, this message translates to:
  /// **'He añadido {name} a la compra'**
  String panAddedToShop(String name);

  /// No description provided for @panAddManual.
  ///
  /// In es, this message translates to:
  /// **'Añadir a mano'**
  String get panAddManual;

  /// No description provided for @panScanBarcode.
  ///
  /// In es, this message translates to:
  /// **'Escanear código de barras'**
  String get panScanBarcode;

  /// No description provided for @panFreezeDish.
  ///
  /// In es, this message translates to:
  /// **'Plato cocinado al congelador'**
  String get panFreezeDish;

  /// No description provided for @panFreezeDishHint.
  ///
  /// In es, this message translates to:
  /// **'Elige la receta y cuántas raciones'**
  String get panFreezeDishHint;

  /// No description provided for @panSaveRecipeFirst.
  ///
  /// In es, this message translates to:
  /// **'Primero guarda alguna receta.'**
  String get panSaveRecipeFirst;

  /// No description provided for @panWhichDish.
  ///
  /// In es, this message translates to:
  /// **'¿Qué plato vas a congelar?'**
  String get panWhichDish;

  /// No description provided for @panHowManyServings.
  ///
  /// In es, this message translates to:
  /// **'¿Cuántas raciones congelas?'**
  String get panHowManyServings;

  /// No description provided for @panTitle.
  ///
  /// In es, this message translates to:
  /// **'Despensa y nevera'**
  String get panTitle;

  /// No description provided for @panAddTooltip.
  ///
  /// In es, this message translates to:
  /// **'Añadir a la despensa'**
  String get panAddTooltip;

  /// No description provided for @panLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar el inventario'**
  String get panLoadError;

  /// No description provided for @panEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu despensa está vacía'**
  String get panEmptyTitle;

  /// No description provided for @panEmptyHint.
  ///
  /// In es, this message translates to:
  /// **'Añade lo que tienes en casa o tacha la compra y llegará solo.'**
  String get panEmptyHint;

  /// No description provided for @panAddProduct.
  ///
  /// In es, this message translates to:
  /// **'Añadir producto'**
  String get panAddProduct;

  /// No description provided for @panWhatToCook.
  ///
  /// In es, this message translates to:
  /// **'¿Qué cocino con esto?'**
  String get panWhatToCook;

  /// No description provided for @panReviewTitle.
  ///
  /// In es, this message translates to:
  /// **'Repaso rápido · {position} de {total}'**
  String panReviewTitle(int position, int total);

  /// No description provided for @panReviewAsk.
  ///
  /// In es, this message translates to:
  /// **'¿Sigue bien: {name}?'**
  String panReviewAsk(String name);

  /// No description provided for @panReviewExpiredAgo.
  ///
  /// In es, this message translates to:
  /// **'Caducó hace {days, plural, =1{1 día} other{{days} días}}'**
  String panReviewExpiredAgo(int days);

  /// No description provided for @panReviewOk.
  ///
  /// In es, this message translates to:
  /// **'Sigue bien'**
  String get panReviewOk;

  /// No description provided for @panReviewUsed.
  ///
  /// In es, this message translates to:
  /// **'Se acabó'**
  String get panReviewUsed;

  /// No description provided for @panReviewThrown.
  ///
  /// In es, this message translates to:
  /// **'A la basura'**
  String get panReviewThrown;

  /// No description provided for @panExpiringHeader.
  ///
  /// In es, this message translates to:
  /// **'Caducados y a punto de caducar'**
  String get panExpiringHeader;

  /// No description provided for @panNothingHere.
  ///
  /// In es, this message translates to:
  /// **'Aquí no hay nada.'**
  String get panNothingHere;

  /// No description provided for @kitchenZone.
  ///
  /// In es, this message translates to:
  /// **'{zone, select, nevera{Nevera} congelador{Congelador} despensa{Despensa} bebidas{Bebidas} especias{Condimentos} limpieza{Limpieza} hogar{Varios} other{{zone}}}'**
  String kitchenZone(String zone);

  /// No description provided for @kitchenReview.
  ///
  /// In es, this message translates to:
  /// **'Revisar'**
  String get kitchenReview;

  /// No description provided for @expiryGroup.
  ///
  /// In es, this message translates to:
  /// **'{group, select, expired{Caducado} week{Esta semana} later{Más adelante} other{Sin fecha}}'**
  String expiryGroup(String group);

  /// No description provided for @panExpiredAgo.
  ///
  /// In es, this message translates to:
  /// **'Caducó hace {days} días'**
  String panExpiredAgo(int days);

  /// No description provided for @panExpiredYesterday.
  ///
  /// In es, this message translates to:
  /// **'Caducó ayer'**
  String get panExpiredYesterday;

  /// No description provided for @panExpiresToday.
  ///
  /// In es, this message translates to:
  /// **'Caduca hoy'**
  String get panExpiresToday;

  /// No description provided for @panExpiresTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Caduca mañana'**
  String get panExpiresTomorrow;

  /// No description provided for @panExpiresIn.
  ///
  /// In es, this message translates to:
  /// **'Caduca en {days} días'**
  String panExpiresIn(int days);

  /// No description provided for @panDays.
  ///
  /// In es, this message translates to:
  /// **'{days} días'**
  String panDays(int days);

  /// No description provided for @panNotBought.
  ///
  /// In es, this message translates to:
  /// **'No se compra'**
  String get panNotBought;

  /// No description provided for @panConsumed.
  ///
  /// In es, this message translates to:
  /// **'Consumido'**
  String get panConsumed;

  /// No description provided for @panToShopping.
  ///
  /// In es, this message translates to:
  /// **'A la compra'**
  String get panToShopping;

  /// No description provided for @panCouldNotAddToShop.
  ///
  /// In es, this message translates to:
  /// **'No pude añadir {name} a la compra'**
  String panCouldNotAddToShop(String name);

  /// No description provided for @panExpiredDeleted.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Caducado eliminado} other{{count} caducados eliminados}}'**
  String panExpiredDeleted(int count);

  /// No description provided for @panMyKitchen.
  ///
  /// In es, this message translates to:
  /// **'Mi cocina'**
  String get panMyKitchen;

  /// No description provided for @panUsedHistory.
  ///
  /// In es, this message translates to:
  /// **'Lo que se ha gastado'**
  String get panUsedHistory;

  /// No description provided for @panNothingExpired.
  ///
  /// In es, this message translates to:
  /// **'Nada caducado'**
  String get panNothingExpired;

  /// No description provided for @panDeleteExpired.
  ///
  /// In es, this message translates to:
  /// **'Eliminar caducados ({count})'**
  String panDeleteExpired(int count);

  /// No description provided for @panEmptyZone.
  ///
  /// In es, this message translates to:
  /// **'Vaciar {where}'**
  String panEmptyZone(String where);

  /// No description provided for @panEmptyAsk.
  ///
  /// In es, this message translates to:
  /// **'¿Vaciar {where}?'**
  String panEmptyAsk(String where);

  /// No description provided for @panWillDelete.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Se eliminará 1 producto.} other{Se eliminarán {count} productos.}}'**
  String panWillDelete(int count);

  /// No description provided for @panEmpty.
  ///
  /// In es, this message translates to:
  /// **'Vaciar'**
  String get panEmpty;

  /// No description provided for @panDeleted.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 producto eliminado} other{{count} productos eliminados}}'**
  String panDeleted(int count);

  /// No description provided for @edit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// No description provided for @panShopAgain.
  ///
  /// In es, this message translates to:
  /// **'Volver a añadir a la compra'**
  String get panShopAgain;

  /// No description provided for @panDontShop.
  ///
  /// In es, this message translates to:
  /// **'No añadir a la compra'**
  String get panDontShop;

  /// No description provided for @panStapleHint.
  ///
  /// In es, this message translates to:
  /// **'Para básicos que siempre tienes'**
  String get panStapleHint;

  /// No description provided for @panWillAddToShop.
  ///
  /// In es, this message translates to:
  /// **'Lo añadiré a la compra'**
  String get panWillAddToShop;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @panDeleteAsk.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar {name}?'**
  String panDeleteAsk(String name);

  /// No description provided for @panConsumedOn.
  ///
  /// In es, this message translates to:
  /// **'{name}, consumido {day}'**
  String panConsumedOn(String name, String day);

  /// No description provided for @todayLower.
  ///
  /// In es, this message translates to:
  /// **'hoy'**
  String get todayLower;

  /// No description provided for @yesterdayLower.
  ///
  /// In es, this message translates to:
  /// **'ayer'**
  String get yesterdayLower;

  /// No description provided for @panOnDate.
  ///
  /// In es, this message translates to:
  /// **'el {day}/{month}'**
  String panOnDate(int day, int month);

  /// No description provided for @panWhen.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo?'**
  String get panWhen;

  /// No description provided for @today.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In es, this message translates to:
  /// **'Ayer'**
  String get yesterday;

  /// No description provided for @panOtherDay.
  ///
  /// In es, this message translates to:
  /// **'Otro día'**
  String get panOtherDay;

  /// No description provided for @panWhichDay.
  ///
  /// In es, this message translates to:
  /// **'¿Qué día?'**
  String get panWhichDay;

  /// No description provided for @panHowMany.
  ///
  /// In es, this message translates to:
  /// **'¿Cuántos?'**
  String get panHowMany;

  /// No description provided for @panAll.
  ///
  /// In es, this message translates to:
  /// **'Todo ({qty})'**
  String panAll(String qty);

  /// No description provided for @couldNotLoad.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar'**
  String get couldNotLoad;

  /// No description provided for @panNothingYet.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay nada.'**
  String get panNothingYet;

  /// No description provided for @panWhenCooking.
  ///
  /// In es, this message translates to:
  /// **'Al cocinar'**
  String get panWhenCooking;

  /// No description provided for @planHowLong.
  ///
  /// In es, this message translates to:
  /// **'¿Para cuánto tiempo?'**
  String get planHowLong;

  /// No description provided for @thisWeek.
  ///
  /// In es, this message translates to:
  /// **'Esta semana'**
  String get thisWeek;

  /// No description provided for @planWeeks.
  ///
  /// In es, this message translates to:
  /// **'{count} semanas'**
  String planWeeks(int count);

  /// No description provided for @planMonth4.
  ///
  /// In es, this message translates to:
  /// **'Un mes (4 semanas)'**
  String get planMonth4;

  /// No description provided for @planPickDates.
  ///
  /// In es, this message translates to:
  /// **'Elegir fechas'**
  String get planPickDates;

  /// No description provided for @planDates.
  ///
  /// In es, this message translates to:
  /// **'Fechas del plan'**
  String get planDates;

  /// No description provided for @planMaxTwoMonths.
  ///
  /// In es, this message translates to:
  /// **'Como mucho dos meses de una vez.'**
  String get planMaxTwoMonths;

  /// No description provided for @planCostEstimate.
  ///
  /// In es, this message translates to:
  /// **'Este plan te costará unos {amount} en ingredientes.'**
  String planCostEstimate(String amount);

  /// No description provided for @planReadyAllHome.
  ///
  /// In es, this message translates to:
  /// **'Plan listo. Ya tienes en casa todo lo que necesitas'**
  String get planReadyAllHome;

  /// No description provided for @planListReady.
  ///
  /// In es, this message translates to:
  /// **'Plan listo. Lista de la compra con {count} productos'**
  String planListReady(int count);

  /// No description provided for @planBackInPlan.
  ///
  /// In es, this message translates to:
  /// **'Vuelve a estar en el plan'**
  String get planBackInPlan;

  /// No description provided for @planEntryTitle.
  ///
  /// In es, this message translates to:
  /// **'{meal} · {recipe}'**
  String planEntryTitle(String meal, String recipe);

  /// No description provided for @planNoRecipe.
  ///
  /// In es, this message translates to:
  /// **'Sin receta'**
  String get planNoRecipe;

  /// No description provided for @planChangeRecipe.
  ///
  /// In es, this message translates to:
  /// **'Cambiar receta'**
  String get planChangeRecipe;

  /// No description provided for @planWhoEats.
  ///
  /// In es, this message translates to:
  /// **'Quién come'**
  String get planWhoEats;

  /// No description provided for @planMarkHome.
  ///
  /// In es, this message translates to:
  /// **'Marcar en casa'**
  String get planMarkHome;

  /// No description provided for @planMarkOut.
  ///
  /// In es, this message translates to:
  /// **'Marcar como fuera'**
  String get planMarkOut;

  /// No description provided for @planStopRepeat.
  ///
  /// In es, this message translates to:
  /// **'Dejar de repetir'**
  String get planStopRepeat;

  /// No description provided for @planStopRepeatHint.
  ///
  /// In es, this message translates to:
  /// **'Quita las siguientes veces'**
  String get planStopRepeatHint;

  /// No description provided for @planRepeat.
  ///
  /// In es, this message translates to:
  /// **'Repetir'**
  String get planRepeat;

  /// No description provided for @planRepeatHint.
  ///
  /// In es, this message translates to:
  /// **'Cada día, cada semana… o para siempre'**
  String get planRepeatHint;

  /// No description provided for @planRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar del plan'**
  String get planRemove;

  /// No description provided for @planRepeatTitle.
  ///
  /// In es, this message translates to:
  /// **'Repetir {meal}'**
  String planRepeatTitle(String meal);

  /// No description provided for @planHowOften.
  ///
  /// In es, this message translates to:
  /// **'¿Cada cuánto?'**
  String get planHowOften;

  /// No description provided for @planEveryDays.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =1{Cada día} other{Cada {days} días}}'**
  String planEveryDays(int days);

  /// No description provided for @planEveryWeeks.
  ///
  /// In es, this message translates to:
  /// **'{weeks, plural, =1{Cada semana} other{Cada {weeks} semanas}}'**
  String planEveryWeeks(int weeks);

  /// No description provided for @planUntilWhen.
  ///
  /// In es, this message translates to:
  /// **'¿Hasta cuándo?'**
  String get planUntilWhen;

  /// No description provided for @planForever.
  ///
  /// In es, this message translates to:
  /// **'Para siempre'**
  String get planForever;

  /// No description provided for @planMonths.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 mes} other{{count} meses}}'**
  String planMonths(int count);

  /// No description provided for @planRepeatDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho. Lo verás en el plan las próximas semanas; si un día ya tiene otra cosa, se respeta.'**
  String get planRepeatDone;

  /// No description provided for @planWhoAtHome.
  ///
  /// In es, this message translates to:
  /// **'¿Quién come en casa?'**
  String get planWhoAtHome;

  /// No description provided for @planCalendarPermission.
  ///
  /// In es, this message translates to:
  /// **'Da permiso al calendario en los ajustes del móvil'**
  String get planCalendarPermission;

  /// No description provided for @planInFast.
  ///
  /// In es, this message translates to:
  /// **'Cae en el ayuno'**
  String get planInFast;

  /// No description provided for @planSettings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes del plan'**
  String get planSettings;

  /// No description provided for @planBatchCook.
  ///
  /// In es, this message translates to:
  /// **'Cocino en tanda'**
  String get planBatchCook;

  /// No description provided for @planBatchCookHint.
  ///
  /// In es, this message translates to:
  /// **'Día de compra, de cocina y tápers'**
  String get planBatchCookHint;

  /// No description provided for @planAddDish.
  ///
  /// In es, this message translates to:
  /// **'Añadir otro plato'**
  String get planAddDish;

  /// No description provided for @planAutoDessert.
  ///
  /// In es, this message translates to:
  /// **'Postre automático'**
  String get planAutoDessert;

  /// No description provided for @planAutoDessertHint.
  ///
  /// In es, this message translates to:
  /// **'El plan pone un postre en estas comidas'**
  String get planAutoDessertHint;

  /// No description provided for @planBoughtReady.
  ///
  /// In es, this message translates to:
  /// **'Comprado hecho'**
  String get planBoughtReady;

  /// No description provided for @planBoughtReadyHint.
  ///
  /// In es, this message translates to:
  /// **'Un preparado del súper, sin cocinar'**
  String get planBoughtReadyHint;

  /// No description provided for @planYourReady.
  ///
  /// In es, this message translates to:
  /// **'Tus preparados'**
  String get planYourReady;

  /// No description provided for @planReadySearch.
  ///
  /// In es, this message translates to:
  /// **'Buscar en el súper'**
  String get planReadySearch;

  /// No description provided for @planReadyEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes preparados de confianza. Búscalos en el catálogo del súper.'**
  String get planReadyEmpty;

  /// No description provided for @planReadyMain.
  ///
  /// In es, this message translates to:
  /// **'Plato'**
  String get planReadyMain;

  /// No description provided for @planReadyDessert.
  ///
  /// In es, this message translates to:
  /// **'Postre'**
  String get planReadyDessert;

  /// No description provided for @planReadyKcal.
  ///
  /// In es, this message translates to:
  /// **'Calorías por ración (opcional)'**
  String get planReadyKcal;

  /// No description provided for @planReadyRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar de tus preparados'**
  String get planReadyRemove;

  /// No description provided for @planTimes.
  ///
  /// In es, this message translates to:
  /// **'Horas'**
  String get planTimes;

  /// No description provided for @planFasting.
  ///
  /// In es, this message translates to:
  /// **'Ayuno intermitente'**
  String get planFasting;

  /// No description provided for @no.
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @planEatWindow.
  ///
  /// In es, this message translates to:
  /// **'Comes de {from} a {to}. Se mueve con la hora de la cena.'**
  String planEatWindow(String from, String to);

  /// No description provided for @planCalendar.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get planCalendar;

  /// No description provided for @planToCalendar.
  ///
  /// In es, this message translates to:
  /// **'Pasar al calendario'**
  String get planToCalendar;

  /// No description provided for @planCalendarLinked.
  ///
  /// In es, this message translates to:
  /// **'Calendario conectado'**
  String get planCalendarLinked;

  /// No description provided for @planCalendarHint.
  ///
  /// In es, this message translates to:
  /// **'Comidas y tareas con hora, en el calendario del móvil (Google, Outlook…)'**
  String get planCalendarHint;

  /// No description provided for @planCalendarUpdates.
  ///
  /// In es, this message translates to:
  /// **'Se actualiza al abrir el plan'**
  String get planCalendarUpdates;

  /// No description provided for @remove.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get remove;

  /// No description provided for @planPickRecipe.
  ///
  /// In es, this message translates to:
  /// **'Elige una receta'**
  String get planPickRecipe;

  /// No description provided for @planDayFull.
  ///
  /// In es, this message translates to:
  /// **'Ese día ya tiene todas las comidas.'**
  String get planDayFull;

  /// No description provided for @planWhichMeal.
  ///
  /// In es, this message translates to:
  /// **'¿Qué comida añades?'**
  String get planWhichMeal;

  /// No description provided for @planTitle.
  ///
  /// In es, this message translates to:
  /// **'Plan semanal'**
  String get planTitle;

  /// No description provided for @planNoHome.
  ///
  /// In es, this message translates to:
  /// **'No perteneces a ningún hogar.'**
  String get planNoHome;

  /// No description provided for @planMake.
  ///
  /// In es, this message translates to:
  /// **'Hacer plan'**
  String get planMake;

  /// No description provided for @planRemake.
  ///
  /// In es, this message translates to:
  /// **'Rehacer plan'**
  String get planRemake;

  /// No description provided for @planNeedRecipes.
  ///
  /// In es, this message translates to:
  /// **'Añade algunas recetas primero'**
  String get planNeedRecipes;

  /// No description provided for @planNeedRecipesHint.
  ///
  /// In es, this message translates to:
  /// **'El planificador reparte tus recetas por la semana. Guarda unas cuantas en Recetas o empieza con unas caseras y te preparo la semana y la compra.'**
  String get planNeedRecipesHint;

  /// No description provided for @planPrevWeek.
  ///
  /// In es, this message translates to:
  /// **'Semana anterior'**
  String get planPrevWeek;

  /// No description provided for @planNextWeekLabel.
  ///
  /// In es, this message translates to:
  /// **'La próxima semana'**
  String get planNextWeekLabel;

  /// No description provided for @planLastWeek.
  ///
  /// In es, this message translates to:
  /// **'La semana pasada'**
  String get planLastWeek;

  /// No description provided for @planWeek.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get planWeek;

  /// No description provided for @planBackToToday.
  ///
  /// In es, this message translates to:
  /// **'Volver a hoy'**
  String get planBackToToday;

  /// No description provided for @planNextWeek.
  ///
  /// In es, this message translates to:
  /// **'Semana siguiente'**
  String get planNextWeek;

  /// No description provided for @planDay.
  ///
  /// In es, this message translates to:
  /// **'Día'**
  String get planDay;

  /// No description provided for @planMonthCalendar.
  ///
  /// In es, this message translates to:
  /// **'Calendario del mes'**
  String get planMonthCalendar;

  /// No description provided for @planNoPlanYet.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay plan para esta semana.'**
  String get planNoPlanYet;

  /// No description provided for @recipe.
  ///
  /// In es, this message translates to:
  /// **'Receta'**
  String get recipe;

  /// No description provided for @planCookMode.
  ///
  /// In es, this message translates to:
  /// **'Modo cocina'**
  String get planCookMode;

  /// No description provided for @planCookWeek.
  ///
  /// In es, this message translates to:
  /// **'Cocina la semana de una vez'**
  String get planCookWeek;

  /// No description provided for @planBatch.
  ///
  /// In es, this message translates to:
  /// **'Cocina en lote'**
  String get planBatch;

  /// No description provided for @planCookDays.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =1{1 día de cocina} other{{days} días de cocina}} · {recipes, plural, =1{1 receta} other{{recipes} recetas}}'**
  String planCookDays(int days, int recipes);

  /// No description provided for @planBatchEmpty.
  ///
  /// In es, this message translates to:
  /// **'Con el plan hecho te digo cuándo comprar, cuándo cocinar y qué va a la nevera o al congelador.'**
  String get planBatchEmpty;

  /// No description provided for @planCookedToFreezer.
  ///
  /// In es, this message translates to:
  /// **'Ya cocinado · al congelador'**
  String get planCookedToFreezer;

  /// No description provided for @planFrozen.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Guardado en el congelador con su foto.} other{{count} platos guardados en el congelador.}}'**
  String planFrozen(int count);

  /// No description provided for @planEnergyLow.
  ///
  /// In es, this message translates to:
  /// **'Poco'**
  String get planEnergyLow;

  /// No description provided for @planEnergyNormal.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get planEnergyNormal;

  /// No description provided for @planEnergyHigh.
  ///
  /// In es, this message translates to:
  /// **'Mucho'**
  String get planEnergyHigh;

  /// No description provided for @planEnergyHint.
  ///
  /// In es, this message translates to:
  /// **'Con \"poco\" el plan elige recetas rápidas y tira del congelador y de tus preparados.'**
  String get planEnergyHint;

  /// No description provided for @planHowMuchCook.
  ///
  /// In es, this message translates to:
  /// **'Cuánto cocinar'**
  String get planHowMuchCook;

  /// No description provided for @planServings.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ración} other{{count} raciones}}'**
  String planServings(int count);

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// No description provided for @planSearchRecipe.
  ///
  /// In es, this message translates to:
  /// **'Buscar receta...'**
  String get planSearchRecipe;

  /// No description provided for @planNoMatch.
  ///
  /// In es, this message translates to:
  /// **'Sin recetas que coincidan.'**
  String get planNoMatch;

  /// No description provided for @diaDeleteError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo borrar la comida.'**
  String get diaDeleteError;

  /// No description provided for @diaManual.
  ///
  /// In es, this message translates to:
  /// **'A mano'**
  String get diaManual;

  /// No description provided for @diaManualHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre y las calorías'**
  String get diaManualHint;

  /// No description provided for @diaFromRecipe.
  ///
  /// In es, this message translates to:
  /// **'Desde una receta'**
  String get diaFromRecipe;

  /// No description provided for @diaFromRecipeHint.
  ///
  /// In es, this message translates to:
  /// **'Registra una receta tuya como comida'**
  String get diaFromRecipeHint;

  /// No description provided for @diaWithPhoto.
  ///
  /// In es, this message translates to:
  /// **'Con una foto'**
  String get diaWithPhoto;

  /// No description provided for @diaWithPhotoHint.
  ///
  /// In es, this message translates to:
  /// **'Haz una foto al plato y calculamos las calorías'**
  String get diaWithPhotoHint;

  /// No description provided for @diaAddManual.
  ///
  /// In es, this message translates to:
  /// **'Añadir a mano'**
  String get diaAddManual;

  /// No description provided for @diaKcalField.
  ///
  /// In es, this message translates to:
  /// **'Calorías (kcal)'**
  String get diaKcalField;

  /// No description provided for @diaMealTypeOptional.
  ///
  /// In es, this message translates to:
  /// **'Tipo de comida (opcional)'**
  String get diaMealTypeOptional;

  /// No description provided for @diaNoType.
  ///
  /// In es, this message translates to:
  /// **'Sin tipo'**
  String get diaNoType;

  /// No description provided for @diaProteinG.
  ///
  /// In es, this message translates to:
  /// **'Proteína (g)'**
  String get diaProteinG;

  /// No description provided for @diaCarbsG.
  ///
  /// In es, this message translates to:
  /// **'Carbos (g)'**
  String get diaCarbsG;

  /// No description provided for @diaFatG.
  ///
  /// In es, this message translates to:
  /// **'Grasa (g)'**
  String get diaFatG;

  /// No description provided for @diaNeedNameKcal.
  ///
  /// In es, this message translates to:
  /// **'Pon al menos un nombre y las calorías.'**
  String get diaNeedNameKcal;

  /// No description provided for @diaSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar la comida.'**
  String get diaSaveError;

  /// No description provided for @diaRecipesLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar las recetas.'**
  String get diaRecipesLoadError;

  /// No description provided for @diaNoRecipes.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes recetas que registrar.'**
  String get diaNoRecipes;

  /// No description provided for @diaKcalPerServing.
  ///
  /// In es, this message translates to:
  /// **'{kcal} kcal por ración'**
  String diaKcalPerServing(int kcal);

  /// No description provided for @diaNoKcal.
  ///
  /// In es, this message translates to:
  /// **'Sin calorías registradas'**
  String get diaNoKcal;

  /// No description provided for @diaServings.
  ///
  /// In es, this message translates to:
  /// **'Raciones'**
  String get diaServings;

  /// No description provided for @diaServingsError.
  ///
  /// In es, this message translates to:
  /// **'Pon un número de raciones mayor que 0.'**
  String get diaServingsError;

  /// No description provided for @diaLog.
  ///
  /// In es, this message translates to:
  /// **'Registrar'**
  String get diaLog;

  /// No description provided for @diaRecipeLogError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo registrar la receta.'**
  String get diaRecipeLogError;

  /// No description provided for @diaTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi diario'**
  String get diaTitle;

  /// No description provided for @diaAddMeal.
  ///
  /// In es, this message translates to:
  /// **'Añadir comida'**
  String get diaAddMeal;

  /// No description provided for @previous.
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get next;

  /// No description provided for @diaDayCalories.
  ///
  /// In es, this message translates to:
  /// **'Calorías del día'**
  String get diaDayCalories;

  /// No description provided for @diaOfTarget.
  ///
  /// In es, this message translates to:
  /// **'de {kcal} kcal'**
  String diaOfTarget(int kcal);

  /// No description provided for @diaNoTarget.
  ///
  /// In es, this message translates to:
  /// **'Completa tu perfil para fijar un objetivo diario de calorías y ver cuánto te queda cada día.'**
  String get diaNoTarget;

  /// No description provided for @diaCompleteProfile.
  ///
  /// In es, this message translates to:
  /// **'Completar mi perfil'**
  String get diaCompleteProfile;

  /// No description provided for @diaOthers.
  ///
  /// In es, this message translates to:
  /// **'Otras'**
  String get diaOthers;

  /// No description provided for @diaMeal.
  ///
  /// In es, this message translates to:
  /// **'Comida'**
  String get diaMeal;

  /// No description provided for @diaLast7.
  ///
  /// In es, this message translates to:
  /// **'Tus últimos 7 días'**
  String get diaLast7;

  /// No description provided for @diaTargetPerDay.
  ///
  /// In es, this message translates to:
  /// **'Objetivo: {kcal} kcal al día'**
  String diaTargetPerDay(int kcal);

  /// No description provided for @diaTarget.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get diaTarget;

  /// No description provided for @diaTodaySplit.
  ///
  /// In es, this message translates to:
  /// **'Reparto de hoy'**
  String get diaTodaySplit;

  /// No description provided for @diaNoMacros.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay macros registrados hoy.'**
  String get diaNoMacros;

  /// No description provided for @diaProtein.
  ///
  /// In es, this message translates to:
  /// **'Proteína'**
  String get diaProtein;

  /// No description provided for @diaCarbs.
  ///
  /// In es, this message translates to:
  /// **'Carbos'**
  String get diaCarbs;

  /// No description provided for @diaFat.
  ///
  /// In es, this message translates to:
  /// **'Grasa'**
  String get diaFat;

  /// No description provided for @diaAteThePlan.
  ///
  /// In es, this message translates to:
  /// **'¿Has comido lo del plan?'**
  String get diaAteThePlan;

  /// No description provided for @diaAskLine.
  ///
  /// In es, this message translates to:
  /// **'{day}, {meal}: {name} · {kcal} kcal'**
  String diaAskLine(String day, String meal, String name, int kcal);

  /// No description provided for @yes.
  ///
  /// In es, this message translates to:
  /// **'Sí'**
  String get yes;

  /// No description provided for @diaAnswerError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar la respuesta.'**
  String get diaAnswerError;

  /// No description provided for @diaAskFirst.
  ///
  /// In es, this message translates to:
  /// **'Preguntarme antes de apuntar el plan'**
  String get diaAskFirst;

  /// No description provided for @diaAskOn.
  ///
  /// In es, this message translates to:
  /// **'Te preguntamos si has comido cada comida del plan.'**
  String get diaAskOn;

  /// No description provided for @diaAskOff.
  ///
  /// In es, this message translates to:
  /// **'Las comidas del plan se apuntan solas al pasar su hora.'**
  String get diaAskOff;

  /// No description provided for @diaSettingError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el ajuste.'**
  String get diaSettingError;

  /// No description provided for @diaEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no has apuntado nada este día.\nAñade tu primera comida.'**
  String get diaEmpty;

  /// No description provided for @diaKcalLeft.
  ///
  /// In es, this message translates to:
  /// **'kcal te quedan hoy'**
  String get diaKcalLeft;

  /// No description provided for @diaKcalLeftPast.
  ///
  /// In es, this message translates to:
  /// **'kcal te quedaron'**
  String get diaKcalLeftPast;

  /// No description provided for @diaKcalOver.
  ///
  /// In es, this message translates to:
  /// **'kcal de más'**
  String get diaKcalOver;

  /// No description provided for @diaKcalLogged.
  ///
  /// In es, this message translates to:
  /// **'kcal apuntadas'**
  String get diaKcalLogged;

  /// No description provided for @diaKcalAverage.
  ///
  /// In es, this message translates to:
  /// **'kcal de media al día'**
  String get diaKcalAverage;

  /// No description provided for @diaEatenToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy has comido'**
  String get diaEatenToday;

  /// No description provided for @diaUsual.
  ///
  /// In es, this message translates to:
  /// **'Lo de siempre'**
  String get diaUsual;

  /// No description provided for @diaFewer.
  ///
  /// In es, this message translates to:
  /// **'Menos raciones'**
  String get diaFewer;

  /// No description provided for @diaMore.
  ///
  /// In es, this message translates to:
  /// **'Más raciones'**
  String get diaMore;

  /// No description provided for @diaLogMeal.
  ///
  /// In es, this message translates to:
  /// **'Apuntar comida'**
  String get diaLogMeal;

  /// No description provided for @diaLogged.
  ///
  /// In es, this message translates to:
  /// **'Apuntado: {name}'**
  String diaLogged(String name);

  /// No description provided for @diaMacrosAverage.
  ///
  /// In es, this message translates to:
  /// **'De media al día'**
  String get diaMacrosAverage;

  /// No description provided for @recUnfavorite.
  ///
  /// In es, this message translates to:
  /// **'Quitar de favoritas'**
  String get recUnfavorite;

  /// No description provided for @recFavorite.
  ///
  /// In es, this message translates to:
  /// **'Marcar como favorita'**
  String get recFavorite;

  /// No description provided for @recDelete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar receta'**
  String get recDelete;

  /// No description provided for @recDeleteAsk.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar receta?'**
  String get recDeleteAsk;

  /// No description provided for @recRemoveAsk.
  ///
  /// In es, this message translates to:
  /// **'Se borrará \"{name}\" y sus ingredientes.'**
  String recRemoveAsk(String name);

  /// No description provided for @recDeleted.
  ///
  /// In es, this message translates to:
  /// **'\"{name}\" eliminada.'**
  String recDeleted(String name);

  /// No description provided for @recTitle.
  ///
  /// In es, this message translates to:
  /// **'Recetas'**
  String get recTitle;

  /// No description provided for @recNew.
  ///
  /// In es, this message translates to:
  /// **'Nueva receta'**
  String get recNew;

  /// No description provided for @recLoadError.
  ///
  /// In es, this message translates to:
  /// **'No he podido cargar las recetas'**
  String get recLoadError;

  /// No description provided for @recEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay recetas'**
  String get recEmptyTitle;

  /// No description provided for @recEmptyHint.
  ///
  /// In es, this message translates to:
  /// **'Crea la primera o pide ideas con lo que tienes.'**
  String get recEmptyHint;

  /// No description provided for @recIdeas.
  ///
  /// In es, this message translates to:
  /// **'Ideas con lo que tengo'**
  String get recIdeas;

  /// No description provided for @recNoResults.
  ///
  /// In es, this message translates to:
  /// **'Sin resultados'**
  String get recNoResults;

  /// No description provided for @recCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 receta} other{{count} recetas}}'**
  String recCount(int count);

  /// No description provided for @recWhatToCook.
  ///
  /// In es, this message translates to:
  /// **'¿Qué cocino con lo que tengo?'**
  String get recWhatToCook;

  /// No description provided for @recPantryIdeas.
  ///
  /// In es, this message translates to:
  /// **'Ideas con lo que hay en tu despensa'**
  String get recPantryIdeas;

  /// No description provided for @recAll.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get recAll;

  /// No description provided for @recFavorites.
  ///
  /// In es, this message translates to:
  /// **'Favoritas'**
  String get recFavorites;

  /// No description provided for @recReadyNow.
  ///
  /// In es, this message translates to:
  /// **'Puedes hacerlas ya'**
  String get recReadyNow;

  /// No description provided for @recHaveAll.
  ///
  /// In es, this message translates to:
  /// **'Tienes todo'**
  String get recHaveAll;

  /// No description provided for @recMissingOne.
  ///
  /// In es, this message translates to:
  /// **'Falta 1'**
  String get recMissingOne;

  /// No description provided for @recOther.
  ///
  /// In es, this message translates to:
  /// **'Otras'**
  String get recOther;

  /// No description provided for @recSeeAll.
  ///
  /// In es, this message translates to:
  /// **'Ver las {count}'**
  String recSeeAll(int count);

  /// No description provided for @recNoFilter.
  ///
  /// In es, this message translates to:
  /// **'No hay recetas con este filtro.\nPrueba con otra categoría.'**
  String get recNoFilter;

  /// No description provided for @clear.
  ///
  /// In es, this message translates to:
  /// **'Limpiar'**
  String get clear;

  /// No description provided for @recNoMatch.
  ///
  /// In es, this message translates to:
  /// **'No hay recetas que coincidan con\n\"{query}\".'**
  String recNoMatch(String query);

  /// No description provided for @rdPhoto.
  ///
  /// In es, this message translates to:
  /// **'Foto de la receta'**
  String get rdPhoto;

  /// No description provided for @rdAutoPhoto.
  ///
  /// In es, this message translates to:
  /// **'Buscar otra foto automática'**
  String get rdAutoPhoto;

  /// No description provided for @rdAutoPhotoHint.
  ///
  /// In es, this message translates to:
  /// **'Busca una imagen nueva por el nombre'**
  String get rdAutoPhotoHint;

  /// No description provided for @rdGallery.
  ///
  /// In es, this message translates to:
  /// **'Elegir de la galería'**
  String get rdGallery;

  /// No description provided for @rdAiPhoto.
  ///
  /// In es, this message translates to:
  /// **'Crear foto del plato'**
  String get rdAiPhoto;

  /// No description provided for @rdAiPhotoHint.
  ///
  /// In es, this message translates to:
  /// **'Genera una foto nueva del plato. Usa 1 foto del mes'**
  String get rdAiPhotoHint;

  /// No description provided for @rdAiPhotoWorking.
  ///
  /// In es, this message translates to:
  /// **'Creando la foto del plato…'**
  String get rdAiPhotoWorking;

  /// No description provided for @rdAiPhotoError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la foto'**
  String get rdAiPhotoError;

  /// No description provided for @rdNoBetterPhoto.
  ///
  /// In es, this message translates to:
  /// **'No he encontrado otra foto mejor por ahora'**
  String get rdNoBetterPhoto;

  /// No description provided for @rdRemovePhoto.
  ///
  /// In es, this message translates to:
  /// **'Quitar la foto'**
  String get rdRemovePhoto;

  /// No description provided for @rdRemovePhotoHint.
  ///
  /// In es, this message translates to:
  /// **'Se verá el dibujo del plato'**
  String get rdRemovePhotoHint;

  /// No description provided for @rdUploadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo subir la foto'**
  String get rdUploadError;

  /// No description provided for @rdShareText.
  ///
  /// In es, this message translates to:
  /// **'Te paso mi receta de {title} en PrezHome. En la app, ve a Recetas, toca Añadir receta y luego Con un código: {code}'**
  String rdShareText(String title, String code);

  /// No description provided for @rdSavedFreezer.
  ///
  /// In es, this message translates to:
  /// **'Guardado en el congelador.'**
  String get rdSavedFreezer;

  /// No description provided for @couldNotSave.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar'**
  String get couldNotSave;

  /// No description provided for @rdVideoError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el enlace del video'**
  String get rdVideoError;

  /// No description provided for @rdWatchVideo.
  ///
  /// In es, this message translates to:
  /// **'Ver vídeo'**
  String get rdWatchVideo;

  /// No description provided for @share.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get share;

  /// No description provided for @rdEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar receta'**
  String get rdEdit;

  /// No description provided for @rdMinutes.
  ///
  /// In es, this message translates to:
  /// **'Minutos'**
  String get rdMinutes;

  /// No description provided for @rdKcalServing.
  ///
  /// In es, this message translates to:
  /// **'Kcal/ración'**
  String get rdKcalServing;

  /// No description provided for @rdPerServingShort.
  ///
  /// In es, this message translates to:
  /// **'por ración'**
  String get rdPerServingShort;

  /// No description provided for @rdServingWord.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Ración} other{Raciones}}'**
  String rdServingWord(int count);

  /// No description provided for @rdFreezable.
  ///
  /// In es, this message translates to:
  /// **'Congelable'**
  String get rdFreezable;

  /// No description provided for @rdIngredients.
  ///
  /// In es, this message translates to:
  /// **'Ingredientes'**
  String get rdIngredients;

  /// No description provided for @rdStepsWord.
  ///
  /// In es, this message translates to:
  /// **'Pasos'**
  String get rdStepsWord;

  /// No description provided for @rdSteps.
  ///
  /// In es, this message translates to:
  /// **'Pasos ({count})'**
  String rdSteps(int count);

  /// No description provided for @rdNutrition.
  ///
  /// In es, this message translates to:
  /// **'Nutrición'**
  String get rdNutrition;

  /// No description provided for @rdNoIngredients.
  ///
  /// In es, this message translates to:
  /// **'Sin ingredientes registrados.'**
  String get rdNoIngredients;

  /// No description provided for @rdOriginal.
  ///
  /// In es, this message translates to:
  /// **'Receta original: {servings}'**
  String rdOriginal(String servings);

  /// No description provided for @rdForHome.
  ///
  /// In es, this message translates to:
  /// **'Para tu hogar hoy: {servings}'**
  String rdForHome(String servings);

  /// No description provided for @rdHaveAll.
  ///
  /// In es, this message translates to:
  /// **'Tienes todo en casa'**
  String get rdHaveAll;

  /// No description provided for @rdHaveSome.
  ///
  /// In es, this message translates to:
  /// **'Tienes {have} de {total} en casa'**
  String rdHaveSome(int have, int total);

  /// No description provided for @rdMissing.
  ///
  /// In es, this message translates to:
  /// **'Faltan {count}'**
  String rdMissing(int count);

  /// No description provided for @rdCook.
  ///
  /// In es, this message translates to:
  /// **'Cocinar'**
  String get rdCook;

  /// No description provided for @rdAddNToShop.
  ///
  /// In es, this message translates to:
  /// **'Añadir {count} a la compra'**
  String rdAddNToShop(int count);

  /// No description provided for @rdAtHome.
  ///
  /// In es, this message translates to:
  /// **'En casa'**
  String get rdAtHome;

  /// No description provided for @rdLacking.
  ///
  /// In es, this message translates to:
  /// **'Falta'**
  String get rdLacking;

  /// No description provided for @rdNoSteps.
  ///
  /// In es, this message translates to:
  /// **'Esta receta no tiene pasos. Puedes añadirlos editándola.'**
  String get rdNoSteps;

  /// No description provided for @rdPerServingTitle.
  ///
  /// In es, this message translates to:
  /// **'Por ración'**
  String get rdPerServingTitle;

  /// No description provided for @rdNoNutrition.
  ///
  /// In es, this message translates to:
  /// **'Sin datos de nutrición.'**
  String get rdNoNutrition;

  /// No description provided for @rdPerServing.
  ///
  /// In es, this message translates to:
  /// **'{amount} por ración'**
  String rdPerServing(String amount);

  /// No description provided for @rdTotal.
  ///
  /// In es, this message translates to:
  /// **'≈ {amount} total'**
  String rdTotal(String amount);

  /// No description provided for @rdApproxCost.
  ///
  /// In es, this message translates to:
  /// **'Coste aproximado. Escanea tickets para afinarlo con tus precios reales.'**
  String get rdApproxCost;

  /// No description provided for @rdStartCooking.
  ///
  /// In es, this message translates to:
  /// **'Empezar a cocinar'**
  String get rdStartCooking;

  /// No description provided for @rdAddedMissing.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Añadido a la lista de la compra} other{Añadidos {count} productos a la compra}}'**
  String rdAddedMissing(int count);

  /// No description provided for @rdNeedProfile.
  ///
  /// In es, this message translates to:
  /// **'Completa un perfil nutricional para ver cuántos gramos y calorías corresponden a cada persona.'**
  String get rdNeedProfile;

  /// No description provided for @rdMember.
  ///
  /// In es, this message translates to:
  /// **'Miembro'**
  String get rdMember;

  /// No description provided for @rdAdjustSplit.
  ///
  /// In es, this message translates to:
  /// **'Ajusta el reparto de calorías por comida en el perfil para este tipo de receta.'**
  String get rdAdjustSplit;

  /// No description provided for @rdByProfile.
  ///
  /// In es, this message translates to:
  /// **'Según el perfil de cada uno'**
  String get rdByProfile;

  /// No description provided for @rdByProfileHint.
  ///
  /// In es, this message translates to:
  /// **'Cantidad y calorías por persona para esta comida.'**
  String get rdByProfileHint;

  /// No description provided for @arWriteName.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre'**
  String get arWriteName;

  /// No description provided for @arWriteNameHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre o pega una receta entera…'**
  String get arWriteNameHint;

  /// No description provided for @arGenerate.
  ///
  /// In es, this message translates to:
  /// **'Generar'**
  String get arGenerate;

  /// No description provided for @arFilled.
  ///
  /// In es, this message translates to:
  /// **'Receta rellenada. Revísala antes de guardar.'**
  String get arFilled;

  /// No description provided for @arFillError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la receta'**
  String get arFillError;

  /// No description provided for @arImport.
  ///
  /// In es, this message translates to:
  /// **'Importar receta'**
  String get arImport;

  /// No description provided for @arPasteRecipe.
  ///
  /// In es, this message translates to:
  /// **'Pega la receta'**
  String get arPasteRecipe;

  /// No description provided for @arOpenPost.
  ///
  /// In es, this message translates to:
  /// **'Abrir el post'**
  String get arOpenPost;

  /// No description provided for @arInstaHint.
  ///
  /// In es, this message translates to:
  /// **'Instagram no deja leer este post desde fuera. Ábrelo, copia la descripción y vuelve: se pega sola.'**
  String get arInstaHint;

  /// No description provided for @arImportHint.
  ///
  /// In es, this message translates to:
  /// **'Pega el enlace de TikTok, YouTube o una web, o el texto de la receta. En Instagram copia la descripción del post y pégala aquí.'**
  String get arImportHint;

  /// No description provided for @arLinkOrText.
  ///
  /// In es, this message translates to:
  /// **'Enlace o texto de la receta'**
  String get arLinkOrText;

  /// No description provided for @arRecipeText.
  ///
  /// In es, this message translates to:
  /// **'Texto de la receta'**
  String get arRecipeText;

  /// No description provided for @paste.
  ///
  /// In es, this message translates to:
  /// **'Pegar'**
  String get paste;

  /// No description provided for @arImportBtn.
  ///
  /// In es, this message translates to:
  /// **'Importar'**
  String get arImportBtn;

  /// No description provided for @arNeedLink.
  ///
  /// In es, this message translates to:
  /// **'Pega un enlace o el texto completo de la receta.'**
  String get arNeedLink;

  /// No description provided for @arImported.
  ///
  /// In es, this message translates to:
  /// **'Receta importada. Revísala antes de guardar.'**
  String get arImported;

  /// No description provided for @arImportLinkError.
  ///
  /// In es, this message translates to:
  /// **'No pude importar la receta de ese enlace'**
  String get arImportLinkError;

  /// No description provided for @arImportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo importar'**
  String get arImportError;

  /// No description provided for @arPickMealType.
  ///
  /// In es, this message translates to:
  /// **'Elige al menos un tipo de comida.'**
  String get arPickMealType;

  /// No description provided for @arVideoNotUrl.
  ///
  /// In es, this message translates to:
  /// **'El enlace de video no parece una URL, pero lo guardamos igual.'**
  String get arVideoNotUrl;

  /// No description provided for @arRecalculated.
  ///
  /// In es, this message translates to:
  /// **'Calorías y macros recalculadas con los ingredientes.'**
  String get arRecalculated;

  /// No description provided for @arPhotoFailed.
  ///
  /// In es, this message translates to:
  /// **'Receta guardada, pero la foto no se pudo subir: {error}'**
  String arPhotoFailed(String error);

  /// No description provided for @arSaveError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar'**
  String get arSaveError;

  /// No description provided for @arReadingVideo.
  ///
  /// In es, this message translates to:
  /// **'Leyendo la receta del vídeo…'**
  String get arReadingVideo;

  /// No description provided for @arCompleting.
  ///
  /// In es, this message translates to:
  /// **'Completando la receta…'**
  String get arCompleting;

  /// No description provided for @arAddPhoto.
  ///
  /// In es, this message translates to:
  /// **'Añadir foto (opcional)'**
  String get arAddPhoto;

  /// No description provided for @arTitleField.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get arTitleField;

  /// No description provided for @arTitleRequired.
  ///
  /// In es, this message translates to:
  /// **'Ponle un título'**
  String get arTitleRequired;

  /// No description provided for @arDescription.
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get arDescription;

  /// No description provided for @arVideoLink.
  ///
  /// In es, this message translates to:
  /// **'Enlace de video (opcional)'**
  String get arVideoLink;

  /// No description provided for @arMealTypes.
  ///
  /// In es, this message translates to:
  /// **'Tipo de comida (puedes elegir varios)'**
  String get arMealTypes;

  /// No description provided for @arAuto.
  ///
  /// In es, this message translates to:
  /// **'Auto'**
  String get arAuto;

  /// No description provided for @arServingsHelper.
  ///
  /// In es, this message translates to:
  /// **'Para cuántas es'**
  String get arServingsHelper;

  /// No description provided for @arGramsServing.
  ///
  /// In es, this message translates to:
  /// **'Gramos / ración'**
  String get arGramsServing;

  /// No description provided for @arNutritionTitle.
  ///
  /// In es, this message translates to:
  /// **'Valores nutricionales (por ración)'**
  String get arNutritionTitle;

  /// No description provided for @arCooking.
  ///
  /// In es, this message translates to:
  /// **'Cocina'**
  String get arCooking;

  /// No description provided for @arPrepMin.
  ///
  /// In es, this message translates to:
  /// **'Preparación (min)'**
  String get arPrepMin;

  /// No description provided for @arCookMin.
  ///
  /// In es, this message translates to:
  /// **'Cocción (min)'**
  String get arCookMin;

  /// No description provided for @arAppliance.
  ///
  /// In es, this message translates to:
  /// **'Aparato principal'**
  String get arAppliance;

  /// No description provided for @arFreezable.
  ///
  /// In es, this message translates to:
  /// **'Es congelable'**
  String get arFreezable;

  /// No description provided for @arAddIngredient.
  ///
  /// In es, this message translates to:
  /// **'Añadir ingrediente'**
  String get arAddIngredient;

  /// No description provided for @arStepsTitle.
  ///
  /// In es, this message translates to:
  /// **'Pasos de preparación'**
  String get arStepsTitle;

  /// No description provided for @arStepsHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe los pasos, uno por línea…'**
  String get arStepsHint;

  /// No description provided for @arSaveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get arSaveChanges;

  /// No description provided for @arSaveRecipe.
  ///
  /// In es, this message translates to:
  /// **'Guardar receta'**
  String get arSaveRecipe;

  /// No description provided for @arIngredient.
  ///
  /// In es, this message translates to:
  /// **'Ingrediente'**
  String get arIngredient;

  /// No description provided for @tskWhoDid.
  ///
  /// In es, this message translates to:
  /// **'¿Quién hizo la tarea?'**
  String get tskWhoDid;

  /// No description provided for @tskTheHome.
  ///
  /// In es, this message translates to:
  /// **'el hogar'**
  String get tskTheHome;

  /// No description provided for @tskPointsFor.
  ///
  /// In es, this message translates to:
  /// **'+{points} puntos para {who}'**
  String tskPointsFor(int points, String who);

  /// No description provided for @tskPointsForPantry.
  ///
  /// In es, this message translates to:
  /// **'+{points} puntos para {who}. {count} productos a la despensa'**
  String tskPointsForPantry(int points, String who, int count);

  /// No description provided for @tskYou.
  ///
  /// In es, this message translates to:
  /// **'{name} (tú)'**
  String tskYou(String name);

  /// No description provided for @tskThisMember.
  ///
  /// In es, this message translates to:
  /// **'este miembro'**
  String get tskThisMember;

  /// No description provided for @tskResetPoints.
  ///
  /// In es, this message translates to:
  /// **'Reiniciar puntos'**
  String get tskResetPoints;

  /// No description provided for @tskResetAsk.
  ///
  /// In es, this message translates to:
  /// **'Se pondrán a 0 los puntos de {name}. Esto no se puede deshacer. ¿Seguro?'**
  String tskResetAsk(String name);

  /// No description provided for @tskReset.
  ///
  /// In es, this message translates to:
  /// **'Reiniciar'**
  String get tskReset;

  /// No description provided for @tskResetDone.
  ///
  /// In es, this message translates to:
  /// **'Puntos de {name} reiniciados.'**
  String tskResetDone(String name);

  /// No description provided for @tskDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar tarea?'**
  String get tskDeleteTitle;

  /// No description provided for @tskDeleteAsk.
  ///
  /// In es, this message translates to:
  /// **'Se borrará \"{title}\".'**
  String tskDeleteAsk(String title);

  /// No description provided for @tskClaimed.
  ///
  /// In es, this message translates to:
  /// **'\"{title}\" es tuya'**
  String tskClaimed(String title);

  /// No description provided for @tskDone.
  ///
  /// In es, this message translates to:
  /// **'Hecha'**
  String get tskDone;

  /// No description provided for @tskToTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Pasar a mañana'**
  String get tskToTomorrow;

  /// No description provided for @tskToNextWeek.
  ///
  /// In es, this message translates to:
  /// **'Pasar a la próxima semana'**
  String get tskToNextWeek;

  /// No description provided for @tskTitle.
  ///
  /// In es, this message translates to:
  /// **'Tareas'**
  String get tskTitle;

  /// No description provided for @tskEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'No hay tareas todavía'**
  String get tskEmptyTitle;

  /// No description provided for @tskEmptyHint.
  ///
  /// In es, this message translates to:
  /// **'Añade la primera.'**
  String get tskEmptyHint;

  /// No description provided for @tskNew.
  ///
  /// In es, this message translates to:
  /// **'Nueva tarea'**
  String get tskNew;

  /// No description provided for @tskAnyone.
  ///
  /// In es, this message translates to:
  /// **'Cualquiera'**
  String get tskAnyone;

  /// No description provided for @tskRotates.
  ///
  /// In es, this message translates to:
  /// **'Por turnos'**
  String get tskRotates;

  /// No description provided for @tskRotatesHint.
  ///
  /// In es, this message translates to:
  /// **'Al hacerla, le toca a la siguiente persona'**
  String get tskRotatesHint;

  /// No description provided for @tskTurnOf.
  ///
  /// In es, this message translates to:
  /// **'Turno de {name}'**
  String tskTurnOf(String name);

  /// No description provided for @tskForToday.
  ///
  /// In es, this message translates to:
  /// **'Para hoy'**
  String get tskForToday;

  /// No description provided for @tskUpcoming.
  ///
  /// In es, this message translates to:
  /// **'Próximos días'**
  String get tskUpcoming;

  /// No description provided for @tskPoolEmpty.
  ///
  /// In es, this message translates to:
  /// **'Nada en la bolsa. Todo tiene dueño.'**
  String get tskPoolEmpty;

  /// No description provided for @tskSwipeToClaim.
  ///
  /// In es, this message translates to:
  /// **'Desliza a la izquierda para pedírtela.'**
  String get tskSwipeToClaim;

  /// No description provided for @tskNothingDone.
  ///
  /// In es, this message translates to:
  /// **'Hoy aún no hay nada hecho.'**
  String get tskNothingDone;

  /// No description provided for @tskAll.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get tskAll;

  /// No description provided for @tskMine.
  ///
  /// In es, this message translates to:
  /// **'Mías'**
  String get tskMine;

  /// No description provided for @tskAllDoneToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy está todo hecho'**
  String get tskAllDoneToday;

  /// No description provided for @tskNextBelow.
  ///
  /// In es, this message translates to:
  /// **'Lo siguiente, abajo.'**
  String get tskNextBelow;

  /// No description provided for @tskNothingLeft.
  ///
  /// In es, this message translates to:
  /// **'No queda nada pendiente.'**
  String get tskNothingLeft;

  /// No description provided for @tskScoreboard.
  ///
  /// In es, this message translates to:
  /// **'Marcador'**
  String get tskScoreboard;

  /// No description provided for @tskPointsPerPerson.
  ///
  /// In es, this message translates to:
  /// **'Puntos por persona'**
  String get tskPointsPerPerson;

  /// No description provided for @tskNoPoints.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay puntos'**
  String get tskNoPoints;

  /// No description provided for @tskNoPointsHint.
  ///
  /// In es, this message translates to:
  /// **'Completa tareas para ir sumando.'**
  String get tskNoPointsHint;

  /// No description provided for @tskSomeDays.
  ///
  /// In es, this message translates to:
  /// **'Algunos días'**
  String get tskSomeDays;

  /// No description provided for @tskOnce.
  ///
  /// In es, this message translates to:
  /// **'Una vez'**
  String get tskOnce;

  /// No description provided for @tskNothingToday.
  ///
  /// In es, this message translates to:
  /// **'Nada para hoy'**
  String get tskNothingToday;

  /// No description provided for @tskAllDone.
  ///
  /// In es, this message translates to:
  /// **'Todo hecho'**
  String get tskAllDone;

  /// No description provided for @tskLeft.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Queda 1} other{Quedan {count}}}'**
  String tskLeft(int count);

  /// No description provided for @tskOverdueCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 atrasada} other{{count} atrasadas}}'**
  String tskOverdueCount(int count);

  /// No description provided for @tskMarkDone.
  ///
  /// In es, this message translates to:
  /// **'Marcar {title} como hecha'**
  String tskMarkDone(String title);

  /// No description provided for @tskClaim.
  ///
  /// In es, this message translates to:
  /// **'Pedirme {title}'**
  String tskClaim(String title);

  /// No description provided for @tskOverdue.
  ///
  /// In es, this message translates to:
  /// **'Atrasada'**
  String get tskOverdue;

  /// No description provided for @tskPts.
  ///
  /// In es, this message translates to:
  /// **'{points} pts'**
  String tskPts(int points);

  /// No description provided for @tskView.
  ///
  /// In es, this message translates to:
  /// **'{view, select, pending{Pendientes} pool{Sin asignar} other{Hechas}}'**
  String tskView(String view);

  /// No description provided for @tskOtherDay.
  ///
  /// In es, this message translates to:
  /// **'Otro día'**
  String get tskOtherDay;

  /// No description provided for @tskEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar tarea'**
  String get tskEdit;

  /// No description provided for @tskNameHint.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la tarea'**
  String get tskNameHint;

  /// No description provided for @tskOrTypeAnother.
  ///
  /// In es, this message translates to:
  /// **'O escribe otra'**
  String get tskOrTypeAnother;

  /// No description provided for @tskWhen.
  ///
  /// In es, this message translates to:
  /// **'Cuándo'**
  String get tskWhen;

  /// No description provided for @tomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana'**
  String get tomorrow;

  /// No description provided for @tskNoDate.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha'**
  String get tskNoDate;

  /// No description provided for @tskRepeats.
  ///
  /// In es, this message translates to:
  /// **'Se repite'**
  String get tskRepeats;

  /// No description provided for @tskWho.
  ///
  /// In es, this message translates to:
  /// **'Quién'**
  String get tskWho;

  /// No description provided for @tskMe.
  ///
  /// In es, this message translates to:
  /// **'Yo'**
  String get tskMe;

  /// No description provided for @tskAddPersonHint.
  ///
  /// In es, this message translates to:
  /// **'Para asignarla a alguien, añade a esa persona en Hogar (aunque no tenga cuenta).'**
  String get tskAddPersonHint;

  /// No description provided for @tskDetails.
  ///
  /// In es, this message translates to:
  /// **'Detalles'**
  String get tskDetails;

  /// No description provided for @tskNoTime.
  ///
  /// In es, this message translates to:
  /// **'Sin hora'**
  String get tskNoTime;

  /// No description provided for @tskRemoveTime.
  ///
  /// In es, this message translates to:
  /// **'Quitar hora'**
  String get tskRemoveTime;

  /// No description provided for @tskFreeAt.
  ///
  /// In es, this message translates to:
  /// **'Libre a las {time}'**
  String tskFreeAt(String time);

  /// No description provided for @tskNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get tskNotes;

  /// No description provided for @tskPoints.
  ///
  /// In es, this message translates to:
  /// **'Puntos'**
  String get tskPoints;

  /// No description provided for @tskAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir tarea'**
  String get tskAdd;

  /// No description provided for @arcTitle.
  ///
  /// In es, this message translates to:
  /// **'Añadir receta'**
  String get arcTitle;

  /// No description provided for @arcLinkTitle.
  ///
  /// In es, this message translates to:
  /// **'Pegar enlace de vídeo'**
  String get arcLinkTitle;

  /// No description provided for @arcLinkSub.
  ///
  /// In es, this message translates to:
  /// **'De TikTok o YouTube, o el texto de Instagram'**
  String get arcLinkSub;

  /// No description provided for @arcNameTitle.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre'**
  String get arcNameTitle;

  /// No description provided for @arcNameSub.
  ///
  /// In es, this message translates to:
  /// **'Se completa con ingredientes, pasos y macros'**
  String get arcNameSub;

  /// No description provided for @arcIdeasTitle.
  ///
  /// In es, this message translates to:
  /// **'Ideas para ti'**
  String get arcIdeasTitle;

  /// No description provided for @arcIdeasSub.
  ///
  /// In es, this message translates to:
  /// **'Según tu súper, objetivo y presupuesto'**
  String get arcIdeasSub;

  /// No description provided for @arcManualTitle.
  ///
  /// In es, this message translates to:
  /// **'A mano'**
  String get arcManualTitle;

  /// No description provided for @arcManualSub.
  ///
  /// In es, this message translates to:
  /// **'Rellena tú cada campo'**
  String get arcManualSub;

  /// No description provided for @arcCodeTitle.
  ///
  /// In es, this message translates to:
  /// **'Con un código'**
  String get arcCodeTitle;

  /// No description provided for @arcCodeSub.
  ///
  /// In es, this message translates to:
  /// **'Guarda una receta que te han compartido'**
  String get arcCodeSub;

  /// No description provided for @arcCodeDialog.
  ///
  /// In es, this message translates to:
  /// **'Código de la receta'**
  String get arcCodeDialog;

  /// No description provided for @search.
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get search;

  /// No description provided for @arcNoCode.
  ///
  /// In es, this message translates to:
  /// **'No hay ninguna receta con ese código'**
  String get arcNoCode;

  /// No description provided for @arcIngredientsAsk.
  ///
  /// In es, this message translates to:
  /// **'{count} ingredientes. ¿La guardas en tus recetas?'**
  String arcIngredientsAsk(int count);

  /// No description provided for @arcSaved.
  ///
  /// In es, this message translates to:
  /// **'Receta guardada'**
  String get arcSaved;

  /// No description provided for @nutLoadError.
  ///
  /// In es, this message translates to:
  /// **'Error al cargar el perfil'**
  String get nutLoadError;

  /// No description provided for @nutSaved.
  ///
  /// In es, this message translates to:
  /// **'Perfil guardado'**
  String get nutSaved;

  /// No description provided for @nutSaveError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar'**
  String get nutSaveError;

  /// No description provided for @nutBirthDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha de nacimiento'**
  String get nutBirthDate;

  /// No description provided for @nutTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi perfil nutricional'**
  String get nutTitle;

  /// No description provided for @nutDiary.
  ///
  /// In es, this message translates to:
  /// **'Diario de calorías'**
  String get nutDiary;

  /// No description provided for @nutWizard.
  ///
  /// In es, this message translates to:
  /// **'Configurar paso a paso'**
  String get nutWizard;

  /// No description provided for @nutWizardSub.
  ///
  /// In es, this message translates to:
  /// **'Un asistente te hace unas preguntas y calcula tu objetivo.'**
  String get nutWizardSub;

  /// No description provided for @nutHowCook.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo cocinas?'**
  String get nutHowCook;

  /// No description provided for @nutDaily.
  ///
  /// In es, this message translates to:
  /// **'Del día'**
  String get nutDaily;

  /// No description provided for @nutDailySub.
  ///
  /// In es, this message translates to:
  /// **'Cocino cada día'**
  String get nutDailySub;

  /// No description provided for @nutBatch.
  ///
  /// In es, this message translates to:
  /// **'Cocinar en lote'**
  String get nutBatch;

  /// No description provided for @nutBatchSub.
  ///
  /// In es, this message translates to:
  /// **'Cocino de una vez para varios días'**
  String get nutBatchSub;

  /// No description provided for @nutAmounts.
  ///
  /// In es, this message translates to:
  /// **'Cantidades'**
  String get nutAmounts;

  /// No description provided for @nutPractical.
  ///
  /// In es, this message translates to:
  /// **'Prácticas'**
  String get nutPractical;

  /// No description provided for @nutPracticalSub.
  ///
  /// In es, this message translates to:
  /// **'Formatos de súper'**
  String get nutPracticalSub;

  /// No description provided for @nutExact.
  ///
  /// In es, this message translates to:
  /// **'Exactas'**
  String get nutExact;

  /// No description provided for @nutExactSub.
  ///
  /// In es, this message translates to:
  /// **'Al gramo'**
  String get nutExactSub;

  /// No description provided for @nutSex.
  ///
  /// In es, this message translates to:
  /// **'Sexo'**
  String get nutSex;

  /// No description provided for @nutFemale.
  ///
  /// In es, this message translates to:
  /// **'Mujer'**
  String get nutFemale;

  /// No description provided for @nutMale.
  ///
  /// In es, this message translates to:
  /// **'Hombre'**
  String get nutMale;

  /// No description provided for @nutSelect.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar…'**
  String get nutSelect;

  /// No description provided for @nutAge.
  ///
  /// In es, this message translates to:
  /// **'({age} años)'**
  String nutAge(int age);

  /// No description provided for @nutHeight.
  ///
  /// In es, this message translates to:
  /// **'Altura (cm)'**
  String get nutHeight;

  /// No description provided for @nutWeight.
  ///
  /// In es, this message translates to:
  /// **'Peso (kg)'**
  String get nutWeight;

  /// No description provided for @nutActivityLevel.
  ///
  /// In es, this message translates to:
  /// **'Nivel de actividad'**
  String get nutActivityLevel;

  /// No description provided for @nutGoalLabel.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get nutGoalLabel;

  /// No description provided for @nutActivity.
  ///
  /// In es, this message translates to:
  /// **'{level, select, sedentary{Sedentario (poco o nada de ejercicio)} light{Ligero (1-3 días/semana)} moderate{Moderado (3-5 días/semana)} active{Activo (6-7 días/semana)} other{Muy activo (ejercicio intenso o trabajo físico)}}'**
  String nutActivity(String level);

  /// No description provided for @nutGoal.
  ///
  /// In es, this message translates to:
  /// **'{goal, select, lose{Perder peso} gain{Ganar peso} other{Mantener peso}}'**
  String nutGoal(String goal);

  /// No description provided for @nutSplit.
  ///
  /// In es, this message translates to:
  /// **'Reparto de calorías por comida'**
  String get nutSplit;

  /// No description provided for @nutTotal.
  ///
  /// In es, this message translates to:
  /// **'Total: {pct}%'**
  String nutTotal(int pct);

  /// No description provided for @nutSplitHint.
  ///
  /// In es, this message translates to:
  /// **'Pon 0% en las comidas que no haces. La suma debería ser 100%.'**
  String get nutSplitHint;

  /// No description provided for @nutAtHome.
  ///
  /// In es, this message translates to:
  /// **'Comidas en casa'**
  String get nutAtHome;

  /// No description provided for @nutAtHomeHint.
  ///
  /// In es, this message translates to:
  /// **'Marca los días que haces cada comida en casa. Si comes fuera (p. ej. en el trabajo), desmarca ese día y no se contará.'**
  String get nutAtHomeHint;

  /// No description provided for @nutShare.
  ///
  /// In es, this message translates to:
  /// **'Compartir mi perfil con el hogar'**
  String get nutShare;

  /// No description provided for @nutShareSub.
  ///
  /// In es, this message translates to:
  /// **'Si está desactivado, tu perfil es privado.'**
  String get nutShareSub;

  /// No description provided for @nutSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar perfil'**
  String get nutSave;

  /// No description provided for @nutIncomplete.
  ///
  /// In es, this message translates to:
  /// **'Completa sexo, fecha de nacimiento, altura y peso para calcular tus calorías y macros diarios.'**
  String get nutIncomplete;

  /// No description provided for @nutDailyTarget.
  ///
  /// In es, this message translates to:
  /// **'Tu objetivo diario (aprox.)'**
  String get nutDailyTarget;

  /// No description provided for @nutKcalDay.
  ///
  /// In es, this message translates to:
  /// **'{kcal} kcal / día'**
  String nutKcalDay(int kcal);

  /// No description provided for @nutPerMeal.
  ///
  /// In es, this message translates to:
  /// **'≈ {kcal} kcal por comida ({meals} comidas)'**
  String nutPerMeal(int kcal, int meals);

  /// No description provided for @ecoBudgetTitle.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto mensual'**
  String get ecoBudgetTitle;

  /// No description provided for @ecoAmount.
  ///
  /// In es, this message translates to:
  /// **'Importe ({symbol})'**
  String ecoAmount(String symbol);

  /// No description provided for @ecoDeleteTicket.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar ticket?'**
  String get ecoDeleteTicket;

  /// No description provided for @ecoDeleteTicketSub.
  ///
  /// In es, this message translates to:
  /// **'Dejará de contar en tus gastos.'**
  String get ecoDeleteTicketSub;

  /// No description provided for @ecoRedeemed.
  ///
  /// In es, this message translates to:
  /// **'Has canjeado \"{title}\"'**
  String ecoRedeemed(String title);

  /// No description provided for @ecoRedeemFail.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido canjear. Puede que te falte saldo.'**
  String get ecoRedeemFail;

  /// No description provided for @ecoNewReward.
  ///
  /// In es, this message translates to:
  /// **'Nueva recompensa'**
  String get ecoNewReward;

  /// No description provided for @ecoRewardTitle.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get ecoRewardTitle;

  /// No description provided for @ecoRewardDesc.
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get ecoRewardDesc;

  /// No description provided for @ecoRewardCost.
  ///
  /// In es, this message translates to:
  /// **'Coste en puntos'**
  String get ecoRewardCost;

  /// No description provided for @ecoTitle.
  ///
  /// In es, this message translates to:
  /// **'Gastos y tickets'**
  String get ecoTitle;

  /// No description provided for @ecoStats.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas de la compra'**
  String get ecoStats;

  /// No description provided for @ecoScan.
  ///
  /// In es, this message translates to:
  /// **'Escanear ticket'**
  String get ecoScan;

  /// No description provided for @ecoTicketsOf.
  ///
  /// In es, this message translates to:
  /// **'Tickets de {month}'**
  String ecoTicketsOf(String month);

  /// No description provided for @ecoPointsBalance.
  ///
  /// In es, this message translates to:
  /// **'Balanza de puntos'**
  String get ecoPointsBalance;

  /// No description provided for @ecoPointsBalanceSub.
  ///
  /// In es, this message translates to:
  /// **'Saldo de cada miembro para canjear recompensas.'**
  String get ecoPointsBalanceSub;

  /// No description provided for @ecoNoPoints.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay puntos que repartir'**
  String get ecoNoPoints;

  /// No description provided for @ecoNoPointsSub.
  ///
  /// In es, this message translates to:
  /// **'Completad tareas del hogar para llenar la balanza.'**
  String get ecoNoPointsSub;

  /// No description provided for @ecoRewards.
  ///
  /// In es, this message translates to:
  /// **'Recompensas'**
  String get ecoRewards;

  /// No description provided for @ecoBalance.
  ///
  /// In es, this message translates to:
  /// **'Tu saldo: {points} pts'**
  String ecoBalance(int points);

  /// No description provided for @ecoRedeem.
  ///
  /// In es, this message translates to:
  /// **'Canjear'**
  String get ecoRedeem;

  /// No description provided for @ecoNoRewards.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay recompensas'**
  String get ecoNoRewards;

  /// No description provided for @ecoNoRewardsSub.
  ///
  /// In es, this message translates to:
  /// **'Crea la primera con el botón \"Nueva recompensa\".'**
  String get ecoNoRewardsSub;

  /// No description provided for @ecoTotalSpent.
  ///
  /// In es, this message translates to:
  /// **'Gasto total registrado'**
  String get ecoTotalSpent;

  /// No description provided for @ecoTicketCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ticket en total} other{{count} tickets en total}}'**
  String ecoTicketCount(int count);

  /// No description provided for @ecoThisMonth.
  ///
  /// In es, this message translates to:
  /// **'Este mes'**
  String get ecoThisMonth;

  /// No description provided for @ecoBudget.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto: {amount}'**
  String ecoBudget(String amount);

  /// No description provided for @ecoSetBudget.
  ///
  /// In es, this message translates to:
  /// **'Fijar presupuesto'**
  String get ecoSetBudget;

  /// No description provided for @ecoOver.
  ///
  /// In es, this message translates to:
  /// **'Te has pasado {amount} del presupuesto'**
  String ecoOver(String amount);

  /// No description provided for @ecoLeft.
  ///
  /// In es, this message translates to:
  /// **'Te quedan {amount}'**
  String ecoLeft(String amount);

  /// No description provided for @ecoLastMonths.
  ///
  /// In es, this message translates to:
  /// **'Gasto de los últimos meses'**
  String get ecoLastMonths;

  /// No description provided for @ecoBudgetPerMonth.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto: {amount} al mes'**
  String ecoBudgetPerMonth(String amount);

  /// No description provided for @ecoBudgetShort.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto'**
  String get ecoBudgetShort;

  /// No description provided for @ecoNoTrend.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay gasto registrado en los últimos meses.\nCuando escanees tickets verás aquí tu tendencia.'**
  String get ecoNoTrend;

  /// No description provided for @ecoTicket.
  ///
  /// In es, this message translates to:
  /// **'Ticket'**
  String get ecoTicket;

  /// No description provided for @ecoNoTickets.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay tickets este mes.\nEscanea el primero.'**
  String get ecoNoTickets;

  /// No description provided for @stOthers.
  ///
  /// In es, this message translates to:
  /// **'Otros'**
  String get stOthers;

  /// No description provided for @stNoCategory.
  ///
  /// In es, this message translates to:
  /// **'Sin categoría'**
  String get stNoCategory;

  /// No description provided for @stThisWeek.
  ///
  /// In es, this message translates to:
  /// **'Esta'**
  String get stThisWeek;

  /// No description provided for @stTitle.
  ///
  /// In es, this message translates to:
  /// **'Tus datos'**
  String get stTitle;

  /// No description provided for @stSpendByMonth.
  ///
  /// In es, this message translates to:
  /// **'Gasto por mes'**
  String get stSpendByMonth;

  /// No description provided for @stForecastFooter.
  ///
  /// In es, this message translates to:
  /// **'En claro, lo que falta para la previsión'**
  String get stForecastFooter;

  /// No description provided for @stNoSpend.
  ///
  /// In es, this message translates to:
  /// **'Escanea un ticket y verás tu gasto mes a mes.'**
  String get stNoSpend;

  /// No description provided for @stWhereSpend.
  ///
  /// In es, this message translates to:
  /// **'En qué gastas este mes'**
  String get stWhereSpend;

  /// No description provided for @stNoTicketsMonth.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay tickets este mes.'**
  String get stNoTicketsMonth;

  /// No description provided for @stTopProducts.
  ///
  /// In es, this message translates to:
  /// **'Lo que más compras'**
  String get stTopProducts;

  /// No description provided for @stTopProductsFooter.
  ///
  /// In es, this message translates to:
  /// **'Veces en tus tickets de los últimos 3 meses'**
  String get stTopProductsFooter;

  /// No description provided for @stTopProductsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Saldrá cuando escanees tickets.'**
  String get stTopProductsEmpty;

  /// No description provided for @stPantry.
  ///
  /// In es, this message translates to:
  /// **'Tu despensa'**
  String get stPantry;

  /// No description provided for @stMealsHome.
  ///
  /// In es, this message translates to:
  /// **'Comidas en casa'**
  String get stMealsHome;

  /// No description provided for @stPerWeek.
  ///
  /// In es, this message translates to:
  /// **'Por semana'**
  String get stPerWeek;

  /// No description provided for @stMealsOut.
  ///
  /// In es, this message translates to:
  /// **'Por semana · {count} fuera de casa'**
  String stMealsOut(int count);

  /// No description provided for @stMealsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Planifica comidas y verás cuántas hacéis en casa.'**
  String get stMealsEmpty;

  /// No description provided for @stTasksDone.
  ///
  /// In es, this message translates to:
  /// **'Tareas hechas'**
  String get stTasksDone;

  /// No description provided for @stTasksFooter.
  ///
  /// In es, this message translates to:
  /// **'Por semana y quién ha hecho más este mes'**
  String get stTasksFooter;

  /// No description provided for @stTasksEmpty.
  ///
  /// In es, this message translates to:
  /// **'Cuando completéis tareas aparecerán aquí.'**
  String get stTasksEmpty;

  /// No description provided for @stSoFar.
  ///
  /// In es, this message translates to:
  /// **'Llevas este mes'**
  String get stSoFar;

  /// No description provided for @stForecast.
  ///
  /// In es, this message translates to:
  /// **'Previsión: '**
  String get stForecast;

  /// No description provided for @stMoreThanAvg.
  ///
  /// In es, this message translates to:
  /// **', un {pct} % más que tu media'**
  String stMoreThanAvg(int pct);

  /// No description provided for @stLessThanAvg.
  ///
  /// In es, this message translates to:
  /// **', un {pct} % menos que tu media'**
  String stLessThanAvg(int pct);

  /// No description provided for @stTickets.
  ///
  /// In es, this message translates to:
  /// **'Tickets'**
  String get stTickets;

  /// No description provided for @stExpired.
  ///
  /// In es, this message translates to:
  /// **'Caducado'**
  String get stExpired;

  /// No description provided for @stExpiringSoon.
  ///
  /// In es, this message translates to:
  /// **'Caduca pronto'**
  String get stExpiringSoon;

  /// No description provided for @stFresh.
  ///
  /// In es, this message translates to:
  /// **'Bien'**
  String get stFresh;

  /// No description provided for @stOverForecast.
  ///
  /// In es, this message translates to:
  /// **'A este ritmo te pasarás {amount} del presupuesto'**
  String stOverForecast(String amount);

  /// No description provided for @stForecastTip.
  ///
  /// In es, this message translates to:
  /// **'Previsión {amount}'**
  String stForecastTip(String amount);

  /// No description provided for @pwPickOption.
  ///
  /// In es, this message translates to:
  /// **'Elige una opción para continuar.'**
  String get pwPickOption;

  /// No description provided for @pwPickBirth.
  ///
  /// In es, this message translates to:
  /// **'Selecciona tu fecha de nacimiento.'**
  String get pwPickBirth;

  /// No description provided for @pwBadHeight.
  ///
  /// In es, this message translates to:
  /// **'Escribe una altura válida en centímetros.'**
  String get pwBadHeight;

  /// No description provided for @pwBadWeight.
  ///
  /// In es, this message translates to:
  /// **'Escribe un peso válido en kilos.'**
  String get pwBadWeight;

  /// No description provided for @pwCompleteStep.
  ///
  /// In es, this message translates to:
  /// **'Completa este paso para continuar.'**
  String get pwCompleteStep;

  /// No description provided for @pwStart.
  ///
  /// In es, this message translates to:
  /// **'Empezar a usar PrezHome'**
  String get pwStart;

  /// No description provided for @pwSeeGoal.
  ///
  /// In es, this message translates to:
  /// **'Ver mi objetivo'**
  String get pwSeeGoal;

  /// No description provided for @pwFinish.
  ///
  /// In es, this message translates to:
  /// **'Terminar'**
  String get pwFinish;

  /// No description provided for @pwIntroTitle.
  ///
  /// In es, this message translates to:
  /// **'Vamos a conocerte'**
  String get pwIntroTitle;

  /// No description provided for @pwIntroSub.
  ///
  /// In es, this message translates to:
  /// **'Unas preguntas rápidas para adaptar PrezHome a ti. Puedes cambiarlo cuando quieras.'**
  String get pwIntroSub;

  /// No description provided for @pwTrackKcal.
  ///
  /// In es, this message translates to:
  /// **'Quiero llevar la cuenta de calorías'**
  String get pwTrackKcal;

  /// No description provided for @pwTrackKcalSub.
  ///
  /// In es, this message translates to:
  /// **'Las comidas del plan se apuntan solas al pasar.'**
  String get pwTrackKcalSub;

  /// No description provided for @pwOnlyHome.
  ///
  /// In es, this message translates to:
  /// **'Solo organizar la casa'**
  String get pwOnlyHome;

  /// No description provided for @pwOnlyHomeSub.
  ///
  /// In es, this message translates to:
  /// **'Sin peso ni medidas.'**
  String get pwOnlyHomeSub;

  /// No description provided for @pwSex.
  ///
  /// In es, this message translates to:
  /// **'Tu sexo'**
  String get pwSex;

  /// No description provided for @pwSexSub.
  ///
  /// In es, this message translates to:
  /// **'Lo usamos para calcular tu metabolismo con más precisión.'**
  String get pwSexSub;

  /// No description provided for @pwPickDate.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar fecha'**
  String get pwPickDate;

  /// No description provided for @pwBirthTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo naciste?'**
  String get pwBirthTitle;

  /// No description provided for @pwBirthSub.
  ///
  /// In es, this message translates to:
  /// **'La edad nos ayuda a afinar el cálculo de calorías.'**
  String get pwBirthSub;

  /// No description provided for @pwAgeYears.
  ///
  /// In es, this message translates to:
  /// **'{age} años'**
  String pwAgeYears(int age);

  /// No description provided for @pwHeightTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto mides?'**
  String get pwHeightTitle;

  /// No description provided for @pwHeightSub.
  ///
  /// In es, this message translates to:
  /// **'Indica tu altura en centímetros.'**
  String get pwHeightSub;

  /// No description provided for @pwWeightTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto pesas?'**
  String get pwWeightTitle;

  /// No description provided for @pwWeightSub.
  ///
  /// In es, this message translates to:
  /// **'Indica tu peso actual en kilos.'**
  String get pwWeightSub;

  /// No description provided for @pwActivityTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu nivel de actividad'**
  String get pwActivityTitle;

  /// No description provided for @pwActivitySub.
  ///
  /// In es, this message translates to:
  /// **'Elige la opción que mejor describa tu semana.'**
  String get pwActivitySub;

  /// No description provided for @pwGoalTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuál es tu objetivo?'**
  String get pwGoalTitle;

  /// No description provided for @pwGoalSub.
  ///
  /// In es, this message translates to:
  /// **'Ajustaremos tus calorías según lo que quieras conseguir.'**
  String get pwGoalSub;

  /// No description provided for @pwGoalDesc.
  ///
  /// In es, this message translates to:
  /// **'{goal, select, lose{Déficit suave para bajar de peso poco a poco.} gain{Superávit suave para ganar masa de forma sana.} other{Mantener tu peso actual y sentirte bien.}}'**
  String pwGoalDesc(String goal);

  /// No description provided for @pwDietTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo te alimentas?'**
  String get pwDietTitle;

  /// No description provided for @pwDietSub.
  ///
  /// In es, this message translates to:
  /// **'Las recetas se adaptarán a tu dieta.'**
  String get pwDietSub;

  /// No description provided for @pwDiet.
  ///
  /// In es, this message translates to:
  /// **'{diet, select, vegetariana{Vegetariana} vegana{Vegana} pescetariana{Pescetariana} baja_carbo{Baja en carbohidratos} sin_gluten{Sin gluten} other{De todo}}'**
  String pwDiet(String diet);

  /// No description provided for @pwAllergiesTitle.
  ///
  /// In es, this message translates to:
  /// **'Alergias o intolerancias'**
  String get pwAllergiesTitle;

  /// No description provided for @pwOptional.
  ///
  /// In es, this message translates to:
  /// **'Opcional.'**
  String get pwOptional;

  /// No description provided for @pwAllergy.
  ///
  /// In es, this message translates to:
  /// **'{allergy, select, frutossecos{frutos secos} lactosa{lactosa} gluten{gluten (celiaquía)} huevo{huevo} marisco{marisco} soja{soja} other{pescado}}'**
  String pwAllergy(String allergy);

  /// No description provided for @pwCuisinesTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué te gusta comer?'**
  String get pwCuisinesTitle;

  /// No description provided for @pwCuisinesSub.
  ///
  /// In es, this message translates to:
  /// **'Elige las que quieras.'**
  String get pwCuisinesSub;

  /// No description provided for @pwCuisine.
  ///
  /// In es, this message translates to:
  /// **'{cuisine, select, casera{Casera de siempre} mediterranea{Mediterránea} ligera{Ligera} rapida{Rápida y sencilla} italiana{Italiana} asiatica{Asiática} mexicana{Mexicana} other{De todo el mundo}}'**
  String pwCuisine(String cuisine);

  /// No description provided for @pwAppliancesTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué tienes en la cocina?'**
  String get pwAppliancesTitle;

  /// No description provided for @pwAppliancesSub.
  ///
  /// In es, this message translates to:
  /// **'El plan solo usará recetas que puedas hacer.'**
  String get pwAppliancesSub;

  /// No description provided for @appliance.
  ///
  /// In es, this message translates to:
  /// **'{appliance, select, oven{Horno} stovetop{Sartén} pot{Olla} airfryer{Airfryer} microwave{Microondas} blender{Batidora} other{Ninguno}}'**
  String appliance(String appliance);

  /// No description provided for @pwDislikedTitle.
  ///
  /// In es, this message translates to:
  /// **'Ingredientes que no te gustan'**
  String get pwDislikedTitle;

  /// No description provided for @pwDislikedSub.
  ///
  /// In es, this message translates to:
  /// **'Separados por comas. Opcional.'**
  String get pwDislikedSub;

  /// No description provided for @pwDislikedHint.
  ///
  /// In es, this message translates to:
  /// **'cebolla, cilantro...'**
  String get pwDislikedHint;

  /// No description provided for @pwCookTimeTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto tiempo quieres cocinar?'**
  String get pwCookTimeTitle;

  /// No description provided for @pwCookTimeSub.
  ///
  /// In es, this message translates to:
  /// **'Así ajusto las recetas a tu ritmo. Puedes dejarlo sin elegir.'**
  String get pwCookTimeSub;

  /// No description provided for @pwCookTime.
  ///
  /// In es, this message translates to:
  /// **'{time, select, rapido{Rápido (menos de 20 min)} elaborado{Elaborado (me gusta cocinar)} other{Normal}}'**
  String pwCookTime(String time);

  /// No description provided for @pwCookTimeDesc.
  ///
  /// In es, this message translates to:
  /// **'{time, select, rapido{Platos resueltos en poco tiempo.} elaborado{Disfruto cocinando con calma.} other{Un equilibrio entre rápido y elaborado.}}'**
  String pwCookTimeDesc(String time);

  /// No description provided for @pwCookStyleTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo prefieres cocinar?'**
  String get pwCookStyleTitle;

  /// No description provided for @pwChangeAnytime.
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiarlo cuando quieras.'**
  String get pwChangeAnytime;

  /// No description provided for @cookStyle.
  ///
  /// In es, this message translates to:
  /// **'{style, select, batch{En lote} mixed{Mixto} other{Diario}}'**
  String cookStyle(String style);

  /// No description provided for @cookStyleSub.
  ///
  /// In es, this message translates to:
  /// **'{style, select, batch{Cocino en tandas para varios días} mixed{Combino tandas y cocina del día} other{Cocino cada día lo del momento}}'**
  String cookStyleSub(String style);

  /// No description provided for @pwModulesTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué quieres activar?'**
  String get pwModulesTitle;

  /// No description provided for @pwModulesSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que apagues no se mostrará.'**
  String get pwModulesSub;

  /// No description provided for @homeModule.
  ///
  /// In es, this message translates to:
  /// **'{module, select, points{Modo puntos} tasks{Tareas} other{Cocina en lote}}'**
  String homeModule(String module);

  /// No description provided for @homeModuleDesc.
  ///
  /// In es, this message translates to:
  /// **'{module, select, points{Gana puntos y recompensas por tus tareas.} tasks{Organiza las tareas del hogar.} other{Cocina en tandas y planifica preparaciones.}}'**
  String homeModuleDesc(String module);

  /// No description provided for @pwAllSet.
  ///
  /// In es, this message translates to:
  /// **'Todo listo'**
  String get pwAllSet;

  /// No description provided for @pwAllSetSub.
  ///
  /// In es, this message translates to:
  /// **'Recetas, plan y compra se adaptan a lo que has contado.'**
  String get pwAllSetSub;

  /// No description provided for @pwDailyGoal.
  ///
  /// In es, this message translates to:
  /// **'Tu objetivo diario'**
  String get pwDailyGoal;

  /// No description provided for @pwKcalDay.
  ///
  /// In es, this message translates to:
  /// **'kcal / día'**
  String get pwKcalDay;

  /// No description provided for @pwEstimate.
  ///
  /// In es, this message translates to:
  /// **'Es una estimación para empezar. Las comidas del plan se apuntarán solas en tu diario cuando pasen.'**
  String get pwEstimate;

  /// No description provided for @phCantAnalyze.
  ///
  /// In es, this message translates to:
  /// **'No se pudo analizar la comida'**
  String get phCantAnalyze;

  /// No description provided for @phAnalyzeError.
  ///
  /// In es, this message translates to:
  /// **'Error al analizar la foto: {error}'**
  String phAnalyzeError(String error);

  /// No description provided for @phAnalyzeFail.
  ///
  /// In es, this message translates to:
  /// **'Error al analizar la foto'**
  String get phAnalyzeFail;

  /// No description provided for @phAddOne.
  ///
  /// In es, this message translates to:
  /// **'Añade al menos un alimento con nombre.'**
  String get phAddOne;

  /// No description provided for @phTitle.
  ///
  /// In es, this message translates to:
  /// **'Registrar con foto'**
  String get phTitle;

  /// No description provided for @phLooking.
  ///
  /// In es, this message translates to:
  /// **'Mirando el plato…'**
  String get phLooking;

  /// No description provided for @phStartTitle.
  ///
  /// In es, this message translates to:
  /// **'Haz una foto a tu plato'**
  String get phStartTitle;

  /// No description provided for @phStartSub.
  ///
  /// In es, this message translates to:
  /// **'Calculamos los alimentos y sus calorías. Podrás corregirlo antes de guardar.'**
  String get phStartSub;

  /// No description provided for @takePhoto.
  ///
  /// In es, this message translates to:
  /// **'Hacer foto'**
  String get takePhoto;

  /// No description provided for @phReview.
  ///
  /// In es, this message translates to:
  /// **'Revisa y corrige lo detectado'**
  String get phReview;

  /// No description provided for @phApprox.
  ///
  /// In es, this message translates to:
  /// **'Las calorías son aproximadas.'**
  String get phApprox;

  /// No description provided for @phMealType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de comida (opcional)'**
  String get phMealType;

  /// No description provided for @phNoType.
  ///
  /// In es, this message translates to:
  /// **'Sin tipo'**
  String get phNoType;

  /// No description provided for @day.
  ///
  /// In es, this message translates to:
  /// **'Día'**
  String get day;

  /// No description provided for @phNothing.
  ///
  /// In es, this message translates to:
  /// **'No se ha reconocido ningún alimento. Añádelos a mano.'**
  String get phNothing;

  /// No description provided for @phFoods.
  ///
  /// In es, this message translates to:
  /// **'Alimentos ({count})'**
  String phFoods(int count);

  /// No description provided for @phAddFood.
  ///
  /// In es, this message translates to:
  /// **'Añadir alimento'**
  String get phAddFood;

  /// No description provided for @phFood.
  ///
  /// In es, this message translates to:
  /// **'Alimento'**
  String get phFood;

  /// No description provided for @phGrams.
  ///
  /// In es, this message translates to:
  /// **'g (aprox)'**
  String get phGrams;

  /// No description provided for @phP.
  ///
  /// In es, this message translates to:
  /// **'P (g)'**
  String get phP;

  /// No description provided for @phC.
  ///
  /// In es, this message translates to:
  /// **'C (g)'**
  String get phC;

  /// No description provided for @phF.
  ///
  /// In es, this message translates to:
  /// **'G (g)'**
  String get phF;

  /// No description provided for @total.
  ///
  /// In es, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @kcalAmount.
  ///
  /// In es, this message translates to:
  /// **'{kcal} kcal'**
  String kcalAmount(int kcal);

  /// No description provided for @phSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar en el diario'**
  String get phSave;

  /// No description provided for @stkOpenError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el ticket'**
  String get stkOpenError;

  /// No description provided for @stkReadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer el ticket'**
  String get stkReadError;

  /// No description provided for @stkSlow.
  ///
  /// In es, this message translates to:
  /// **'El ticket está tardando demasiado. Prueba otra vez o con una foto más nítida.'**
  String get stkSlow;

  /// No description provided for @stkScanError.
  ///
  /// In es, this message translates to:
  /// **'Error al escanear'**
  String get stkScanError;

  /// No description provided for @stkPantryError.
  ///
  /// In es, this message translates to:
  /// **'El ticket se guardó, pero no se pudo actualizar la despensa'**
  String get stkPantryError;

  /// No description provided for @stkCrossed.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 producto tachado de la lista} other{{count} productos tachados de la lista}}'**
  String stkCrossed(int count);

  /// No description provided for @stkEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar ticket'**
  String get stkEdit;

  /// No description provided for @stkReading.
  ///
  /// In es, this message translates to:
  /// **'Leyendo el ticket…'**
  String get stkReading;

  /// No description provided for @stkStartTitle.
  ///
  /// In es, this message translates to:
  /// **'Escanea el ticket de la compra'**
  String get stkStartTitle;

  /// No description provided for @stkStartSub.
  ///
  /// In es, this message translates to:
  /// **'Sacamos los productos y precios. Podrás revisarlo después.'**
  String get stkStartSub;

  /// No description provided for @stkReview.
  ///
  /// In es, this message translates to:
  /// **'Revisa y corrige lo que haga falta'**
  String get stkReview;

  /// No description provided for @stkRemember.
  ///
  /// In es, this message translates to:
  /// **'Tus correcciones se recordarán para la próxima vez.'**
  String get stkRemember;

  /// No description provided for @stkStore.
  ///
  /// In es, this message translates to:
  /// **'Tienda'**
  String get stkStore;

  /// No description provided for @date.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get date;

  /// No description provided for @stkAddPantry.
  ///
  /// In es, this message translates to:
  /// **'Añadir a la despensa'**
  String get stkAddPantry;

  /// No description provided for @stkAddPantrySub.
  ///
  /// In es, this message translates to:
  /// **'Cada producto va a su zona'**
  String get stkAddPantrySub;

  /// No description provided for @stkProducts.
  ///
  /// In es, this message translates to:
  /// **'Productos ({count})'**
  String stkProducts(int count);

  /// No description provided for @stkRaw.
  ///
  /// In es, this message translates to:
  /// **'Ticket: \"{name}\"'**
  String stkRaw(String name);

  /// No description provided for @category.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get category;

  /// No description provided for @stkQty.
  ///
  /// In es, this message translates to:
  /// **'Cant.'**
  String get stkQty;

  /// No description provided for @stkSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar ticket'**
  String get stkSave;

  /// No description provided for @foodCategory.
  ///
  /// In es, this message translates to:
  /// **'{cat, select, verdura{Verduras} fruta{Frutas} carne{Carne} pescado{Pescado} lacteos{Lácteos} preparados{Platos preparados} panaderia{Panadería} cereales{Pasta, arroz y legumbres} conservas{Conservas} congelados{Congelados} dulces{Dulces y snacks} bebidas{Bebidas} especias{Especias y condimentos} higiene{Higiene} limpieza{Limpieza} hogar{Hogar} other{Otros}}'**
  String foodCategory(String cat);

  /// No description provided for @cookMode.
  ///
  /// In es, this message translates to:
  /// **'Modo cocina'**
  String get cookMode;

  /// No description provided for @bpMeanwhile.
  ///
  /// In es, this message translates to:
  /// **'Mientras tanto'**
  String get bpMeanwhile;

  /// No description provided for @bpTapers.
  ///
  /// In es, this message translates to:
  /// **'Tápers · {title}'**
  String bpTapers(String title);

  /// No description provided for @bpBatchCook.
  ///
  /// In es, this message translates to:
  /// **'Cocina en tanda'**
  String get bpBatchCook;

  /// No description provided for @bpStart.
  ///
  /// In es, this message translates to:
  /// **'Empezar paso a paso'**
  String get bpStart;

  /// No description provided for @bpHeroTitle.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 receta de una vez} other{{count} recetas de una vez}}'**
  String bpHeroTitle(int count);

  /// No description provided for @bpSteps.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 paso} other{{count} pasos}}'**
  String bpSteps(int count);

  /// No description provided for @bpStepsTitle.
  ///
  /// In es, this message translates to:
  /// **'Así irá la tanda'**
  String get bpStepsTitle;

  /// No description provided for @bpCooking.
  ///
  /// In es, this message translates to:
  /// **'Qué vas a cocinar'**
  String get bpCooking;

  /// No description provided for @cmTimer.
  ///
  /// In es, this message translates to:
  /// **'Temporizador'**
  String get cmTimer;

  /// No description provided for @cmIngredientsReady.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total} listos'**
  String cmIngredientsReady(int done, int total);

  /// No description provided for @bpEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay nada que cocinar ahora mismo'**
  String get bpEmpty;

  /// No description provided for @bpEmptySub.
  ///
  /// In es, this message translates to:
  /// **'Cuando tengas recetas planificadas, aquí te prepararé un plan de cocina para hacerlo todo de una vez.'**
  String get bpEmptySub;

  /// No description provided for @bpNeed.
  ///
  /// In es, this message translates to:
  /// **'Lo que necesitas'**
  String get bpNeed;

  /// No description provided for @minutesShort.
  ///
  /// In es, this message translates to:
  /// **'{count} min'**
  String minutesShort(int count);

  /// No description provided for @ready.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get ready;

  /// No description provided for @pause.
  ///
  /// In es, this message translates to:
  /// **'Pausar'**
  String get pause;

  /// No description provided for @start.
  ///
  /// In es, this message translates to:
  /// **'Iniciar'**
  String get start;

  /// No description provided for @reset.
  ///
  /// In es, this message translates to:
  /// **'Reiniciar'**
  String get reset;

  /// No description provided for @cmStep.
  ///
  /// In es, this message translates to:
  /// **'Paso {n}'**
  String cmStep(int n);

  /// No description provided for @cmTime.
  ///
  /// In es, this message translates to:
  /// **'Tiempo'**
  String get cmTime;

  /// No description provided for @cmSeeStep.
  ///
  /// In es, this message translates to:
  /// **'Ver paso'**
  String get cmSeeStep;

  /// No description provided for @ok.
  ///
  /// In es, this message translates to:
  /// **'Vale'**
  String get ok;

  /// No description provided for @cmMicPermission.
  ///
  /// In es, this message translates to:
  /// **'Para usar la voz, permite el micrófono en Ajustes.'**
  String get cmMicPermission;

  /// No description provided for @ingredients.
  ///
  /// In es, this message translates to:
  /// **'Ingredientes'**
  String get ingredients;

  /// No description provided for @cmExit.
  ///
  /// In es, this message translates to:
  /// **'Salir del modo cocina'**
  String get cmExit;

  /// No description provided for @cmHandsFreeOff.
  ///
  /// In es, this message translates to:
  /// **'Quitar manos libres'**
  String get cmHandsFreeOff;

  /// No description provided for @cmHandsFree.
  ///
  /// In es, this message translates to:
  /// **'Manos libres'**
  String get cmHandsFree;

  /// No description provided for @cmVoiceHint.
  ///
  /// In es, this message translates to:
  /// **'Di «siguiente», «repite», «¿cuánta sal?» o «pon 10 minutos»'**
  String get cmVoiceHint;

  /// No description provided for @cmStop.
  ///
  /// In es, this message translates to:
  /// **'Parar'**
  String get cmStop;

  /// No description provided for @cmStepOf.
  ///
  /// In es, this message translates to:
  /// **'Paso {n} de {total}'**
  String cmStepOf(int n, int total);

  /// No description provided for @cmTimerRunning.
  ///
  /// In es, this message translates to:
  /// **'Temporizador en marcha'**
  String get cmTimerRunning;

  /// No description provided for @cmThen.
  ///
  /// In es, this message translates to:
  /// **'Luego'**
  String get cmThen;

  /// No description provided for @cmBeforeStart.
  ///
  /// In es, this message translates to:
  /// **'Antes de empezar'**
  String get cmBeforeStart;

  /// No description provided for @cmPrepTitle.
  ///
  /// In es, this message translates to:
  /// **'Ten a mano los ingredientes'**
  String get cmPrepTitle;

  /// No description provided for @cmLetsGo.
  ///
  /// In es, this message translates to:
  /// **'Empezar a cocinar'**
  String get cmLetsGo;

  /// No description provided for @cmAllSteps.
  ///
  /// In es, this message translates to:
  /// **'Todos los pasos'**
  String get cmAllSteps;

  /// No description provided for @shopSugDue.
  ///
  /// In es, this message translates to:
  /// **'Te toca'**
  String get shopSugDue;

  /// No description provided for @shopSugOut.
  ///
  /// In es, this message translates to:
  /// **'Te falta en casa'**
  String get shopSugOut;

  /// No description provided for @shopOutAtHome.
  ///
  /// In es, this message translates to:
  /// **'Agotado en casa'**
  String get shopOutAtHome;

  /// No description provided for @shopGridView.
  ///
  /// In es, this message translates to:
  /// **'Ver en cuadrícula'**
  String get shopGridView;

  /// No description provided for @shopGridHint.
  ///
  /// In es, this message translates to:
  /// **'Fotos grandes, dos por fila'**
  String get shopGridHint;

  /// No description provided for @shopShowSuggestions.
  ///
  /// In es, this message translates to:
  /// **'Mostrar sugerencias'**
  String get shopShowSuggestions;

  /// No description provided for @shopSuggestionsHint.
  ///
  /// In es, this message translates to:
  /// **'Lo que te toca reponer y lo que se acabó en casa'**
  String get shopSuggestionsHint;

  /// No description provided for @shopShowPrices.
  ///
  /// In es, this message translates to:
  /// **'Mostrar precios'**
  String get shopShowPrices;

  /// No description provided for @shopEveryDays.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{Cada día} other{Cada {n} días}}'**
  String shopEveryDays(int n);

  /// No description provided for @slNewList.
  ///
  /// In es, this message translates to:
  /// **'Nueva lista'**
  String get slNewList;

  /// No description provided for @slMyLists.
  ///
  /// In es, this message translates to:
  /// **'Mis listas'**
  String get slMyLists;

  /// No description provided for @slActive.
  ///
  /// In es, this message translates to:
  /// **'Activa'**
  String get slActive;

  /// No description provided for @slNewCat.
  ///
  /// In es, this message translates to:
  /// **'Nueva categoría'**
  String get slNewCat;

  /// No description provided for @slRenameCat.
  ///
  /// In es, this message translates to:
  /// **'Renombrar categoría'**
  String get slRenameCat;

  /// No description provided for @slCategories.
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get slCategories;

  /// No description provided for @slAddCat.
  ///
  /// In es, this message translates to:
  /// **'Añadir categoría'**
  String get slAddCat;

  /// No description provided for @slNoCats.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay categorías. Añade la primera con el botón de abajo.'**
  String get slNoCats;

  /// No description provided for @rename.
  ///
  /// In es, this message translates to:
  /// **'Renombrar'**
  String get rename;

  /// No description provided for @ppDayMeals.
  ///
  /// In es, this message translates to:
  /// **'{day}, {count, plural, =1{1 comida} other{{count} comidas}}'**
  String ppDayMeals(String day, int count);

  /// No description provided for @ppFastTime.
  ///
  /// In es, this message translates to:
  /// **'{time} · Ayuno'**
  String ppFastTime(String time);

  /// No description provided for @ppEatOut.
  ///
  /// In es, this message translates to:
  /// **'· Fuera'**
  String get ppEatOut;

  /// No description provided for @mealAdd.
  ///
  /// In es, this message translates to:
  /// **'{type, select, breakfast{Añadir desayuno} lunch{Añadir comida} snack{Añadir merienda} dinner{Añadir cena} dessert{Añadir postre} other{Añadir comida}}'**
  String mealAdd(String type);

  /// No description provided for @ppFromFreezer.
  ///
  /// In es, this message translates to:
  /// **'Del congelador'**
  String get ppFromFreezer;

  /// No description provided for @ppServings.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ración} other{{count} rac.}}'**
  String ppServings(int count);

  /// No description provided for @ppFresh.
  ///
  /// In es, this message translates to:
  /// **'Recién hecho'**
  String get ppFresh;

  /// No description provided for @ppFridge.
  ///
  /// In es, this message translates to:
  /// **'Nevera · {days}'**
  String ppFridge(String days);

  /// No description provided for @ppFreezer.
  ///
  /// In es, this message translates to:
  /// **'Congelador · {days}'**
  String ppFreezer(String days);

  /// No description provided for @ppTapersAuto.
  ///
  /// In es, this message translates to:
  /// **'Los tápers se apuntan solos en Mi cocina'**
  String get ppTapersAuto;

  /// No description provided for @drGoal.
  ///
  /// In es, this message translates to:
  /// **'{goal, select, lose{Perder grasa} gain{Ganar músculo} protein{Alta proteína} other{Mantener}}'**
  String drGoal(String goal);

  /// No description provided for @drDiet.
  ///
  /// In es, this message translates to:
  /// **'{diet, select, veg{Vegetariana} vegan{Vegana} quick{Rápida} lowcarb{Baja en carbohidratos} other{Sin restricción}}'**
  String drDiet(String diet);

  /// No description provided for @drFreeOf.
  ///
  /// In es, this message translates to:
  /// **'{allergen, select, gluten{Sin gluten (celiaquía)} lactosa{Sin lactosa} huevo{Sin huevo} marisco{Sin marisco} soja{Sin soja} other{Sin frutos secos}}'**
  String drFreeOf(String allergen);

  /// No description provided for @drAnyType.
  ///
  /// In es, this message translates to:
  /// **'Cualquiera'**
  String get drAnyType;

  /// No description provided for @drNoIdeas.
  ///
  /// In es, this message translates to:
  /// **'No se recibieron ideas'**
  String get drNoIdeas;

  /// No description provided for @drSaved.
  ///
  /// In es, this message translates to:
  /// **'Guardada en tus recetas'**
  String get drSaved;

  /// No description provided for @drSearchSuper.
  ///
  /// In es, this message translates to:
  /// **'Buscar supermercado...'**
  String get drSearchSuper;

  /// No description provided for @drNoSuper.
  ///
  /// In es, this message translates to:
  /// **'No encontramos ese súper.'**
  String get drNoSuper;

  /// No description provided for @drTitlePantry.
  ///
  /// In es, this message translates to:
  /// **'¿Qué cocino con esto?'**
  String get drTitlePantry;

  /// No description provided for @drTitle.
  ///
  /// In es, this message translates to:
  /// **'Ideas personalizadas'**
  String get drTitle;

  /// No description provided for @drNewIdeas.
  ///
  /// In es, this message translates to:
  /// **'Ideas nuevas'**
  String get drNewIdeas;

  /// No description provided for @drWithPantry.
  ///
  /// In es, this message translates to:
  /// **'Con lo que tengo'**
  String get drWithPantry;

  /// No description provided for @drPantryLoading.
  ///
  /// In es, this message translates to:
  /// **'Mirando tu despensa…'**
  String get drPantryLoading;

  /// No description provided for @drPantryEmpty.
  ///
  /// In es, this message translates to:
  /// **'Tu despensa está vacía: añade lo que tienes en casa para recibir ideas con ello.'**
  String get drPantryEmpty;

  /// No description provided for @drPantryUse.
  ///
  /// In es, this message translates to:
  /// **'Usaremos {count} alimentos de tu despensa, empezando por lo que caduca antes.'**
  String drPantryUse(int count);

  /// No description provided for @drCraving.
  ///
  /// In es, this message translates to:
  /// **'¿Qué te apetece?'**
  String get drCraving;

  /// No description provided for @drSupers.
  ///
  /// In es, this message translates to:
  /// **'Supermercados'**
  String get drSupers;

  /// No description provided for @drSupersHint.
  ///
  /// In es, this message translates to:
  /// **'Opcional. Si no eliges ninguno, las recetas valen para cualquier súper.'**
  String get drSupersHint;

  /// No description provided for @drGoalTitle.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get drGoalTitle;

  /// No description provided for @drDietTitle.
  ///
  /// In es, this message translates to:
  /// **'Dieta'**
  String get drDietTitle;

  /// No description provided for @drDietLocked.
  ///
  /// In es, this message translates to:
  /// **'Usamos la dieta de tu perfil: {diet}'**
  String drDietLocked(String diet);

  /// No description provided for @drAllergyTitle.
  ///
  /// In es, this message translates to:
  /// **'Intolerancias y alergias'**
  String get drAllergyTitle;

  /// No description provided for @drAllergyHint.
  ///
  /// In es, this message translates to:
  /// **'Nunca saldrán en las recetas.'**
  String get drAllergyHint;

  /// No description provided for @drAppliances.
  ///
  /// In es, this message translates to:
  /// **'Electrodomésticos'**
  String get drAppliances;

  /// No description provided for @drMaxCost.
  ///
  /// In es, this message translates to:
  /// **'Coste máximo por ración'**
  String get drMaxCost;

  /// No description provided for @drMaxCostHint.
  ///
  /// In es, this message translates to:
  /// **'Opcional, p. ej. 2,50'**
  String get drMaxCostHint;

  /// No description provided for @drSearching.
  ///
  /// In es, this message translates to:
  /// **'Buscando ideas…'**
  String get drSearching;

  /// No description provided for @drSeeIdeas.
  ///
  /// In es, this message translates to:
  /// **'Ver ideas'**
  String get drSeeIdeas;

  /// No description provided for @drAddedToShop.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Añadido a la lista de la compra} other{Añadidos {count} productos a la compra}}'**
  String drAddedToShop(int count);

  /// No description provided for @drAddFail.
  ///
  /// In es, this message translates to:
  /// **'No se pudo añadir a la compra. Revisa la conexión e inténtalo de nuevo.'**
  String get drAddFail;

  /// No description provided for @drProteinShort.
  ///
  /// In es, this message translates to:
  /// **'P: {grams}g'**
  String drProteinShort(String grams);

  /// No description provided for @drCostTip.
  ///
  /// In es, this message translates to:
  /// **'Orientativo: precios de tus tickets o, si no, precios medios de supermercado.'**
  String get drCostTip;

  /// No description provided for @drPerServing.
  ///
  /// In es, this message translates to:
  /// **'≈ {price}/ración'**
  String drPerServing(String price);

  /// No description provided for @drHave.
  ///
  /// In es, this message translates to:
  /// **'Tienes:'**
  String get drHave;

  /// No description provided for @drMissing.
  ///
  /// In es, this message translates to:
  /// **'Te falta:'**
  String get drMissing;

  /// No description provided for @drAddedShort.
  ///
  /// In es, this message translates to:
  /// **'Añadido a la compra'**
  String get drAddedShort;

  /// No description provided for @drAddMissing.
  ///
  /// In es, this message translates to:
  /// **'Añadir lo que falta'**
  String get drAddMissing;

  /// No description provided for @drSavedShort.
  ///
  /// In es, this message translates to:
  /// **'Guardada'**
  String get drSavedShort;

  /// No description provided for @drSaveToRecipes.
  ///
  /// In es, this message translates to:
  /// **'Guardar en mis recetas'**
  String get drSaveToRecipes;

  /// No description provided for @taskKind.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, bano{Baño} ropa{Ropa} compra{Compra} basura{Basura} platos{Platos} limpieza{Limpieza} plantas{Plantas} cama{Cama} mascota{Mascota} cocinar{Cocinar} pagos{Pagos} mantenimiento{Mantenimiento} other{Tarea}}'**
  String taskKind(String kind);

  /// No description provided for @taskPreset.
  ///
  /// In es, this message translates to:
  /// **'{preset, select, dishes{Fregar los platos} vacuum{Aspirar} bathroom{Limpiar el baño} laundry{Poner lavadora} trash{Sacar la basura} shopping{Hacer la compra} plants{Regar las plantas} other{Cambiar sábanas}}'**
  String taskPreset(String preset);

  /// No description provided for @recQuick.
  ///
  /// In es, this message translates to:
  /// **'Rápidas'**
  String get recQuick;

  /// No description provided for @recLight.
  ///
  /// In es, this message translates to:
  /// **'Ligeras'**
  String get recLight;

  /// No description provided for @recFreezer.
  ///
  /// In es, this message translates to:
  /// **'Congelables'**
  String get recFreezer;

  /// No description provided for @recSearchHint.
  ///
  /// In es, this message translates to:
  /// **'Busca por nombre o ingrediente'**
  String get recSearchHint;

  /// No description provided for @recSort.
  ///
  /// In es, this message translates to:
  /// **'Ordenar'**
  String get recSort;

  /// No description provided for @recSortRecent.
  ///
  /// In es, this message translates to:
  /// **'Más nuevas'**
  String get recSortRecent;

  /// No description provided for @recSortAz.
  ///
  /// In es, this message translates to:
  /// **'De la A a la Z'**
  String get recSortAz;

  /// No description provided for @recSortFastest.
  ///
  /// In es, this message translates to:
  /// **'Más rápidas primero'**
  String get recSortFastest;

  /// No description provided for @recSortLightest.
  ///
  /// In es, this message translates to:
  /// **'Menos calorías primero'**
  String get recSortLightest;

  /// No description provided for @recClearFilters.
  ///
  /// In es, this message translates to:
  /// **'Quitar filtros'**
  String get recClearFilters;

  /// No description provided for @recMore.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get recMore;

  /// No description provided for @recLess.
  ///
  /// In es, this message translates to:
  /// **'Menos'**
  String get recLess;

  /// No description provided for @planBusyAware.
  ///
  /// In es, this message translates to:
  /// **'Organizar según mi calendario'**
  String get planBusyAware;

  /// No description provided for @planBusyAwareHint.
  ///
  /// In es, this message translates to:
  /// **'Los días cargados tocan recetas rápidas o del congelador, se cocina en el día más libre y las tareas sin hora van a un hueco. Se aplica al hacer el plan.'**
  String get planBusyAwareHint;

  /// No description provided for @planBusyDay.
  ///
  /// In es, this message translates to:
  /// **'Día cargado'**
  String get planBusyDay;

  /// No description provided for @nutAlternate.
  ///
  /// In es, this message translates to:
  /// **'Cada dos días'**
  String get nutAlternate;

  /// No description provided for @nutAlternateSub.
  ///
  /// In es, this message translates to:
  /// **'Cocino de más y al día siguiente como las sobras'**
  String get nutAlternateSub;

  /// No description provided for @planHowYouCook.
  ///
  /// In es, this message translates to:
  /// **'Cómo cocinas'**
  String get planHowYouCook;

  /// No description provided for @planModeDaily.
  ///
  /// In es, this message translates to:
  /// **'Cada día'**
  String get planModeDaily;

  /// No description provided for @planModeAlternate.
  ///
  /// In es, this message translates to:
  /// **'Cada 2 días'**
  String get planModeAlternate;

  /// No description provided for @planModeBatch.
  ///
  /// In es, this message translates to:
  /// **'En lote'**
  String get planModeBatch;

  /// No description provided for @planLeftoverMeals.
  ///
  /// In es, this message translates to:
  /// **'Qué se repite al día siguiente'**
  String get planLeftoverMeals;

  /// No description provided for @planLeftover.
  ///
  /// In es, this message translates to:
  /// **'Sobras de ayer'**
  String get planLeftover;

  /// No description provided for @planOldTapersTitle.
  ///
  /// In es, this message translates to:
  /// **'Tápers del plan anterior'**
  String get planOldTapersTitle;

  /// No description provided for @planOldTapersBody.
  ///
  /// In es, this message translates to:
  /// **'En la nevera {count, plural, =1{queda 1 táper} other{quedan {count} tápers}} que el plan nuevo ya no usa: {names}. ¿Los quitas de Mi cocina?'**
  String planOldTapersBody(int count, String names);

  /// No description provided for @planOldTapersKeep.
  ///
  /// In es, this message translates to:
  /// **'Dejarlos'**
  String get planOldTapersKeep;

  /// No description provided for @hhCreateError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear el hogar'**
  String get hhCreateError;

  /// No description provided for @hhJoinTitle.
  ///
  /// In es, this message translates to:
  /// **'Unirme a un hogar'**
  String get hhJoinTitle;

  /// No description provided for @hhInviteCode.
  ///
  /// In es, this message translates to:
  /// **'Código de invitación'**
  String get hhInviteCode;

  /// No description provided for @hhJoin.
  ///
  /// In es, this message translates to:
  /// **'Unirme'**
  String get hhJoin;

  /// No description provided for @hhCodeFormat.
  ///
  /// In es, this message translates to:
  /// **'El código tiene 8 letras y números'**
  String get hhCodeFormat;

  /// No description provided for @hhCodeInvalid.
  ///
  /// In es, this message translates to:
  /// **'Código no válido o caducado'**
  String get hhCodeInvalid;

  /// No description provided for @hhCodeCreateError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear el código'**
  String get hhCodeCreateError;

  /// No description provided for @hhThisMember.
  ///
  /// In es, this message translates to:
  /// **'este miembro'**
  String get hhThisMember;

  /// No description provided for @hhRemoveMemberTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar a {name} del hogar?'**
  String hhRemoveMemberTitle(String name);

  /// No description provided for @hhRemoveMemberBody.
  ///
  /// In es, this message translates to:
  /// **'Dejará de ver la compra, la despensa y el plan.'**
  String get hhRemoveMemberBody;

  /// No description provided for @hhRemoveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo quitar'**
  String get hhRemoveError;

  /// No description provided for @hhAddGuestTitle.
  ///
  /// In es, this message translates to:
  /// **'Añadir persona sin cuenta'**
  String get hhAddGuestTitle;

  /// No description provided for @hhAddGuestBody.
  ///
  /// In es, this message translates to:
  /// **'Para alguien de casa que no usa la app. Podrás asignarle tareas y apuntar las que haga.'**
  String get hhAddGuestBody;

  /// No description provided for @hhAddError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo añadir'**
  String get hhAddError;

  /// No description provided for @hhRemoveGuestTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar a {name}?'**
  String hhRemoveGuestTitle(String name);

  /// No description provided for @hhRemoveGuestBody.
  ///
  /// In es, this message translates to:
  /// **'Se borrarán sus puntos y sus tareas quedarán sin asignar.'**
  String get hhRemoveGuestBody;

  /// No description provided for @hhLeaveTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Salir del hogar?'**
  String get hhLeaveTitle;

  /// No description provided for @hhLeaveBody.
  ///
  /// In es, this message translates to:
  /// **'Dejarás de ver sus datos. Para volver necesitarás un código nuevo.'**
  String get hhLeaveBody;

  /// No description provided for @hhLeave.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get hhLeave;

  /// No description provided for @hhLeaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo salir del hogar'**
  String get hhLeaveError;

  /// No description provided for @hhNameTitle.
  ///
  /// In es, this message translates to:
  /// **'Nombre del hogar'**
  String get hhNameTitle;

  /// No description provided for @hhRenameError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo renombrar'**
  String get hhRenameError;

  /// No description provided for @hhDeleteAccountTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar tu cuenta?'**
  String get hhDeleteAccountTitle;

  /// No description provided for @hhDeleteAccountBody.
  ///
  /// In es, this message translates to:
  /// **'Se borran tu cuenta y tus datos. Si eres la única persona del hogar, también el hogar entero. No se puede deshacer.'**
  String get hhDeleteAccountBody;

  /// No description provided for @hhDeleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get hhDeleteConfirm;

  /// No description provided for @hhDeleteAccountError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo borrar la cuenta'**
  String get hhDeleteAccountError;

  /// No description provided for @hhDeleteAccount.
  ///
  /// In es, this message translates to:
  /// **'Borrar mi cuenta'**
  String get hhDeleteAccount;

  /// No description provided for @hhMyHome.
  ///
  /// In es, this message translates to:
  /// **'Mi hogar'**
  String get hhMyHome;

  /// No description provided for @hhSignOut.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get hhSignOut;

  /// No description provided for @hhNoHome.
  ///
  /// In es, this message translates to:
  /// **'Aún no perteneces a ningún hogar.'**
  String get hhNoHome;

  /// No description provided for @hhCreateHome.
  ///
  /// In es, this message translates to:
  /// **'Crear un hogar nuevo'**
  String get hhCreateHome;

  /// No description provided for @hhJoinExisting.
  ///
  /// In es, this message translates to:
  /// **'Unirme a un hogar existente'**
  String get hhJoinExisting;

  /// No description provided for @hhRename.
  ///
  /// In es, this message translates to:
  /// **'Renombrar hogar'**
  String get hhRename;

  /// No description provided for @hhPeople.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Tu hogar, de momento para ti.} other{Un hogar de {count} personas.}}'**
  String hhPeople(int count);

  /// No description provided for @hhMembers.
  ///
  /// In es, this message translates to:
  /// **'Miembros ({count})'**
  String hhMembers(int count);

  /// No description provided for @hhAdmin.
  ///
  /// In es, this message translates to:
  /// **'Administrador'**
  String get hhAdmin;

  /// No description provided for @hhRemoveFromHome.
  ///
  /// In es, this message translates to:
  /// **'Quitar del hogar'**
  String get hhRemoveFromHome;

  /// No description provided for @hhYou.
  ///
  /// In es, this message translates to:
  /// **'Tú'**
  String get hhYou;

  /// No description provided for @hhNoAccount.
  ///
  /// In es, this message translates to:
  /// **'Sin cuenta'**
  String get hhNoAccount;

  /// No description provided for @hhLeaveHome.
  ///
  /// In es, this message translates to:
  /// **'Salir del hogar'**
  String get hhLeaveHome;

  /// No description provided for @hhSettings.
  ///
  /// In es, this message translates to:
  /// **'Hogar y ajustes'**
  String get hhSettings;

  /// No description provided for @modeTitle.
  ///
  /// In es, this message translates to:
  /// **'Cómo usas PrezHome'**
  String get modeTitle;

  /// No description provided for @modeHint.
  ///
  /// In es, this message translates to:
  /// **'Elige qué quieres ver. Puedes cambiarlo cuando quieras.'**
  String get modeHint;

  /// No description provided for @modeCustomHint.
  ///
  /// In es, this message translates to:
  /// **'Lo has ajustado a tu manera. Elige un modo para volver a uno de estos.'**
  String get modeCustomHint;

  /// No description provided for @modeEssential.
  ///
  /// In es, this message translates to:
  /// **'Esencial'**
  String get modeEssential;

  /// No description provided for @modeEssentialSub.
  ///
  /// In es, this message translates to:
  /// **'Compra, despensa y qué comer'**
  String get modeEssentialSub;

  /// No description provided for @modeKitchen.
  ///
  /// In es, this message translates to:
  /// **'Cocina'**
  String get modeKitchen;

  /// No description provided for @modeKitchenSub.
  ///
  /// In es, this message translates to:
  /// **'Lo esencial, más cocina en lote y calorías'**
  String get modeKitchenSub;

  /// No description provided for @modeComplete.
  ///
  /// In es, this message translates to:
  /// **'Completo'**
  String get modeComplete;

  /// No description provided for @modeCompleteSub.
  ///
  /// In es, this message translates to:
  /// **'Todo: tareas por turnos, puntos y cocina'**
  String get modeCompleteSub;

  /// No description provided for @hhAppearance.
  ///
  /// In es, this message translates to:
  /// **'Apariencia'**
  String get hhAppearance;

  /// No description provided for @hhPhoneAlerts.
  ///
  /// In es, this message translates to:
  /// **'Avisos en el móvil'**
  String get hhPhoneAlerts;

  /// No description provided for @hhYourData.
  ///
  /// In es, this message translates to:
  /// **'Tus datos'**
  String get hhYourData;

  /// No description provided for @hhYourDataSub.
  ///
  /// In es, this message translates to:
  /// **'Gráficas de gasto, compra, cocina y tareas'**
  String get hhYourDataSub;

  /// No description provided for @hhExpenses.
  ///
  /// In es, this message translates to:
  /// **'Gastos y tickets'**
  String get hhExpenses;

  /// No description provided for @hhExpensesSub.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto, tickets escaneados y gasto por mes'**
  String get hhExpensesSub;

  /// No description provided for @hhYourPlan.
  ///
  /// In es, this message translates to:
  /// **'Tu plan'**
  String get hhYourPlan;

  /// No description provided for @hhYourPlanSub.
  ///
  /// In es, this message translates to:
  /// **'Usos que te quedan este mes'**
  String get hhYourPlanSub;

  /// No description provided for @hhNutrition.
  ///
  /// In es, this message translates to:
  /// **'Mi perfil nutricional'**
  String get hhNutrition;

  /// No description provided for @hhNutritionSub.
  ///
  /// In es, this message translates to:
  /// **'Objetivo de calorías, preferencias y asistente'**
  String get hhNutritionSub;

  /// No description provided for @hhInvite.
  ///
  /// In es, this message translates to:
  /// **'Invitar a alguien'**
  String get hhInvite;

  /// No description provided for @hhCreateCode.
  ///
  /// In es, this message translates to:
  /// **'Crear código'**
  String get hhCreateCode;

  /// No description provided for @hhCopy.
  ///
  /// In es, this message translates to:
  /// **'Copiar'**
  String get hhCopy;

  /// No description provided for @hhCodeCopied.
  ///
  /// In es, this message translates to:
  /// **'Código copiado'**
  String get hhCodeCopied;

  /// No description provided for @hhValidUntil.
  ///
  /// In es, this message translates to:
  /// **'Vale hasta el {date}'**
  String hhValidUntil(String date);

  /// No description provided for @hhNewCode.
  ///
  /// In es, this message translates to:
  /// **'Nuevo código'**
  String get hhNewCode;

  /// No description provided for @hhChoose.
  ///
  /// In es, this message translates to:
  /// **'Elegir'**
  String get hhChoose;

  /// No description provided for @hhSupersHint.
  ///
  /// In es, this message translates to:
  /// **'Las recetas se adaptarán a lo que haya en tus súper. Es opcional.'**
  String get hhSupersHint;

  /// No description provided for @hhNoSuper.
  ///
  /// In es, this message translates to:
  /// **'Sin supermercado elegido.'**
  String get hhNoSuper;

  /// No description provided for @hhCountryError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cambiar el país'**
  String get hhCountryError;

  /// No description provided for @hhWhereShop.
  ///
  /// In es, this message translates to:
  /// **'¿Dónde compráis?'**
  String get hhWhereShop;

  /// No description provided for @hhPickMany.
  ///
  /// In es, this message translates to:
  /// **'Puedes elegir varios. Es opcional.'**
  String get hhPickMany;

  /// No description provided for @hhSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar'**
  String get hhSaveError;

  /// No description provided for @themeMode.
  ///
  /// In es, this message translates to:
  /// **'{mode, select, claro{Claro} oscuro{Oscuro} other{Sistema}}'**
  String themeMode(String mode);

  /// No description provided for @bcNotFound.
  ///
  /// In es, this message translates to:
  /// **'No conozco ese código. Búscalo en el súper o escríbelo: la próxima vez lo reconoceré.'**
  String get bcNotFound;

  /// No description provided for @bcTitle.
  ///
  /// In es, this message translates to:
  /// **'Escanear código'**
  String get bcTitle;

  /// No description provided for @bcSearching.
  ///
  /// In es, this message translates to:
  /// **'Buscando el producto…'**
  String get bcSearching;

  /// No description provided for @bcNoPermission.
  ///
  /// In es, this message translates to:
  /// **'Necesito permiso para usar la cámara y poder escanear el código. Puedes concederlo en los ajustes del teléfono.'**
  String get bcNoPermission;

  /// No description provided for @bcCameraError.
  ///
  /// In es, this message translates to:
  /// **'No pude abrir la cámara para escanear. Puedes añadir el producto a mano desde el inventario.'**
  String get bcCameraError;

  /// No description provided for @planFeature.
  ///
  /// In es, this message translates to:
  /// **'{id, select, scan_ticket{Escanear tickets} recipes{Ideas y recetas} meal_photo{Fotos del plato, la nevera y el botiquín} other{Recetas desde un enlace}}'**
  String planFeature(String id);

  /// No description provided for @puPlanName.
  ///
  /// In es, this message translates to:
  /// **'{plan, select, pro{Plan Pro} other{Plan gratis}}'**
  String puPlanName(String plan);

  /// No description provided for @puExplain.
  ///
  /// In es, this message translates to:
  /// **'La despensa, la compra, las tareas y el plan no tienen límite. Esto es lo que te queda este mes; se renueva el día 1. Si algo falla, no cuenta.'**
  String get puExplain;

  /// No description provided for @puGoPro.
  ///
  /// In es, this message translates to:
  /// **'Pasar a Pro'**
  String get puGoPro;

  /// No description provided for @puLeft.
  ///
  /// In es, this message translates to:
  /// **'Te quedan {left} de {limit}'**
  String puLeft(int left, int limit);

  /// No description provided for @psTitle.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas de la compra'**
  String get psTitle;

  /// No description provided for @psMostBought.
  ///
  /// In es, this message translates to:
  /// **'Lo que más compras'**
  String get psMostBought;

  /// No description provided for @psMostSpent.
  ///
  /// In es, this message translates to:
  /// **'En lo que más gastas'**
  String get psMostSpent;

  /// No description provided for @psPriciest.
  ///
  /// In es, this message translates to:
  /// **'Los más caros (por unidad)'**
  String get psPriciest;

  /// No description provided for @psHistory.
  ///
  /// In es, this message translates to:
  /// **'Tu historial de compra'**
  String get psHistory;

  /// No description provided for @psTotal.
  ///
  /// In es, this message translates to:
  /// **'Gasto total registrado: {amount}'**
  String psTotal(String amount);

  /// No description provided for @psNoPrices.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay suficientes datos de precios.'**
  String get psNoPrices;

  /// No description provided for @psEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay estadísticas'**
  String get psEmptyTitle;

  /// No description provided for @psEmptyBody.
  ///
  /// In es, this message translates to:
  /// **'Escanea tickets de la compra y aquí verás lo que más compras, en qué gastas más y los productos más caros.'**
  String get psEmptyBody;

  /// No description provided for @meals.
  ///
  /// In es, this message translates to:
  /// **'Comidas'**
  String get meals;

  /// No description provided for @mcNoHome.
  ///
  /// In es, this message translates to:
  /// **'No perteneces a ningún hogar.'**
  String get mcNoHome;

  /// No description provided for @mcPrep.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, compra{Compra} cocina{Cocinar} other{Sacar}}'**
  String mcPrep(String kind);

  /// No description provided for @mcPlanIt.
  ///
  /// In es, this message translates to:
  /// **'Planificar'**
  String get mcPlanIt;

  /// No description provided for @mcSeeInPlan.
  ///
  /// In es, this message translates to:
  /// **'Ver en el plan'**
  String get mcSeeInPlan;

  /// No description provided for @mcNothing.
  ///
  /// In es, this message translates to:
  /// **'Nada planificado este día.'**
  String get mcNothing;

  /// No description provided for @tasks.
  ///
  /// In es, this message translates to:
  /// **'Tareas'**
  String get tasks;

  /// No description provided for @proPeriod.
  ///
  /// In es, this message translates to:
  /// **'{type, select, annual{Al año} sixMonth{Cada 6 meses} threeMonth{Cada 3 meses} twoMonth{Cada 2 meses} monthly{Al mes} weekly{A la semana} lifetime{Para siempre} other{Pro}}'**
  String proPeriod(String type);

  /// No description provided for @proAlready.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes Pro'**
  String get proAlready;

  /// No description provided for @proMoreUses.
  ///
  /// In es, this message translates to:
  /// **'Más usos cada mes'**
  String get proMoreUses;

  /// No description provided for @proRestSame.
  ///
  /// In es, this message translates to:
  /// **'Lo demás sigue igual: sin límite y para todo el hogar.'**
  String get proRestSame;

  /// No description provided for @proFree.
  ///
  /// In es, this message translates to:
  /// **'Gratis'**
  String get proFree;

  /// No description provided for @proSoon.
  ///
  /// In es, this message translates to:
  /// **'Pro estará disponible muy pronto.'**
  String get proSoon;

  /// No description provided for @proNothingToRestore.
  ///
  /// In es, this message translates to:
  /// **'No hay compras que restaurar.'**
  String get proNothingToRestore;

  /// No description provided for @proRestore.
  ///
  /// In es, this message translates to:
  /// **'Restaurar compras'**
  String get proRestore;

  /// No description provided for @proRenews.
  ///
  /// In es, this message translates to:
  /// **'Se renueva solo. Puedes cancelar cuando quieras desde la tienda.'**
  String get proRenews;

  /// No description provided for @proTerms.
  ///
  /// In es, this message translates to:
  /// **'Condiciones'**
  String get proTerms;

  /// No description provided for @proPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Privacidad'**
  String get proPrivacy;

  /// No description provided for @aiSaveError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar'**
  String get aiSaveError;

  /// No description provided for @aiStoreProduct.
  ///
  /// In es, this message translates to:
  /// **'Producto del súper'**
  String get aiStoreProduct;

  /// No description provided for @aiRemoveProduct.
  ///
  /// In es, this message translates to:
  /// **'Quitar producto'**
  String get aiRemoveProduct;

  /// No description provided for @aiEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar producto'**
  String get aiEditTitle;

  /// No description provided for @aiAddTitle.
  ///
  /// In es, this message translates to:
  /// **'Añadir al inventario'**
  String get aiAddTitle;

  /// No description provided for @aiChangePhoto.
  ///
  /// In es, this message translates to:
  /// **'Cambiar foto'**
  String get aiChangePhoto;

  /// No description provided for @aiProductType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de producto'**
  String get aiProductType;

  /// No description provided for @aiWhatIsIt.
  ///
  /// In es, this message translates to:
  /// **'¿Qué es?'**
  String get aiWhatIsIt;

  /// No description provided for @aiDishKind.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, ingredient{Ingrediente para cocinar} base{Base ya preparada} other{Plato listo para comer}}'**
  String aiDishKind(String kind);

  /// No description provided for @aiSearchStore.
  ///
  /// In es, this message translates to:
  /// **'Buscar en el súper'**
  String get aiSearchStore;

  /// No description provided for @aiSearchStoreLong.
  ///
  /// In es, this message translates to:
  /// **'Buscar el producto del súper con foto'**
  String get aiSearchStoreLong;

  /// No description provided for @aiQuickAdd.
  ///
  /// In es, this message translates to:
  /// **'Añade los de siempre con un toque'**
  String get aiQuickAdd;

  /// No description provided for @aiLocation.
  ///
  /// In es, this message translates to:
  /// **'Ubicación'**
  String get aiLocation;

  /// No description provided for @aiCategory.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get aiCategory;

  /// No description provided for @aiQuantity.
  ///
  /// In es, this message translates to:
  /// **'Cantidad'**
  String get aiQuantity;

  /// No description provided for @aiUnit.
  ///
  /// In es, this message translates to:
  /// **'Unidad'**
  String get aiUnit;

  /// No description provided for @aiServings.
  ///
  /// In es, this message translates to:
  /// **'Raciones que representa (opcional)'**
  String get aiServings;

  /// No description provided for @aiFrozenDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha de congelación'**
  String get aiFrozenDate;

  /// No description provided for @aiFrozenOn.
  ///
  /// In es, this message translates to:
  /// **'Congelado el (opcional)'**
  String get aiFrozenOn;

  /// No description provided for @aiWillEstimate.
  ///
  /// In es, this message translates to:
  /// **'Calcularemos cuánto aguanta en el congelador.'**
  String get aiWillEstimate;

  /// No description provided for @aiBestBefore.
  ///
  /// In es, this message translates to:
  /// **'Mejor consumir antes del {date} (aprox.).'**
  String aiBestBefore(String date);

  /// No description provided for @aiExpiryDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha de caducidad'**
  String get aiExpiryDate;

  /// No description provided for @aiExpires.
  ///
  /// In es, this message translates to:
  /// **'Caduca el'**
  String get aiExpires;

  /// No description provided for @aiExpiresApprox.
  ///
  /// In es, this message translates to:
  /// **'Caduca el (aprox.)'**
  String get aiExpiresApprox;

  /// No description provided for @aiNotToList.
  ///
  /// In es, this message translates to:
  /// **'No añadir a la compra'**
  String get aiNotToList;

  /// No description provided for @aiStaplesSub.
  ///
  /// In es, this message translates to:
  /// **'Básicos que siempre tienes'**
  String get aiStaplesSub;

  /// No description provided for @aiSaveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get aiSaveChanges;

  /// No description provided for @aiSaveNew.
  ///
  /// In es, this message translates to:
  /// **'Guardar en el inventario'**
  String get aiSaveNew;

  /// No description provided for @kzMyKitchen.
  ///
  /// In es, this message translates to:
  /// **'Mi cocina'**
  String get kzMyKitchen;

  /// No description provided for @kzSoonCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 caduca pronto} other{{count} caducan pronto}}'**
  String kzSoonCount(int count);

  /// No description provided for @kzExpiredCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 caducado} other{{count} caducados}}'**
  String kzExpiredCount(int count);

  /// No description provided for @kzEmpty.
  ///
  /// In es, this message translates to:
  /// **'Vacía'**
  String get kzEmpty;

  /// No description provided for @kzAllGood.
  ///
  /// In es, this message translates to:
  /// **'Al día'**
  String get kzAllGood;

  /// No description provided for @phStore.
  ///
  /// In es, this message translates to:
  /// **'Elegir producto del súper'**
  String get phStore;

  /// No description provided for @phCamera.
  ///
  /// In es, this message translates to:
  /// **'Hacer una foto'**
  String get phCamera;

  /// No description provided for @phGallery.
  ///
  /// In es, this message translates to:
  /// **'Elegir de la galería'**
  String get phGallery;

  /// No description provided for @phError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cambiar la foto'**
  String get phError;

  /// No description provided for @psStoreTitle.
  ///
  /// In es, this message translates to:
  /// **'Productos del súper'**
  String get psStoreTitle;

  /// No description provided for @psStoreTitleOf.
  ///
  /// In es, this message translates to:
  /// **'Productos de {store}'**
  String psStoreTitleOf(String store);

  /// No description provided for @psHint.
  ///
  /// In es, this message translates to:
  /// **'Leche, yogur griego, detergente…'**
  String get psHint;

  /// No description provided for @psTypeHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe un producto y pulsa buscar.'**
  String get psTypeHint;

  /// No description provided for @psThrottled.
  ///
  /// In es, this message translates to:
  /// **'Demasiadas búsquedas seguidas. Prueba en un minuto.'**
  String get psThrottled;

  /// No description provided for @psOffline.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión a internet. Puedes añadirlo igualmente.'**
  String get psOffline;

  /// No description provided for @psDown.
  ///
  /// In es, this message translates to:
  /// **'El buscador de productos no responde ahora. Prueba en un rato o añádelo igualmente.'**
  String get psDown;

  /// No description provided for @psNotInStore.
  ///
  /// In es, this message translates to:
  /// **'No está en el súper. Puedes añadirlo igualmente.'**
  String get psNotInStore;

  /// No description provided for @psNoResultsIn.
  ///
  /// In es, this message translates to:
  /// **'Sin resultados en {store}. Estos son de otros súper.'**
  String psNoResultsIn(String store);

  /// No description provided for @psNotYet.
  ///
  /// In es, this message translates to:
  /// **'Aún no tenemos los productos de {store}. Estos son de otros súper.'**
  String psNotYet(String store);

  /// No description provided for @psOffData.
  ///
  /// In es, this message translates to:
  /// **'Datos de Open Food Facts.'**
  String get psOffData;

  /// No description provided for @psMemberPrice.
  ///
  /// In es, this message translates to:
  /// **'{price} con Lidl Plus'**
  String psMemberPrice(String price);

  /// No description provided for @psPriceFrom.
  ///
  /// In es, this message translates to:
  /// **'desde el {date}'**
  String psPriceFrom(String date);

  /// No description provided for @psAddAsIs.
  ///
  /// In es, this message translates to:
  /// **'Añadir \"{q}\" sin elegir producto'**
  String psAddAsIs(String q);

  /// No description provided for @offlineExplain.
  ///
  /// In es, this message translates to:
  /// **'La compra y la despensa siguen funcionando; se enviará al volver.'**
  String get offlineExplain;

  /// No description provided for @offlineNow.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión ahora mismo'**
  String get offlineNow;

  /// No description provided for @streakMilestone.
  ///
  /// In es, this message translates to:
  /// **'¡{days} días seguidos!'**
  String streakMilestone(int days);

  /// No description provided for @streakMilestoneSub.
  ///
  /// In es, this message translates to:
  /// **'Hito conseguido. Siguiente: {next} días.'**
  String streakMilestoneSub(int next);

  /// No description provided for @streakDoneSub.
  ///
  /// In es, this message translates to:
  /// **'Hoy ya cuenta. Próximo hito: {next} días.'**
  String streakDoneSub(int next);

  /// No description provided for @streakKeepSub.
  ///
  /// In es, this message translates to:
  /// **'Tacha una tarea o apunta una comida para seguir.'**
  String get streakKeepSub;

  /// No description provided for @streakStart.
  ///
  /// In es, this message translates to:
  /// **'Empieza tu racha'**
  String get streakStart;

  /// No description provided for @streakStartSub.
  ///
  /// In es, this message translates to:
  /// **'Tacha una tarea o apunta una comida hoy.'**
  String get streakStartSub;

  /// No description provided for @streakDays.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =1{1 día seguido} other{{days} días seguidos}}'**
  String streakDays(int days);

  /// No description provided for @syncSaved.
  ///
  /// In es, this message translates to:
  /// **'Guardado. Se sincronizará al volver la conexión.'**
  String get syncSaved;

  /// No description provided for @fzTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Guardas raciones en el congelador?'**
  String get fzTitle;

  /// No description provided for @fzSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar en el congelador'**
  String get fzSave;

  /// No description provided for @notNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get notNow;

  /// No description provided for @fastIn.
  ///
  /// In es, this message translates to:
  /// **'En ayuno'**
  String get fastIn;

  /// No description provided for @fastCanEat.
  ///
  /// In es, this message translates to:
  /// **'Puedes comer'**
  String get fastCanEat;

  /// No description provided for @fastLeft.
  ///
  /// In es, this message translates to:
  /// **'Quedan {left} · Comes a las {time}'**
  String fastLeft(String left, String time);

  /// No description provided for @fastUntil.
  ///
  /// In es, this message translates to:
  /// **'Hasta las {time}'**
  String fastUntil(String time);

  /// No description provided for @shWeekReady.
  ///
  /// In es, this message translates to:
  /// **'Tu semana está lista: comidas, cenas y lista de la compra'**
  String get shWeekReady;

  /// No description provided for @comingSoon.
  ///
  /// In es, this message translates to:
  /// **'Próximamente'**
  String get comingSoon;

  /// No description provided for @psSummary.
  ///
  /// In es, this message translates to:
  /// **'{distinct} productos distintos · {lines} compras'**
  String psSummary(int distinct, int lines);

  /// No description provided for @errNoConnection.
  ///
  /// In es, this message translates to:
  /// **'Parece que no hay conexión. Inténtalo de nuevo en un momento.'**
  String get errNoConnection;

  /// No description provided for @errBadLogin.
  ///
  /// In es, this message translates to:
  /// **'El correo o la contraseña no son correctos.'**
  String get errBadLogin;

  /// No description provided for @errConfirmEmail.
  ///
  /// In es, this message translates to:
  /// **'Confirma tu correo (revisa tu bandeja de entrada) y vuelve a intentarlo.'**
  String get errConfirmEmail;

  /// No description provided for @errSession.
  ///
  /// In es, this message translates to:
  /// **'Tu sesión ha caducado. Vuelve a iniciar sesión.'**
  String get errSession;

  /// No description provided for @errPermission.
  ///
  /// In es, this message translates to:
  /// **'No tienes permiso para hacer esto en este hogar.'**
  String get errPermission;

  /// No description provided for @errRateLimit.
  ///
  /// In es, this message translates to:
  /// **'Demasiadas peticiones seguidas. Prueba en un rato.'**
  String get errRateLimit;

  /// No description provided for @errExists.
  ///
  /// In es, this message translates to:
  /// **'Eso ya existe.'**
  String get errExists;

  /// No description provided for @errUpload.
  ///
  /// In es, this message translates to:
  /// **'No se pudo subir la imagen. Prueba con otra más pequeña.'**
  String get errUpload;

  /// No description provided for @errGeneric.
  ///
  /// In es, this message translates to:
  /// **'Algo ha fallado. Inténtalo de nuevo.'**
  String get errGeneric;

  /// No description provided for @errBadQuantity.
  ///
  /// In es, this message translates to:
  /// **'Introduce una cantidad válida.'**
  String get errBadQuantity;

  /// No description provided for @errRecipeComplete.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la receta'**
  String get errRecipeComplete;

  /// No description provided for @errRecipeImport.
  ///
  /// In es, this message translates to:
  /// **'No pude importar la receta de ese enlace'**
  String get errRecipeImport;

  /// No description provided for @someone.
  ///
  /// In es, this message translates to:
  /// **'Alguien'**
  String get someone;

  /// No description provided for @reward.
  ///
  /// In es, this message translates to:
  /// **'Recompensa'**
  String get reward;

  /// No description provided for @remKind.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, tasks{Tareas con hora} notes{Apuntes con aviso} kitchen{Congelador y cocina} expiry{Productos que caducan} house{Mascotas, facturas y más} meds{Tomas de medicinas} other{Semana de la casa}}'**
  String remKind(String kind);

  /// No description provided for @remTaskOne.
  ///
  /// In es, this message translates to:
  /// **'Toca: {title}'**
  String remTaskOne(String title);

  /// No description provided for @remTaskMany.
  ///
  /// In es, this message translates to:
  /// **'Tocan {count} tareas'**
  String remTaskMany(int count);

  /// No description provided for @remTaskOneBody.
  ///
  /// In es, this message translates to:
  /// **'Cuando la acabes, táchala para sumar puntos.'**
  String get remTaskOneBody;

  /// No description provided for @remTaskManyBody.
  ///
  /// In es, this message translates to:
  /// **'{list}. Táchalas al acabar para sumar puntos.'**
  String remTaskManyBody(String list);

  /// No description provided for @remExpiryOne.
  ///
  /// In es, this message translates to:
  /// **'Mañana caduca: {name}'**
  String remExpiryOne(String name);

  /// No description provided for @remExpiryMany.
  ///
  /// In es, this message translates to:
  /// **'Mañana caducan {count} productos'**
  String remExpiryMany(int count);

  /// No description provided for @remExpiryBody.
  ///
  /// In es, this message translates to:
  /// **'Cocina hoy con ello o congela lo que no vayas a usar.'**
  String get remExpiryBody;

  /// No description provided for @remStreakMilestone.
  ///
  /// In es, this message translates to:
  /// **'Hoy llegas a {days} días'**
  String remStreakMilestone(int days);

  /// No description provided for @remStreakMilestoneBody.
  ///
  /// In es, this message translates to:
  /// **'Tacha una tarea o apunta una comida y lo celebras.'**
  String get remStreakMilestoneBody;

  /// No description provided for @remStreakDays.
  ///
  /// In es, this message translates to:
  /// **'Llevas {days} días con la casa al día'**
  String remStreakDays(int days);

  /// No description provided for @remStreakDaysBody.
  ///
  /// In es, this message translates to:
  /// **'Tacha una tarea o apunta una comida para no perder la racha.'**
  String get remStreakDaysBody;

  /// No description provided for @remHowIsHome.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo va la casa hoy?'**
  String get remHowIsHome;

  /// No description provided for @remHowIsHomeBody.
  ///
  /// In es, this message translates to:
  /// **'Un gesto basta para sumar un día más a tu racha.'**
  String get remHowIsHomeBody;

  /// No description provided for @remStreakAlive.
  ///
  /// In es, this message translates to:
  /// **'Tu racha sigue viva'**
  String get remStreakAlive;

  /// No description provided for @remStreakAliveBody.
  ///
  /// In es, this message translates to:
  /// **'Apunta lo que has comido o tacha una tarea antes de dormir.'**
  String get remStreakAliveBody;

  /// No description provided for @listAnd.
  ///
  /// In es, this message translates to:
  /// **'{head} y {last}'**
  String listAnd(String head, String last);

  /// No description provided for @listMore.
  ///
  /// In es, this message translates to:
  /// **'{items} y {count} más'**
  String listMore(String items, int count);

  /// No description provided for @planMovedLater.
  ///
  /// In es, this message translates to:
  /// **'Lo dejo para otro momento'**
  String get planMovedLater;

  /// No description provided for @planTheDish.
  ///
  /// In es, this message translates to:
  /// **'el plato'**
  String get planTheDish;

  /// No description provided for @planMovedTo.
  ///
  /// In es, this message translates to:
  /// **'Movido {recipe} al {day}'**
  String planMovedTo(String recipe, String day);

  /// No description provided for @weekday.
  ///
  /// In es, this message translates to:
  /// **'{day, select, 1{lunes} 2{martes} 3{miércoles} 4{jueves} 5{viernes} 6{sábado} other{domingo}}'**
  String weekday(String day);

  /// No description provided for @weekdayShortName.
  ///
  /// In es, this message translates to:
  /// **'{day, select, 1{lun} 2{mar} 3{mié} 4{jue} 5{vie} 6{sáb} other{dom}}'**
  String weekdayShortName(String day);

  /// No description provided for @prepShopTitle.
  ///
  /// In es, this message translates to:
  /// **'Hacer la compra'**
  String get prepShopTitle;

  /// No description provided for @prepShopLine.
  ///
  /// In es, this message translates to:
  /// **'Para cocinar en tanda el {day}'**
  String prepShopLine(String day);

  /// No description provided for @prepCookTitle.
  ///
  /// In es, this message translates to:
  /// **'Cocinar en tanda'**
  String get prepCookTitle;

  /// No description provided for @prepAutoTapers.
  ///
  /// In es, this message translates to:
  /// **'Los tápers se apuntan solos en Mi cocina'**
  String get prepAutoTapers;

  /// No description provided for @prepThawTitle.
  ///
  /// In es, this message translates to:
  /// **'Del congelador a la nevera'**
  String get prepThawTitle;

  /// No description provided for @prepThawLine.
  ///
  /// In es, this message translates to:
  /// **'{recipe}: {count, plural, =1{1 táper} other{{count} tápers}} para el {day}'**
  String prepThawLine(String recipe, int count, String day);

  /// No description provided for @taperFresh.
  ///
  /// In es, this message translates to:
  /// **'recién hecho'**
  String get taperFresh;

  /// No description provided for @taperFridge.
  ///
  /// In es, this message translates to:
  /// **'nevera para el {days}'**
  String taperFridge(String days);

  /// No description provided for @taperFreezer.
  ///
  /// In es, this message translates to:
  /// **'congelador para el {days}'**
  String taperFreezer(String days);

  /// No description provided for @stepPrepare.
  ///
  /// In es, this message translates to:
  /// **'Preparar {recipe}'**
  String stepPrepare(String recipe);

  /// No description provided for @stepUseAppliance.
  ///
  /// In es, this message translates to:
  /// **'{appliance, select, oven{Enciende el horno} stovetop{Enciende los fogones} pot{Enciende la olla} airfryer{Enciende la freidora de aire} microwave{Enciende el microondas} blender{Enciende la batidora} other{Usa {appliance}}} para {recipes}'**
  String stepUseAppliance(String appliance, String recipes);

  /// No description provided for @comidasTab.
  ///
  /// In es, this message translates to:
  /// **'{tab, select, plan{Plan} recipes{Recetas} other{Diario}}'**
  String comidasTab(String tab);

  /// No description provided for @bannerExpiring.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Caduca pronto} other{Caducan pronto}}'**
  String bannerExpiring(int count);

  /// No description provided for @bannerIdeas.
  ///
  /// In es, this message translates to:
  /// **'Ideas'**
  String get bannerIdeas;

  /// No description provided for @bannerHide.
  ///
  /// In es, this message translates to:
  /// **'Ocultar hasta mañana'**
  String get bannerHide;

  /// No description provided for @loading.
  ///
  /// In es, this message translates to:
  /// **'Cargando'**
  String get loading;

  /// No description provided for @mascot.
  ///
  /// In es, this message translates to:
  /// **'Mascota'**
  String get mascot;

  /// No description provided for @voiceStep.
  ///
  /// In es, this message translates to:
  /// **'Paso {n}.'**
  String voiceStep(int n);

  /// No description provided for @voiceTime.
  ///
  /// In es, this message translates to:
  /// **'Tiempo. {what}.'**
  String voiceTime(String what);

  /// No description provided for @voiceLastStep.
  ///
  /// In es, this message translates to:
  /// **'Es el último paso.'**
  String get voiceLastStep;

  /// No description provided for @voiceNoTime.
  ///
  /// In es, this message translates to:
  /// **'Este paso no tiene tiempo.'**
  String get voiceNoTime;

  /// No description provided for @voiceTimer.
  ///
  /// In es, this message translates to:
  /// **'Temporizador de {minutes} minutos.'**
  String voiceTimer(int minutes);

  /// No description provided for @voiceNoTimers.
  ///
  /// In es, this message translates to:
  /// **'No hay temporizadores.'**
  String get voiceNoTimers;

  /// No description provided for @voiceStopped.
  ///
  /// In es, this message translates to:
  /// **'Parado.'**
  String get voiceStopped;

  /// No description provided for @voiceNoIngredients.
  ///
  /// In es, this message translates to:
  /// **'No hay lista de ingredientes.'**
  String get voiceNoIngredients;

  /// No description provided for @unitOne.
  ///
  /// In es, this message translates to:
  /// **'{unit, select, unidad{unidad} diente{diente} loncha{loncha} lata{lata} bote{bote} bolsa{bolsa} comida{comida} cucharada{cucharada} cucharadita{cucharadita} pizca{pizca} other{{unit}}}'**
  String unitOne(String unit);

  /// No description provided for @unitMany.
  ///
  /// In es, this message translates to:
  /// **'{unit, select, unidad{unidades} diente{dientes} loncha{lonchas} lata{latas} bote{botes} bolsa{bolsas} comida{comidas} cucharada{cucharadas} cucharadita{cucharaditas} pizca{pizcas} other{{unit}}}'**
  String unitMany(String unit);

  /// No description provided for @unitShort.
  ///
  /// In es, this message translates to:
  /// **'{unit, select, unidad{ud} cucharada{cda} cucharadita{cdta} other{{unit}}}'**
  String unitShort(String unit);

  /// No description provided for @unitToTaste.
  ///
  /// In es, this message translates to:
  /// **'{unit, select, a_ojo{a ojo} other{al gusto}}'**
  String unitToTaste(String unit);

  /// No description provided for @aiItemType.
  ///
  /// In es, this message translates to:
  /// **'{type, select, hogar{Hogar/Limpieza} other{Comida}}'**
  String aiItemType(String type);

  /// No description provided for @aiKindShort.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, prep{Preparado} dish{Plato listo} other{Ingrediente}}'**
  String aiKindShort(String kind);

  /// No description provided for @settingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get settingsTitle;

  /// No description provided for @hhSettingsSub.
  ///
  /// In es, this message translates to:
  /// **'Modo de uso, apariencia, avisos y país'**
  String get hhSettingsSub;

  /// No description provided for @hhCustomizeHomeSub.
  ///
  /// In es, this message translates to:
  /// **'Tarjetas y atajos que ves en Hoy'**
  String get hhCustomizeHomeSub;

  /// No description provided for @tskWeekShare.
  ///
  /// In es, this message translates to:
  /// **'Reparto de la semana'**
  String get tskWeekShare;

  /// No description provided for @tskWeekShareEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún nadie ha hecho tareas esta semana.'**
  String get tskWeekShareEmpty;

  /// No description provided for @tskYourTurn.
  ///
  /// In es, this message translates to:
  /// **'Te toca a ti'**
  String get tskYourTurn;

  /// No description provided for @tskYouShort.
  ///
  /// In es, this message translates to:
  /// **'Tú'**
  String get tskYouShort;

  /// No description provided for @shopInStore.
  ///
  /// In es, this message translates to:
  /// **'Modo tienda'**
  String get shopInStore;

  /// No description provided for @shopInStoreAt.
  ///
  /// In es, this message translates to:
  /// **'Estás en {store}'**
  String shopInStoreAt(String store);

  /// No description provided for @planCookNow.
  ///
  /// In es, this message translates to:
  /// **'Toca cocinar'**
  String get planCookNow;

  /// No description provided for @planEaten.
  ///
  /// In es, this message translates to:
  /// **'Comido'**
  String get planEaten;

  /// No description provided for @rdToShopping.
  ///
  /// In es, this message translates to:
  /// **'A la compra'**
  String get rdToShopping;

  /// No description provided for @rdInList.
  ///
  /// In es, this message translates to:
  /// **'En la lista'**
  String get rdInList;

  /// No description provided for @shopCompare.
  ///
  /// In es, this message translates to:
  /// **'Comparar súpers'**
  String get shopCompare;

  /// No description provided for @shopCompareTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Dónde sale más barata?'**
  String get shopCompareTitle;

  /// No description provided for @shopCompareCheapest.
  ///
  /// In es, this message translates to:
  /// **'Lo más barato'**
  String get shopCompareCheapest;

  /// No description provided for @shopCompareFound.
  ///
  /// In es, this message translates to:
  /// **'{found} de {total} productos'**
  String shopCompareFound(int found, int total);

  /// No description provided for @shopCompareCommon.
  ///
  /// In es, this message translates to:
  /// **'Comparado con los {count} productos que hay en todos'**
  String shopCompareCommon(int count);

  /// No description provided for @shopComparePartial.
  ///
  /// In es, this message translates to:
  /// **'Con pocos productos'**
  String get shopComparePartial;

  /// No description provided for @shopComparePartialWhy.
  ///
  /// In es, this message translates to:
  /// **'Su web casi no publica precios. Escanea un ticket de allí y saldrán los tuyos.'**
  String get shopComparePartialWhy;

  /// No description provided for @shopCompareFromTickets.
  ///
  /// In es, this message translates to:
  /// **'Precio de tickets'**
  String get shopCompareFromTickets;

  /// No description provided for @shopCompareSetMain.
  ///
  /// In es, this message translates to:
  /// **'Comprar aquí'**
  String get shopCompareSetMain;

  /// No description provided for @shopCompareIsMain.
  ///
  /// In es, this message translates to:
  /// **'Tu súper'**
  String get shopCompareIsMain;

  /// No description provided for @shopCompareNote.
  ///
  /// In es, this message translates to:
  /// **'Precios de la web de cada súper (se actualizan cada lunes) y de tickets escaneados. En tienda pueden cambiar.'**
  String get shopCompareNote;

  /// No description provided for @shopCompareEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hemos encontrado tus productos en ningún súper.'**
  String get shopCompareEmpty;

  /// No description provided for @shopCompareError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido comparar.'**
  String get shopCompareError;

  /// No description provided for @shopCompareRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get shopCompareRetry;

  /// No description provided for @shopCompareMissing.
  ///
  /// In es, this message translates to:
  /// **'Sin encontrar: {names}'**
  String shopCompareMissing(String names);

  /// No description provided for @shopCompareOneStore.
  ///
  /// In es, this message translates to:
  /// **'1 súper'**
  String get shopCompareOneStore;

  /// No description provided for @shopCompareTwoStores.
  ///
  /// In es, this message translates to:
  /// **'Repartir en 2'**
  String get shopCompareTwoStores;

  /// No description provided for @shopCompareSplitSave.
  ///
  /// In es, this message translates to:
  /// **'Ahorras ≈ {amount}'**
  String shopCompareSplitSave(String amount);

  /// No description provided for @shopCompareSplitSame.
  ///
  /// In es, this message translates to:
  /// **'Mismo precio repartiendo o en 1 súper'**
  String get shopCompareSplitSame;

  /// No description provided for @shopCompareSplitCombined.
  ///
  /// In es, this message translates to:
  /// **'Total entre los 2: ≈ {total}'**
  String shopCompareSplitCombined(String total);

  /// No description provided for @shopCompareSplitOnlyHere.
  ///
  /// In es, this message translates to:
  /// **'Solo aquí'**
  String get shopCompareSplitOnlyHere;

  /// No description provided for @shopCompareMissingOne.
  ///
  /// In es, this message translates to:
  /// **'falta {name}'**
  String shopCompareMissingOne(String name);

  /// No description provided for @shopCompareMissingMany.
  ///
  /// In es, this message translates to:
  /// **'faltan {count}'**
  String shopCompareMissingMany(int count);

  /// No description provided for @shopCompareNotHere.
  ///
  /// In es, this message translates to:
  /// **'Sin datos'**
  String get shopCompareNotHere;

  /// No description provided for @shopCompareNotCounted.
  ///
  /// In es, this message translates to:
  /// **'fuera del total'**
  String get shopCompareNotCounted;

  /// No description provided for @shopCompareSplitMissing.
  ///
  /// In es, this message translates to:
  /// **'Se quedan en esta lista: {names}'**
  String shopCompareSplitMissing(String names);

  /// No description provided for @shopCompareSplitBtn.
  ///
  /// In es, this message translates to:
  /// **'Separar en 2 listas'**
  String get shopCompareSplitBtn;

  /// No description provided for @shopCompareSplitDone.
  ///
  /// In es, this message translates to:
  /// **'Lista separada: {storeA} ({countA}) y {storeB} ({countB})'**
  String shopCompareSplitDone(
    String storeA,
    int countA,
    String storeB,
    int countB,
  );

  /// No description provided for @shopCompareScopeNearby.
  ///
  /// In es, this message translates to:
  /// **'Cerca de ti'**
  String get shopCompareScopeNearby;

  /// No description provided for @shopCompareScopeMine.
  ///
  /// In es, this message translates to:
  /// **'Tus súpers'**
  String get shopCompareScopeMine;

  /// No description provided for @shopCompareScopeAll.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get shopCompareScopeAll;

  /// No description provided for @shopCompareLocating.
  ///
  /// In es, this message translates to:
  /// **'Buscando súpers en tu zona…'**
  String get shopCompareLocating;

  /// No description provided for @shopCompareNearbyCount.
  ///
  /// In es, this message translates to:
  /// **'{count} súpers en la zona'**
  String shopCompareNearbyCount(int count);

  /// No description provided for @shopCompareChangePlace.
  ///
  /// In es, this message translates to:
  /// **'Cambiar zona'**
  String get shopCompareChangePlace;

  /// No description provided for @shopCompareUseGps.
  ///
  /// In es, this message translates to:
  /// **'Usar mi ubicación'**
  String get shopCompareUseGps;

  /// No description provided for @shopComparePlaceHint.
  ///
  /// In es, this message translates to:
  /// **'Ciudad o código postal (ej. Barcelona)'**
  String get shopComparePlaceHint;

  /// No description provided for @shopCompareSearch.
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get shopCompareSearch;

  /// No description provided for @shopCompareLocationDenied.
  ///
  /// In es, this message translates to:
  /// **'Sin acceso a tu ubicación. Escribe una ciudad o código postal:'**
  String get shopCompareLocationDenied;

  /// No description provided for @shopComparePlaceNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos esa zona. Prueba con otra ciudad o código postal.'**
  String get shopComparePlaceNotFound;

  /// No description provided for @shopCompareNearbyNoCatalog.
  ///
  /// In es, this message translates to:
  /// **'También cerca (sin catálogo online): {names}. Escanea un ticket suyo para incluir sus precios.'**
  String shopCompareNearbyNoCatalog(String names);

  /// No description provided for @shopCompareNearbyEmpty.
  ///
  /// In es, this message translates to:
  /// **'En {place} aún no tenemos catálogo con precios para comparar esta lista.'**
  String shopCompareNearbyEmpty(String place);

  /// No description provided for @shopCompareShowAll.
  ///
  /// In es, this message translates to:
  /// **'Ver todos los súpers'**
  String get shopCompareShowAll;

  /// No description provided for @hhDetectNearby.
  ///
  /// In es, this message translates to:
  /// **'Detectar por mi zona'**
  String get hhDetectNearby;

  /// No description provided for @hhDetectedIn.
  ///
  /// In es, this message translates to:
  /// **'Encontrados en {place}'**
  String hhDetectedIn(String place);

  /// No description provided for @tskCatchUp.
  ///
  /// In es, this message translates to:
  /// **'Ponerme al día'**
  String get tskCatchUp;

  /// No description provided for @tskCatchUpExplain.
  ///
  /// In es, this message translates to:
  /// **'Las tareas que se repiten saltan a su próxima vez y las puntuales pasan a hoy. No se marcan como hechas ni suman puntos.'**
  String get tskCatchUpExplain;

  /// No description provided for @tskCaughtUp.
  ///
  /// In es, this message translates to:
  /// **'Listo, estás al día'**
  String get tskCaughtUp;

  /// No description provided for @captureTitle.
  ///
  /// In es, this message translates to:
  /// **'Apuntar'**
  String get captureTitle;

  /// No description provided for @captureToShopping.
  ///
  /// In es, this message translates to:
  /// **'Compra'**
  String get captureToShopping;

  /// No description provided for @captureToPantry.
  ///
  /// In es, this message translates to:
  /// **'En casa'**
  String get captureToPantry;

  /// No description provided for @captureToTask.
  ///
  /// In es, this message translates to:
  /// **'Tarea'**
  String get captureToTask;

  /// No description provided for @captureHintShopping.
  ///
  /// In es, this message translates to:
  /// **'Leche, pan y huevos'**
  String get captureHintShopping;

  /// No description provided for @captureHintPantry.
  ///
  /// In es, this message translates to:
  /// **'Lo que acabas de comprar'**
  String get captureHintPantry;

  /// No description provided for @captureHintTask.
  ///
  /// In es, this message translates to:
  /// **'Llamar al fontanero'**
  String get captureHintTask;

  /// No description provided for @captureSave.
  ///
  /// In es, this message translates to:
  /// **'Apuntar'**
  String get captureSave;

  /// No description provided for @captureDone.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Apuntado} other{{count} apuntados}}'**
  String captureDone(int count);

  /// No description provided for @onbFoodTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Hay algo que no se pueda comer en casa?'**
  String get onbFoodTitle;

  /// No description provided for @onbFoodHint.
  ///
  /// In es, this message translates to:
  /// **'El plan de comidas nunca lo propondrá. Lo puedes cambiar en tu perfil.'**
  String get onbFoodHint;

  /// No description provided for @onbFoodNone.
  ///
  /// In es, this message translates to:
  /// **'Comemos de todo'**
  String get onbFoodNone;

  /// No description provided for @onbFoodAllergies.
  ///
  /// In es, this message translates to:
  /// **'Alergias o intolerancias'**
  String get onbFoodAllergies;

  /// No description provided for @onbFoodDiet.
  ///
  /// In es, this message translates to:
  /// **'Dieta'**
  String get onbFoodDiet;

  /// No description provided for @onbFoodVeg.
  ///
  /// In es, this message translates to:
  /// **'Vegetariana'**
  String get onbFoodVeg;

  /// No description provided for @onbFoodVegan.
  ///
  /// In es, this message translates to:
  /// **'Vegana'**
  String get onbFoodVegan;

  /// No description provided for @rdAllergyWarn.
  ///
  /// In es, this message translates to:
  /// **'Lleva {allergen} y alguien en casa no puede tomarlo.'**
  String rdAllergyWarn(String allergen);

  /// No description provided for @rdDietWarn.
  ///
  /// In es, this message translates to:
  /// **'No encaja con la dieta de casa ({diet, select, vegana{vegana} pescetariana{pescetariana} other{vegetariana}}).'**
  String rdDietWarn(String diet);

  /// No description provided for @remDefrostOne.
  ///
  /// In es, this message translates to:
  /// **'Saca {name} del congelador'**
  String remDefrostOne(String name);

  /// No description provided for @remDefrostMany.
  ///
  /// In es, this message translates to:
  /// **'Saca {count} platos del congelador'**
  String remDefrostMany(int count);

  /// No description provided for @remDefrostBody.
  ///
  /// In es, this message translates to:
  /// **'Déjalo en la nevera esta noche y mañana estará listo.'**
  String get remDefrostBody;

  /// No description provided for @remBatchTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana toca cocinar en lote'**
  String get remBatchTomorrow;

  /// No description provided for @remBatchTomorrowBody.
  ///
  /// In es, this message translates to:
  /// **'{servings} raciones. Mira si tienes todo antes de dormir.'**
  String remBatchTomorrowBody(int servings);

  /// No description provided for @shopShareList.
  ///
  /// In es, this message translates to:
  /// **'Mandar la lista'**
  String get shopShareList;

  /// No description provided for @shopShareTitle.
  ///
  /// In es, this message translates to:
  /// **'Lista de la compra: {name}'**
  String shopShareTitle(String name);

  /// No description provided for @shopShareFooter.
  ///
  /// In es, this message translates to:
  /// **'Hecha con PrezHome'**
  String get shopShareFooter;

  /// No description provided for @shopShareCopied.
  ///
  /// In es, this message translates to:
  /// **'Lista copiada: pégala donde quieras'**
  String get shopShareCopied;

  /// No description provided for @hhSendInvite.
  ///
  /// In es, this message translates to:
  /// **'Mandar invitación'**
  String get hhSendInvite;

  /// No description provided for @hhInviteMessage.
  ///
  /// In es, this message translates to:
  /// **'¡Únete a nuestra casa en PrezHome! Así compartimos el plan de comidas, la lista de la compra y las tareas.\n\n1. Instala PrezHome y crea tu cuenta.\n2. Copia este mensaje y toca \"Me han invitado a un hogar\": el código se pondrá solo.\n\nCódigo: {code}'**
  String hhInviteMessage(String code);

  /// No description provided for @homeDefrostTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Para mañana, saca del congelador: {names}'**
  String homeDefrostTomorrow(String names);

  /// No description provided for @homeDefrostTomorrowSub.
  ///
  /// In es, this message translates to:
  /// **'A la nevera esta noche y mañana estará listo'**
  String get homeDefrostTomorrowSub;

  /// No description provided for @homeOverdue.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 tarea atrasada} other{{count} tareas atrasadas}}'**
  String homeOverdue(int count);

  /// No description provided for @homeOverdueSub.
  ///
  /// In es, this message translates to:
  /// **'Las que se repiten pasan a su próxima vez y las puntuales, a hoy'**
  String get homeOverdueSub;

  /// No description provided for @homeTomorrowTag.
  ///
  /// In es, this message translates to:
  /// **'Mañana · {meal}'**
  String homeTomorrowTag(String meal);

  /// No description provided for @homeYouHaveAll.
  ///
  /// In es, this message translates to:
  /// **'Tienes todo en casa'**
  String get homeYouHaveAll;

  /// No description provided for @homePutFor.
  ///
  /// In es, this message translates to:
  /// **'{type, select, lunch{Para comer hoy} other{Para cenar hoy}}'**
  String homePutFor(String type);

  /// No description provided for @homeNextWeekEmpty.
  ///
  /// In es, this message translates to:
  /// **'La semana que viene está vacía'**
  String get homeNextWeekEmpty;

  /// No description provided for @homeNextWeekSub.
  ///
  /// In es, this message translates to:
  /// **'La preparo con lo que más os ha gustado y te dejo la lista hecha.'**
  String get homeNextWeekSub;

  /// No description provided for @homeNextWeekGo.
  ///
  /// In es, this message translates to:
  /// **'Prepararla'**
  String get homeNextWeekGo;

  /// No description provided for @winsTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu mes en casa'**
  String get winsTitle;

  /// No description provided for @winsRescued.
  ///
  /// In es, this message translates to:
  /// **'aprovechados antes de caducar'**
  String get winsRescued;

  /// No description provided for @winsThrown.
  ///
  /// In es, this message translates to:
  /// **'a la basura'**
  String get winsThrown;

  /// No description provided for @winsMeals.
  ///
  /// In es, this message translates to:
  /// **'comidas en casa'**
  String get winsMeals;

  /// No description provided for @winsTasks.
  ///
  /// In es, this message translates to:
  /// **'tareas hechas'**
  String get winsTasks;

  /// No description provided for @winsThrownLess.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 producto menos a la basura que el mes pasado} other{{count} productos menos a la basura que el mes pasado}}'**
  String winsThrownLess(int count);

  /// No description provided for @winsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Cuando uses la despensa, el plan y las tareas, aquí verás lo que llevas este mes.'**
  String get winsEmpty;

  /// No description provided for @proHeadline.
  ///
  /// In es, this message translates to:
  /// **'Más ayuda para lo que más tiempo te quita'**
  String get proHeadline;

  /// No description provided for @proHeadlineSub.
  ///
  /// In es, this message translates to:
  /// **'Lee más tickets, saca más recetas de enlaces y fotos y te propone más ideas cada mes. Una suscripción vale para todo el hogar.'**
  String get proHeadlineSub;

  /// No description provided for @pantryShelf.
  ///
  /// In es, this message translates to:
  /// **'{shelf, select, preparados{Platos y preparados} verduraFruta{Verdura y fruta} carnePescado{Carne y pescado} lacteos{Lácteos y huevos} bebidas{Bebidas} panCereales{Pan, pasta y arroz} conservas{Conservas} dulces{Dulces y picoteo} otros{Otros} other{{shelf}}}'**
  String pantryShelf(String shelf);

  /// No description provided for @homeDoneOf.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total} hecho'**
  String homeDoneOf(int done, int total);

  /// No description provided for @shopPackSizeEdit.
  ///
  /// In es, this message translates to:
  /// **'Lo que trae cada envase…'**
  String get shopPackSizeEdit;

  /// No description provided for @shopPackSizeTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto trae cada envase de {name}?'**
  String shopPackSizeTitle(String name);

  /// No description provided for @shopPackSizeHint.
  ///
  /// In es, this message translates to:
  /// **'Por ejemplo, 570 g, o 2 ud en una caja de 2 coulants. La compra contará envases enteros y la despensa restará solo lo que gaste cada receta.'**
  String get shopPackSizeHint;

  /// No description provided for @shopLeaveStore.
  ///
  /// In es, this message translates to:
  /// **'Salir del modo tienda'**
  String get shopLeaveStore;

  /// No description provided for @shopAllBoughtAsk.
  ///
  /// In es, this message translates to:
  /// **'¿Pasar los {count} productos al carrito?'**
  String shopAllBoughtAsk(int count);

  /// No description provided for @shopAllBoughtAskHint.
  ///
  /// In es, this message translates to:
  /// **'Luego los guardas en casa o escaneas el ticket.'**
  String get shopAllBoughtAskHint;

  /// No description provided for @panLevelHalf.
  ///
  /// In es, this message translates to:
  /// **'A medias'**
  String get panLevelHalf;

  /// No description provided for @panLevelLow.
  ///
  /// In es, this message translates to:
  /// **'Se acaba'**
  String get panLevelLow;

  /// No description provided for @planShowWeek.
  ///
  /// In es, this message translates to:
  /// **'Ver la semana'**
  String get planShowWeek;

  /// No description provided for @planShowDay.
  ///
  /// In es, this message translates to:
  /// **'Ver el día'**
  String get planShowDay;

  /// No description provided for @compraSubList.
  ///
  /// In es, this message translates to:
  /// **'Lista'**
  String get compraSubList;

  /// No description provided for @compraSubHome.
  ///
  /// In es, this message translates to:
  /// **'En casa'**
  String get compraSubHome;

  /// No description provided for @shopSaveToHome.
  ///
  /// In es, this message translates to:
  /// **'Guardar en casa'**
  String get shopSaveToHome;

  /// No description provided for @shopSaveToHomeCount.
  ///
  /// In es, this message translates to:
  /// **'Guardar en casa ({count})'**
  String shopSaveToHomeCount(int count);

  /// No description provided for @stkAlreadyInPantryNotice.
  ///
  /// In es, this message translates to:
  /// **'Ya guardaste esta compra en casa hace poco. Por defecto solo guardaremos los precios para no duplicar.'**
  String get stkAlreadyInPantryNotice;

  /// No description provided for @panSearchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar en casa…'**
  String get panSearchHint;

  /// No description provided for @panSearchEmpty.
  ///
  /// In es, this message translates to:
  /// **'No encuentro nada con ese nombre.'**
  String get panSearchEmpty;

  /// No description provided for @panUseSoonTitle.
  ///
  /// In es, this message translates to:
  /// **'Para gastar ya'**
  String get panUseSoonTitle;

  /// No description provided for @panOpenedBadge.
  ///
  /// In es, this message translates to:
  /// **'Abierto'**
  String get panOpenedBadge;

  /// No description provided for @panPackLabel.
  ///
  /// In es, this message translates to:
  /// **'Envase {size}'**
  String panPackLabel(String size);

  /// No description provided for @panMoveZone.
  ///
  /// In es, this message translates to:
  /// **'Mover de zona'**
  String get panMoveZone;

  /// No description provided for @panMovedTo.
  ///
  /// In es, this message translates to:
  /// **'Movido a {zone}'**
  String panMovedTo(String zone);

  /// No description provided for @panThawToFridge.
  ///
  /// In es, this message translates to:
  /// **'A nevera'**
  String get panThawToFridge;

  /// No description provided for @captureVoiceTooltip.
  ///
  /// In es, this message translates to:
  /// **'Dictar por voz'**
  String get captureVoiceTooltip;

  /// No description provided for @captureVoiceListening.
  ///
  /// In es, this message translates to:
  /// **'Escuchando…'**
  String get captureVoiceListening;

  /// No description provided for @captureBarcode.
  ///
  /// In es, this message translates to:
  /// **'Código de barras'**
  String get captureBarcode;

  /// No description provided for @captureTicket.
  ///
  /// In es, this message translates to:
  /// **'Ticket'**
  String get captureTicket;

  /// No description provided for @captureRecipe.
  ///
  /// In es, this message translates to:
  /// **'Receta'**
  String get captureRecipe;

  /// No description provided for @captureMeal.
  ///
  /// In es, this message translates to:
  /// **'Lo que he comido'**
  String get captureMeal;

  /// No description provided for @mealQuickTitle.
  ///
  /// In es, this message translates to:
  /// **'Apuntar lo que he comido'**
  String get mealQuickTitle;

  /// No description provided for @mealQuickHint.
  ///
  /// In es, this message translates to:
  /// **'Un mantecado, 2 tostadas con aceite…'**
  String get mealQuickHint;

  /// No description provided for @mealQuickSave.
  ///
  /// In es, this message translates to:
  /// **'Apuntar'**
  String get mealQuickSave;

  /// No description provided for @mealQuickPhoto.
  ///
  /// In es, this message translates to:
  /// **'Con una foto'**
  String get mealQuickPhoto;

  /// No description provided for @mealQuickRepeat.
  ///
  /// In es, this message translates to:
  /// **'Lo de siempre'**
  String get mealQuickRepeat;

  /// No description provided for @mealQuickDone.
  ///
  /// In es, this message translates to:
  /// **'Apuntado: {name} · {kcal} kcal'**
  String mealQuickDone(String name, String kcal);

  /// No description provided for @mealQuickDoneNoKcal.
  ///
  /// In es, this message translates to:
  /// **'Apuntado: {name}. No he podido calcular las calorías; ponlas desde el diario.'**
  String mealQuickDoneNoKcal(String name);

  /// No description provided for @mealQuickError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo apuntar. Inténtalo otra vez.'**
  String get mealQuickError;

  /// No description provided for @onbCountryLabel.
  ///
  /// In es, this message translates to:
  /// **'País'**
  String get onbCountryLabel;

  /// No description provided for @onbPickCountry.
  ///
  /// In es, this message translates to:
  /// **'Elige tu país'**
  String get onbPickCountry;

  /// No description provided for @onbSummaryTitle.
  ///
  /// In es, this message translates to:
  /// **'Así queda tu casa'**
  String get onbSummaryTitle;

  /// No description provided for @recFilterReady.
  ///
  /// In es, this message translates to:
  /// **'Con lo que tengo'**
  String get recFilterReady;

  /// No description provided for @recPantryReadySubtitle.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 receta lista para hacer} other{{count} recetas listas para hacer}}'**
  String recPantryReadySubtitle(int count);

  /// No description provided for @rdCookedIt.
  ///
  /// In es, this message translates to:
  /// **'Ya lo cociné'**
  String get rdCookedIt;

  /// No description provided for @rdCookedShort.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get rdCookedShort;

  /// No description provided for @pcTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Buen provecho!'**
  String get pcTitle;

  /// No description provided for @pcDeductTitle.
  ///
  /// In es, this message translates to:
  /// **'Descontar de En casa'**
  String get pcDeductTitle;

  /// No description provided for @pcDeductSubtitle.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Se actualizará 1 ingrediente} other{Se actualizarán {count} ingredientes}}'**
  String pcDeductSubtitle(int count);

  /// No description provided for @pcNoIngredients.
  ///
  /// In es, this message translates to:
  /// **'No hay ingredientes que descontar en En casa.'**
  String get pcNoIngredients;

  /// No description provided for @pcAddFromPantry.
  ///
  /// In es, this message translates to:
  /// **'Añadir algo de la despensa'**
  String get pcAddFromPantry;

  /// No description provided for @pcEditHint.
  ///
  /// In es, this message translates to:
  /// **'Toca las cantidades si gastaste otra cosa: la app lo aprenderá.'**
  String get pcEditHint;

  /// No description provided for @pcLearnNote.
  ///
  /// In es, this message translates to:
  /// **'Hecho. La próxima vez que cocines esta receta lo haré así.'**
  String get pcLearnNote;

  /// No description provided for @pcNotUsed.
  ///
  /// In es, this message translates to:
  /// **'No se toca'**
  String get pcNotUsed;

  /// No description provided for @pcPickTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué más has usado?'**
  String get pcPickTitle;

  /// No description provided for @pcSearchPantry.
  ///
  /// In es, this message translates to:
  /// **'Buscar en la despensa'**
  String get pcSearchPantry;

  /// No description provided for @pcMoreItems.
  ///
  /// In es, this message translates to:
  /// **'y {count} más'**
  String pcMoreItems(int count);

  /// No description provided for @pcLeftoversTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Sobran raciones?'**
  String get pcLeftoversTitle;

  /// No description provided for @pcLeftoversHint.
  ///
  /// In es, this message translates to:
  /// **'Guárdalas como plato listo en En casa'**
  String get pcLeftoversHint;

  /// No description provided for @pcFridgeLabel.
  ///
  /// In es, this message translates to:
  /// **'Nevera (táper)'**
  String get pcFridgeLabel;

  /// No description provided for @pcFridgeHint.
  ///
  /// In es, this message translates to:
  /// **'Aguanta ~3 días'**
  String get pcFridgeHint;

  /// No description provided for @pcFreezerLabel.
  ///
  /// In es, this message translates to:
  /// **'Congelador'**
  String get pcFreezerLabel;

  /// No description provided for @pcFreezerGreat.
  ///
  /// In es, this message translates to:
  /// **'Se congela genial'**
  String get pcFreezerGreat;

  /// No description provided for @pcFreezerHint.
  ///
  /// In es, this message translates to:
  /// **'Listo para otro día'**
  String get pcFreezerHint;

  /// No description provided for @pcServingsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{0} =1{1 ración} other{{count} raciones}}'**
  String pcServingsCount(int count);

  /// No description provided for @pcConfirm.
  ///
  /// In es, this message translates to:
  /// **'Guardar en En casa'**
  String get pcConfirm;

  /// No description provided for @pcJustClose.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get pcJustClose;

  /// No description provided for @pcSummaryDeducted.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ingrediente descontado} other{{count} ingredientes descontados}}'**
  String pcSummaryDeducted(int count);

  /// No description provided for @pcSummaryFridge.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ración en nevera} other{{count} raciones en nevera}}'**
  String pcSummaryFridge(int count);

  /// No description provided for @pcSummaryFreezer.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ración al congelador} other{{count} raciones al congelador}}'**
  String pcSummaryFreezer(int count);

  /// No description provided for @pcUndone.
  ///
  /// In es, this message translates to:
  /// **'Cambios deshechos'**
  String get pcUndone;

  /// No description provided for @arImportFromPhoto.
  ///
  /// In es, this message translates to:
  /// **'Subir captura o foto'**
  String get arImportFromPhoto;

  /// No description provided for @arImportPhotoHint.
  ///
  /// In es, this message translates to:
  /// **'Si la receta solo sale en el vídeo o en papel, sube una captura.'**
  String get arImportPhotoHint;

  /// No description provided for @hhPacks.
  ///
  /// In es, this message translates to:
  /// **'Envases habituales'**
  String get hhPacks;

  /// No description provided for @hhPacksSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que trae cada envase que compras siempre igual: garbanzos 570 g, leche 1 L. La compra cuenta envases enteros y En casa resta lo que gasta cada receta.'**
  String get hhPacksSub;

  /// No description provided for @packsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay envases guardados. Añade los que compras siempre del mismo tamaño.'**
  String get packsEmpty;

  /// No description provided for @packsAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir envase'**
  String get packsAdd;

  /// No description provided for @packsNameHint.
  ///
  /// In es, this message translates to:
  /// **'Producto (p. ej. garbanzos)'**
  String get packsNameHint;

  /// No description provided for @hhLearned.
  ///
  /// In es, this message translates to:
  /// **'Lo que ha aprendido la app'**
  String get hhLearned;

  /// No description provided for @hhLearnedShort.
  ///
  /// In es, this message translates to:
  /// **'Envases por súper y lo que gastas al cocinar'**
  String get hhLearnedShort;

  /// No description provided for @hhLearnedSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que la app ha aprendido de cómo compras y cocinas. Toca para cambiarlo, o bórralo y la app lo volverá a calcular sola.'**
  String get hhLearnedSub;

  /// No description provided for @learnedWhichStore.
  ///
  /// In es, this message translates to:
  /// **'¿En qué súper?'**
  String get learnedWhichStore;

  /// No description provided for @learnedAnyStore.
  ///
  /// In es, this message translates to:
  /// **'En cualquier súper'**
  String get learnedAnyStore;

  /// No description provided for @learnedCooking.
  ///
  /// In es, this message translates to:
  /// **'Al cocinar'**
  String get learnedCooking;

  /// No description provided for @learnedCookingSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que corregiste en «Descontar de En casa». Se usa cada vez que cocinas esa receta, también al descontar el plan.'**
  String get learnedCookingSub;

  /// No description provided for @learnedPerRecipe.
  ///
  /// In es, this message translates to:
  /// **'{amount} por receta'**
  String learnedPerRecipe(String amount);

  /// No description provided for @learnedCounting.
  ///
  /// In es, this message translates to:
  /// **'Cómo lo cuentas'**
  String get learnedCounting;

  /// No description provided for @learnedCountingSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que elegiste en «Contar en» de la lista de la compra.'**
  String get learnedCountingSub;

  /// No description provided for @learnedZones.
  ///
  /// In es, this message translates to:
  /// **'Dónde lo guardas'**
  String get learnedZones;

  /// No description provided for @learnedZonesSub.
  ///
  /// In es, this message translates to:
  /// **'Los productos que cambiaste de sitio. La próxima vez que entren en casa irán ahí (los tápers y platos no cuentan).'**
  String get learnedZonesSub;

  /// No description provided for @learnedExpiry.
  ///
  /// In es, this message translates to:
  /// **'Cuánto te duran'**
  String get learnedExpiry;

  /// No description provided for @learnedExpirySub.
  ///
  /// In es, this message translates to:
  /// **'Lo que duran los productos cuando corregiste su fecha, contando desde que entran en casa.'**
  String get learnedExpirySub;

  /// No description provided for @learnedDays.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 día} other{{count} días}}'**
  String learnedDays(int count);

  /// No description provided for @learnedEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no ha aprendido nada. Cuando cambies un envase en la compra o corrijas lo que sale de la despensa al cocinar, aparecerá aquí.'**
  String get learnedEmpty;

  /// No description provided for @packsForStore.
  ///
  /// In es, this message translates to:
  /// **'En {store}'**
  String packsForStore(String store);

  /// No description provided for @hhPacksShort.
  ///
  /// In es, this message translates to:
  /// **'Garbanzos 570 g, leche 1 L…'**
  String get hhPacksShort;

  /// No description provided for @captureToNote.
  ///
  /// In es, this message translates to:
  /// **'Nota'**
  String get captureToNote;

  /// No description provided for @captureHintNote.
  ///
  /// In es, this message translates to:
  /// **'Lo que tengas en la cabeza'**
  String get captureHintNote;

  /// No description provided for @inboxTitle.
  ///
  /// In es, this message translates to:
  /// **'Para ordenar'**
  String get inboxTitle;

  /// No description provided for @inboxHint.
  ///
  /// In es, this message translates to:
  /// **'Lo que apuntaste con el +. Tócalo para pasarlo a la compra, hacerlo tarea o que te avise.'**
  String get inboxHint;

  /// No description provided for @inboxEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Nada por ordenar'**
  String get inboxEmptyTitle;

  /// No description provided for @inboxEmptyHint.
  ///
  /// In es, this message translates to:
  /// **'Apunta cualquier cosa con el + y decide luego qué es.'**
  String get inboxEmptyHint;

  /// No description provided for @inboxToShopping.
  ///
  /// In es, this message translates to:
  /// **'A la compra'**
  String get inboxToShopping;

  /// No description provided for @inboxToTask.
  ///
  /// In es, this message translates to:
  /// **'Hacerlo tarea'**
  String get inboxToTask;

  /// No description provided for @inboxRemind.
  ///
  /// In es, this message translates to:
  /// **'Avisarme…'**
  String get inboxRemind;

  /// No description provided for @inboxDone.
  ///
  /// In es, this message translates to:
  /// **'Ya está (borrar)'**
  String get inboxDone;

  /// No description provided for @inboxToShoppingDone.
  ///
  /// In es, this message translates to:
  /// **'Pasado a la compra'**
  String get inboxToShoppingDone;

  /// No description provided for @inboxToTaskDone.
  ///
  /// In es, this message translates to:
  /// **'Ya es una tarea'**
  String get inboxToTaskDone;

  /// No description provided for @inboxPending.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 cosa por ordenar} other{{count} cosas por ordenar}}'**
  String inboxPending(int count);

  /// No description provided for @inboxPendingSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que apuntaste con el +'**
  String get inboxPendingSub;

  /// No description provided for @remNoteBody.
  ///
  /// In es, this message translates to:
  /// **'Lo apuntaste para ahora.'**
  String get remNoteBody;

  /// No description provided for @planEveryMonths.
  ///
  /// In es, this message translates to:
  /// **'{months, plural, =1{Cada mes} other{Cada {months} meses}}'**
  String planEveryMonths(int months);

  /// No description provided for @planEveryYears.
  ///
  /// In es, this message translates to:
  /// **'{years, plural, =1{Cada año} other{Cada {years} años}}'**
  String planEveryYears(int years);

  /// No description provided for @maintPreset.
  ///
  /// In es, this message translates to:
  /// **'{preset, select, fridge{Limpiar la nevera} washer{Limpiar la lavadora} filters{Limpiar los filtros} oven{Limpiar el horno} mattress{Girar el colchón} curtains{Lavar las cortinas} boiler{Revisar la caldera} smoke{Probar el detector de humo} radiators{Purgar los radiadores} heater{Revisar el termo} other{Pasar la ITV}}'**
  String maintPreset(String preset);

  /// No description provided for @tskMaintTitle.
  ///
  /// In es, this message translates to:
  /// **'Mantenimiento de la casa'**
  String get tskMaintTitle;

  /// No description provided for @tskMaintHint.
  ///
  /// In es, this message translates to:
  /// **'Lo que toca cada pocos meses. Te lo recordamos cuando llegue.'**
  String get tskMaintHint;

  /// No description provided for @tskMaintSuggest.
  ///
  /// In es, this message translates to:
  /// **'Añadir con un toque'**
  String get tskMaintSuggest;

  /// No description provided for @tskMaintNext.
  ///
  /// In es, this message translates to:
  /// **'Toca el {date}'**
  String tskMaintNext(String date);

  /// No description provided for @tskMaintAsk.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo lo hiciste por última vez?'**
  String get tskMaintAsk;

  /// No description provided for @tskMaintDueNow.
  ///
  /// In es, this message translates to:
  /// **'Toca ya'**
  String get tskMaintDueNow;

  /// No description provided for @tskMaintDueNowSub.
  ///
  /// In es, this message translates to:
  /// **'Aparecerá hoy en tus tareas'**
  String get tskMaintDueNowSub;

  /// No description provided for @tskMaintRecent.
  ///
  /// In es, this message translates to:
  /// **'Lo hice hace poco'**
  String get tskMaintRecent;

  /// No description provided for @tskMaintRecentSub.
  ///
  /// In es, this message translates to:
  /// **'Volverá el {when}'**
  String tskMaintRecentSub(String when);

  /// No description provided for @tskMaintAdded.
  ///
  /// In es, this message translates to:
  /// **'Añadida a mantenimiento'**
  String get tskMaintAdded;

  /// No description provided for @tskMaintHide.
  ///
  /// In es, this message translates to:
  /// **'Ocultar sugerencias'**
  String get tskMaintHide;

  /// No description provided for @tskMaintMore.
  ///
  /// In es, this message translates to:
  /// **'Ver {count} más'**
  String tskMaintMore(int count);

  /// No description provided for @pcDiaryTitle.
  ///
  /// In es, this message translates to:
  /// **'Apuntar en mi diario'**
  String get pcDiaryTitle;

  /// No description provided for @pcDiarySub.
  ///
  /// In es, this message translates to:
  /// **'1 ración · {kcal} kcal, en la comida que toca ahora'**
  String pcDiarySub(int kcal);

  /// No description provided for @pcDiaryOnly.
  ///
  /// In es, this message translates to:
  /// **'Apuntar en mi diario'**
  String get pcDiaryOnly;

  /// No description provided for @pcSummaryDiary.
  ///
  /// In es, this message translates to:
  /// **'Apuntado en tu diario'**
  String get pcSummaryDiary;

  /// No description provided for @hhLookTitle.
  ///
  /// In es, this message translates to:
  /// **'Estilo'**
  String get hhLookTitle;

  /// No description provided for @hhLookName.
  ///
  /// In es, this message translates to:
  /// **'{look, select, calida{Cocina cálida} other{Clásico}}'**
  String hhLookName(String look);

  /// No description provided for @warmMinutes.
  ///
  /// In es, this message translates to:
  /// **'{n} min'**
  String warmMinutes(int n);

  /// No description provided for @warmServings.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 ración} other{{n} raciones}}'**
  String warmServings(int n);

  /// No description provided for @warmCookNow.
  ///
  /// In es, this message translates to:
  /// **'Cocinar ahora'**
  String get warmCookNow;

  /// No description provided for @warmSeePlan.
  ///
  /// In es, this message translates to:
  /// **'Ver el plan'**
  String get warmSeePlan;

  /// No description provided for @warmToBuy.
  ///
  /// In es, this message translates to:
  /// **'Por comprar'**
  String get warmToBuy;

  /// No description provided for @warmUseUp.
  ///
  /// In es, this message translates to:
  /// **'Gástalo ya'**
  String get warmUseUp;

  /// No description provided for @warmTasks.
  ///
  /// In es, this message translates to:
  /// **'Tareas pendientes'**
  String get warmTasks;

  /// No description provided for @warmDoneToday.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 hecha hoy} other{{n} hechas hoy}}'**
  String warmDoneToday(int n);

  /// No description provided for @warmNothingPlanned.
  ///
  /// In es, this message translates to:
  /// **'Sin plan todavía'**
  String get warmNothingPlanned;

  /// No description provided for @gsTitle.
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get gsTitle;

  /// No description provided for @gsHint.
  ///
  /// In es, this message translates to:
  /// **'Recetas, productos, tareas…'**
  String get gsHint;

  /// No description provided for @gsTip.
  ///
  /// In es, this message translates to:
  /// **'Busca en tu lista, en lo que tienes en casa, en tus recetas y en las tareas.'**
  String get gsTip;

  /// No description provided for @gsClear.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get gsClear;

  /// No description provided for @gsSection.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, shopping{En la lista} pantry{En casa} recipe{Recetas} other{Tareas}}'**
  String gsSection(String kind);

  /// No description provided for @gsNothing.
  ///
  /// In es, this message translates to:
  /// **'No hay nada con «{q}».'**
  String gsNothing(String q);

  /// No description provided for @gsAddToList.
  ///
  /// In es, this message translates to:
  /// **'Añadir «{q}» a la lista'**
  String gsAddToList(String q);

  /// No description provided for @gsAdded.
  ///
  /// In es, this message translates to:
  /// **'«{q}» está en la lista'**
  String gsAdded(String q);

  /// No description provided for @gsAddFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo añadir. Inténtalo otra vez.'**
  String get gsAddFailed;

  /// No description provided for @gsBought.
  ///
  /// In es, this message translates to:
  /// **'en el carro'**
  String get gsBought;

  /// No description provided for @wToBuy.
  ///
  /// In es, this message translates to:
  /// **'{n} por comprar'**
  String wToBuy(int n);

  /// No description provided for @wTasks.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 tarea pendiente} other{{n} tareas pendientes}}'**
  String wTasks(int n);

  /// No description provided for @wsTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu semana en casa'**
  String get wsTitle;

  /// No description provided for @wsClose.
  ///
  /// In es, this message translates to:
  /// **'Cerrar el resumen'**
  String get wsClose;

  /// No description provided for @wsMeals.
  ///
  /// In es, this message translates to:
  /// **'comidas en casa'**
  String get wsMeals;

  /// No description provided for @wsSpent.
  ///
  /// In es, this message translates to:
  /// **'en tickets'**
  String get wsSpent;

  /// No description provided for @wsRescued.
  ///
  /// In es, this message translates to:
  /// **'aprovechado a tiempo'**
  String get wsRescued;

  /// No description provided for @wsTasks.
  ///
  /// In es, this message translates to:
  /// **'tareas hechas'**
  String get wsTasks;

  /// No description provided for @wsThrownLess.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{Habéis tirado 1 cosa menos que la semana pasada.} other{Habéis tirado {n} cosas menos que la semana pasada.}}'**
  String wsThrownLess(int n);

  /// No description provided for @wsNothingThrown.
  ///
  /// In es, this message translates to:
  /// **'No se ha tirado nada esta semana.'**
  String get wsNothingThrown;

  /// No description provided for @wsThrown.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{Se ha tirado 1 cosa.} other{Se han tirado {n} cosas.}}'**
  String wsThrown(int n);

  /// No description provided for @colTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi colección'**
  String get colTitle;

  /// No description provided for @colIntro.
  ///
  /// In es, this message translates to:
  /// **'Tienes {won} de {total}. Cada semana de la casa completa (6 de 7 días al día) os acerca a una ilustración nueva.'**
  String colIntro(int won, int total);

  /// No description provided for @colWon.
  ///
  /// In es, this message translates to:
  /// **'Ganada con {n} semanas completas'**
  String colWon(int n);

  /// No description provided for @colLocked.
  ///
  /// In es, this message translates to:
  /// **'Con {n} semanas completas. Os faltan {left}.'**
  String colLocked(int n, int left);

  /// No description provided for @colDays.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 semana} other{{n} semanas}}'**
  String colDays(int n);

  /// No description provided for @colWonShort.
  ///
  /// In es, this message translates to:
  /// **'Ganada'**
  String get colWonShort;

  /// No description provided for @colMissing.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{Falta 1 semana} other{Faltan {n} semanas}}'**
  String colMissing(int n);

  /// No description provided for @wtTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu peso'**
  String get wtTitle;

  /// No description provided for @wtEmpty.
  ///
  /// In es, this message translates to:
  /// **'Apúntalo de vez en cuando y verás cómo cambia.'**
  String get wtEmpty;

  /// No description provided for @wtChange.
  ///
  /// In es, this message translates to:
  /// **'{kg} kg en un mes'**
  String wtChange(String kg);

  /// No description provided for @wtAdd.
  ///
  /// In es, this message translates to:
  /// **'Apuntar'**
  String get wtAdd;

  /// No description provided for @wtDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu peso de hoy'**
  String get wtDialogTitle;

  /// No description provided for @wtInvalid.
  ///
  /// In es, this message translates to:
  /// **'Escribe un peso entre 20 y 400 kg'**
  String get wtInvalid;

  /// No description provided for @planKcalOf.
  ///
  /// In es, this message translates to:
  /// **'{kcal} de {target} kcal'**
  String planKcalOf(int kcal, int target);

  /// No description provided for @planKcalHint.
  ///
  /// In es, this message translates to:
  /// **'Calorías de una ración de lo planificado, frente a tu objetivo diario. Al crear el plan se eligen platos que encajan con él'**
  String get planKcalHint;

  /// No description provided for @sxTitle.
  ///
  /// In es, this message translates to:
  /// **'Gastos compartidos'**
  String get sxTitle;

  /// No description provided for @sxTile.
  ///
  /// In es, this message translates to:
  /// **'Gastos compartidos'**
  String get sxTile;

  /// No description provided for @sxTileSub.
  ///
  /// In es, this message translates to:
  /// **'Quién ha pagado qué y quién debe a quién'**
  String get sxTileSub;

  /// No description provided for @sxYou.
  ///
  /// In es, this message translates to:
  /// **'Tú'**
  String get sxYou;

  /// No description provided for @sxAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir gasto'**
  String get sxAdd;

  /// No description provided for @sxEmpty.
  ///
  /// In es, this message translates to:
  /// **'Apunta aquí lo que paga cada uno para la casa y la app os dice cómo quedar en paz.'**
  String get sxEmpty;

  /// No description provided for @sxPending.
  ///
  /// In es, this message translates to:
  /// **'Sin saldar'**
  String get sxPending;

  /// No description provided for @sxEven.
  ///
  /// In es, this message translates to:
  /// **'Estáis en paz'**
  String get sxEven;

  /// No description provided for @sxToSettle.
  ///
  /// In es, this message translates to:
  /// **'Para quedar en paz'**
  String get sxToSettle;

  /// No description provided for @sxTotal.
  ///
  /// In es, this message translates to:
  /// **'{total} entre {n} personas, a partes iguales'**
  String sxTotal(String total, int n);

  /// No description provided for @sxOwes.
  ///
  /// In es, this message translates to:
  /// **'{from} le da {amount} a {to}'**
  String sxOwes(String from, String amount, String to);

  /// No description provided for @sxSettle.
  ///
  /// In es, this message translates to:
  /// **'Saldar cuentas'**
  String get sxSettle;

  /// No description provided for @sxSettleTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Saldar cuentas?'**
  String get sxSettleTitle;

  /// No description provided for @sxSettleBody.
  ///
  /// In es, this message translates to:
  /// **'Haced los pagos de arriba. Todos los gastos pendientes quedarán como saldados.'**
  String get sxSettleBody;

  /// No description provided for @sxPaidBy.
  ///
  /// In es, this message translates to:
  /// **'Pagó {name} · {date}'**
  String sxPaidBy(String name, String date);

  /// No description provided for @sxDelete.
  ///
  /// In es, this message translates to:
  /// **'Borrar gasto'**
  String get sxDelete;

  /// No description provided for @sxAmount.
  ///
  /// In es, this message translates to:
  /// **'Importe'**
  String get sxAmount;

  /// No description provided for @sxAmountInvalid.
  ///
  /// In es, this message translates to:
  /// **'Escribe un importe mayor que 0'**
  String get sxAmountInvalid;

  /// No description provided for @sxConcept.
  ///
  /// In es, this message translates to:
  /// **'Concepto'**
  String get sxConcept;

  /// No description provided for @sxConceptHint.
  ///
  /// In es, this message translates to:
  /// **'Compra, luz, internet…'**
  String get sxConceptHint;

  /// No description provided for @sxDefaultConcept.
  ///
  /// In es, this message translates to:
  /// **'Gasto de casa'**
  String get sxDefaultConcept;

  /// No description provided for @sxWhoPaid.
  ///
  /// In es, this message translates to:
  /// **'¿Quién pagó?'**
  String get sxWhoPaid;

  /// No description provided for @pushChannel.
  ///
  /// In es, this message translates to:
  /// **'Avisos de casa'**
  String get pushChannel;

  /// No description provided for @pushShoppingTitle.
  ///
  /// In es, this message translates to:
  /// **'Va a hacer la compra'**
  String get pushShoppingTitle;

  /// No description provided for @pushShoppingBody.
  ///
  /// In es, this message translates to:
  /// **'{who} va al súper. ¿Falta algo? Añádelo a la lista.'**
  String pushShoppingBody(String who);

  /// No description provided for @pushTaskTitle.
  ///
  /// In es, this message translates to:
  /// **'Tienes una tarea nueva'**
  String get pushTaskTitle;

  /// No description provided for @pushTaskBody.
  ///
  /// In es, this message translates to:
  /// **'{who} te ha puesto: {task}'**
  String pushTaskBody(String who, String task);

  /// No description provided for @pushShopAction.
  ///
  /// In es, this message translates to:
  /// **'Avisar a casa de que vas al súper'**
  String get pushShopAction;

  /// No description provided for @pushShopSent.
  ///
  /// In es, this message translates to:
  /// **'Avisado. Lo que añadan saldrá en la lista.'**
  String get pushShopSent;

  /// No description provided for @pushShopNobody.
  ///
  /// In es, this message translates to:
  /// **'Nadie más de casa tiene los avisos activados todavía.'**
  String get pushShopNobody;

  /// No description provided for @pushNotReady.
  ///
  /// In es, this message translates to:
  /// **'Los avisos aún no están activados.'**
  String get pushNotReady;

  /// No description provided for @pushShopFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo avisar. Inténtalo otra vez.'**
  String get pushShopFailed;

  /// No description provided for @kindReady.
  ///
  /// In es, this message translates to:
  /// **'Preparado del súper'**
  String get kindReady;

  /// No description provided for @kindFromFreezer.
  ///
  /// In es, this message translates to:
  /// **'Del congelador'**
  String get kindFromFreezer;

  /// No description provided for @kindNoCook.
  ///
  /// In es, this message translates to:
  /// **'Sin cocinar'**
  String get kindNoCook;

  /// No description provided for @kindSeeRecipe.
  ///
  /// In es, this message translates to:
  /// **'Ver receta'**
  String get kindSeeRecipe;

  /// No description provided for @kindNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora'**
  String get kindNow;

  /// No description provided for @kindDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get kindDone;

  /// No description provided for @kindNoCookSwitch.
  ///
  /// In es, this message translates to:
  /// **'No hace falta cocinar'**
  String get kindNoCookSwitch;

  /// No description provided for @kindNoCookSwitchSub.
  ///
  /// In es, this message translates to:
  /// **'Como un café o un yogur: no sale en el modo cocina ni en la cocina en lote.'**
  String get kindNoCookSwitchSub;

  /// No description provided for @ncAction.
  ///
  /// In es, this message translates to:
  /// **'Hoy no me apetece'**
  String get ncAction;

  /// No description provided for @ncTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué te apetece entonces?'**
  String get ncTitle;

  /// No description provided for @ncBody.
  ///
  /// In es, this message translates to:
  /// **'Esto es lo que ya tienes listo. La receta de hoy pasa al siguiente día libre de la semana.'**
  String get ncBody;

  /// No description provided for @ncDishes.
  ///
  /// In es, this message translates to:
  /// **'Ya hecho en casa'**
  String get ncDishes;

  /// No description provided for @ncFrozen.
  ///
  /// In es, this message translates to:
  /// **'En el congelador, hay que descongelarlo'**
  String get ncFrozen;

  /// No description provided for @ncFridge.
  ///
  /// In es, this message translates to:
  /// **'En la nevera'**
  String get ncFridge;

  /// No description provided for @ncReady.
  ///
  /// In es, this message translates to:
  /// **'Tus preparados'**
  String get ncReady;

  /// No description provided for @ncAtHome.
  ///
  /// In es, this message translates to:
  /// **'Lo tienes en casa'**
  String get ncAtHome;

  /// No description provided for @ncNotAtHome.
  ///
  /// In es, this message translates to:
  /// **'No queda en casa'**
  String get ncNotAtHome;

  /// No description provided for @ncQuick.
  ///
  /// In es, this message translates to:
  /// **'Algo rápido'**
  String get ncQuick;

  /// No description provided for @ncNothing.
  ///
  /// In es, this message translates to:
  /// **'No hay tápers, preparados ni recetas rápidas. Los preparados del súper que guardes en el plan saldrán aquí.'**
  String get ncNothing;

  /// No description provided for @ncOut.
  ///
  /// In es, this message translates to:
  /// **'Hoy comemos fuera'**
  String get ncOut;

  /// No description provided for @ncDoneNoMove.
  ///
  /// In es, this message translates to:
  /// **'Hecho, hoy no toca cocinar.'**
  String get ncDoneNoMove;

  /// No description provided for @ncDoneMoved.
  ///
  /// In es, this message translates to:
  /// **'Hecho. {title} pasa al {day}.'**
  String ncDoneMoved(String title, String day);

  /// No description provided for @recUsual.
  ///
  /// In es, this message translates to:
  /// **'Las de siempre'**
  String get recUsual;

  /// No description provided for @apTitle.
  ///
  /// In es, this message translates to:
  /// **'Poner en el plan'**
  String get apTitle;

  /// No description provided for @apDay.
  ///
  /// In es, this message translates to:
  /// **'Día'**
  String get apDay;

  /// No description provided for @apMeal.
  ///
  /// In es, this message translates to:
  /// **'Comida'**
  String get apMeal;

  /// No description provided for @apToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get apToday;

  /// No description provided for @apTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana'**
  String get apTomorrow;

  /// No description provided for @apAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir al plan'**
  String get apAdd;

  /// No description provided for @apDone.
  ///
  /// In es, this message translates to:
  /// **'Puesta en {meal} del {day}.'**
  String apDone(String meal, String day);

  /// No description provided for @recReadyMeals.
  ///
  /// In es, this message translates to:
  /// **'Tus preparados'**
  String get recReadyMeals;

  /// No description provided for @recReadyRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar de tus preparados'**
  String get recReadyRemove;

  /// No description provided for @rlTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Lo guardo en tus preparados?'**
  String get rlTitle;

  /// No description provided for @rlBody.
  ///
  /// In es, this message translates to:
  /// **'Esto lo has comprado ya hecho. Si lo guardas, te lo propondré los días que no apetezca cocinar.'**
  String get rlBody;

  /// No description provided for @rlYes.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get rlYes;

  /// No description provided for @rlNo.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get rlNo;

  /// No description provided for @pgStepRecipes.
  ///
  /// In es, this message translates to:
  /// **'Mirando tus recetas y lo que tienes en casa…'**
  String get pgStepRecipes;

  /// No description provided for @pgStepWeek.
  ///
  /// In es, this message translates to:
  /// **'Repartiendo las comidas de la semana…'**
  String get pgStepWeek;

  /// No description provided for @pgStepShopping.
  ///
  /// In es, this message translates to:
  /// **'Preparando la lista de la compra…'**
  String get pgStepShopping;

  /// No description provided for @pgEmpty.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 comida se ha quedado vacía} other{{count} comidas se han quedado vacías}} porque faltan recetas de {meals}.'**
  String pgEmpty(int count, String meals);

  /// No description provided for @pgEmptyAction.
  ///
  /// In es, this message translates to:
  /// **'Ideas'**
  String get pgEmptyAction;

  /// No description provided for @warmOverdue.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 atrasada} other{{count} atrasadas}}'**
  String warmOverdue(int count);

  /// No description provided for @hiTitle.
  ///
  /// In es, this message translates to:
  /// **'Ficha de la casa'**
  String get hiTitle;

  /// No description provided for @hiTile.
  ///
  /// In es, this message translates to:
  /// **'Ficha de la casa'**
  String get hiTile;

  /// No description provided for @hiTileSub.
  ///
  /// In es, this message translates to:
  /// **'Wifi, contactos útiles y garantías'**
  String get hiTileSub;

  /// No description provided for @hiIntro.
  ///
  /// In es, this message translates to:
  /// **'Lo que toda la gente de casa necesita tener a mano. Lo ve todo el hogar.'**
  String get hiIntro;

  /// No description provided for @hiWifi.
  ///
  /// In es, this message translates to:
  /// **'Wifi'**
  String get hiWifi;

  /// No description provided for @hiContacts.
  ///
  /// In es, this message translates to:
  /// **'Contactos'**
  String get hiContacts;

  /// No description provided for @hiAppliances.
  ///
  /// In es, this message translates to:
  /// **'Electrodomésticos'**
  String get hiAppliances;

  /// No description provided for @hiNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get hiNotes;

  /// No description provided for @hiAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get hiAdd;

  /// No description provided for @hiEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get hiEdit;

  /// No description provided for @hiDelete.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get hiDelete;

  /// No description provided for @hiSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get hiSave;

  /// No description provided for @hiDeleted.
  ///
  /// In es, this message translates to:
  /// **'Borrado'**
  String get hiDeleted;

  /// No description provided for @hiCopied.
  ///
  /// In es, this message translates to:
  /// **'Copiado'**
  String get hiCopied;

  /// No description provided for @hiCopy.
  ///
  /// In es, this message translates to:
  /// **'Copiar'**
  String get hiCopy;

  /// No description provided for @hiCopyKey.
  ///
  /// In es, this message translates to:
  /// **'Copiar contraseña'**
  String get hiCopyKey;

  /// No description provided for @hiShareWifi.
  ///
  /// In es, this message translates to:
  /// **'Pasar el wifi a una visita'**
  String get hiShareWifi;

  /// No description provided for @hiCall.
  ///
  /// In es, this message translates to:
  /// **'Llamar'**
  String get hiCall;

  /// No description provided for @hiWifiNetwork.
  ///
  /// In es, this message translates to:
  /// **'Red'**
  String get hiWifiNetwork;

  /// No description provided for @hiWifiKey.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get hiWifiKey;

  /// No description provided for @hiFieldWho.
  ///
  /// In es, this message translates to:
  /// **'Quién (casero, fontanero…)'**
  String get hiFieldWho;

  /// No description provided for @hiFieldAppliance.
  ///
  /// In es, this message translates to:
  /// **'Electrodoméstico'**
  String get hiFieldAppliance;

  /// No description provided for @hiFieldTitle.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get hiFieldTitle;

  /// No description provided for @hiFieldModel.
  ///
  /// In es, this message translates to:
  /// **'Marca, modelo o dónde está la factura'**
  String get hiFieldModel;

  /// No description provided for @hiFieldNote.
  ///
  /// In es, this message translates to:
  /// **'Nota'**
  String get hiFieldNote;

  /// No description provided for @hiFieldPhone.
  ///
  /// In es, this message translates to:
  /// **'Teléfono'**
  String get hiFieldPhone;

  /// No description provided for @hiFieldWarranty.
  ///
  /// In es, this message translates to:
  /// **'Garantía hasta…'**
  String get hiFieldWarranty;

  /// No description provided for @hiWarrantyUntil.
  ///
  /// In es, this message translates to:
  /// **'Garantía hasta el {date}'**
  String hiWarrantyUntil(String date);

  /// No description provided for @hiWarrantyExpired.
  ///
  /// In es, this message translates to:
  /// **'La garantía acabó el {date}'**
  String hiWarrantyExpired(String date);

  /// No description provided for @hiSugWifi.
  ///
  /// In es, this message translates to:
  /// **'Wifi de casa'**
  String get hiSugWifi;

  /// No description provided for @hiSugLandlord.
  ///
  /// In es, this message translates to:
  /// **'Casero'**
  String get hiSugLandlord;

  /// No description provided for @hiSugPlumber.
  ///
  /// In es, this message translates to:
  /// **'Fontanero'**
  String get hiSugPlumber;

  /// No description provided for @hiSugInsurance.
  ///
  /// In es, this message translates to:
  /// **'Seguro del hogar'**
  String get hiSugInsurance;

  /// No description provided for @hiSugBuilding.
  ///
  /// In es, this message translates to:
  /// **'Comunidad'**
  String get hiSugBuilding;

  /// No description provided for @hiSugWasher.
  ///
  /// In es, this message translates to:
  /// **'Lavadora'**
  String get hiSugWasher;

  /// No description provided for @hiSugFridge.
  ///
  /// In es, this message translates to:
  /// **'Nevera'**
  String get hiSugFridge;

  /// No description provided for @hiSugBoiler.
  ///
  /// In es, this message translates to:
  /// **'Caldera'**
  String get hiSugBoiler;

  /// No description provided for @hiSugBins.
  ///
  /// In es, this message translates to:
  /// **'Días de basura y reciclaje'**
  String get hiSugBins;

  /// No description provided for @dxTile.
  ///
  /// In es, this message translates to:
  /// **'Descargar mis datos'**
  String get dxTile;

  /// No description provided for @dxTileSub.
  ///
  /// In es, this message translates to:
  /// **'Recetas, despensa, plan, compras y más en un archivo'**
  String get dxTileSub;

  /// No description provided for @dxWorking.
  ///
  /// In es, this message translates to:
  /// **'Preparando tus datos…'**
  String get dxWorking;

  /// No description provided for @dxError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron descargar tus datos'**
  String get dxError;

  /// No description provided for @fsFacts.
  ///
  /// In es, this message translates to:
  /// **'Datos curiosos'**
  String get fsFacts;

  /// No description provided for @stTabMoney.
  ///
  /// In es, this message translates to:
  /// **'Dinero'**
  String get stTabMoney;

  /// No description provided for @stTabKitchen.
  ///
  /// In es, this message translates to:
  /// **'Cocina'**
  String get stTabKitchen;

  /// No description provided for @fsSecMoney.
  ///
  /// In es, this message translates to:
  /// **'Dinero y compra'**
  String get fsSecMoney;

  /// No description provided for @fsSecKitchen.
  ///
  /// In es, this message translates to:
  /// **'Cocina y despensa'**
  String get fsSecKitchen;

  /// No description provided for @fsSecHome.
  ///
  /// In es, this message translates to:
  /// **'Casa'**
  String get fsSecHome;

  /// No description provided for @fsSecYou.
  ///
  /// In es, this message translates to:
  /// **'Tú'**
  String get fsSecYou;

  /// No description provided for @fsSecYouNote.
  ///
  /// In es, this message translates to:
  /// **'Solo lo ves tú'**
  String get fsSecYouNote;

  /// No description provided for @fsFactBoughtCaption.
  ///
  /// In es, this message translates to:
  /// **'Comprados este mes'**
  String get fsFactBoughtCaption;

  /// No description provided for @fsFactStoreShare.
  ///
  /// In es, this message translates to:
  /// **'{count} de cada 10 tickets'**
  String fsFactStoreShare(int count);

  /// No description provided for @fsFactShopDay.
  ///
  /// In es, this message translates to:
  /// **'Tu día de ir a comprar'**
  String get fsFactShopDay;

  /// No description provided for @fsFactRecord.
  ///
  /// In es, this message translates to:
  /// **'Ticket récord · {place}'**
  String fsFactRecord(String place);

  /// No description provided for @fsFactTopRecipe.
  ///
  /// In es, this message translates to:
  /// **'Lo que más coméis · {count} veces'**
  String fsFactTopRecipe(int count);

  /// No description provided for @fsFactRescued.
  ///
  /// In es, this message translates to:
  /// **'Salvados de caducar este mes'**
  String get fsFactRescued;

  /// No description provided for @fsFactStreak.
  ///
  /// In es, this message translates to:
  /// **'Días seguidos · tu mejor racha: {best}'**
  String fsFactStreak(int best);

  /// No description provided for @fsDayPart.
  ///
  /// In es, this message translates to:
  /// **'{part, select, morning{De mañanas} afternoon{De tardes} other{De noches}}'**
  String fsDayPart(String part);

  /// No description provided for @fsFactDayPart.
  ///
  /// In es, this message translates to:
  /// **'{count} de cada 10 tareas'**
  String fsFactDayPart(int count);

  /// No description provided for @fsFactDistinct.
  ///
  /// In es, this message translates to:
  /// **'Productos distintos en 6 meses'**
  String get fsFactDistinct;

  /// No description provided for @fsFactKcal.
  ///
  /// In es, this message translates to:
  /// **'Kcal de media al día'**
  String get fsFactKcal;

  /// No description provided for @fsFactWeight.
  ///
  /// In es, this message translates to:
  /// **'Desde el {date}'**
  String fsFactWeight(String date);

  /// No description provided for @fsByStore.
  ///
  /// In es, this message translates to:
  /// **'Por supermercado'**
  String get fsByStore;

  /// No description provided for @fsByStoreFooter.
  ///
  /// In es, this message translates to:
  /// **'Ticket medio {avg} · {count} tickets en 6 meses'**
  String fsByStoreFooter(String avg, int count);

  /// No description provided for @fsShopDays.
  ///
  /// In es, this message translates to:
  /// **'Qué día compras'**
  String get fsShopDays;

  /// No description provided for @fsShopDaysFooter.
  ///
  /// In es, this message translates to:
  /// **'Tickets por día de la semana, 6 meses'**
  String get fsShopDaysFooter;

  /// No description provided for @fsPrices.
  ///
  /// In es, this message translates to:
  /// **'Precios que cambian'**
  String get fsPrices;

  /// No description provided for @fsPricesFooter.
  ///
  /// In es, this message translates to:
  /// **'En el mismo súper, de la primera a la última compra'**
  String get fsPricesFooter;

  /// No description provided for @fsPriceSince.
  ///
  /// In es, this message translates to:
  /// **'{before} → {now} · desde {date}'**
  String fsPriceSince(String before, String now, String date);

  /// No description provided for @fsCheaper.
  ///
  /// In es, this message translates to:
  /// **'Dónde sale más barato'**
  String get fsCheaper;

  /// No description provided for @fsCheaperRow.
  ///
  /// In es, this message translates to:
  /// **'{cheapStore} {cheap} · {dearStore} {dear}'**
  String fsCheaperRow(
    String cheapStore,
    String cheap,
    String dearStore,
    String dear,
  );

  /// No description provided for @fsCheaperFooter.
  ///
  /// In es, this message translates to:
  /// **'Último precio en cada súper'**
  String get fsCheaperFooter;

  /// No description provided for @fsBoughtMonth.
  ///
  /// In es, this message translates to:
  /// **'Llevas comprado este mes'**
  String get fsBoughtMonth;

  /// No description provided for @fsBoughtFooter.
  ///
  /// In es, this message translates to:
  /// **'Unidades en tus tickets'**
  String get fsBoughtFooter;

  /// No description provided for @fsTopRecipes.
  ///
  /// In es, this message translates to:
  /// **'Lo que más coméis'**
  String get fsTopRecipes;

  /// No description provided for @fsTopRecipesFooter.
  ///
  /// In es, this message translates to:
  /// **'Platos distintos: {now} este mes, {before} el pasado'**
  String fsTopRecipesFooter(int now, int before);

  /// No description provided for @fsTopRecipesEmpty.
  ///
  /// In es, this message translates to:
  /// **'Planifica comidas y verás vuestros platos estrella.'**
  String get fsTopRecipesEmpty;

  /// No description provided for @fsWaste.
  ///
  /// In es, this message translates to:
  /// **'Aprovechado y tirado'**
  String get fsWaste;

  /// No description provided for @fsRescued.
  ///
  /// In es, this message translates to:
  /// **'Aprovechado'**
  String get fsRescued;

  /// No description provided for @fsThrown.
  ///
  /// In es, this message translates to:
  /// **'Tirado'**
  String get fsThrown;

  /// No description provided for @fsMostThrown.
  ///
  /// In es, this message translates to:
  /// **'Lo que más se tira: {list}'**
  String fsMostThrown(String list);

  /// No description provided for @fsWasteFooter.
  ///
  /// In es, this message translates to:
  /// **'Aprovechado: gastado cuando estaba a punto de caducar'**
  String get fsWasteFooter;

  /// No description provided for @fsTaskTop.
  ///
  /// In es, this message translates to:
  /// **'Las tareas que más se hacen'**
  String get fsTaskTop;

  /// No description provided for @fsTaskTopFooter.
  ///
  /// In es, this message translates to:
  /// **'Veces en los últimos 3 meses'**
  String get fsTaskTopFooter;

  /// No description provided for @fsTaskWhen.
  ///
  /// In es, this message translates to:
  /// **'Cuándo se hacen las tareas'**
  String get fsTaskWhen;

  /// No description provided for @fsMorning.
  ///
  /// In es, this message translates to:
  /// **'Mañana'**
  String get fsMorning;

  /// No description provided for @fsAfternoon.
  ///
  /// In es, this message translates to:
  /// **'Tarde'**
  String get fsAfternoon;

  /// No description provided for @fsNight.
  ///
  /// In es, this message translates to:
  /// **'Noche'**
  String get fsNight;

  /// No description provided for @fsTaskWhenFooter.
  ///
  /// In es, this message translates to:
  /// **'El día que más se hace: {day}'**
  String fsTaskWhenFooter(String day);

  /// No description provided for @fsActivity.
  ///
  /// In es, this message translates to:
  /// **'Tu actividad'**
  String get fsActivity;

  /// No description provided for @fsActivityFooter.
  ///
  /// In es, this message translates to:
  /// **'Tareas hechas y comidas apuntadas, 12 semanas'**
  String get fsActivityFooter;

  /// No description provided for @fsActivityA11y.
  ///
  /// In es, this message translates to:
  /// **'{days} días con actividad en {weeks} semanas'**
  String fsActivityA11y(int days, int weeks);

  /// No description provided for @fsStreakNow.
  ///
  /// In es, this message translates to:
  /// **'Racha'**
  String get fsStreakNow;

  /// No description provided for @fsStreakBest.
  ///
  /// In es, this message translates to:
  /// **'Mejor racha'**
  String get fsStreakBest;

  /// No description provided for @fsDaysActive.
  ///
  /// In es, this message translates to:
  /// **'Días activos'**
  String get fsDaysActive;

  /// No description provided for @fsDays.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 día} other{{count} días}}'**
  String fsDays(int count);

  /// No description provided for @fsKcal.
  ///
  /// In es, this message translates to:
  /// **'Tus calorías'**
  String get fsKcal;

  /// No description provided for @fsKcalFooter.
  ///
  /// In es, this message translates to:
  /// **'Últimos 30 días'**
  String get fsKcalFooter;

  /// No description provided for @fsKcalAvg.
  ///
  /// In es, this message translates to:
  /// **'Media'**
  String get fsKcalAvg;

  /// No description provided for @fsKcalLogged.
  ///
  /// In es, this message translates to:
  /// **'Apuntados'**
  String get fsKcalLogged;

  /// No description provided for @fsKcalOnTarget.
  ///
  /// In es, this message translates to:
  /// **'En objetivo'**
  String get fsKcalOnTarget;

  /// No description provided for @fsGoal.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get fsGoal;

  /// No description provided for @fsMacros.
  ///
  /// In es, this message translates to:
  /// **'Proteína {p} % · Hidratos {c} % · Grasa {f} %'**
  String fsMacros(int p, int c, int f);

  /// No description provided for @fsTopFoods.
  ///
  /// In es, this message translates to:
  /// **'Lo que más apuntas: {list}'**
  String fsTopFoods(String list);

  /// No description provided for @fsWeight.
  ///
  /// In es, this message translates to:
  /// **'Tu peso'**
  String get fsWeight;

  /// No description provided for @fsWeightChange.
  ///
  /// In es, this message translates to:
  /// **'{change} desde el {date}'**
  String fsWeightChange(String change, String date);

  /// No description provided for @tskSplitTitle.
  ///
  /// In es, this message translates to:
  /// **'Reparto de la semana'**
  String get tskSplitTitle;

  /// No description provided for @tskSplitBalanced.
  ///
  /// In es, this message translates to:
  /// **'Equilibrado'**
  String get tskSplitBalanced;

  /// No description provided for @tskSplitUneven.
  ///
  /// In es, this message translates to:
  /// **'Algo desigual'**
  String get tskSplitUneven;

  /// No description provided for @tskSplitCount.
  ///
  /// In es, this message translates to:
  /// **'{name} · {count, plural, =1{1 tarea} other{{count} tareas}}'**
  String tskSplitCount(String name, int count);

  /// No description provided for @tskDoneOf.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total} hechas'**
  String tskDoneOf(int done, int total);

  /// No description provided for @tskMaintInDays.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =0{Toca hoy} =1{Toca mañana} other{Toca en {days} días}}'**
  String tskMaintInDays(int days);

  /// No description provided for @warmInList.
  ///
  /// In es, this message translates to:
  /// **'en la lista'**
  String get warmInList;

  /// No description provided for @warmAllDone.
  ///
  /// In es, this message translates to:
  /// **'todo al día'**
  String get warmAllDone;

  /// No description provided for @warmTapToPlan.
  ///
  /// In es, this message translates to:
  /// **'Toca para planificar'**
  String get warmTapToPlan;

  /// No description provided for @hhOwnStores.
  ///
  /// In es, this message translates to:
  /// **'Tus tiendas de barrio'**
  String get hhOwnStores;

  /// No description provided for @hhOwnStoresHint.
  ///
  /// In es, this message translates to:
  /// **'Verdulería, carnicería, mercado… Si escaneas un ticket de una tienda nueva, se añade sola.'**
  String get hhOwnStoresHint;

  /// No description provided for @hhOwnStoreName.
  ///
  /// In es, this message translates to:
  /// **'Nombre (p. ej. Frutería Mari)'**
  String get hhOwnStoreName;

  /// No description provided for @hhOwnStoreAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get hhOwnStoreAdd;

  /// No description provided for @lsTitle.
  ///
  /// In es, this message translates to:
  /// **'Ficha de la tienda'**
  String get lsTitle;

  /// No description provided for @lsAddress.
  ///
  /// In es, this message translates to:
  /// **'Dirección'**
  String get lsAddress;

  /// No description provided for @lsFindAddress.
  ///
  /// In es, this message translates to:
  /// **'Buscar dirección'**
  String get lsFindAddress;

  /// No description provided for @lsHere.
  ///
  /// In es, this message translates to:
  /// **'Estoy aquí'**
  String get lsHere;

  /// No description provided for @lsOpenMaps.
  ///
  /// In es, this message translates to:
  /// **'Ver en Maps'**
  String get lsOpenMaps;

  /// No description provided for @lsPhoto.
  ///
  /// In es, this message translates to:
  /// **'Foto de la tienda'**
  String get lsPhoto;

  /// No description provided for @lsPhotoAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir foto'**
  String get lsPhotoAdd;

  /// No description provided for @lsPhotoChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar foto'**
  String get lsPhotoChange;

  /// No description provided for @lsPhotoRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar foto'**
  String get lsPhotoRemove;

  /// No description provided for @lsShared.
  ///
  /// In es, this message translates to:
  /// **'Que salga a quien busque súpers cerca'**
  String get lsShared;

  /// No description provided for @lsSharedHint.
  ///
  /// In es, this message translates to:
  /// **'Se ven el nombre y dónde está, nunca quién la añadió. Si compartes precios, sus tickets ayudan a otros (siempre anónimos).'**
  String get lsSharedHint;

  /// No description provided for @lsOnMap.
  ///
  /// In es, this message translates to:
  /// **'En el mapa'**
  String get lsOnMap;

  /// No description provided for @lsNoPlace.
  ///
  /// In es, this message translates to:
  /// **'Aún sin ubicación'**
  String get lsNoPlace;

  /// No description provided for @lsNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos esa dirección'**
  String get lsNotFound;

  /// No description provided for @lsRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar tienda'**
  String get lsRemove;

  /// No description provided for @stkNewStore.
  ///
  /// In es, this message translates to:
  /// **'«{name}» añadida a tus tiendas'**
  String stkNewStore(String name);

  /// No description provided for @hhSharePrices.
  ///
  /// In es, this message translates to:
  /// **'Compartir precios de mis tickets'**
  String get hhSharePrices;

  /// No description provided for @hhSharePricesHint.
  ///
  /// In es, this message translates to:
  /// **'Ayuda a que todos tengan precios al día, también de tiendas de barrio. Es anónimo: solo se usa la media cuando 3 o más casas compran lo mismo.'**
  String get hhSharePricesHint;

  /// No description provided for @stEditName.
  ///
  /// In es, this message translates to:
  /// **'Cambiar tu nombre'**
  String get stEditName;

  /// No description provided for @stNameHint.
  ///
  /// In es, this message translates to:
  /// **'Así te verán en tu casa'**
  String get stNameHint;

  /// No description provided for @stNameSaved.
  ///
  /// In es, this message translates to:
  /// **'Nombre guardado'**
  String get stNameSaved;

  /// No description provided for @stSecApp.
  ///
  /// In es, this message translates to:
  /// **'La app'**
  String get stSecApp;

  /// No description provided for @stSecAlerts.
  ///
  /// In es, this message translates to:
  /// **'Avisos'**
  String get stSecAlerts;

  /// No description provided for @stSecHome.
  ///
  /// In es, this message translates to:
  /// **'Tu casa'**
  String get stSecHome;

  /// No description provided for @stSecData.
  ///
  /// In es, this message translates to:
  /// **'Tus datos'**
  String get stSecData;

  /// No description provided for @stSecAccount.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get stSecAccount;

  /// No description provided for @stSecHelp.
  ///
  /// In es, this message translates to:
  /// **'Ayuda'**
  String get stSecHelp;

  /// No description provided for @stLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get stLanguage;

  /// No description provided for @stLanguageAuto.
  ///
  /// In es, this message translates to:
  /// **'El del móvil'**
  String get stLanguageAuto;

  /// No description provided for @stSupport.
  ///
  /// In es, this message translates to:
  /// **'Escribir a soporte'**
  String get stSupport;

  /// No description provided for @stSupportSub.
  ///
  /// In es, this message translates to:
  /// **'Dudas, fallos o ideas para la app'**
  String get stSupportSub;

  /// No description provided for @stPersonalTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu alimentación'**
  String get stPersonalTitle;

  /// No description provided for @stPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Privacidad'**
  String get stPrivacy;

  /// No description provided for @stPrivacySub.
  ///
  /// In es, this message translates to:
  /// **'Qué datos guarda la app y para qué'**
  String get stPrivacySub;

  /// No description provided for @stTerms.
  ///
  /// In es, this message translates to:
  /// **'Condiciones de uso'**
  String get stTerms;

  /// No description provided for @stTermsSub.
  ///
  /// In es, this message translates to:
  /// **'Las normas para usar PrezHome y Pro'**
  String get stTermsSub;

  /// No description provided for @stkCartLeft.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 producto del carrito no sale en el ticket} other{{count} productos del carrito no salen en el ticket}}'**
  String stkCartLeft(int count);

  /// No description provided for @stkCartLeftHint.
  ///
  /// In es, this message translates to:
  /// **'Puede que vengan con otro nombre.'**
  String get stkCartLeftHint;

  /// No description provided for @stkCartLeftDrop.
  ///
  /// In es, this message translates to:
  /// **'Ya venían en el ticket'**
  String get stkCartLeftDrop;

  /// No description provided for @stkCartLeftSave.
  ///
  /// In es, this message translates to:
  /// **'Guardarlos también'**
  String get stkCartLeftSave;

  /// No description provided for @stkCartLeftKeep.
  ///
  /// In es, this message translates to:
  /// **'Dejarlos'**
  String get stkCartLeftKeep;

  /// No description provided for @hwTitle.
  ///
  /// In es, this message translates to:
  /// **'Semana de la casa'**
  String get hwTitle;

  /// No description provided for @hwDaysDone.
  ///
  /// In es, this message translates to:
  /// **'{n} de 7'**
  String hwDaysDone(int n);

  /// No description provided for @hwTodayDone.
  ///
  /// In es, this message translates to:
  /// **'Hoy ya cuenta. Con 6 días se completa.'**
  String get hwTodayDone;

  /// No description provided for @hwTodayPending.
  ///
  /// In es, this message translates to:
  /// **'Tacha una tarea o apunta una comida hoy.'**
  String get hwTodayPending;

  /// No description provided for @hwComplete.
  ///
  /// In es, this message translates to:
  /// **'¡Semana completa! Mira tu colección.'**
  String get hwComplete;

  /// No description provided for @aisleFruitVeg.
  ///
  /// In es, this message translates to:
  /// **'Frutas y verduras'**
  String get aisleFruitVeg;

  /// No description provided for @aisleMeatFish.
  ///
  /// In es, this message translates to:
  /// **'Carnes y pescados'**
  String get aisleMeatFish;

  /// No description provided for @aisleDairy.
  ///
  /// In es, this message translates to:
  /// **'Lácteos'**
  String get aisleDairy;

  /// No description provided for @aisleReady.
  ///
  /// In es, this message translates to:
  /// **'Platos preparados'**
  String get aisleReady;

  /// No description provided for @aisleBakery.
  ///
  /// In es, this message translates to:
  /// **'Panadería'**
  String get aisleBakery;

  /// No description provided for @aisleFrozen.
  ///
  /// In es, this message translates to:
  /// **'Congelados'**
  String get aisleFrozen;

  /// No description provided for @aisleTins.
  ///
  /// In es, this message translates to:
  /// **'Conservas'**
  String get aisleTins;

  /// No description provided for @aislePastaCereal.
  ///
  /// In es, this message translates to:
  /// **'Pastas y cereales'**
  String get aislePastaCereal;

  /// No description provided for @aisleSweets.
  ///
  /// In es, this message translates to:
  /// **'Dulces y snacks'**
  String get aisleSweets;

  /// No description provided for @aisleDrinks.
  ///
  /// In es, this message translates to:
  /// **'Bebidas'**
  String get aisleDrinks;

  /// No description provided for @aisleHygiene.
  ///
  /// In es, this message translates to:
  /// **'Higiene'**
  String get aisleHygiene;

  /// No description provided for @aisleCleaning.
  ///
  /// In es, this message translates to:
  /// **'Limpieza y hogar'**
  String get aisleCleaning;

  /// No description provided for @aisleSpices.
  ///
  /// In es, this message translates to:
  /// **'Condimentos'**
  String get aisleSpices;

  /// No description provided for @aisleOther.
  ///
  /// In es, this message translates to:
  /// **'Sin categorizar'**
  String get aisleOther;

  /// No description provided for @zoneItemCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 producto} other{{count} productos}}'**
  String zoneItemCount(int count);

  /// No description provided for @bpToFreezer.
  ///
  /// In es, this message translates to:
  /// **'Al congelador'**
  String get bpToFreezer;

  /// No description provided for @bpToFridge.
  ///
  /// In es, this message translates to:
  /// **'A la nevera'**
  String get bpToFridge;

  /// No description provided for @bpSameDay.
  ///
  /// In es, this message translates to:
  /// **'Lo haces el mismo día'**
  String get bpSameDay;

  /// No description provided for @bpTodayShort.
  ///
  /// In es, this message translates to:
  /// **'hoy'**
  String get bpTodayShort;

  /// No description provided for @bpFreshLine.
  ///
  /// In es, this message translates to:
  /// **'{days} · {minutes} min'**
  String bpFreshLine(String days, int minutes);

  /// No description provided for @keepFreezer.
  ///
  /// In es, this message translates to:
  /// **'Congelador'**
  String get keepFreezer;

  /// No description provided for @keepFridge.
  ///
  /// In es, this message translates to:
  /// **'Nevera'**
  String get keepFridge;

  /// No description provided for @keepFresh.
  ///
  /// In es, this message translates to:
  /// **'Al momento'**
  String get keepFresh;

  /// No description provided for @keepCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Para cocinar en lote'**
  String get keepCardTitle;

  /// No description provided for @keepChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get keepChange;

  /// No description provided for @keepSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Dónde va cada parte'**
  String get keepSheetTitle;

  /// No description provided for @keepSheetHint.
  ///
  /// In es, this message translates to:
  /// **'Lo que elijas aquí se usa al repartir los tápers.'**
  String get keepSheetHint;

  /// No description provided for @keepFreezesBetter.
  ///
  /// In es, this message translates to:
  /// **'{part} (mejora)'**
  String keepFreezesBetter(String part);

  /// No description provided for @keepFridgeOnly.
  ///
  /// In es, this message translates to:
  /// **'{part} ({days, plural, =1{1 día} other{{days} días}})'**
  String keepFridgeOnly(String part, int days);

  /// No description provided for @keepFreshPart.
  ///
  /// In es, this message translates to:
  /// **'{part} ({minutes} min)'**
  String keepFreshPart(String part, int minutes);

  /// No description provided for @keepTipPotato.
  ///
  /// In es, this message translates to:
  /// **'La patata queda arenosa al congelar: añádela al recalentar.'**
  String get keepTipPotato;

  /// No description provided for @keepTipBoiledEgg.
  ///
  /// In es, this message translates to:
  /// **'El huevo cocido se queda gomoso: ponlo al servir.'**
  String get keepTipBoiledEgg;

  /// No description provided for @keepTipCreamSauce.
  ///
  /// In es, this message translates to:
  /// **'La nata o el yogur pueden cortarse: remueve al calentar.'**
  String get keepTipCreamSauce;

  /// No description provided for @keepTipMayo.
  ///
  /// In es, this message translates to:
  /// **'Con mayonesa no se congela.'**
  String get keepTipMayo;

  /// No description provided for @keepTipCrispy.
  ///
  /// In es, this message translates to:
  /// **'Lo frito pierde lo crujiente: fríelo el mismo día.'**
  String get keepTipCrispy;

  /// No description provided for @keepTipRawVeg.
  ///
  /// In es, this message translates to:
  /// **'Lo crudo, el mismo día para que esté fresco.'**
  String get keepTipRawVeg;

  /// No description provided for @keepTipPasta.
  ///
  /// In es, this message translates to:
  /// **'Cuece la pasta mientras se calienta lo demás.'**
  String get keepTipPasta;

  /// No description provided for @keepTipRice.
  ///
  /// In es, this message translates to:
  /// **'El arroz cocido aguanta un día en la nevera: hazlo mientras se calienta lo demás.'**
  String get keepTipRice;

  /// No description provided for @kindFromTaper.
  ///
  /// In es, this message translates to:
  /// **'Del táper'**
  String get kindFromTaper;

  /// No description provided for @homeMakeFresh.
  ///
  /// In es, this message translates to:
  /// **'Haz {part} ({minutes} min)'**
  String homeMakeFresh(String part, int minutes);

  /// No description provided for @thawRateLine.
  ///
  /// In es, this message translates to:
  /// **'{name} descongelado: ¿qué tal estaba?'**
  String thawRateLine(String name);

  /// No description provided for @thawRateTitle.
  ///
  /// In es, this message translates to:
  /// **'{name}: ¿qué tal estaba?'**
  String thawRateTitle(String name);

  /// No description provided for @thawRateHint.
  ///
  /// In es, this message translates to:
  /// **'Era del congelador. Con tu respuesta, la próxima tanda lo guarda donde mejor queda.'**
  String get thawRateHint;

  /// No description provided for @thawRateGood.
  ///
  /// In es, this message translates to:
  /// **'Bien, como recién hecho'**
  String get thawRateGood;

  /// No description provided for @thawRateBad.
  ///
  /// In es, this message translates to:
  /// **'Regular, mejor no congelarlo'**
  String get thawRateBad;

  /// No description provided for @thawRateSaved.
  ///
  /// In es, this message translates to:
  /// **'Hecho: {name} irá a la nevera.'**
  String thawRateSaved(String name);

  /// No description provided for @planStarterRecipes.
  ///
  /// In es, this message translates to:
  /// **'Empezar con recetas caseras'**
  String get planStarterRecipes;

  /// No description provided for @shopPlanEmpty.
  ///
  /// In es, this message translates to:
  /// **'El plan no tiene comidas para estos días. Hazlo en Comida y la compra sale sola.'**
  String get shopPlanEmpty;

  /// No description provided for @stkFromList.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{De tu lista: 1 producto} other{De tu lista: {count} productos}}'**
  String stkFromList(int count);

  /// No description provided for @stkFromListHint.
  ///
  /// In es, this message translates to:
  /// **'Se tachan de la lista al guardar. Desmarca lo que no quieras tachar.'**
  String get stkFromListHint;

  /// No description provided for @stkFromListLeft.
  ///
  /// In es, this message translates to:
  /// **'Quedan {qty} en la lista'**
  String stkFromListLeft(String qty);

  /// No description provided for @stkPackSize.
  ///
  /// In es, this message translates to:
  /// **'Tamaño'**
  String get stkPackSize;

  /// No description provided for @stkPackSizeHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: 500 g o 1,5 L. Lo recordaré la próxima vez'**
  String get stkPackSizeHint;

  /// No description provided for @rdAddIngredients.
  ///
  /// In es, this message translates to:
  /// **'Añadir ingredientes'**
  String get rdAddIngredients;

  /// No description provided for @hhSecHouse.
  ///
  /// In es, this message translates to:
  /// **'La casa'**
  String get hhSecHouse;

  /// No description provided for @hhSecNumbers.
  ///
  /// In es, this message translates to:
  /// **'Dinero y números'**
  String get hhSecNumbers;

  /// No description provided for @hhSecPrices.
  ///
  /// In es, this message translates to:
  /// **'Precios'**
  String get hhSecPrices;

  /// No description provided for @stSecForYou.
  ///
  /// In es, this message translates to:
  /// **'Para ti'**
  String get stSecForYou;

  /// No description provided for @stSecLook.
  ///
  /// In es, this message translates to:
  /// **'Cómo se ve'**
  String get stSecLook;

  /// No description provided for @cmDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'¡A comer!'**
  String get cmDoneTitle;

  /// No description provided for @cmDoneSub.
  ///
  /// In es, this message translates to:
  /// **'{steps, plural, =1{1 paso} other{{steps} pasos}} en {minutes} min'**
  String cmDoneSub(int steps, int minutes);

  /// No description provided for @cmDoneSave.
  ///
  /// In es, this message translates to:
  /// **'Apuntarlo y descontar de casa'**
  String get cmDoneSave;

  /// No description provided for @cmDoneLater.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get cmDoneLater;

  /// No description provided for @cmFinish.
  ///
  /// In es, this message translates to:
  /// **'Terminar'**
  String get cmFinish;

  /// No description provided for @swSaveWeek.
  ///
  /// In es, this message translates to:
  /// **'Guardar esta semana'**
  String get swSaveWeek;

  /// No description provided for @swSavedWeeks.
  ///
  /// In es, this message translates to:
  /// **'Semanas guardadas'**
  String get swSavedWeeks;

  /// No description provided for @swDefaultName.
  ///
  /// In es, this message translates to:
  /// **'Semana del {date}'**
  String swDefaultName(String date);

  /// No description provided for @swNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: Semana de invierno'**
  String get swNameHint;

  /// No description provided for @swSaved.
  ///
  /// In es, this message translates to:
  /// **'«{name}» guardada. La tienes en ⋯ > Semanas guardadas.'**
  String swSaved(String name);

  /// No description provided for @swEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no has guardado ninguna. Cuando una semana te guste, ⋯ > Guardar esta semana.'**
  String get swEmpty;

  /// No description provided for @swPickHint.
  ///
  /// In es, this message translates to:
  /// **'Toca una para ponerla en esta semana. Luego cambia a mano lo que quieras.'**
  String get swPickHint;

  /// No description provided for @swMeals.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 comida} other{{count} comidas}}'**
  String swMeals(int count);

  /// No description provided for @swApplyTitle.
  ///
  /// In es, this message translates to:
  /// **'Poner «{name}»'**
  String swApplyTitle(String name);

  /// No description provided for @swApplyHint.
  ///
  /// In es, this message translates to:
  /// **'Esta semana ya tiene comidas. ¿Llenas solo los huecos o la sustituyes entera? Las comidas que se repiten se quedan.'**
  String get swApplyHint;

  /// No description provided for @swFillEmpty.
  ///
  /// In es, this message translates to:
  /// **'Solo huecos'**
  String get swFillEmpty;

  /// No description provided for @swReplace.
  ///
  /// In es, this message translates to:
  /// **'Sustituir'**
  String get swReplace;

  /// No description provided for @swNothingToAdd.
  ///
  /// In es, this message translates to:
  /// **'No había huecos libres para esa semana.'**
  String get swNothingToAdd;

  /// No description provided for @phPortion.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto te has comido?'**
  String get phPortion;

  /// No description provided for @recAutoName.
  ///
  /// In es, this message translates to:
  /// **'{key, select, winter{De invierno} summer{De verano} spoon{De cuchara} beef{Con ternera} chicken{Con pollo} pork{Con cerdo} fish{Pescado y marisco} legumes{Legumbres} pasta{Pasta} rice{Arroces} oven{Al horno} airfryer{En freidora de aire} other{Otras}}'**
  String recAutoName(String key);

  /// No description provided for @recAutoTag.
  ///
  /// In es, this message translates to:
  /// **'Automática'**
  String get recAutoTag;

  /// No description provided for @recYourBook.
  ///
  /// In es, this message translates to:
  /// **'Tu recetario'**
  String get recYourBook;

  /// No description provided for @recViewList.
  ///
  /// In es, this message translates to:
  /// **'Lista'**
  String get recViewList;

  /// No description provided for @recViewPhotos.
  ///
  /// In es, this message translates to:
  /// **'Fotos'**
  String get recViewPhotos;

  /// No description provided for @recSortUsual.
  ///
  /// In es, this message translates to:
  /// **'Las que más hacéis'**
  String get recSortUsual;

  /// No description provided for @recFilterTitle.
  ///
  /// In es, this message translates to:
  /// **'Filtrar recetas'**
  String get recFilterTitle;

  /// No description provided for @recFilterDone.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get recFilterDone;

  /// No description provided for @recOrganize.
  ///
  /// In es, this message translates to:
  /// **'Organizar'**
  String get recOrganize;

  /// No description provided for @recOrganizeTitle.
  ///
  /// In es, this message translates to:
  /// **'Organizar recetario'**
  String get recOrganizeTitle;

  /// No description provided for @recOrganizeHint.
  ///
  /// In es, this message translates to:
  /// **'Arrastra para cambiar el orden y oculta lo que no uses. Es igual para toda tu casa.'**
  String get recOrganizeHint;

  /// No description provided for @recOrganizeAutoHint.
  ///
  /// In es, this message translates to:
  /// **'Las automáticas las rellena la app sola con tus recetas. Si quieres elegir tú cuáles van, conviértela en tuya desde su menú.'**
  String get recOrganizeAutoHint;

  /// No description provided for @recSecOwnSub.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 receta} other{{count} recetas}} · tuya'**
  String recSecOwnSub(int count);

  /// No description provided for @recSecAutoSub.
  ///
  /// In es, this message translates to:
  /// **'Automática · {count, plural, =1{1 receta} other{{count} recetas}}'**
  String recSecAutoSub(int count);

  /// No description provided for @recSecOutOfSeason.
  ///
  /// In es, this message translates to:
  /// **'Automática · fuera de temporada'**
  String get recSecOutOfSeason;

  /// No description provided for @recSuggestText.
  ///
  /// In es, this message translates to:
  /// **'Tienes {count} recetas que encajan en «{name}». ¿Las juntamos en una sección tuya?'**
  String recSuggestText(int count, String name);

  /// No description provided for @recSuggestCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear sección'**
  String get recSuggestCreate;

  /// No description provided for @recSuggestLater.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get recSuggestLater;

  /// No description provided for @recNewSection.
  ///
  /// In es, this message translates to:
  /// **'Nueva sección'**
  String get recNewSection;

  /// No description provided for @recSectionNameHint.
  ///
  /// In es, this message translates to:
  /// **'Recetas de la abuela, Cocidos…'**
  String get recSectionNameHint;

  /// No description provided for @recSectionName.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la sección'**
  String get recSectionName;

  /// No description provided for @recSaveIn.
  ///
  /// In es, this message translates to:
  /// **'Guardar en…'**
  String get recSaveIn;

  /// No description provided for @recSaveInHint.
  ///
  /// In es, this message translates to:
  /// **'Puede estar en varias a la vez.'**
  String get recSaveInHint;

  /// No description provided for @recSaveInNone.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes secciones tuyas. Crea la primera, por ejemplo «Recetas de la abuela».'**
  String get recSaveInNone;

  /// No description provided for @recAlsoAuto.
  ///
  /// In es, this message translates to:
  /// **'Ya sale sola en: {names}.'**
  String recAlsoAuto(String names);

  /// No description provided for @recDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get recDone;

  /// No description provided for @recSecRename.
  ///
  /// In es, this message translates to:
  /// **'Cambiar nombre'**
  String get recSecRename;

  /// No description provided for @recSecAddRecipes.
  ///
  /// In es, this message translates to:
  /// **'Añadir recetas'**
  String get recSecAddRecipes;

  /// No description provided for @recSecPlan.
  ///
  /// In es, this message translates to:
  /// **'Planificar con estas'**
  String get recSecPlan;

  /// No description provided for @recSecMakeOwn.
  ///
  /// In es, this message translates to:
  /// **'Hacerla mía'**
  String get recSecMakeOwn;

  /// No description provided for @recSecHide.
  ///
  /// In es, this message translates to:
  /// **'Ocultar sección'**
  String get recSecHide;

  /// No description provided for @recSecDelete.
  ///
  /// In es, this message translates to:
  /// **'Borrar sección'**
  String get recSecDelete;

  /// No description provided for @recSecDeleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar la sección «{name}»? Las recetas no se borran.'**
  String recSecDeleteConfirm(String name);

  /// No description provided for @recSecRemoveFrom.
  ///
  /// In es, this message translates to:
  /// **'Quitar de «{name}»'**
  String recSecRemoveFrom(String name);

  /// No description provided for @recSecEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no tiene recetas. Añádelas aquí o desde cada receta con «Guardar en…».'**
  String get recSecEmpty;

  /// No description provided for @recPickTitle.
  ///
  /// In es, this message translates to:
  /// **'Añadir a «{name}»'**
  String recPickTitle(String name);

  /// No description provided for @recPickSave.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Guardar} =1{Guardar 1 receta} other{Guardar {count} recetas}}'**
  String recPickSave(int count);

  /// No description provided for @recPlanFocusTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Rehacer el plan dando prioridad a «{name}»?'**
  String recPlanFocusTitle(String name);

  /// No description provided for @recPlanFocusBody.
  ///
  /// In es, this message translates to:
  /// **'Eliges para cuánto tiempo y el plan tira sobre todo de estas recetas. Los huecos que no cubran se rellenan con el resto.'**
  String get recPlanFocusBody;

  /// No description provided for @recPlanFocusGo.
  ///
  /// In es, this message translates to:
  /// **'Elegir fechas'**
  String get recPlanFocusGo;

  /// No description provided for @planFocusOn.
  ///
  /// In es, this message translates to:
  /// **'Con prioridad para «{name}»'**
  String planFocusOn(String name);

  /// No description provided for @recShowSection.
  ///
  /// In es, this message translates to:
  /// **'Mostrar'**
  String get recShowSection;

  /// No description provided for @recHideSection.
  ///
  /// In es, this message translates to:
  /// **'Ocultar'**
  String get recHideSection;

  /// No description provided for @recSecMenu.
  ///
  /// In es, this message translates to:
  /// **'Opciones de la sección'**
  String get recSecMenu;

  /// No description provided for @ppTitle.
  ///
  /// In es, this message translates to:
  /// **'Foto de la nevera'**
  String get ppTitle;

  /// No description provided for @ppMenu.
  ///
  /// In es, this message translates to:
  /// **'Foto de la nevera o la despensa'**
  String get ppMenu;

  /// No description provided for @ppMenuHint.
  ///
  /// In es, this message translates to:
  /// **'Revisas lo que sale antes de guardarlo'**
  String get ppMenuHint;

  /// No description provided for @ppStartTitle.
  ///
  /// In es, this message translates to:
  /// **'Haz una foto a la nevera o la despensa'**
  String get ppStartTitle;

  /// No description provided for @ppStartSub.
  ///
  /// In es, this message translates to:
  /// **'Saldrá una lista con lo que se ve. Eliges qué guardar, cuántos y dónde.'**
  String get ppStartSub;

  /// No description provided for @ppLooking.
  ///
  /// In es, this message translates to:
  /// **'Mirando lo que hay…'**
  String get ppLooking;

  /// No description provided for @ppCantRead.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer la foto'**
  String get ppCantRead;

  /// No description provided for @ppSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar'**
  String get ppSaveError;

  /// No description provided for @ppReview.
  ///
  /// In es, this message translates to:
  /// **'Revisa lo que se ve'**
  String get ppReview;

  /// No description provided for @ppReviewSub.
  ///
  /// In es, this message translates to:
  /// **'Puede faltar algo o haber un nombre mal, y las fechas son aproximadas.'**
  String get ppReviewSub;

  /// No description provided for @ppPlace.
  ///
  /// In es, this message translates to:
  /// **'La foto es de'**
  String get ppPlace;

  /// No description provided for @ppNothing.
  ///
  /// In es, this message translates to:
  /// **'No se ha reconocido ningún producto. Añádelos a mano.'**
  String get ppNothing;

  /// No description provided for @ppAddRow.
  ///
  /// In es, this message translates to:
  /// **'Añadir producto'**
  String get ppAddRow;

  /// No description provided for @ppChangeZone.
  ///
  /// In es, this message translates to:
  /// **'Cambiar dónde se guarda'**
  String get ppChangeZone;

  /// No description provided for @ppChangeDate.
  ///
  /// In es, this message translates to:
  /// **'Cambiar la fecha'**
  String get ppChangeDate;

  /// No description provided for @ppNoDate.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha'**
  String get ppNoDate;

  /// No description provided for @ppHave.
  ///
  /// In es, this message translates to:
  /// **'Ya lo tienes'**
  String get ppHave;

  /// No description provided for @ppName.
  ///
  /// In es, this message translates to:
  /// **'Producto'**
  String get ppName;

  /// No description provided for @ppLess.
  ///
  /// In es, this message translates to:
  /// **'Uno menos'**
  String get ppLess;

  /// No description provided for @ppMore.
  ///
  /// In es, this message translates to:
  /// **'Uno más'**
  String get ppMore;

  /// No description provided for @ppExpires.
  ///
  /// In es, this message translates to:
  /// **'hasta el {date}'**
  String ppExpires(String date);

  /// No description provided for @ppBestBefore.
  ///
  /// In es, this message translates to:
  /// **'congelado, hasta el {date}'**
  String ppBestBefore(String date);

  /// No description provided for @ppSave.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Guardar 1 producto en casa} other{Guardar {count} productos en casa}}'**
  String ppSave(int count);

  /// No description provided for @ppAdded.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 producto guardado en casa} other{{count} productos guardados en casa}}'**
  String ppAdded(int count);

  /// No description provided for @bwMenu.
  ///
  /// In es, this message translates to:
  /// **'Semana equilibrada a medida'**
  String get bwMenu;

  /// No description provided for @bwTitle.
  ///
  /// In es, this message translates to:
  /// **'Semana equilibrada'**
  String get bwTitle;

  /// No description provided for @bwExplain.
  ///
  /// In es, this message translates to:
  /// **'Te preparo esta semana con recetas nuevas, pensadas para quien vive en casa: edad, objetivo, calorías, alergias y lo que no os gusta. Legumbre, pescado y huevo repartidos y verdura cada día.\n\nSustituye las comidas de esta semana (las que se repiten se quedan) y rehace la compra. Usa 1 semana a medida del mes.'**
  String get bwExplain;

  /// No description provided for @bwGo.
  ///
  /// In es, this message translates to:
  /// **'Prepárala'**
  String get bwGo;

  /// No description provided for @bwWorking.
  ///
  /// In es, this message translates to:
  /// **'Preparando una semana equilibrada… tarda hasta un minuto.'**
  String get bwWorking;

  /// No description provided for @bwDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 comida en tu semana} other{{count} comidas en tu semana}}'**
  String bwDoneTitle(int count);

  /// No description provided for @bwDoneHint.
  ///
  /// In es, this message translates to:
  /// **'Son recetas nuevas: no salen en Recetas hasta que las guardes desde la propia receta. Cambia a mano la comida que quieras.'**
  String get bwDoneHint;

  /// No description provided for @bwTrialHint.
  ///
  /// In es, this message translates to:
  /// **'Receta nueva de tu semana equilibrada. ¿Te la quedas?'**
  String get bwTrialHint;

  /// No description provided for @bwKeep.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get bwKeep;

  /// No description provided for @bwKept.
  ///
  /// In es, this message translates to:
  /// **'Guardada en tus recetas'**
  String get bwKept;

  /// No description provided for @phEditFood.
  ///
  /// In es, this message translates to:
  /// **'Corregir alimento'**
  String get phEditFood;

  /// No description provided for @phLess.
  ///
  /// In es, this message translates to:
  /// **'10 g menos'**
  String get phLess;

  /// No description provided for @phMore.
  ///
  /// In es, this message translates to:
  /// **'10 g más'**
  String get phMore;

  /// No description provided for @onbMe.
  ///
  /// In es, this message translates to:
  /// **'Tú'**
  String get onbMe;

  /// No description provided for @onbMeNamed.
  ///
  /// In es, this message translates to:
  /// **'{name} (tú)'**
  String onbMeNamed(String name);

  /// No description provided for @onbMeHint.
  ///
  /// In es, this message translates to:
  /// **'Toca para poner tu nombre'**
  String get onbMeHint;

  /// No description provided for @onbAddPerson.
  ///
  /// In es, this message translates to:
  /// **'Añadir a alguien'**
  String get onbAddPerson;

  /// No description provided for @onbPersonName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get onbPersonName;

  /// No description provided for @onbYourName.
  ///
  /// In es, this message translates to:
  /// **'Tu nombre'**
  String get onbYourName;

  /// No description provided for @onbRemovePerson.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get onbRemovePerson;

  /// No description provided for @onbBornIn.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo nació?'**
  String get onbBornIn;

  /// No description provided for @ageGroup.
  ///
  /// In es, this message translates to:
  /// **'{group, select, baby{Bebé (menos de 3 años)} child{Niño o niña (3 a 12)} teen{Adolescente} other{Adulto}}'**
  String ageGroup(String group);

  /// No description provided for @ageGroupShort.
  ///
  /// In es, this message translates to:
  /// **'{group, select, baby{Bebé} child{Niño o niña} teen{Adolescente} other{Adulto}}'**
  String ageGroupShort(String group);

  /// No description provided for @ageMonths.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 mes} other{{count} meses}}'**
  String ageMonths(int count);

  /// No description provided for @ageYears.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 año} other{{count} años}}'**
  String ageYears(int count);

  /// No description provided for @onbYou.
  ///
  /// In es, this message translates to:
  /// **'Tú'**
  String get onbYou;

  /// No description provided for @onbNewPerson.
  ///
  /// In es, this message translates to:
  /// **'Alguien más en casa'**
  String get onbNewPerson;

  /// No description provided for @onbAgeTitle.
  ///
  /// In es, this message translates to:
  /// **'Edad'**
  String get onbAgeTitle;

  /// No description provided for @ageGroupRange.
  ///
  /// In es, this message translates to:
  /// **'{group, select, baby{Hasta 3 años} child{De 3 a 12} teen{De 12 a 17} other{18 o más}}'**
  String ageGroupRange(String group);

  /// No description provided for @onbCookTimeTitle.
  ///
  /// In es, this message translates to:
  /// **'Entre semana, para cocinar tenéis'**
  String get onbCookTimeTitle;

  /// No description provided for @onbAppliancesTitle.
  ///
  /// In es, this message translates to:
  /// **'En la cocina hay'**
  String get onbAppliancesTitle;

  /// No description provided for @onbSummaryEditHint.
  ///
  /// In es, this message translates to:
  /// **'Toca cualquier línea para cambiarla.'**
  String get onbSummaryEditHint;

  /// No description provided for @onbSumGoalsNone.
  ///
  /// In es, this message translates to:
  /// **'Un poco de todo'**
  String get onbSumGoalsNone;

  /// No description provided for @onbSumGoalsSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que quieres quitarte de la cabeza'**
  String get onbSumGoalsSub;

  /// No description provided for @onbSumBasicKitchen.
  ///
  /// In es, this message translates to:
  /// **'Fuego y olla'**
  String get onbSumBasicKitchen;

  /// No description provided for @onbSumFoodSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que no se come en casa'**
  String get onbSumFoodSub;

  /// No description provided for @onbSumNoStores.
  ///
  /// In es, this message translates to:
  /// **'Sin súper elegido'**
  String get onbSumNoStores;

  /// No description provided for @fsTitle.
  ///
  /// In es, this message translates to:
  /// **'Primeros pasos'**
  String get fsTitle;

  /// No description provided for @fsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Lo justo para que la app te sirva desde hoy.'**
  String get fsSubtitle;

  /// No description provided for @fsProgress.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total}'**
  String fsProgress(int done, int total);

  /// No description provided for @fsHide.
  ///
  /// In es, this message translates to:
  /// **'Ocultar'**
  String get fsHide;

  /// No description provided for @fsPlan.
  ///
  /// In es, this message translates to:
  /// **'Mira tu semana de comidas'**
  String get fsPlan;

  /// No description provided for @fsPlanSub.
  ///
  /// In es, this message translates to:
  /// **'Cambia lo que no te apetezca.'**
  String get fsPlanSub;

  /// No description provided for @fsList.
  ///
  /// In es, this message translates to:
  /// **'Repasa la lista de la compra'**
  String get fsList;

  /// No description provided for @fsListSub.
  ///
  /// In es, this message translates to:
  /// **'Sale sola del plan. Quita lo que ya tengas.'**
  String get fsListSub;

  /// No description provided for @fsPantry.
  ///
  /// In es, this message translates to:
  /// **'Mira qué tienes en casa'**
  String get fsPantry;

  /// No description provided for @fsPantrySub.
  ///
  /// In es, this message translates to:
  /// **'Apunta lo que hay y no lo comprarás dos veces.'**
  String get fsPantrySub;

  /// No description provided for @fsInvite.
  ///
  /// In es, this message translates to:
  /// **'Invita a quien vive contigo'**
  String get fsInvite;

  /// No description provided for @fsInviteSub.
  ///
  /// In es, this message translates to:
  /// **'Compartiréis plan, lista y tareas.'**
  String get fsInviteSub;

  /// No description provided for @hintComidas.
  ///
  /// In es, this message translates to:
  /// **'Aquí está tu semana. Toca una comida para cambiarla o ver la receta.'**
  String get hintComidas;

  /// No description provided for @hintCompra.
  ///
  /// In es, this message translates to:
  /// **'Lo que tachas va al carrito. Al volver, «Guardar en casa» y pasa a En casa.'**
  String get hintCompra;

  /// No description provided for @hintTareas.
  ///
  /// In es, this message translates to:
  /// **'Toca una tarea para marcarla hecha. Las que se repiten vuelven solas.'**
  String get hintTareas;

  /// No description provided for @hintOk.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get hintOk;

  /// No description provided for @tourSkip.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get tourSkip;

  /// No description provided for @tourNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get tourNext;

  /// No description provided for @tourBack.
  ///
  /// In es, this message translates to:
  /// **'Atrás'**
  String get tourBack;

  /// No description provided for @tourDone.
  ///
  /// In es, this message translates to:
  /// **'Empezar'**
  String get tourDone;

  /// No description provided for @tourHoyTitle.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get tourHoyTitle;

  /// No description provided for @tourHoyBody.
  ///
  /// In es, this message translates to:
  /// **'Tu día de un vistazo: qué se come, qué toca hacer y qué caduca pronto.'**
  String get tourHoyBody;

  /// No description provided for @tourComidaTitle.
  ///
  /// In es, this message translates to:
  /// **'Comida'**
  String get tourComidaTitle;

  /// No description provided for @tourComidaBody.
  ///
  /// In es, this message translates to:
  /// **'Tu semana de comidas. Toca una para cambiarla, ver la receta o cocinarla paso a paso.'**
  String get tourComidaBody;

  /// No description provided for @tourListaTitle.
  ///
  /// In es, this message translates to:
  /// **'Lista de la compra'**
  String get tourListaTitle;

  /// No description provided for @tourListaBody.
  ///
  /// In es, this message translates to:
  /// **'Sale sola del plan. Lo que tachas va al carrito y, al guardar, pasa a En casa.'**
  String get tourListaBody;

  /// No description provided for @tourEnCasaTitle.
  ///
  /// In es, this message translates to:
  /// **'En casa'**
  String get tourEnCasaTitle;

  /// No description provided for @tourEnCasaBody.
  ///
  /// In es, this message translates to:
  /// **'Lo que tienes por zonas y cuándo caduca, para no comprar dos veces.'**
  String get tourEnCasaBody;

  /// No description provided for @tourTareasTitle.
  ///
  /// In es, this message translates to:
  /// **'Casa'**
  String get tourTareasTitle;

  /// No description provided for @tourTareasBody.
  ///
  /// In es, this message translates to:
  /// **'Las tareas y todo lo de casa: mascotas, facturas, plantas o el coche. Lo que se repite vuelve solo.'**
  String get tourTareasBody;

  /// No description provided for @tourMasTitle.
  ///
  /// In es, this message translates to:
  /// **'El botón +'**
  String get tourMasTitle;

  /// No description provided for @tourMasBody.
  ///
  /// In es, this message translates to:
  /// **'Para apuntar lo que sea desde cualquier pantalla: algo que falta, una tarea, el ticket del súper o la foto de un plato.'**
  String get tourMasBody;

  /// No description provided for @tourCasaTitle.
  ///
  /// In es, this message translates to:
  /// **'Y cuando quieras, más'**
  String get tourCasaTitle;

  /// No description provided for @tourCasaBody.
  ///
  /// In es, this message translates to:
  /// **'Mascotas, facturas, plantas o el coche se encienden en {home} > {extras}. Este tour está en {settings} > {help}.'**
  String tourCasaBody(String home, String extras, String settings, String help);

  /// No description provided for @stTour.
  ///
  /// In es, this message translates to:
  /// **'Ver el tour de la app'**
  String get stTour;

  /// No description provided for @stTourSub.
  ///
  /// In es, this message translates to:
  /// **'Un repaso rápido de cada pestaña'**
  String get stTourSub;

  /// No description provided for @pqTitle.
  ///
  /// In es, this message translates to:
  /// **'Peques'**
  String get pqTitle;

  /// No description provided for @pqAgeTitle.
  ///
  /// In es, this message translates to:
  /// **'Ojo a su edad'**
  String get pqAgeTitle;

  /// No description provided for @pqDoctor.
  ///
  /// In es, this message translates to:
  /// **'Guía general basada en la AEP y la AESAN. Ante cualquier duda, pregunta a su pediatra.'**
  String get pqDoctor;

  /// No description provided for @pqRule.
  ///
  /// In es, this message translates to:
  /// **'{rule, select, milkOnly{Hasta los 6 meses, solo leche (materna o de fórmula). Su pediatra te dirá cuándo empezar con lo demás.} honey{Nada de miel antes del año.} saltSugar{Sin sal ni azúcar añadidos hasta el año.} cowMilk{La leche de vaca, todavía no como bebida (hasta el año).} leafy{Ni espinacas ni acelgas antes del año.} bigFish{Nada de pez espada, tiburón, atún rojo ni lucio hasta los 3 años.} bigFishLimit{Pez espada, tiburón, atún rojo o lucio: como mucho 50 g a la semana hasta los 12 años.} nuts{Frutos secos solo molidos o en crema, nunca enteros, hasta los 5 años.} other{Uvas, tomates cherry y aceitunas, siempre cortados en cuartos a lo largo.}}'**
  String pqRule(String rule);

  /// No description provided for @pqFoodsTitle.
  ///
  /// In es, this message translates to:
  /// **'Alimentos nuevos'**
  String get pqFoodsTitle;

  /// No description provided for @pqTriedCount.
  ///
  /// In es, this message translates to:
  /// **'{n} de {total} probados'**
  String pqTriedCount(int n, int total);

  /// No description provided for @pqFoodsHint.
  ///
  /// In es, this message translates to:
  /// **'Toca lo que ya ha probado y verás de un vistazo lo que falta.'**
  String get pqFoodsHint;

  /// No description provided for @pqFoodGroup.
  ///
  /// In es, this message translates to:
  /// **'{group, select, allergen{Alérgenos} veg{Verduras} fruit{Frutas} other{Y además}}'**
  String pqFoodGroup(String group);

  /// No description provided for @pqAllergenHint.
  ///
  /// In es, this message translates to:
  /// **'De uno en uno, con unos días entre uno nuevo y el siguiente.'**
  String get pqAllergenHint;

  /// No description provided for @pqFood.
  ///
  /// In es, this message translates to:
  /// **'{food, select, egg{Huevo} fish{Pescado blanco} gluten{Gluten (pan, pasta)} dairy{Yogur natural} peanut{Crema de cacahuete} nuts{Frutos secos molidos} soy{Soja} sesame{Sésamo (tahini)} zucchini{Calabacín} carrot{Zanahoria} pumpkin{Calabaza} broccoli{Brócoli} potato{Patata} greenBeans{Judías verdes} banana{Plátano} pear{Pera} apple{Manzana} avocado{Aguacate} orange{Naranja} strawberry{Fresas} chicken{Pollo} beef{Ternera} lentils{Lentejas} chickpeas{Garbanzos} rice{Arroz} other{Avena}}'**
  String pqFood(String food);

  /// No description provided for @pqBabyTitle.
  ///
  /// In es, this message translates to:
  /// **'Lo del bebé'**
  String get pqBabyTitle;

  /// No description provided for @pqBabyHint.
  ///
  /// In es, this message translates to:
  /// **'Lo que se acaba sin avisar. Un toque y va a la lista.'**
  String get pqBabyHint;

  /// No description provided for @pqBabyItem.
  ///
  /// In es, this message translates to:
  /// **'{item, select, diapers{Pañales} wipes{Toallitas} formula{Leche de fórmula} other{Crema del pañal}}'**
  String pqBabyItem(String item);

  /// No description provided for @pqAddToList.
  ///
  /// In es, this message translates to:
  /// **'A la lista'**
  String get pqAddToList;

  /// No description provided for @pqInList.
  ///
  /// In es, this message translates to:
  /// **'En la lista'**
  String get pqInList;

  /// No description provided for @pqAdded.
  ///
  /// In es, this message translates to:
  /// **'{name}, a la lista'**
  String pqAdded(String name);

  /// No description provided for @pqOpen.
  ///
  /// In es, this message translates to:
  /// **'Abrir Peques'**
  String get pqOpen;

  /// No description provided for @stDrawings.
  ///
  /// In es, this message translates to:
  /// **'Dibujos en el día a día'**
  String get stDrawings;

  /// No description provided for @stDrawingsSub.
  ///
  /// In es, this message translates to:
  /// **'El gato y los dibujos (Hoy, Comida, Compra, Casa). Sin ellos, más sobria.'**
  String get stDrawingsSub;

  /// No description provided for @homeDayRing.
  ///
  /// In es, this message translates to:
  /// **'Hoy llevas {done} de {total} tareas'**
  String homeDayRing(int done, int total);

  /// No description provided for @homeDayRingToday.
  ///
  /// In es, this message translates to:
  /// **'hoy'**
  String get homeDayRingToday;

  /// No description provided for @onbStyleTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo la quieres ver?'**
  String get onbStyleTitle;

  /// No description provided for @onbStyleDrawings.
  ///
  /// In es, this message translates to:
  /// **'Con dibujos'**
  String get onbStyleDrawings;

  /// No description provided for @onbStyleDrawingsSub.
  ///
  /// In es, this message translates to:
  /// **'Hoy y la compra, ilustrados'**
  String get onbStyleDrawingsSub;

  /// No description provided for @onbStyleSober.
  ///
  /// In es, this message translates to:
  /// **'Sobria'**
  String get onbStyleSober;

  /// No description provided for @onbStyleSoberSub.
  ///
  /// In es, this message translates to:
  /// **'Limpia, solo lo justo'**
  String get onbStyleSoberSub;

  /// No description provided for @onbStyleHint.
  ///
  /// In es, this message translates to:
  /// **'Lo puedes cambiar cuando quieras en Ajustes.'**
  String get onbStyleHint;

  /// No description provided for @dlyTitle.
  ///
  /// In es, this message translates to:
  /// **'Lo de cada día'**
  String get dlyTitle;

  /// No description provided for @dlyTileSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que haces o tomáis a diario: kéfir, pan, café…'**
  String get dlyTileSub;

  /// No description provided for @dlyEmpty.
  ///
  /// In es, this message translates to:
  /// **'Apunta lo que haces o tomáis cada día. La app lo lleva sola: lo descuenta de En casa, lo apunta en el diario y te avisa en la compra antes de que se acabe.'**
  String get dlyEmpty;

  /// No description provided for @dlyAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get dlyAdd;

  /// No description provided for @dlyNew.
  ///
  /// In es, this message translates to:
  /// **'Nuevo'**
  String get dlyNew;

  /// No description provided for @dlyName.
  ///
  /// In es, this message translates to:
  /// **'Qué es'**
  String get dlyName;

  /// No description provided for @dlyNameHint.
  ///
  /// In es, this message translates to:
  /// **'Kéfir, pan, café…'**
  String get dlyNameHint;

  /// No description provided for @dlyMade.
  ///
  /// In es, this message translates to:
  /// **'Lo hago yo'**
  String get dlyMade;

  /// No description provided for @dlyBought.
  ///
  /// In es, this message translates to:
  /// **'Lo compro'**
  String get dlyBought;

  /// No description provided for @dlyRecipe.
  ///
  /// In es, this message translates to:
  /// **'Receta'**
  String get dlyRecipe;

  /// No description provided for @dlyRecipeNone.
  ///
  /// In es, this message translates to:
  /// **'Sin receta'**
  String get dlyRecipeNone;

  /// No description provided for @dlyRecipeHint.
  ///
  /// In es, this message translates to:
  /// **'Al marcarlo hecho, gasta sus ingredientes de En casa'**
  String get dlyRecipeHint;

  /// No description provided for @dlySearchRecipe.
  ///
  /// In es, this message translates to:
  /// **'Buscar receta'**
  String get dlySearchRecipe;

  /// No description provided for @dlyEvery.
  ///
  /// In es, this message translates to:
  /// **'Cada cuánto lo haces'**
  String get dlyEvery;

  /// No description provided for @dlyEveryDays.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Todos los días} other{Cada {count} días}}'**
  String dlyEveryDays(int count);

  /// No description provided for @dlyLess.
  ///
  /// In es, this message translates to:
  /// **'Menos'**
  String get dlyLess;

  /// No description provided for @dlyMore.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get dlyMore;

  /// No description provided for @dlyBatch.
  ///
  /// In es, this message translates to:
  /// **'Cuánto sale cada vez'**
  String get dlyBatch;

  /// No description provided for @dlyUnit.
  ///
  /// In es, this message translates to:
  /// **'Cómo lo cuentas'**
  String get dlyUnit;

  /// No description provided for @dlyPortion.
  ///
  /// In es, this message translates to:
  /// **'Cuánto toma cada persona al día'**
  String get dlyPortion;

  /// No description provided for @dlyWho.
  ///
  /// In es, this message translates to:
  /// **'Quién lo toma'**
  String get dlyWho;

  /// No description provided for @dlyMeal.
  ///
  /// In es, this message translates to:
  /// **'Cuándo'**
  String get dlyMeal;

  /// No description provided for @dlyMe.
  ///
  /// In es, this message translates to:
  /// **'Yo'**
  String get dlyMe;

  /// No description provided for @dlyDiary.
  ///
  /// In es, this message translates to:
  /// **'Apuntarlo en mi diario'**
  String get dlyDiary;

  /// No description provided for @dlyDiarySub.
  ///
  /// In es, this message translates to:
  /// **'Cada día, a su hora'**
  String get dlyDiarySub;

  /// No description provided for @dlyKcal.
  ///
  /// In es, this message translates to:
  /// **'Por toma'**
  String get dlyKcal;

  /// No description provided for @dlyActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get dlyActive;

  /// No description provided for @dlyActiveSub.
  ///
  /// In es, this message translates to:
  /// **'Apágalo si lo dejas una temporada'**
  String get dlyActiveSub;

  /// No description provided for @dlyPaused.
  ///
  /// In es, this message translates to:
  /// **'En pausa'**
  String get dlyPaused;

  /// No description provided for @dlyEach.
  ///
  /// In es, this message translates to:
  /// **'{qty} cada uno'**
  String dlyEach(String qty);

  /// No description provided for @dlyPeople.
  ///
  /// In es, this message translates to:
  /// **'{count} personas'**
  String dlyPeople(int count);

  /// No description provided for @dlyDeleteQ.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar {name}?'**
  String dlyDeleteQ(String name);

  /// No description provided for @dlyDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get dlyDone;

  /// No description provided for @dlyDue.
  ///
  /// In es, this message translates to:
  /// **'Toca hacerlo hoy'**
  String get dlyDue;

  /// No description provided for @dlyMadeToday.
  ///
  /// In es, this message translates to:
  /// **'Hecho hoy'**
  String get dlyMadeToday;

  /// No description provided for @dlyNext.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Toca mañana} other{Toca en {count} días}}'**
  String dlyNext(int count);

  /// No description provided for @dlyMadeSnack.
  ///
  /// In es, this message translates to:
  /// **'{name}: hecho'**
  String dlyMadeSnack(String name);

  /// No description provided for @dlyUsed.
  ///
  /// In es, this message translates to:
  /// **'Gastado: {list}'**
  String dlyUsed(String list);

  /// No description provided for @dlyToFridge.
  ///
  /// In es, this message translates to:
  /// **'{qty} a la nevera'**
  String dlyToFridge(String qty);

  /// No description provided for @dlyShopFor.
  ///
  /// In es, this message translates to:
  /// **'Para hacer {name}'**
  String dlyShopFor(String name);

  /// No description provided for @dlyShopDaily.
  ///
  /// In es, this message translates to:
  /// **'Lo tomáis cada día'**
  String get dlyShopDaily;

  /// No description provided for @dlyFromRecipe.
  ///
  /// In es, this message translates to:
  /// **'Lo hago cada día'**
  String get dlyFromRecipe;

  /// No description provided for @xtTile.
  ///
  /// In es, this message translates to:
  /// **'Más cosas de casa'**
  String get xtTile;

  /// No description provided for @xtTileSub.
  ///
  /// In es, this message translates to:
  /// **'Mascotas, facturas y viajes'**
  String get xtTileSub;

  /// No description provided for @xtTileAll.
  ///
  /// In es, this message translates to:
  /// **'Elige qué apartados se ven'**
  String get xtTileAll;

  /// No description provided for @xtSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué más hay en tu casa?'**
  String get xtSheetTitle;

  /// No description provided for @xtSheetSub.
  ///
  /// In es, this message translates to:
  /// **'Enciende solo lo que uses. Apagarlo no borra nada.'**
  String get xtSheetSub;

  /// No description provided for @xtPets.
  ///
  /// In es, this message translates to:
  /// **'Mascotas'**
  String get xtPets;

  /// No description provided for @xtPetsSub.
  ///
  /// In es, this message translates to:
  /// **'Comida, veterinario y vacunas'**
  String get xtPetsSub;

  /// No description provided for @xtBills.
  ///
  /// In es, this message translates to:
  /// **'Facturas y contratos'**
  String get xtBills;

  /// No description provided for @xtBillsSub.
  ///
  /// In es, this message translates to:
  /// **'Luz, agua, seguros y renovaciones'**
  String get xtBillsSub;

  /// No description provided for @xtTodayLabel.
  ///
  /// In es, this message translates to:
  /// **'Para la casa'**
  String get xtTodayLabel;

  /// No description provided for @xtTodayMore.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 más} other{{count} más}}'**
  String xtTodayMore(int count);

  /// No description provided for @xtDueToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get xtDueToday;

  /// No description provided for @xtDueTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana'**
  String get xtDueTomorrow;

  /// No description provided for @xtDueIn.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Mañana} other{En {count} días}}'**
  String xtDueIn(int count);

  /// No description provided for @xtFoodLow.
  ///
  /// In es, this message translates to:
  /// **'Comida de {pet}'**
  String xtFoodLow(String pet);

  /// No description provided for @petKind.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, dog{Perro} cat{Gato} bird{Pájaro} fish{Peces} rodent{Roedor} other{Otra}}'**
  String petKind(String kind);

  /// No description provided for @petAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir mascota'**
  String get petAdd;

  /// No description provided for @petDeleteQ.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar a {name}?'**
  String petDeleteQ(String name);

  /// No description provided for @petDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'Se borran también sus cuidados.'**
  String get petDeleteBody;

  /// No description provided for @petEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Quién más vive en casa?'**
  String get petEmptyTitle;

  /// No description provided for @petEmptyMsg.
  ///
  /// In es, this message translates to:
  /// **'Apunta su comida, su veterinario y sus vacunas. Te avisamos cuando toque.'**
  String get petEmptyMsg;

  /// No description provided for @petName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get petName;

  /// No description provided for @petBirth.
  ///
  /// In es, this message translates to:
  /// **'Fecha de nacimiento (opcional)'**
  String get petBirth;

  /// No description provided for @petFood.
  ///
  /// In es, this message translates to:
  /// **'Su comida'**
  String get petFood;

  /// No description provided for @petFoodHint.
  ///
  /// In es, this message translates to:
  /// **'Pienso, latas, arena…'**
  String get petFoodHint;

  /// No description provided for @petFoodDays.
  ///
  /// In es, this message translates to:
  /// **'¿Cuántos días le dura un paquete?'**
  String get petFoodDays;

  /// No description provided for @petFoodRunsOut.
  ///
  /// In es, this message translates to:
  /// **'Se acaba hacia el {date}'**
  String petFoodRunsOut(String date);

  /// No description provided for @petFoodOut.
  ///
  /// In es, this message translates to:
  /// **'Se acaba ya'**
  String get petFoodOut;

  /// No description provided for @petToShopping.
  ///
  /// In es, this message translates to:
  /// **'A la compra'**
  String get petToShopping;

  /// No description provided for @petAddedToShopping.
  ///
  /// In es, this message translates to:
  /// **'{food}, en la lista de la compra'**
  String petAddedToShopping(String food);

  /// No description provided for @petAddFood.
  ///
  /// In es, this message translates to:
  /// **'Su comida'**
  String get petAddFood;

  /// No description provided for @petAddVet.
  ///
  /// In es, this message translates to:
  /// **'Veterinario'**
  String get petAddVet;

  /// No description provided for @petVet.
  ///
  /// In es, this message translates to:
  /// **'Veterinario'**
  String get petVet;

  /// No description provided for @petVetName.
  ///
  /// In es, this message translates to:
  /// **'Clínica o veterinario'**
  String get petVetName;

  /// No description provided for @petCall.
  ///
  /// In es, this message translates to:
  /// **'Llamar'**
  String get petCall;

  /// No description provided for @petCareAdd.
  ///
  /// In es, this message translates to:
  /// **'Cuidado'**
  String get petCareAdd;

  /// No description provided for @careAddFor.
  ///
  /// In es, this message translates to:
  /// **'¿Qué le toca a {name}?'**
  String careAddFor(String name);

  /// No description provided for @careHint.
  ///
  /// In es, this message translates to:
  /// **'Pon las fechas que te diga tu veterinario.'**
  String get careHint;

  /// No description provided for @careWhat.
  ///
  /// In es, this message translates to:
  /// **'Qué toca'**
  String get careWhat;

  /// No description provided for @careRhythm.
  ///
  /// In es, this message translates to:
  /// **'Se repite'**
  String get careRhythm;

  /// No description provided for @careOnce.
  ///
  /// In es, this message translates to:
  /// **'Una vez'**
  String get careOnce;

  /// No description provided for @careYear.
  ///
  /// In es, this message translates to:
  /// **'Cada año'**
  String get careYear;

  /// No description provided for @careEvery.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Cada mes} other{Cada {count} meses}}'**
  String careEvery(int count);

  /// No description provided for @careNextPick.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo toca?'**
  String get careNextPick;

  /// No description provided for @careNextOn.
  ///
  /// In es, this message translates to:
  /// **'Toca el {date}'**
  String careNextOn(String date);

  /// No description provided for @careDueOn.
  ///
  /// In es, this message translates to:
  /// **'Toca el {date}'**
  String careDueOn(String date);

  /// No description provided for @careOverdue.
  ///
  /// In es, this message translates to:
  /// **'Tocaba el {date}'**
  String careOverdue(String date);

  /// No description provided for @careDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get careDone;

  /// No description provided for @careDoneSnack.
  ///
  /// In es, this message translates to:
  /// **'{title}, hecho. La próxima, el {date}'**
  String careDoneSnack(String title, String date);

  /// No description provided for @careDoneOnce.
  ///
  /// In es, this message translates to:
  /// **'{title}, hecho'**
  String careDoneOnce(String title);

  /// No description provided for @careRabies.
  ///
  /// In es, this message translates to:
  /// **'Vacuna de la rabia'**
  String get careRabies;

  /// No description provided for @careVaccineDog.
  ///
  /// In es, this message translates to:
  /// **'Vacuna polivalente'**
  String get careVaccineDog;

  /// No description provided for @careVaccineCat.
  ///
  /// In es, this message translates to:
  /// **'Vacuna trivalente'**
  String get careVaccineCat;

  /// No description provided for @careDewormIn.
  ///
  /// In es, this message translates to:
  /// **'Desparasitación interna'**
  String get careDewormIn;

  /// No description provided for @careDewormOut.
  ///
  /// In es, this message translates to:
  /// **'Pipeta o collar'**
  String get careDewormOut;

  /// No description provided for @careCheckup.
  ///
  /// In es, this message translates to:
  /// **'Revisión en el veterinario'**
  String get careCheckup;

  /// No description provided for @careGrooming.
  ///
  /// In es, this message translates to:
  /// **'Peluquería'**
  String get careGrooming;

  /// No description provided for @billKind.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, power{Luz} water{Agua} gas{Gas} internet{Internet} mobile{Móvil} home_insurance{Seguro de hogar} car_insurance{Seguro del coche} health_insurance{Seguro de salud} life_insurance{Seguro de vida} rent{Alquiler} mortgage{Hipoteca} subscription{Suscripción} other{Otro}}'**
  String billKind(String kind);

  /// No description provided for @billOther.
  ///
  /// In es, this message translates to:
  /// **'Otro'**
  String get billOther;

  /// No description provided for @billChangeKind.
  ///
  /// In es, this message translates to:
  /// **'Cambiar tipo'**
  String get billChangeKind;

  /// No description provided for @billCompany.
  ///
  /// In es, this message translates to:
  /// **'Compañía'**
  String get billCompany;

  /// No description provided for @billAmount.
  ///
  /// In es, this message translates to:
  /// **'Importe (€)'**
  String get billAmount;

  /// No description provided for @billEvery.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Al mes} other{Cada {count} meses}}'**
  String billEvery(int count);

  /// No description provided for @billYear.
  ///
  /// In es, this message translates to:
  /// **'Al año'**
  String get billYear;

  /// No description provided for @billRenewPick.
  ///
  /// In es, this message translates to:
  /// **'Fecha de renovación (opcional)'**
  String get billRenewPick;

  /// No description provided for @billRenews.
  ///
  /// In es, this message translates to:
  /// **'Renueva el {date}'**
  String billRenews(String date);

  /// No description provided for @billRenewsSoon.
  ///
  /// In es, this message translates to:
  /// **'Renueva el {date}: mira si te conviene'**
  String billRenewsSoon(String date);

  /// No description provided for @billNotice.
  ///
  /// In es, this message translates to:
  /// **'Avisarme antes'**
  String get billNotice;

  /// No description provided for @billNoticeDays.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 día} other{{count} días}}'**
  String billNoticeDays(int count);

  /// No description provided for @billPhone.
  ///
  /// In es, this message translates to:
  /// **'Teléfono de atención'**
  String get billPhone;

  /// No description provided for @billRef.
  ///
  /// In es, this message translates to:
  /// **'Nº de contrato o de cliente'**
  String get billRef;

  /// No description provided for @billCopyRef.
  ///
  /// In es, this message translates to:
  /// **'Copiar nº de contrato'**
  String get billCopyRef;

  /// No description provided for @billMonthly.
  ///
  /// In es, this message translates to:
  /// **'Fijos al mes'**
  String get billMonthly;

  /// No description provided for @billYearly.
  ///
  /// In es, this message translates to:
  /// **'Unos {amount} al año'**
  String billYearly(String amount);

  /// No description provided for @billEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Lo que pagas, a mano'**
  String get billEmptyTitle;

  /// No description provided for @billEmptyMsg.
  ///
  /// In es, this message translates to:
  /// **'Apunta cada factura y cuándo renueva. Te avisamos antes para que mires si te conviene seguir.'**
  String get billEmptyMsg;

  /// No description provided for @billDeleteQ.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar {name}?'**
  String billDeleteQ(String name);

  /// No description provided for @remCare.
  ///
  /// In es, this message translates to:
  /// **'{title} de {pet}: toca hoy'**
  String remCare(String title, String pet);

  /// No description provided for @remCareBody.
  ///
  /// In es, this message translates to:
  /// **'Cuando esté hecho, márcalo y te avisamos la próxima vez.'**
  String get remCareBody;

  /// No description provided for @remFood.
  ///
  /// In es, this message translates to:
  /// **'A {pet} le queda poca comida'**
  String remFood(String pet);

  /// No description provided for @remFoodBody.
  ///
  /// In es, this message translates to:
  /// **'Añádela a la compra: {food}.'**
  String remFoodBody(String food);

  /// No description provided for @remRenewal.
  ///
  /// In es, this message translates to:
  /// **'{what} renueva el {date}'**
  String remRenewal(String what, String date);

  /// No description provided for @remRenewalBody.
  ///
  /// In es, this message translates to:
  /// **'Buen momento para mirar si te conviene seguir o cambiar.'**
  String get remRenewalBody;

  /// No description provided for @onbPetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Hay mascotas en casa'**
  String get onbPetsTitle;

  /// No description provided for @onbPetsHint.
  ///
  /// In es, this message translates to:
  /// **'Te recordamos su pienso, el veterinario y sus cuidados.'**
  String get onbPetsHint;

  /// No description provided for @xtTrips.
  ///
  /// In es, this message translates to:
  /// **'Nos vamos de viaje'**
  String get xtTrips;

  /// No description provided for @xtTripsSub.
  ///
  /// In es, this message translates to:
  /// **'Pausa el plan y prepara la casa'**
  String get xtTripsSub;

  /// No description provided for @awWhen.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo os vais?'**
  String get awWhen;

  /// No description provided for @awEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Os vais unos días?'**
  String get awEmptyTitle;

  /// No description provided for @awEmptyMsg.
  ///
  /// In es, this message translates to:
  /// **'Pon las fechas: el plan no pondrá comidas esos días, te diremos qué caduca antes de volver y tendrás la lista para cerrar la casa.'**
  String get awEmptyMsg;

  /// No description provided for @awLeaveIn.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Os vais mañana} other{Os vais en {count} días}}'**
  String awLeaveIn(int count);

  /// No description provided for @awLeaveTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Os vais mañana'**
  String get awLeaveTomorrow;

  /// No description provided for @awLeaveToday.
  ///
  /// In es, this message translates to:
  /// **'Os vais hoy'**
  String get awLeaveToday;

  /// No description provided for @awAwayUntil.
  ///
  /// In es, this message translates to:
  /// **'De viaje hasta el {date}'**
  String awAwayUntil(String date);

  /// No description provided for @awRange.
  ///
  /// In es, this message translates to:
  /// **'Del {from} al {until} · {nights} días'**
  String awRange(String from, String until, int nights);

  /// No description provided for @awWhatChanges.
  ///
  /// In es, this message translates to:
  /// **'Esos días el plan no pone comidas y no hay avisos de cocina ni de caducidades.'**
  String get awWhatChanges;

  /// No description provided for @awChangeDates.
  ///
  /// In es, this message translates to:
  /// **'Cambiar fechas'**
  String get awChangeDates;

  /// No description provided for @awCancel.
  ///
  /// In es, this message translates to:
  /// **'Ya no nos vamos'**
  String get awCancel;

  /// No description provided for @awCancelQ.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar el viaje?'**
  String get awCancelQ;

  /// No description provided for @awCancelBody.
  ///
  /// In es, this message translates to:
  /// **'El plan vuelve a contar con esos días.'**
  String get awCancelBody;

  /// No description provided for @awBeforeLeaving.
  ///
  /// In es, this message translates to:
  /// **'Gastar o congelar antes de iros'**
  String get awBeforeLeaving;

  /// No description provided for @awNothingExpires.
  ///
  /// In es, this message translates to:
  /// **'Nada caduca antes de volver.'**
  String get awNothingExpires;

  /// No description provided for @awExpiresOn.
  ///
  /// In es, this message translates to:
  /// **'Caduca el {date}'**
  String awExpiresOn(String date);

  /// No description provided for @awToFreezer.
  ///
  /// In es, this message translates to:
  /// **'Al congelador'**
  String get awToFreezer;

  /// No description provided for @awFrozen.
  ///
  /// In es, this message translates to:
  /// **'{name}, al congelador'**
  String awFrozen(String name);

  /// No description provided for @awCloseHouse.
  ///
  /// In es, this message translates to:
  /// **'Para cerrar la casa'**
  String get awCloseHouse;

  /// No description provided for @awChecklistCount.
  ///
  /// In es, this message translates to:
  /// **'Llevas {done} de {total}'**
  String awChecklistCount(int done, int total);

  /// No description provided for @awAddItem.
  ///
  /// In es, this message translates to:
  /// **'Añadir a la lista'**
  String get awAddItem;

  /// No description provided for @awPaused.
  ///
  /// In es, this message translates to:
  /// **'Plan y avisos en pausa'**
  String get awPaused;

  /// No description provided for @awChk.
  ///
  /// In es, this message translates to:
  /// **'{key, select, fridge{Gastar o congelar lo que caduca} trash{Sacar la basura} plants{Regar las plantas o pedir que las rieguen} pets{Quién cuida de las mascotas} windows{Cerrar ventanas y bajar persianas} plugs{Desenchufar lo que no haga falta} heating{Apagar la calefacción o el aire} water{Cerrar la llave del agua y del gas} keys{Dejar llaves a alguien de confianza} other{Otra cosa}}'**
  String awChk(String key);

  /// No description provided for @remTripTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana os vais'**
  String get remTripTomorrow;

  /// No description provided for @remTripTomorrowBody.
  ///
  /// In es, this message translates to:
  /// **'Repasa la lista para cerrar la casa.'**
  String get remTripTomorrowBody;

  /// No description provided for @remTripBack.
  ///
  /// In es, this message translates to:
  /// **'Hoy volvéis a casa'**
  String get remTripBack;

  /// No description provided for @remTripBackBody.
  ///
  /// In es, this message translates to:
  /// **'Mira qué hay en casa y haz la compra de vuelta.'**
  String get remTripBackBody;

  /// No description provided for @xtGuests.
  ///
  /// In es, this message translates to:
  /// **'Invitados'**
  String get xtGuests;

  /// No description provided for @xtGuestsSub.
  ///
  /// In es, this message translates to:
  /// **'Menú para todos, compra y tareas'**
  String get xtGuestsSub;

  /// No description provided for @xtPlants.
  ///
  /// In es, this message translates to:
  /// **'Plantas'**
  String get xtPlants;

  /// No description provided for @xtPlantsSub.
  ///
  /// In es, this message translates to:
  /// **'Riego y abono en Casa'**
  String get xtPlantsSub;

  /// No description provided for @xtCar.
  ///
  /// In es, this message translates to:
  /// **'Coche'**
  String get xtCar;

  /// No description provided for @xtCarSub.
  ///
  /// In es, this message translates to:
  /// **'ITV, taller, ruedas e impuesto'**
  String get xtCarSub;

  /// No description provided for @carEveryYears.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Cada año} other{Cada {count} años}}'**
  String carEveryYears(int count);

  /// No description provided for @carDeleteQ.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar {name}?'**
  String carDeleteQ(String name);

  /// No description provided for @carDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'Se borran también sus revisiones. El seguro sigue en Facturas.'**
  String get carDeleteBody;

  /// No description provided for @carInsuranceRenews.
  ///
  /// In es, this message translates to:
  /// **'Seguro · renueva el {date}'**
  String carInsuranceRenews(String date);

  /// No description provided for @carCareKind.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, itv{ITV} service{Revisión del taller} tyres{Cambiar ruedas} tax{Impuesto de circulación} other{Otra cosa}}'**
  String carCareKind(String kind);

  /// No description provided for @carCareOther.
  ///
  /// In es, this message translates to:
  /// **'Otra cosa'**
  String get carCareOther;

  /// No description provided for @carAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir coche'**
  String get carAdd;

  /// No description provided for @carEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Que no se pase la ITV'**
  String get carEmptyTitle;

  /// No description provided for @carEmptyMsg.
  ///
  /// In es, this message translates to:
  /// **'Apunta el coche y te avisamos de la ITV, el taller, las ruedas y el impuesto antes de que toquen.'**
  String get carEmptyMsg;

  /// No description provided for @carName.
  ///
  /// In es, this message translates to:
  /// **'Cómo lo llamáis'**
  String get carName;

  /// No description provided for @carNameHint.
  ///
  /// In es, this message translates to:
  /// **'El coche, la furgo, la moto…'**
  String get carNameHint;

  /// No description provided for @carPlate.
  ///
  /// In es, this message translates to:
  /// **'Matrícula (opcional)'**
  String get carPlate;

  /// No description provided for @carCareAddFor.
  ///
  /// In es, this message translates to:
  /// **'¿Qué le toca a {name}?'**
  String carCareAddFor(String name);

  /// No description provided for @carItvHint.
  ///
  /// In es, this message translates to:
  /// **'Pon la fecha de la pegatina. Los primeros 4 años no pasa; luego cada 2 años y desde los 10, cada año.'**
  String get carItvHint;

  /// No description provided for @carCareHint.
  ///
  /// In es, this message translates to:
  /// **'Pon cuándo toca y cada cuánto. Te avisamos ese día y en Hoy.'**
  String get carCareHint;

  /// No description provided for @carAmount.
  ///
  /// In es, this message translates to:
  /// **'Lo que suele costar (€, opcional)'**
  String get carAmount;

  /// No description provided for @plantMore.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{y 1 más} other{y {count} más}}'**
  String plantMore(int count);

  /// No description provided for @plantAnd.
  ///
  /// In es, this message translates to:
  /// **'y'**
  String get plantAnd;

  /// No description provided for @plantWaterTask.
  ///
  /// In es, this message translates to:
  /// **'Regar: {names}'**
  String plantWaterTask(String names);

  /// No description provided for @plantFeedTask.
  ///
  /// In es, this message translates to:
  /// **'Abonar: {names}'**
  String plantFeedTask(String names);

  /// No description provided for @plantWaterEvery.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Riego a diario} other{Riego cada {count} días}}'**
  String plantWaterEvery(int count);

  /// No description provided for @plantFeedEvery.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Abono a diario} other{Abono cada {count} días}}'**
  String plantFeedEvery(int count);

  /// No description provided for @plantEveryDays.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{A diario} other{Cada {count} días}}'**
  String plantEveryDays(int count);

  /// No description provided for @plantAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir planta'**
  String get plantAdd;

  /// No description provided for @plantEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Que no se quede ninguna sin regar'**
  String get plantEmptyTitle;

  /// No description provided for @plantEmptyMsg.
  ///
  /// In es, this message translates to:
  /// **'Apunta tus plantas y cada cuánto se riegan. Las tareas de riego y abono aparecen solas en Casa.'**
  String get plantEmptyMsg;

  /// No description provided for @plantTasksTitle.
  ///
  /// In es, this message translates to:
  /// **'En Casa'**
  String get plantTasksTitle;

  /// No description provided for @plantTasksHint.
  ///
  /// In es, this message translates to:
  /// **'Las plantas que se riegan igual van en una sola tarea.'**
  String get plantTasksHint;

  /// No description provided for @plantPresetHint.
  ///
  /// In es, this message translates to:
  /// **'Elige qué planta es y ponemos su riego habitual. Lo puedes cambiar.'**
  String get plantPresetHint;

  /// No description provided for @plantKind.
  ///
  /// In es, this message translates to:
  /// **'{kind, select, pothos{Potos} monstera{Monstera} ficus{Ficus} calathea{Calathea} orchid{Orquídea} snake{Sansevieria} succulent{Suculenta} cactus{Cactus} herbs{Aromáticas} other{Otra}}'**
  String plantKind(String kind);

  /// No description provided for @plantName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get plantName;

  /// No description provided for @plantRoom.
  ///
  /// In es, this message translates to:
  /// **'Dónde está (opcional)'**
  String get plantRoom;

  /// No description provided for @plantRoomHint.
  ///
  /// In es, this message translates to:
  /// **'Salón, terraza…'**
  String get plantRoomHint;

  /// No description provided for @plantWater.
  ///
  /// In es, this message translates to:
  /// **'Riego'**
  String get plantWater;

  /// No description provided for @plantFeed.
  ///
  /// In es, this message translates to:
  /// **'Abono'**
  String get plantFeed;

  /// No description provided for @plantNoFeed.
  ///
  /// In es, this message translates to:
  /// **'Sin abono'**
  String get plantNoFeed;

  /// No description provided for @plantTaskNote.
  ///
  /// In es, this message translates to:
  /// **'En invierno suelen pedir menos agua: cámbialo cuando quieras.'**
  String get plantTaskNote;

  /// No description provided for @guSavedSnack.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Menú en el plan para 1} other{Menú en el plan para {count}}}'**
  String guSavedSnack(int count);

  /// No description provided for @guToShopping.
  ///
  /// In es, this message translates to:
  /// **'Lo que falta, a la compra'**
  String get guToShopping;

  /// No description provided for @guNothingMissing.
  ///
  /// In es, this message translates to:
  /// **'Tienes todo en casa o ya en la lista'**
  String get guNothingMissing;

  /// No description provided for @guAddedN.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 producto a la compra} other{{count} productos a la compra}}'**
  String guAddedN(int count);

  /// No description provided for @guDeleteQ.
  ///
  /// In es, this message translates to:
  /// **'¿Anular «{title}»?'**
  String guDeleteQ(String title);

  /// No description provided for @guDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'Se quitan sus platos del plan y las tareas que no estén hechas.'**
  String get guDeleteBody;

  /// No description provided for @guMeal.
  ///
  /// In es, this message translates to:
  /// **'{meal, select, breakfast{Desayuno} lunch{Comida} dinner{Cena} snack{Merienda} other{Comida}}'**
  String guMeal(String meal);

  /// No description provided for @guPeople.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 persona} other{{count} personas}}'**
  String guPeople(int count);

  /// No description provided for @guCancel.
  ///
  /// In es, this message translates to:
  /// **'Anular'**
  String get guCancel;

  /// No description provided for @guNoMenu.
  ///
  /// In es, this message translates to:
  /// **'Aún sin menú'**
  String get guNoMenu;

  /// No description provided for @guTasksDone.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total} tareas hechas'**
  String guTasksDone(int done, int total);

  /// No description provided for @guAddMenu.
  ///
  /// In es, this message translates to:
  /// **'Poner el menú'**
  String get guAddMenu;

  /// No description provided for @guAdd.
  ///
  /// In es, this message translates to:
  /// **'Vienen invitados'**
  String get guAdd;

  /// No description provided for @guEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Viene gente a comer?'**
  String get guEmptyTitle;

  /// No description provided for @guEmptyMsg.
  ///
  /// In es, this message translates to:
  /// **'Di cuándo y cuántos sois, elige el menú y te lo dejamos en el plan, con lo que falta para la compra y las tareas de antes y después.'**
  String get guEmptyMsg;

  /// No description provided for @guAddDish.
  ///
  /// In es, this message translates to:
  /// **'Añadir un plato'**
  String get guAddDish;

  /// No description provided for @guDefaultTitle.
  ///
  /// In es, this message translates to:
  /// **'{meal} con invitados'**
  String guDefaultTitle(String meal);

  /// No description provided for @guTask.
  ///
  /// In es, this message translates to:
  /// **'{key, select, clean{Limpiar la casa para {event}} drinks{Comprar bebida y hielo para {event}} table{Poner la mesa para {event}} cook{Cocinar para {event}} dishes{Recoger y fregar después de {event}} leftovers{Guardar las sobras de {event}} other{{event}}}'**
  String guTask(String key, String event);

  /// No description provided for @guTaskChip.
  ///
  /// In es, this message translates to:
  /// **'{key, select, clean{Limpiar la víspera} drinks{Bebida y hielo} table{Poner la mesa} cook{Cocinar} dishes{Recoger y fregar} leftovers{Guardar sobras} other{Otra}}'**
  String guTaskChip(String key);

  /// No description provided for @guTitle.
  ///
  /// In es, this message translates to:
  /// **'Qué es'**
  String get guTitle;

  /// No description provided for @guTitleHint.
  ///
  /// In es, this message translates to:
  /// **'Cena con los primos, cumple de Leo…'**
  String get guTitleHint;

  /// No description provided for @guHowMany.
  ///
  /// In es, this message translates to:
  /// **'Cuántos sois'**
  String get guHowMany;

  /// No description provided for @guHowManyHint.
  ///
  /// In es, this message translates to:
  /// **'Contando a los de casa'**
  String get guHowManyHint;

  /// No description provided for @guLess.
  ///
  /// In es, this message translates to:
  /// **'Uno menos'**
  String get guLess;

  /// No description provided for @guMore.
  ///
  /// In es, this message translates to:
  /// **'Uno más'**
  String get guMore;

  /// No description provided for @guMenu.
  ///
  /// In es, this message translates to:
  /// **'Menú'**
  String get guMenu;

  /// No description provided for @guMenuHint.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Va al plan de ese día para 1 persona.} other{Va al plan de ese día para {count} personas.}}'**
  String guMenuHint(int count);

  /// No description provided for @guTasks.
  ///
  /// In es, this message translates to:
  /// **'Tareas'**
  String get guTasks;

  /// No description provided for @guTasksHint.
  ///
  /// In es, this message translates to:
  /// **'Se apuntan en Casa el día que toca: la víspera, ese día o el siguiente.'**
  String get guTasksHint;

  /// No description provided for @xtGuestsDue.
  ///
  /// In es, this message translates to:
  /// **'{title} · {count, plural, =1{1 persona} other{{count} personas}}'**
  String xtGuestsDue(String title, int count);

  /// No description provided for @remCarBody.
  ///
  /// In es, this message translates to:
  /// **'Márcalo hecho en Coche y te avisamos la próxima vez.'**
  String get remCarBody;

  /// No description provided for @remCarSoon.
  ///
  /// In es, this message translates to:
  /// **'En una semana: {title} ({car})'**
  String remCarSoon(String title, String car);

  /// No description provided for @remCarSoonBody.
  ///
  /// In es, this message translates to:
  /// **'Buen momento para pedir cita.'**
  String get remCarSoonBody;

  /// No description provided for @remGuests.
  ///
  /// In es, this message translates to:
  /// **'Mañana: {title}'**
  String remGuests(String title);

  /// No description provided for @remGuestsBody.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Para 1. Mira el menú, la compra y las tareas.} other{Para {count}. Mira el menú, la compra y las tareas.}}'**
  String remGuestsBody(int count);

  /// No description provided for @medTitle.
  ///
  /// In es, this message translates to:
  /// **'Botiquín'**
  String get medTitle;

  /// No description provided for @medExtraSub.
  ///
  /// In es, this message translates to:
  /// **'Medicinas, caducidad y avisos de toma'**
  String get medExtraSub;

  /// No description provided for @medZoneSub.
  ///
  /// In es, this message translates to:
  /// **'Medicinas y tiritas'**
  String get medZoneSub;

  /// No description provided for @medNoDateHint.
  ///
  /// In es, this message translates to:
  /// **'Apunta la fecha de la caja y te avisa antes de que caduque'**
  String get medNoDateHint;

  /// No description provided for @medRemoved.
  ///
  /// In es, this message translates to:
  /// **'{name}, fuera del botiquín'**
  String medRemoved(String name);

  /// No description provided for @medLeft.
  ///
  /// In es, this message translates to:
  /// **'Quedan {n}'**
  String medLeft(String n);

  /// No description provided for @medNoneLeft.
  ///
  /// In es, this message translates to:
  /// **'No queda'**
  String get medNoneLeft;

  /// No description provided for @medRunningLow.
  ///
  /// In es, this message translates to:
  /// **'Se acaba: {name}'**
  String medRunningLow(String name);

  /// No description provided for @medAddedToShopping.
  ///
  /// In es, this message translates to:
  /// **'{name}, en la lista (Farmacia)'**
  String medAddedToShopping(String name);

  /// No description provided for @medReminderOn.
  ///
  /// In es, this message translates to:
  /// **'Aviso guardado. Solo lo ves tú'**
  String get medReminderOn;

  /// No description provided for @medReminderOff.
  ///
  /// In es, this message translates to:
  /// **'Aviso quitado'**
  String get medReminderOff;

  /// No description provided for @medExpired.
  ///
  /// In es, this message translates to:
  /// **'Caducó en {month}'**
  String medExpired(String month);

  /// No description provided for @medExpires.
  ///
  /// In es, this message translates to:
  /// **'Caduca {month}'**
  String medExpires(String month);

  /// No description provided for @medNoDate.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha'**
  String get medNoDate;

  /// No description provided for @medReminderTip.
  ///
  /// In es, this message translates to:
  /// **'Aviso a las {times}'**
  String medReminderTip(String times);

  /// No description provided for @medActions.
  ///
  /// In es, this message translates to:
  /// **'Opciones'**
  String get medActions;

  /// No description provided for @medTakeOne.
  ///
  /// In es, this message translates to:
  /// **'Gastar una'**
  String get medTakeOne;

  /// No description provided for @medRemind.
  ///
  /// In es, this message translates to:
  /// **'Aviso de toma'**
  String get medRemind;

  /// No description provided for @medRemindEdit.
  ///
  /// In es, this message translates to:
  /// **'Cambiar el aviso'**
  String get medRemindEdit;

  /// No description provided for @medAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir medicamento'**
  String get medAdd;

  /// No description provided for @medEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'El botiquín, a mano'**
  String get medEmptyTitle;

  /// No description provided for @medEmptyMsg.
  ///
  /// In es, this message translates to:
  /// **'Apunta lo que tienes en casa y te avisa antes de que caduque o se acabe.'**
  String get medEmptyMsg;

  /// No description provided for @medAll.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get medAll;

  /// No description provided for @medForAll.
  ///
  /// In es, this message translates to:
  /// **'De todos'**
  String get medForAll;

  /// No description provided for @medExpiredNote.
  ///
  /// In es, this message translates to:
  /// **'Lo caducado se lleva a la farmacia: allí lo recogen.'**
  String get medExpiredNote;

  /// No description provided for @medNoAdvice.
  ///
  /// In es, this message translates to:
  /// **'La app no da consejos médicos. Sigue lo que te digan tu médico o tu farmacéutico.'**
  String get medNoAdvice;

  /// No description provided for @medCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 medicamento} other{{count} medicamentos}}'**
  String medCount(int count);

  /// No description provided for @medCountExpired.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 caducado} other{{count} caducados}}'**
  String medCountExpired(int count);

  /// No description provided for @medCountSoon.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 caduca pronto} other{{count} caducan pronto}}'**
  String medCountSoon(int count);

  /// No description provided for @medCountLow.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 se acaba} other{{count} se acaban}}'**
  String medCountLow(int count);

  /// No description provided for @medAllGood.
  ///
  /// In es, this message translates to:
  /// **'Todo en fecha'**
  String get medAllGood;

  /// No description provided for @medName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get medName;

  /// No description provided for @medForm.
  ///
  /// In es, this message translates to:
  /// **'{form, select, pills{Pastillas} syrup{Jarabe} sachets{Sobres} drops{Gotas} cream{Crema} spray{Spray} inhaler{Inhalador} firstaid{Curas} other{Otro}}'**
  String medForm(String form);

  /// No description provided for @medPickExpiry.
  ///
  /// In es, this message translates to:
  /// **'Fecha de caducidad'**
  String get medPickExpiry;

  /// No description provided for @medFor.
  ///
  /// In es, this message translates to:
  /// **'Para quién'**
  String get medFor;

  /// No description provided for @medHowMany.
  ///
  /// In es, this message translates to:
  /// **'Cuánto queda'**
  String get medHowMany;

  /// No description provided for @medUnitsLeft.
  ///
  /// In es, this message translates to:
  /// **'Quedan'**
  String get medUnitsLeft;

  /// No description provided for @medPackUnits.
  ///
  /// In es, this message translates to:
  /// **'Una caja trae'**
  String get medPackUnits;

  /// No description provided for @medLowAt.
  ///
  /// In es, this message translates to:
  /// **'Avisar cuando queden'**
  String get medLowAt;

  /// No description provided for @medNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get medNotes;

  /// No description provided for @medExpiryTitle.
  ///
  /// In es, this message translates to:
  /// **'Caduca'**
  String get medExpiryTitle;

  /// No description provided for @medExpiryHint.
  ///
  /// In es, this message translates to:
  /// **'Viene en la caja como CAD o EXP'**
  String get medExpiryHint;

  /// No description provided for @medRemindTitle.
  ///
  /// In es, this message translates to:
  /// **'Aviso de toma'**
  String get medRemindTitle;

  /// No description provided for @medRemindPrivate.
  ///
  /// In es, this message translates to:
  /// **'Solo lo ves tú'**
  String get medRemindPrivate;

  /// No description provided for @medRemindTimes.
  ///
  /// In es, this message translates to:
  /// **'A qué horas'**
  String get medRemindTimes;

  /// No description provided for @medRemindAddTime.
  ///
  /// In es, this message translates to:
  /// **'Añadir hora'**
  String get medRemindAddTime;

  /// No description provided for @medDose.
  ///
  /// In es, this message translates to:
  /// **'Qué tomas (opcional)'**
  String get medDose;

  /// No description provided for @medRemindNoEnd.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha de fin'**
  String get medRemindNoEnd;

  /// No description provided for @medRemindUntil.
  ///
  /// In es, this message translates to:
  /// **'Hasta el {date}'**
  String medRemindUntil(String date);

  /// No description provided for @medRemindRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar el aviso'**
  String get medRemindRemove;

  /// No description provided for @medNotifTitle.
  ///
  /// In es, this message translates to:
  /// **'Toca: {name}'**
  String medNotifTitle(String name);

  /// No description provided for @medNotifBody.
  ///
  /// In es, this message translates to:
  /// **'Tu aviso de toma'**
  String get medNotifBody;

  /// No description provided for @medToCabinet.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 cosa de farmacia, al botiquín} other{{count} cosas de farmacia, al botiquín}}'**
  String medToCabinet(int count);

  /// No description provided for @medPhotoCamera.
  ///
  /// In es, this message translates to:
  /// **'Foto de la caja'**
  String get medPhotoCamera;

  /// No description provided for @medPhotoCameraSub.
  ///
  /// In es, this message translates to:
  /// **'Lee el nombre, lo que trae y la caducidad'**
  String get medPhotoCameraSub;

  /// No description provided for @medPhotoGallery.
  ///
  /// In es, this message translates to:
  /// **'Elegir una foto'**
  String get medPhotoGallery;

  /// No description provided for @medWriteIt.
  ///
  /// In es, this message translates to:
  /// **'Escribirlo'**
  String get medWriteIt;

  /// No description provided for @medPhotoNone.
  ///
  /// In es, this message translates to:
  /// **'No se lee ningún medicamento en la foto'**
  String get medPhotoNone;

  /// No description provided for @medPhotoReading.
  ///
  /// In es, this message translates to:
  /// **'Leyendo la caja…'**
  String get medPhotoReading;

  /// No description provided for @medPhotoSaved.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 guardado en el botiquín} other{{count} guardados en el botiquín}}'**
  String medPhotoSaved(int count);

  /// No description provided for @medPhotoReview.
  ///
  /// In es, this message translates to:
  /// **'Revisa lo que se lee'**
  String get medPhotoReview;

  /// No description provided for @medPhotoReviewSub.
  ///
  /// In es, this message translates to:
  /// **'Toca uno para corregirlo antes de guardarlo.'**
  String get medPhotoReviewSub;

  /// No description provided for @medPhotoSave.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Guardar 1} other{Guardar {count}}}'**
  String medPhotoSave(int count);

  /// No description provided for @medPhotoAdds.
  ///
  /// In es, this message translates to:
  /// **'Ya lo tienes: se suma'**
  String get medPhotoAdds;

  /// No description provided for @medPhotoBox.
  ///
  /// In es, this message translates to:
  /// **'Trae {n}'**
  String medPhotoBox(String n);

  /// No description provided for @medPhotoNoDate.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha: mírala en la caja'**
  String get medPhotoNoDate;

  /// Hoy: fila plegada con racha, calorías y gasto
  ///
  /// In es, this message translates to:
  /// **'Tus números'**
  String get homeNumbersTitle;

  /// No description provided for @homeNumbersSub.
  ///
  /// In es, this message translates to:
  /// **'La semana de la casa, calorías y gasto'**
  String get homeNumbersSub;

  /// No description provided for @shopSyncPlan.
  ///
  /// In es, this message translates to:
  /// **'Actualizar con el plan'**
  String get shopSyncPlan;

  /// No description provided for @casaAddMore.
  ///
  /// In es, this message translates to:
  /// **'Añadir más'**
  String get casaAddMore;

  /// No description provided for @casaYourHome.
  ///
  /// In es, this message translates to:
  /// **'Tu casa'**
  String get casaYourHome;

  /// No description provided for @casaToDo.
  ///
  /// In es, this message translates to:
  /// **'Por hacer'**
  String get casaToDo;

  /// No description provided for @planChipAi.
  ///
  /// In es, this message translates to:
  /// **'Semanas listas'**
  String get planChipAi;

  /// No description provided for @planChipMonth.
  ///
  /// In es, this message translates to:
  /// **'Mes'**
  String get planChipMonth;

  /// No description provided for @planChipSaved.
  ///
  /// In es, this message translates to:
  /// **'Mis semanas'**
  String get planChipSaved;

  /// No description provided for @frzTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi congelador'**
  String get frzTitle;

  /// No description provided for @frzReady.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ración lista} other{{count} raciones listas}}'**
  String frzReady(int count);

  /// No description provided for @frzLegendDishes.
  ///
  /// In es, this message translates to:
  /// **'{count} de platos'**
  String frzLegendDishes(int count);

  /// No description provided for @frzLegendKits.
  ///
  /// In es, this message translates to:
  /// **'{count} en bolsas'**
  String frzLegendKits(int count);

  /// No description provided for @frzLegendCombos.
  ///
  /// In es, this message translates to:
  /// **'{count} para montar'**
  String frzLegendCombos(int count);

  /// No description provided for @frzEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu congelador, a tu favor'**
  String get frzEmptyTitle;

  /// No description provided for @frzEmptyMsg.
  ///
  /// In es, this message translates to:
  /// **'Guarda tus comidas preparadas, marinados listos para cocinar e ingredientes picados para tener siempre algo a mano.'**
  String get frzEmptyMsg;

  /// No description provided for @frzSessionTitle.
  ///
  /// In es, this message translates to:
  /// **'Sesión de preparar'**
  String get frzSessionTitle;

  /// No description provided for @frzSessionHint.
  ///
  /// In es, this message translates to:
  /// **'La app la arma con tu tiempo y lo que falta'**
  String get frzSessionHint;

  /// No description provided for @frzWeek.
  ///
  /// In es, this message translates to:
  /// **'Esta semana sacas'**
  String get frzWeek;

  /// No description provided for @frzThawNight.
  ///
  /// In es, this message translates to:
  /// **'A la nevera la noche antes'**
  String get frzThawNight;

  /// No description provided for @frzCombos.
  ///
  /// In es, this message translates to:
  /// **'Monta un táper'**
  String get frzCombos;

  /// No description provided for @frzCombosHint.
  ///
  /// In es, this message translates to:
  /// **'con lo que ya tienes'**
  String get frzCombosHint;

  /// No description provided for @frzComboCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Da para 1 táper} other{Da para {count} tápers}}'**
  String frzComboCount(int count);

  /// No description provided for @frzComboOwn.
  ///
  /// In es, this message translates to:
  /// **'Montar otro'**
  String get frzComboOwn;

  /// No description provided for @frzUseSoon.
  ///
  /// In es, this message translates to:
  /// **'Gástalo antes'**
  String get frzUseSoon;

  /// No description provided for @frzSince.
  ///
  /// In es, this message translates to:
  /// **'Desde el {date}'**
  String frzSince(String date);

  /// No description provided for @frzToPlan.
  ///
  /// In es, this message translates to:
  /// **'Al plan'**
  String get frzToPlan;

  /// No description provided for @frzDishes.
  ///
  /// In es, this message translates to:
  /// **'Platos listos'**
  String get frzDishes;

  /// No description provided for @frzKits.
  ///
  /// In es, this message translates to:
  /// **'Bolsas para cocinar'**
  String get frzKits;

  /// No description provided for @frzPieces.
  ///
  /// In es, this message translates to:
  /// **'Para combinar'**
  String get frzPieces;

  /// No description provided for @frzRole.
  ///
  /// In es, this message translates to:
  /// **'{role, select, kit{Bolsa para cocinar} wrapped{Envuelto, uno a uno} base{Base} protein{Proteína} sauce{Salsa} veg{Verdura} chopped{Verdura troceada} other{Plato listo}}'**
  String frzRole(String role);

  /// No description provided for @frzBags.
  ///
  /// In es, this message translates to:
  /// **'{bags, plural, =1{1 bolsa} other{{bags} bolsas}} · {portions} raciones'**
  String frzBags(int bags, int portions);

  /// No description provided for @frzPortions.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ración} other{{count} raciones}}'**
  String frzPortions(int count);

  /// No description provided for @frzOthers.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Y 1 producto comprado más, en En casa} other{Y {count} productos comprados más, en En casa}}'**
  String frzOthers(int count);

  /// No description provided for @frzEntrySub.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Comidas, marinados e ingredientes} =1{1 ración lista} other{{count} raciones listas}}'**
  String frzEntrySub(int count);

  /// No description provided for @frzComboSub.
  ///
  /// In es, this message translates to:
  /// **'Elige una de cada. Todo sale de tu congelador.'**
  String get frzComboSub;

  /// No description provided for @frzComboNone.
  ///
  /// In es, this message translates to:
  /// **'Sin'**
  String get frzComboNone;

  /// No description provided for @frzComboNeed.
  ///
  /// In es, this message translates to:
  /// **'Para montar un táper hace falta una base (arroz, pasta) y una proteína en el congelador.'**
  String get frzComboNeed;

  /// No description provided for @frzComboNow.
  ///
  /// In es, this message translates to:
  /// **'Para ahora'**
  String get frzComboNow;

  /// No description provided for @frzComboFridge.
  ///
  /// In es, this message translates to:
  /// **'A la nevera para mañana'**
  String get frzComboFridge;

  /// No description provided for @frzComboDoneNow.
  ///
  /// In es, this message translates to:
  /// **'Hecho: descontado del congelador'**
  String get frzComboDoneNow;

  /// No description provided for @frzComboDoneFridge.
  ///
  /// In es, this message translates to:
  /// **'Táper en la nevera para mañana'**
  String get frzComboDoneFridge;

  /// No description provided for @frzComboFacts.
  ///
  /// In es, this message translates to:
  /// **'{kcal} kcal · {protein} g de proteína'**
  String frzComboFacts(int kcal, int protein);

  /// No description provided for @frzComboMicro.
  ///
  /// In es, this message translates to:
  /// **'Unos 5 min de micro'**
  String get frzComboMicro;

  /// No description provided for @frzAnd.
  ///
  /// In es, this message translates to:
  /// **'y'**
  String get frzAnd;

  /// No description provided for @frzSessionSub.
  ///
  /// In es, this message translates to:
  /// **'Unos {minutes} min'**
  String frzSessionSub(int minutes);

  /// No description provided for @frzSessionSaves.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 comida resuelta para entre semana} other{{count} comidas resueltas para entre semana}}'**
  String frzSessionSaves(int count);

  /// No description provided for @frzBestDay.
  ///
  /// In es, this message translates to:
  /// **'Mejor el {day}: es tu día más libre'**
  String frzBestDay(String day);

  /// No description provided for @frzTime30.
  ///
  /// In es, this message translates to:
  /// **'30 min'**
  String get frzTime30;

  /// No description provided for @frzTime60.
  ///
  /// In es, this message translates to:
  /// **'1 hora'**
  String get frzTime60;

  /// No description provided for @frzTime120.
  ///
  /// In es, this message translates to:
  /// **'2 horas'**
  String get frzTime120;

  /// No description provided for @frzProcessor.
  ///
  /// In es, this message translates to:
  /// **'Tengo procesadora'**
  String get frzProcessor;

  /// No description provided for @frzOut.
  ///
  /// In es, this message translates to:
  /// **'Sale de aquí'**
  String get frzOut;

  /// No description provided for @frzOrder.
  ///
  /// In es, this message translates to:
  /// **'En este orden'**
  String get frzOrder;

  /// No description provided for @frzStepCook.
  ///
  /// In es, this message translates to:
  /// **'Pon a cocinar {title} ({minutes} min)'**
  String frzStepCook(String title, int minutes);

  /// No description provided for @frzStepChop.
  ///
  /// In es, this message translates to:
  /// **'Pica de una vez: {list}'**
  String frzStepChop(String list);

  /// No description provided for @frzStepChopProc.
  ///
  /// In es, this message translates to:
  /// **'Tritura de una vez en la procesadora: {list}'**
  String frzStepChopProc(String list);

  /// No description provided for @frzStepFill.
  ///
  /// In es, this message translates to:
  /// **'{bags, plural, =1{Llena 1 bolsa} other{Llena {bags} bolsas}}: {title}'**
  String frzStepFill(String title, int bags);

  /// No description provided for @frzStepCool.
  ///
  /// In es, this message translates to:
  /// **'Deja enfriar lo cocinado, como mucho 1 hora fuera, y repártelo en raciones'**
  String get frzStepCool;

  /// No description provided for @frzStepLabel.
  ///
  /// In es, this message translates to:
  /// **'Aplana las bolsas y al congelador: la app apunta las fechas'**
  String get frzStepLabel;

  /// No description provided for @frzNew.
  ///
  /// In es, this message translates to:
  /// **'Nueva'**
  String get frzNew;

  /// No description provided for @frzShopping.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Tienes de todo} =1{A la compra (1)} other{A la compra ({count})}}'**
  String frzShopping(int count);

  /// No description provided for @frzShoppingDone.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 cosa a la compra} other{{count} cosas a la compra}}'**
  String frzShoppingDone(int count);

  /// No description provided for @frzDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho, al congelador'**
  String get frzDone;

  /// No description provided for @frzDoneMsg.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 cosa nueva en tu congelador} other{{count} cosas nuevas en tu congelador}}'**
  String frzDoneMsg(int count);

  /// No description provided for @frzSessionEmpty.
  ///
  /// In es, this message translates to:
  /// **'En ese tiempo no cabe nada. Prueba con más.'**
  String get frzSessionEmpty;

  /// No description provided for @frzOutKit.
  ///
  /// In es, this message translates to:
  /// **'{bags, plural, =1{1 bolsa} other{{bags} bolsas}} · {per, plural, =1{1 ración por bolsa} other{{per} raciones por bolsa}} · se cocina otro día'**
  String frzOutKit(int bags, int per);

  /// No description provided for @frzRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get frzRemove;

  /// No description provided for @frzFill.
  ///
  /// In es, this message translates to:
  /// **'Llenar las bolsas'**
  String get frzFill;

  /// No description provided for @frzNoCookTime.
  ///
  /// In es, this message translates to:
  /// **'{minutes} min · sin cocinar'**
  String frzNoCookTime(int minutes);

  /// No description provided for @frzLater.
  ///
  /// In es, this message translates to:
  /// **'El día que toque'**
  String get frzLater;

  /// No description provided for @frzToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get frzToday;

  /// No description provided for @frzCookMinutes.
  ///
  /// In es, this message translates to:
  /// **'{minutes} min al fuego'**
  String frzCookMinutes(int minutes);

  /// No description provided for @frzPrepare.
  ///
  /// In es, this message translates to:
  /// **'Preparar y al congelador'**
  String get frzPrepare;

  /// No description provided for @frzPrepareTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuántas raciones van al congelador?'**
  String get frzPrepareTitle;

  /// No description provided for @frzBagSize.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Bolsas de 1 ración} other{Bolsas de {count} raciones}}'**
  String frzBagSize(int count);

  /// No description provided for @frzPrepared.
  ///
  /// In es, this message translates to:
  /// **'Al congelador. Lo tienes en Mi congelador.'**
  String get frzPrepared;

  /// No description provided for @frzEditorLabel.
  ///
  /// In es, this message translates to:
  /// **'Para el congelador'**
  String get frzEditorLabel;

  /// No description provided for @frzEditorHint.
  ///
  /// In es, this message translates to:
  /// **'Una bolsa se llena en crudo y se cocina otro día; una pieza se combina en tápers.'**
  String get frzEditorHint;

  /// No description provided for @frzEditorNone.
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get frzEditorNone;

  /// No description provided for @frzRecipesSection.
  ///
  /// In es, this message translates to:
  /// **'Para el congelador'**
  String get frzRecipesSection;

  /// No description provided for @frzPieceHint.
  ///
  /// In es, this message translates to:
  /// **'Se reparte en raciones para montar tápers'**
  String get frzPieceHint;

  /// No description provided for @frzRestock.
  ///
  /// In es, this message translates to:
  /// **'Te queda poco en el congelador'**
  String get frzRestock;

  /// No description provided for @frzActionPlan.
  ///
  /// In es, this message translates to:
  /// **'Ponerlo en el plan'**
  String get frzActionPlan;

  /// No description provided for @frzActionRecipe.
  ///
  /// In es, this message translates to:
  /// **'Ver la receta'**
  String get frzActionRecipe;

  /// No description provided for @frzWrapped.
  ///
  /// In es, this message translates to:
  /// **'Envueltos, uno a uno'**
  String get frzWrapped;

  /// No description provided for @frzNoThaw.
  ///
  /// In es, this message translates to:
  /// **'Al horno o al micro, sin descongelar'**
  String get frzNoThaw;

  /// No description provided for @frzStepWrap.
  ///
  /// In es, this message translates to:
  /// **'Envuelve uno a uno en film o papel de aluminio: {title} ({count})'**
  String frzStepWrap(String title, int count);

  /// No description provided for @frzWrappedHint.
  ///
  /// In es, this message translates to:
  /// **'Uno por persona; se calienta sin descongelar'**
  String get frzWrappedHint;

  /// No description provided for @frzUnits.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 unidad} other{{count} unidades}}'**
  String frzUnits(int count);

  /// No description provided for @frzGroupReady.
  ///
  /// In es, this message translates to:
  /// **'Comidas preparadas'**
  String get frzGroupReady;

  /// No description provided for @frzGroupReadyHint.
  ///
  /// In es, this message translates to:
  /// **'Calentar y comer'**
  String get frzGroupReadyHint;

  /// No description provided for @frzGroupSemi.
  ///
  /// In es, this message translates to:
  /// **'Listo para cocinar'**
  String get frzGroupSemi;

  /// No description provided for @frzGroupSemiHint.
  ///
  /// In es, this message translates to:
  /// **'Marinados y bolsas en crudo'**
  String get frzGroupSemiHint;

  /// No description provided for @frzGroupIng.
  ///
  /// In es, this message translates to:
  /// **'Ingredientes y bases'**
  String get frzGroupIng;

  /// No description provided for @frzGroupIngHint.
  ///
  /// In es, this message translates to:
  /// **'Cebolla picada, sofrito, salsas y bases'**
  String get frzGroupIngHint;

  /// No description provided for @frzFilterAll.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get frzFilterAll;

  /// No description provided for @frzOthersTitle.
  ///
  /// In es, this message translates to:
  /// **'Otros en el congelador'**
  String get frzOthersTitle;

  /// No description provided for @frzOthersHint.
  ///
  /// In es, this message translates to:
  /// **'De En casa · toca para organizar'**
  String get frzOthersHint;

  /// No description provided for @frzAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get frzAdd;

  /// No description provided for @frzAddTitle.
  ///
  /// In es, this message translates to:
  /// **'Añadir al congelador'**
  String get frzAddTitle;

  /// No description provided for @frzAddNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Lentejas, pollo marinado, cebolla picada…'**
  String get frzAddNameHint;

  /// No description provided for @frzAddSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar en el congelador'**
  String get frzAddSave;

  /// No description provided for @frzAddSaved.
  ///
  /// In es, this message translates to:
  /// **'Guardado en Mi congelador'**
  String get frzAddSaved;

  /// No description provided for @frzActionUse.
  ///
  /// In es, this message translates to:
  /// **'Usar 1'**
  String get frzActionUse;

  /// No description provided for @frzActionUsed.
  ///
  /// In es, this message translates to:
  /// **'Descontado del congelador'**
  String get frzActionUsed;

  /// No description provided for @frzActionAddOne.
  ///
  /// In es, this message translates to:
  /// **'Añadir 1 más'**
  String get frzActionAddOne;

  /// No description provided for @frzActionMove.
  ///
  /// In es, this message translates to:
  /// **'Tipo en el congelador'**
  String get frzActionMove;

  /// No description provided for @frzActionDelete.
  ///
  /// In es, this message translates to:
  /// **'Quitar del congelador'**
  String get frzActionDelete;

  /// No description provided for @frzIdeasTitle.
  ///
  /// In es, this message translates to:
  /// **'Ideas para preparar'**
  String get frzIdeasTitle;

  /// No description provided for @frzPickMore.
  ///
  /// In es, this message translates to:
  /// **'Añadir otra idea'**
  String get frzPickMore;

  /// No description provided for @frzPickerTitle.
  ///
  /// In es, this message translates to:
  /// **'Elegir qué preparar'**
  String get frzPickerTitle;

  /// No description provided for @frzPreviewIngredients.
  ///
  /// In es, this message translates to:
  /// **'Ingredientes'**
  String get frzPreviewIngredients;

  /// No description provided for @frzPreviewSteps.
  ///
  /// In es, this message translates to:
  /// **'Cómo prepararlo'**
  String get frzPreviewSteps;

  /// No description provided for @frzPreviewRecipeNote.
  ///
  /// In es, this message translates to:
  /// **'Al guardar en el congelador se añadirá también a tus recetas.'**
  String get frzPreviewRecipeNote;

  /// No description provided for @frzShoppingSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Ingredientes que te faltan'**
  String get frzShoppingSheetTitle;

  /// No description provided for @frzShoppingConfirm.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Añadir 1 a la compra} other{Añadir {count} a la compra}}'**
  String frzShoppingConfirm(int count);

  /// No description provided for @adTitle.
  ///
  /// In es, this message translates to:
  /// **'Adaptar receta'**
  String get adTitle;

  /// No description provided for @adEntryHint.
  ///
  /// In es, this message translates to:
  /// **'Cambia ingredientes, dieta o picante'**
  String get adEntryHint;

  /// No description provided for @adEntryMissing.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Te falta 1: cámbialo por lo que tienes} other{Te faltan {count}: cámbialos por lo que tienes}}'**
  String adEntryMissing(int count);

  /// No description provided for @adMissingTitle.
  ///
  /// In es, this message translates to:
  /// **'No tengo'**
  String get adMissingTitle;

  /// No description provided for @adMissingHint.
  ///
  /// In es, this message translates to:
  /// **'Lo cambio por algo que tengas en casa.'**
  String get adMissingHint;

  /// No description provided for @adGoalsTitle.
  ///
  /// In es, this message translates to:
  /// **'Hazla'**
  String get adGoalsTitle;

  /// No description provided for @adGoal.
  ///
  /// In es, this message translates to:
  /// **'{goal, select, vegetarian{Vegetariana} vegan{Vegana} glutenFree{Sin gluten} lactoseFree{Sin lactosa} lighter{Más ligera} moreProtein{Más proteína} lessSpicy{Menos picante} quicker{Más rápida} kids{Para peques} cheaper{Más barata} other{Otra}}'**
  String adGoal(String goal);

  /// No description provided for @adNote.
  ///
  /// In es, this message translates to:
  /// **'Otra cosa (opcional)'**
  String get adNote;

  /// No description provided for @adGo.
  ///
  /// In es, this message translates to:
  /// **'Adaptar'**
  String get adGo;

  /// No description provided for @adCost.
  ///
  /// In es, this message translates to:
  /// **'Gasta 1 uso del mes.'**
  String get adCost;

  /// No description provided for @adWorking.
  ///
  /// In es, this message translates to:
  /// **'Adaptando la receta…'**
  String get adWorking;

  /// No description provided for @adResultTitle.
  ///
  /// In es, this message translates to:
  /// **'Así queda'**
  String get adResultTitle;

  /// No description provided for @adIngredients.
  ///
  /// In es, this message translates to:
  /// **'Ver todos los ingredientes'**
  String get adIngredients;

  /// No description provided for @adSaveNew.
  ///
  /// In es, this message translates to:
  /// **'Guardar como receta nueva'**
  String get adSaveNew;

  /// No description provided for @adReplace.
  ///
  /// In es, this message translates to:
  /// **'Cambiar esta receta'**
  String get adReplace;

  /// No description provided for @adReplaceTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cambiar la receta?'**
  String get adReplaceTitle;

  /// No description provided for @adReplaceBody.
  ///
  /// In es, this message translates to:
  /// **'La versión de ahora se pierde. Para conservar las dos, guárdala como receta nueva.'**
  String get adReplaceBody;

  /// No description provided for @adSavedNew.
  ///
  /// In es, this message translates to:
  /// **'Guardada como receta nueva'**
  String get adSavedNew;

  /// No description provided for @adReplaced.
  ///
  /// In es, this message translates to:
  /// **'Receta cambiada'**
  String get adReplaced;

  /// No description provided for @ptTitle.
  ///
  /// In es, this message translates to:
  /// **'Semanas listas'**
  String get ptTitle;

  /// No description provided for @ptHint.
  ///
  /// In es, this message translates to:
  /// **'Recetas nuevas para quien vive en casa. Cambia las comidas de esta semana (las que se repiten se quedan) y rehace la compra. Gasta 1 uso del mes.'**
  String get ptHint;

  /// No description provided for @ptName.
  ///
  /// In es, this message translates to:
  /// **'{theme, select, balanced{Equilibrada} cheap{Barata} quick{Rápida} protein{Alta en proteína} veggie{Vegetariana} light{Ligera} noOven{Sin horno} lunchbox{Para el táper} kids{Para peques} pantry{Con lo de casa} other{Semana}}'**
  String ptName(String theme);

  /// No description provided for @ptBlurb.
  ///
  /// In es, this message translates to:
  /// **'{theme, select, balanced{Legumbre, pescado y verdura bien repartidos} cheap{De temporada y sin que sobre nada} quick{Todo en 30 minutos o menos} protein{30 g o más por plato} veggie{Sin carne ni pescado} light{Menos calorías y cenas suaves} noOven{Sartén, olla o microondas} lunchbox{Comidas que aguantan para llevar} kids{Platos que gustan a los niños} pantry{Gasta lo que tienes y compra poco} other{}}'**
  String ptBlurb(String theme);

  /// No description provided for @ptWorking.
  ///
  /// In es, this message translates to:
  /// **'Preparando la semana «{name}»… tarda hasta un minuto.'**
  String ptWorking(String name);

  /// No description provided for @roomName.
  ///
  /// In es, this message translates to:
  /// **'{zone, select, kitchen{Cocina} bathroom{Baño} bedroom{Dormitorio} living{Salón} laundry{Lavadero} outside{Terraza y jardín} other{Toda la casa}}'**
  String roomName(String zone);

  /// No description provided for @roomSection.
  ///
  /// In es, this message translates to:
  /// **'Por habitación'**
  String get roomSection;

  /// No description provided for @roomOther.
  ///
  /// In es, this message translates to:
  /// **'Otra habitación'**
  String get roomOther;

  /// No description provided for @roomPick.
  ///
  /// In es, this message translates to:
  /// **'¿Qué habitación?'**
  String get roomPick;

  /// No description provided for @roomDueToday.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 para hoy} other{{count} para hoy}}'**
  String roomDueToday(int count);

  /// No description provided for @roomDoneOf.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total} hoy'**
  String roomDoneOf(int done, int total);

  /// No description provided for @roomUpToDate.
  ///
  /// In es, this message translates to:
  /// **'Al día'**
  String get roomUpToDate;

  /// No description provided for @roomOverdue.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 atrasada} other{{count} atrasadas}}'**
  String roomOverdue(int count);

  /// No description provided for @roomTasks.
  ///
  /// In es, this message translates to:
  /// **'Tareas'**
  String get roomTasks;

  /// No description provided for @roomNoTasks.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay tareas aquí.'**
  String get roomNoTasks;

  /// No description provided for @roomNewTask.
  ///
  /// In es, this message translates to:
  /// **'Nueva tarea aquí'**
  String get roomNewTask;

  /// No description provided for @repasoTitle.
  ///
  /// In es, this message translates to:
  /// **'{zone, select, kitchen{Repaso de la cocina} bathroom{Repaso del baño} bedroom{Repaso del dormitorio} living{Repaso del salón} laundry{Repaso del lavadero} outside{Repaso de la terraza} other{Repaso de la casa}}'**
  String repasoTitle(String zone);

  /// No description provided for @repasoSteps.
  ///
  /// In es, this message translates to:
  /// **'{zone, select, kitchen{Recoger la encimera: platos al lavavajillas, cada cosa a su sitio|Limpiar la vitro|Pasar un paño a la encimera y la mesa|Vaciar y secar el fregadero|Sacar la basura si está llena|Barrer el suelo} bathroom{Ventilar|Recoger: toallas a su sitio, ropa al cesto|Lavabo y grifo|Espejo|Váter|Ducha o bañera: pasar la rasqueta|Barrer y fregar el suelo} bedroom{Abrir cortinas y ventilar|Hacer la cama|Mesillas: vasos a la cocina, papeles a la basura, superficie limpia|Ropa a su sitio: la sucia al cesto|Cómoda: despejar y pasar un paño|Quitar el polvo} living{Ventilar|Recoger: cada cosa a su sitio|Cojines y mantas en su sitio|Mesa: despejar y pasar un paño|Quitar el polvo|Aspirar} laundry{Poner o tender la lavadora|Doblar y guardar la ropa seca|Limpiar el filtro de la secadora|Ordenar los productos} outside{Recoger|Regar las plantas|Limpiar la mesa y las sillas|Barrer} other{Ventilar|Recoger|Quitar el polvo|Aspirar}}'**
  String repasoSteps(String zone);

  /// No description provided for @repasoInfo.
  ///
  /// In es, this message translates to:
  /// **'{steps} pasos · unos {minutes} min'**
  String repasoInfo(int steps, int minutes);

  /// No description provided for @repasoStart.
  ///
  /// In es, this message translates to:
  /// **'Empezar repaso'**
  String get repasoStart;

  /// No description provided for @repasoAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir repaso'**
  String get repasoAdd;

  /// No description provided for @repasoAddHint.
  ///
  /// In es, this message translates to:
  /// **'Una lista corta para dejarla lista en unos minutos. Puedes cambiar los pasos.'**
  String get repasoAddHint;

  /// No description provided for @repasoAgo.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =0{Repaso hecho hoy} =1{Repaso hecho ayer} other{Repaso hace {days} días}}'**
  String repasoAgo(int days);

  /// No description provided for @repasoNever.
  ///
  /// In es, this message translates to:
  /// **'Sin repasar todavía'**
  String get repasoNever;

  /// No description provided for @repasoLeft.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Todo hecho} =1{Queda 1} other{Quedan {count}}}'**
  String repasoLeft(int count);

  /// No description provided for @repasoFinish.
  ///
  /// In es, this message translates to:
  /// **'Terminar repaso'**
  String get repasoFinish;

  /// No description provided for @repasoFinishEarly.
  ///
  /// In es, this message translates to:
  /// **'Terminar aunque falte algo'**
  String get repasoFinishEarly;

  /// No description provided for @tskWhere.
  ///
  /// In es, this message translates to:
  /// **'¿Dónde?'**
  String get tskWhere;

  /// No description provided for @tskSteps.
  ///
  /// In es, this message translates to:
  /// **'Pasos del repaso'**
  String get tskSteps;

  /// No description provided for @tskStepsHint.
  ///
  /// In es, this message translates to:
  /// **'Uno por línea. «Mesilla: vasos a la cocina» añade detalle.'**
  String get tskStepsHint;

  /// No description provided for @tskStepsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 paso} other{{count} pasos}}'**
  String tskStepsCount(int count);

  /// No description provided for @hiDocuments.
  ///
  /// In es, this message translates to:
  /// **'Papeles'**
  String get hiDocuments;

  /// No description provided for @hiFieldDocument.
  ///
  /// In es, this message translates to:
  /// **'Qué papel es'**
  String get hiFieldDocument;

  /// No description provided for @hiFieldLocation.
  ///
  /// In es, this message translates to:
  /// **'Dónde está el original'**
  String get hiFieldLocation;

  /// No description provided for @hiFieldBackup.
  ///
  /// In es, this message translates to:
  /// **'Dónde está la copia'**
  String get hiFieldBackup;

  /// No description provided for @hiFieldExpiry.
  ///
  /// In es, this message translates to:
  /// **'Fecha de caducidad'**
  String get hiFieldExpiry;

  /// No description provided for @hiExpires.
  ///
  /// In es, this message translates to:
  /// **'Caduca el {date}'**
  String hiExpires(String date);

  /// No description provided for @hiExpired.
  ///
  /// In es, this message translates to:
  /// **'Caducó el {date}'**
  String hiExpired(String date);

  /// No description provided for @hiCopyAt.
  ///
  /// In es, this message translates to:
  /// **'Copia: {where}'**
  String hiCopyAt(String where);

  /// No description provided for @hiDocGroup.
  ///
  /// In es, this message translates to:
  /// **'{group, select, identity{Identidad} health{Salud} money{Dinero y seguros} home{Casa y coche} other{Otros}}'**
  String hiDocGroup(String group);

  /// No description provided for @hiDocPreset.
  ///
  /// In es, this message translates to:
  /// **'{doc, select, dni{DNI} passport{Pasaporte} license{Carnet de conducir} health{Tarjeta sanitaria} family{Libro de familia} deeds{Escrituras de la casa} car{Permiso de circulación} other{Papel}}'**
  String hiDocPreset(String doc);

  /// No description provided for @docDueText.
  ///
  /// In es, this message translates to:
  /// **'{title} caduca'**
  String docDueText(String title);

  /// No description provided for @remDoc.
  ///
  /// In es, this message translates to:
  /// **'{title} caduca el {date}'**
  String remDoc(String title, String date);

  /// No description provided for @remDocBody.
  ///
  /// In es, this message translates to:
  /// **'Pide cita para renovarlo con tiempo.'**
  String get remDocBody;

  /// No description provided for @kidSnackProduct.
  ///
  /// In es, this message translates to:
  /// **'{key, select, bocadillo{Pan de bocadillo} sandwich{Pan de molde} fruta{Fruta} yogur{Yogur bebible} galletas{Galletas} york{Jamón cocido} pavo{Pechuga de pavo} queso{Queso en lonchas} serrano{Jamón serrano} tortilla{Huevos} other{Chorizo}}'**
  String kidSnackProduct(String key);

  /// No description provided for @kidSnackItem.
  ///
  /// In es, this message translates to:
  /// **'{item, select, bocadillo{Bocadillo} sandwich{Sándwich} fruta{Fruta} yogur{Yogur} other{Galletas}}'**
  String kidSnackItem(String item);

  /// No description provided for @kidFilling.
  ///
  /// In es, this message translates to:
  /// **'{filling, select, york{Jamón york} pavo{Pavo} queso{Queso} serrano{Jamón serrano} tortilla{Tortilla} other{Chorizo}}'**
  String kidFilling(String filling);

  /// No description provided for @kidSandwichItem.
  ///
  /// In es, this message translates to:
  /// **'{filling, select, york{Bocadillos de jamón york} pavo{Bocadillos de pavo} queso{Bocadillos de queso} serrano{Bocadillos de jamón serrano} tortilla{Bocadillos de tortilla} chorizo{Bocadillos de chorizo} other{Bocadillos}}'**
  String kidSandwichItem(String filling);

  /// No description provided for @kidSchoolTitle.
  ///
  /// In es, this message translates to:
  /// **'Comedor'**
  String get kidSchoolTitle;

  /// No description provided for @kidHolidaysUntil.
  ///
  /// In es, this message translates to:
  /// **'De vacaciones hasta el {date}'**
  String kidHolidaysUntil(String date);

  /// No description provided for @kidHolidaysHint.
  ///
  /// In es, this message translates to:
  /// **'Sin comedor, almuerzo ni extraescolares hasta ese día.'**
  String get kidHolidaysHint;

  /// No description provided for @kidHolidaysEnd.
  ///
  /// In es, this message translates to:
  /// **'Ya hay cole'**
  String get kidHolidaysEnd;

  /// No description provided for @kidSnackTitle.
  ///
  /// In es, this message translates to:
  /// **'Almuerzo para el cole'**
  String get kidSnackTitle;

  /// No description provided for @kidSnackDays.
  ///
  /// In es, this message translates to:
  /// **'Qué días'**
  String get kidSnackDays;

  /// No description provided for @kidSnackWhat.
  ///
  /// In es, this message translates to:
  /// **'Qué se lleva'**
  String get kidSnackWhat;

  /// No description provided for @kidSnackFillings.
  ///
  /// In es, this message translates to:
  /// **'Relleno'**
  String get kidSnackFillings;

  /// No description provided for @kidFrozenCount.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =0{Ningún bocadillo congelado} =1{1 bocadillo congelado} other{{n} bocadillos congelados}}'**
  String kidFrozenCount(int n);

  /// No description provided for @kidFrozenAdd.
  ///
  /// In es, this message translates to:
  /// **'Apuntar'**
  String get kidFrozenAdd;

  /// No description provided for @kidFrozenHow.
  ///
  /// In es, this message translates to:
  /// **'Envuélvelos uno a uno, sin lechuga, tomate ni mayonesa. Aguantan un mes. Sácalo por la mañana y a la hora del recreo está listo.'**
  String get kidFrozenHow;

  /// No description provided for @kidFrozenSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar en el congelador'**
  String get kidFrozenSave;

  /// No description provided for @kidFrozenSaved.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 bocadillo en el congelador} other{{n} bocadillos en el congelador}}'**
  String kidFrozenSaved(int n);

  /// No description provided for @kidHowMany.
  ///
  /// In es, this message translates to:
  /// **'Cuántos'**
  String get kidHowMany;

  /// No description provided for @kidActivitiesTitle.
  ///
  /// In es, this message translates to:
  /// **'Extraescolares'**
  String get kidActivitiesTitle;

  /// No description provided for @kidActivitiesEmpty.
  ///
  /// In es, this message translates to:
  /// **'Salen en Hoy el día que toca.'**
  String get kidActivitiesEmpty;

  /// No description provided for @kidActivityAdd.
  ///
  /// In es, this message translates to:
  /// **'Añadir extraescolar'**
  String get kidActivityAdd;

  /// No description provided for @kidActivityName.
  ///
  /// In es, this message translates to:
  /// **'Qué es'**
  String get kidActivityName;

  /// No description provided for @kidActivityDays.
  ///
  /// In es, this message translates to:
  /// **'Qué días'**
  String get kidActivityDays;

  /// No description provided for @kidActivityTime.
  ///
  /// In es, this message translates to:
  /// **'A qué hora'**
  String get kidActivityTime;

  /// No description provided for @kidActivityNoTime.
  ///
  /// In es, this message translates to:
  /// **'Sin hora'**
  String get kidActivityNoTime;

  /// No description provided for @kidActivityBring.
  ///
  /// In es, this message translates to:
  /// **'Qué hay que llevar (opcional)'**
  String get kidActivityBring;

  /// No description provided for @kidActivityDelete.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar {name}?'**
  String kidActivityDelete(String name);

  /// No description provided for @kidActivitySuggest.
  ///
  /// In es, this message translates to:
  /// **'{key, select, natacion{Natación} futbol{Fútbol} ingles{Inglés} musica{Música} baile{Baile} other{Judo}}'**
  String kidActivitySuggest(String key);

  /// No description provided for @kidActivityLine.
  ///
  /// In es, this message translates to:
  /// **'{name} de {kid} a las {time}'**
  String kidActivityLine(String name, String kid, String time);

  /// No description provided for @kidActivityLineNoTime.
  ///
  /// In es, this message translates to:
  /// **'Hoy {name} de {kid}'**
  String kidActivityLineNoTime(String name, String kid);

  /// No description provided for @kidActivityBringLine.
  ///
  /// In es, this message translates to:
  /// **'Llevar: {what}'**
  String kidActivityBringLine(String what);

  /// No description provided for @kidSandwichToday.
  ///
  /// In es, this message translates to:
  /// **'Saca del congelador el bocadillo de {names}'**
  String kidSandwichToday(String names);

  /// No description provided for @kidSandwichTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana: bocadillo del congelador para {names}'**
  String kidSandwichTomorrow(String names);

  /// No description provided for @kidSandwichTaken.
  ///
  /// In es, this message translates to:
  /// **'Sacado del congelador'**
  String get kidSandwichTaken;

  /// No description provided for @kidSnackToday.
  ///
  /// In es, this message translates to:
  /// **'Almuerzo de {names}: {what}'**
  String kidSnackToday(String names, String what);

  /// No description provided for @kidPlanSnack.
  ///
  /// In es, this message translates to:
  /// **'Almuerzo del cole'**
  String get kidPlanSnack;

  /// No description provided for @kidPlanCanteen.
  ///
  /// In es, this message translates to:
  /// **'Comedor: {names}'**
  String kidPlanCanteen(String names);

  /// No description provided for @remSandwich.
  ///
  /// In es, this message translates to:
  /// **'Saca el bocadillo de {names}'**
  String remSandwich(String names);

  /// No description provided for @remSandwichBody.
  ///
  /// In es, this message translates to:
  /// **'Del congelador a la mochila: al recreo estará listo.'**
  String get remSandwichBody;

  /// No description provided for @remActivityBody.
  ///
  /// In es, this message translates to:
  /// **'Recuerda: {what}'**
  String remActivityBody(String what);

  /// No description provided for @kidSnackWith.
  ///
  /// In es, this message translates to:
  /// **'{item} de {filling}'**
  String kidSnackWith(String item, String filling);

  /// No description provided for @kidOther.
  ///
  /// In es, this message translates to:
  /// **'Otro…'**
  String get kidOther;

  /// No description provided for @kidOtherSnack.
  ///
  /// In es, this message translates to:
  /// **'¿Qué más se lleva?'**
  String get kidOtherSnack;

  /// No description provided for @kidOtherFilling.
  ///
  /// In es, this message translates to:
  /// **'Otro relleno'**
  String get kidOtherFilling;

  /// No description provided for @kidSandwichCustom.
  ///
  /// In es, this message translates to:
  /// **'Bocadillos de {filling}'**
  String kidSandwichCustom(String filling);

  /// No description provided for @kidFrozenSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Bocadillos congelados'**
  String get kidFrozenSheetTitle;

  /// No description provided for @kidWeekTitle.
  ///
  /// In es, this message translates to:
  /// **'Su semana'**
  String get kidWeekTitle;

  /// No description provided for @kidWeekHint.
  ///
  /// In es, this message translates to:
  /// **'Toca un día para cambiarlo'**
  String get kidWeekHint;

  /// No description provided for @kidAtHome.
  ///
  /// In es, this message translates to:
  /// **'En casa'**
  String get kidAtHome;

  /// No description provided for @kidSnackShort.
  ///
  /// In es, this message translates to:
  /// **'Almuerzo'**
  String get kidSnackShort;

  /// No description provided for @kidSnackNone.
  ///
  /// In es, this message translates to:
  /// **'No se lleva almuerzo'**
  String get kidSnackNone;

  /// No description provided for @kidTapToSet.
  ///
  /// In es, this message translates to:
  /// **'Toca para elegir'**
  String get kidTapToSet;

  /// No description provided for @kidSnackStop.
  ///
  /// In es, this message translates to:
  /// **'No se lleva nada'**
  String get kidSnackStop;

  /// No description provided for @kidHolidaysTitle.
  ///
  /// In es, this message translates to:
  /// **'Vacaciones'**
  String get kidHolidaysTitle;

  /// No description provided for @kidSchoolOn.
  ///
  /// In es, this message translates to:
  /// **'Hay cole'**
  String get kidSchoolOn;

  /// No description provided for @kidHolidaysTap.
  ///
  /// In es, this message translates to:
  /// **'Toca si está de vacaciones'**
  String get kidHolidaysTap;

  /// No description provided for @shopCartCount.
  ///
  /// In es, this message translates to:
  /// **'{count} en el carro'**
  String shopCartCount(int count);

  /// No description provided for @shopCompareShort.
  ///
  /// In es, this message translates to:
  /// **'Comparar'**
  String get shopCompareShort;

  /// No description provided for @tskStartTypical.
  ///
  /// In es, this message translates to:
  /// **'Empezar con las de siempre'**
  String get tskStartTypical;

  /// No description provided for @savedSharesTitle.
  ///
  /// In es, this message translates to:
  /// **'Recetas que guardaste'**
  String get savedSharesTitle;

  /// No description provided for @savedSharesHint.
  ///
  /// In es, this message translates to:
  /// **'Las guardaste desde Compartir sin salir de la app. Impórtalas cuando quieras.'**
  String get savedSharesHint;

  /// No description provided for @savedSharesLater.
  ///
  /// In es, this message translates to:
  /// **'Luego'**
  String get savedSharesLater;

  /// No description provided for @kidCanteenAsk.
  ///
  /// In es, this message translates to:
  /// **'¿Come en el comedor entre semana?'**
  String get kidCanteenAsk;

  /// No description provided for @kidCanteenWeekdays.
  ///
  /// In es, this message translates to:
  /// **'Sí, entre semana'**
  String get kidCanteenWeekdays;

  /// No description provided for @kidCanteenNever.
  ///
  /// In es, this message translates to:
  /// **'No, en casa'**
  String get kidCanteenNever;

  /// No description provided for @shopRangeTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Para cuántos días?'**
  String get shopRangeTitle;

  /// No description provided for @shopRangeHint.
  ///
  /// In es, this message translates to:
  /// **'La lista trae lo que piden las comidas del plan en esos días.'**
  String get shopRangeHint;

  /// No description provided for @shopRangeTwo.
  ///
  /// In es, this message translates to:
  /// **'Hoy y mañana'**
  String get shopRangeTwo;

  /// No description provided for @shopRangeThree.
  ///
  /// In es, this message translates to:
  /// **'Los próximos 3 días'**
  String get shopRangeThree;

  /// No description provided for @shopRangeWeek.
  ///
  /// In es, this message translates to:
  /// **'Toda la semana'**
  String get shopRangeWeek;

  /// No description provided for @avPhotoGallery.
  ///
  /// In es, this message translates to:
  /// **'Tu foto'**
  String get avPhotoGallery;

  /// No description provided for @avPhotoCamera.
  ///
  /// In es, this message translates to:
  /// **'Hacer foto'**
  String get avPhotoCamera;

  /// No description provided for @hiFieldOwner.
  ///
  /// In es, this message translates to:
  /// **'¿De quién es?'**
  String get hiFieldOwner;

  /// No description provided for @hiOwnerHome.
  ///
  /// In es, this message translates to:
  /// **'De la casa'**
  String get hiOwnerHome;

  /// No description provided for @hiOwnerOf.
  ///
  /// In es, this message translates to:
  /// **'De {name}'**
  String hiOwnerOf(String name);

  /// No description provided for @billPayDay.
  ///
  /// In es, this message translates to:
  /// **'Día de cobro'**
  String get billPayDay;

  /// No description provided for @billPayDayNone.
  ///
  /// In es, this message translates to:
  /// **'Sin día fijo'**
  String get billPayDayNone;

  /// No description provided for @billPaysOn.
  ///
  /// In es, this message translates to:
  /// **'Se cobra el día {day}'**
  String billPaysOn(int day);

  /// No description provided for @modPetsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 mascota} other{{count} mascotas}}'**
  String modPetsCount(int count);

  /// No description provided for @modPetsSub.
  ///
  /// In es, this message translates to:
  /// **'Comida, vacunas y veterinario, a mano'**
  String get modPetsSub;

  /// No description provided for @modCarsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 coche} other{{count} coches}}'**
  String modCarsCount(int count);

  /// No description provided for @modCarsSub.
  ///
  /// In es, this message translates to:
  /// **'ITV, seguro y revisiones sin sustos'**
  String get modCarsSub;

  /// No description provided for @modGuestsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Nada a la vista} =1{1 comida con invitados} other{{count} comidas con invitados}}'**
  String modGuestsCount(int count);

  /// No description provided for @modGuestsSub.
  ///
  /// In es, this message translates to:
  /// **'Menú, compra y tareas de cada comida'**
  String get modGuestsSub;

  /// No description provided for @modBillsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 factura o contrato} other{{count} facturas y contratos}}'**
  String modBillsCount(int count);

  /// No description provided for @modBillsSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que pagas y cuándo renueva'**
  String get modBillsSub;

  /// No description provided for @warmNothingSoon.
  ///
  /// In es, this message translates to:
  /// **'todo en fecha'**
  String get warmNothingSoon;

  /// No description provided for @casaAlsoForHome.
  ///
  /// In es, this message translates to:
  /// **'Para tu casa también'**
  String get casaAlsoForHome;

  /// No description provided for @casaTurnOn.
  ///
  /// In es, this message translates to:
  /// **'Activar'**
  String get casaTurnOn;

  /// No description provided for @casaManage.
  ///
  /// In es, this message translates to:
  /// **'Añadir o quitar apartados'**
  String get casaManage;

  /// No description provided for @loginCheckEmailTitle.
  ///
  /// In es, this message translates to:
  /// **'Mira tu correo'**
  String get loginCheckEmailTitle;

  /// No description provided for @loginCheckEmailBody.
  ///
  /// In es, this message translates to:
  /// **'Te hemos enviado un enlace a {email}. Ábrelo desde este móvil y entrarás directamente.'**
  String loginCheckEmailBody(String email);

  /// No description provided for @loginCheckEmailDone.
  ///
  /// In es, this message translates to:
  /// **'Ya lo he confirmado'**
  String get loginCheckEmailDone;

  /// No description provided for @loginEmailResend.
  ///
  /// In es, this message translates to:
  /// **'Reenviar el correo'**
  String get loginEmailResend;

  /// No description provided for @loginEmailResent.
  ///
  /// In es, this message translates to:
  /// **'Te lo hemos vuelto a enviar.'**
  String get loginEmailResent;

  /// No description provided for @planPastEmpty.
  ///
  /// In es, this message translates to:
  /// **'Ya pasó sin apuntar: {meals}'**
  String planPastEmpty(String meals);

  /// No description provided for @planPastEmptyAdd.
  ///
  /// In es, this message translates to:
  /// **'Apuntar'**
  String get planPastEmptyAdd;

  /// No description provided for @planFillThisDay.
  ///
  /// In es, this message translates to:
  /// **'Rellenar este día'**
  String get planFillThisDay;

  /// No description provided for @planFillDays.
  ///
  /// In es, this message translates to:
  /// **'Rellenar estos {count} días'**
  String planFillDays(int count);

  /// No description provided for @tskSplitFree.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 tarea sin asignar} other{{count} tareas sin asignar}}'**
  String tskSplitFree(int count);

  /// No description provided for @tskSplitDo.
  ///
  /// In es, this message translates to:
  /// **'Repartir'**
  String get tskSplitDo;

  /// No description provided for @tskSplitDone.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 tarea repartida} other{{count} tareas repartidas, a partes iguales}}'**
  String tskSplitDone(int count);

  /// No description provided for @homeFreezeFirst.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Congélalo ya: {names}. Caduca antes del día del plan} other{Congélalos ya: {names}. Caducan antes del día del plan}}'**
  String homeFreezeFirst(int count, String names);

  /// No description provided for @homeFreezeFirstSub.
  ///
  /// In es, this message translates to:
  /// **'Pásalo al congelador y sácalo la víspera'**
  String get homeFreezeFirstSub;

  /// No description provided for @homeJoinName.
  ///
  /// In es, this message translates to:
  /// **'Tu nombre'**
  String get homeJoinName;

  /// No description provided for @homeJoinNameNeeded.
  ///
  /// In es, this message translates to:
  /// **'Dinos tu nombre para que en casa sepan quién eres'**
  String get homeJoinNameNeeded;

  /// No description provided for @cmTimeUp.
  ///
  /// In es, this message translates to:
  /// **'Se acabó el tiempo'**
  String get cmTimeUp;

  /// No description provided for @cmResume.
  ///
  /// In es, this message translates to:
  /// **'Seguir cocinando'**
  String get cmResume;

  /// No description provided for @cmLateAlarm.
  ///
  /// In es, this message translates to:
  /// **'Con el móvil bloqueado puede sonar con retraso.'**
  String get cmLateAlarm;

  /// No description provided for @cmAllow.
  ///
  /// In es, this message translates to:
  /// **'Permitir'**
  String get cmAllow;

  /// No description provided for @cmLess.
  ///
  /// In es, this message translates to:
  /// **'Menos tiempo'**
  String get cmLess;

  /// No description provided for @cmMore.
  ///
  /// In es, this message translates to:
  /// **'Más tiempo'**
  String get cmMore;

  /// No description provided for @voiceLeft.
  ///
  /// In es, this message translates to:
  /// **'{minutes, plural, =1{Queda 1 minuto} other{Quedan {minutes} minutos}}.'**
  String voiceLeft(int minutes);

  /// No description provided for @cmNextShort.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get cmNextShort;

  /// No description provided for @cmSetTimer.
  ///
  /// In es, this message translates to:
  /// **'Poner {minutes} min'**
  String cmSetTimer(int minutes);

  /// No description provided for @homeCookedDone.
  ///
  /// In es, this message translates to:
  /// **'Ya está hecha'**
  String get homeCookedDone;

  /// No description provided for @pcPlanDeducted.
  ///
  /// In es, this message translates to:
  /// **'El plan ya lo descontó de En casa a su hora.'**
  String get pcPlanDeducted;

  /// No description provided for @fsTasks.
  ///
  /// In es, this message translates to:
  /// **'Pon las tareas de casa'**
  String get fsTasks;

  /// No description provided for @fsTasksSub.
  ///
  /// In es, this message translates to:
  /// **'Empieza con las de siempre y quita las que no hagáis.'**
  String get fsTasksSub;

  /// No description provided for @kidMonToFri.
  ///
  /// In es, this message translates to:
  /// **'De lunes a viernes'**
  String get kidMonToFri;

  /// No description provided for @kidEveryDay.
  ///
  /// In es, this message translates to:
  /// **'Todos los días'**
  String get kidEveryDay;

  /// No description provided for @pqFoodsCount.
  ///
  /// In es, this message translates to:
  /// **'{tried} de {total}'**
  String pqFoodsCount(int tried, int total);

  /// No description provided for @pqFoodsNone.
  ///
  /// In es, this message translates to:
  /// **'Ninguno todavía'**
  String get pqFoodsNone;

  /// No description provided for @pqFoodsDone.
  ///
  /// In es, this message translates to:
  /// **'Todos probados'**
  String get pqFoodsDone;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'bs',
    'ca',
    'de',
    'en',
    'es',
    'fr',
    'it',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bs':
      return AppLocalizationsBs();
    case 'ca':
      return AppLocalizationsCa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
