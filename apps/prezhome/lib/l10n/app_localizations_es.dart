// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String avTitle(String name) {
    return 'Elige el dibujo de $name';
  }

  @override
  String get avPick => 'Dibujo de perfil';

  @override
  String get avSub => 'Se verá en tareas, el reparto y el marcador';

  @override
  String get avUseInitial => 'Inicial';

  @override
  String avChange(String name) {
    return 'Cambiar el dibujo de $name';
  }

  @override
  String tabLabel(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'inicio': 'Hoy',
      'comidas': 'Comida',
      'compra': 'Compra',
      'despensa': 'Despensa',
      'tareas': 'Casa',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get country => 'País';

  @override
  String get countryHint => 'Moneda, supermercados y precios de referencia';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get back => 'Atrás';

  @override
  String get oneMoment => 'Un momento…';

  @override
  String get retry => 'Reintentar';

  @override
  String get loginAccountCreated =>
      'Cuenta creada. Te damos la bienvenida a PrezHome';

  @override
  String get loginConfirmEmailSent =>
      'Te hemos enviado un correo para confirmar tu cuenta. Ábrelo desde este móvil y entrarás solo.';

  @override
  String get loginAuthError => 'Error de autenticación';

  @override
  String loginProviderError(String provider) {
    return 'No se pudo iniciar con $provider';
  }

  @override
  String get loginResetNeedsEmail =>
      'Escribe primero tu correo y te enviaré el enlace para restablecer tu contraseña.';

  @override
  String get loginResetSent =>
      'Te he enviado un correo para restablecer tu contraseña.';

  @override
  String get loginResetError => 'No se pudo enviar el correo';

  @override
  String get loginWelcomeBack => 'Hola de nuevo';

  @override
  String get loginCreateAccount => 'Crea tu cuenta';

  @override
  String get loginTagline => 'PrezHome, tu hogar organizado';

  @override
  String loginContinueWith(String provider) {
    return 'Continuar con $provider';
  }

  @override
  String get loginOrEmail => 'o con tu correo';

  @override
  String get loginEmail => 'Correo electrónico';

  @override
  String get loginEmailInvalid => 'Introduce un correo válido';

  @override
  String get loginPassword => 'Contraseña';

  @override
  String get loginShowPassword => 'Mostrar contraseña';

  @override
  String get loginHidePassword => 'Ocultar contraseña';

  @override
  String get loginPasswordShort => 'Mínimo 6 caracteres';

  @override
  String get loginForgot => '¿Has olvidado tu contraseña?';

  @override
  String get loginSignIn => 'Entrar';

  @override
  String get loginSignUp => 'Registrarme';

  @override
  String get loginNoAccount => '¿No tienes cuenta? Regístrate';

  @override
  String get loginHaveAccount => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get homeCodeFormat =>
      'El código tiene 8 letras y números (por ejemplo ABCD-EFGH).';

  @override
  String get homeSetupError => 'No se pudo configurar el hogar';

  @override
  String get homeLastStep => 'Último paso: tu hogar';

  @override
  String get homeCreateHint =>
      'Créalo ahora y, cuando quieras, invita a quien viva contigo desde Hoy.';

  @override
  String get homeCreate => 'Crear mi hogar';

  @override
  String get homeInvited => 'Me han invitado a un hogar';

  @override
  String get homeInviteCode => 'Código de invitación';

  @override
  String get homeJoin => 'Unirme a un hogar';

  @override
  String get sessionLoadError => 'No se pudo cargar tu perfil.';

  @override
  String get onbSectionHome => 'Tu hogar';

  @override
  String get onbPeopleTitle => '¿Quién vive en casa?';

  @override
  String get onbPeopleHint =>
      'También quien no vaya a usar la app. Así salen las raciones, el reparto de tareas y lo de los peques.';

  @override
  String get onbSectionGoals => 'Lo que te ocupa';

  @override
  String get onbGoalsTitle => '¿Qué quieres quitarte de la cabeza?';

  @override
  String get onbGoalsHint =>
      'Elige todo lo que quieras. Lo demás quedará escondido.';

  @override
  String get onbPickOne => 'Elige al menos una';

  @override
  String onbContinueCount(int count) {
    return 'Continuar ($count)';
  }

  @override
  String get onbSectionKitchen => 'En la cocina';

  @override
  String get onbCookingTitle => '¿Cómo cocináis?';

  @override
  String get onbCookingHint => 'Así sabemos si organizar tandas y congelador.';

  @override
  String get onbSectionShopping => 'La compra';

  @override
  String get onbShopTitle => '¿Dónde compras?';

  @override
  String get onbShopHint =>
      'El primero será tu súper principal: buscaremos ahí los productos de tu lista de la compra.';

  @override
  String get onbSkipSeeHome => 'Saltar y ver mi hogar';

  @override
  String get onbSeeHome => 'Ver mi hogar';

  @override
  String get onbSlogan => 'La casa en orden, la cabeza tranquila.';

  @override
  String get onbStart => 'Comenzar';

  @override
  String get onbHaveAccount => 'Ya tengo cuenta';

  @override
  String get onbOneLess => 'Una menos';

  @override
  String get onbOneMore => 'Una más';

  @override
  String onbPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: 'Solo yo',
    );
    return '$_temp0';
  }

  @override
  String get onbProfileBadge => 'Tu perfil de hogar';

  @override
  String onbProfileName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo': 'En solitario',
      'duo': 'El dúo',
      'tribu': 'La tribu',
      'other': 'La familia',
    });
    return '$_temp0';
  }

  @override
  String onbProfileDescription(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo':
          'Toda la casa depende de ti. PrezHome se acuerda de lo que hay, lo que caduca y lo que toca, para que tú no tengas que hacerlo.',
      'duo':
          'Dos personas y una casa. PrezHome reparte la carga a la vista, para que nadie lleve la cuenta de todo en la cabeza.',
      'familia':
          'Cada uno con sus horarios, sus gustos y lo suyo. PrezHome planifica comidas, compra y tareas pensando en todos, y avisa a cada cual de lo que le toca.',
      'other':
          'Muchas bocas y muchas cosas a la vez. PrezHome planifica comidas, compra y tareas para todos, y avisa a cada uno de lo suyo.',
    });
    return '$_temp0';
  }

  @override
  String get onbLoadToday => 'Carga mental hoy';

  @override
  String get onbLoadWithApp => 'Con PrezHome';

  @override
  String onbLoad(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'pesada',
      'medium': 'media',
      'other': 'ligera',
    });
    return '$_temp0';
  }

  @override
  String get onbCreateAccount => 'Crear mi cuenta';

  @override
  String onbFeature(String f) {
    String _temp0 = intl.Intl.selectLogic(f, {
      'compra': 'Lista de la compra',
      'comidas': 'Qué comemos',
      'despensa': 'Despensa y caducidades',
      'tareas': 'La casa y sus tareas',
      'other': 'Gasto de la casa',
    });
    return '$_temp0';
  }

  @override
  String goalLabel(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Qué comemos',
      'compra': 'La compra',
      'despensa': 'Lo que hay en casa',
      'tareas': 'Tareas del hogar',
      'lote': 'Cocinar en lote',
      'other': 'El gasto de la casa',
    });
    return '$_temp0';
  }

  @override
  String goalHint(String g) {
    String _temp0 = intl.Intl.selectLogic(g, {
      'comidas': 'Plan de comidas y recetas',
      'compra': 'Lista que se escribe sola',
      'despensa': 'Despensa, nevera y caducidades',
      'tareas': 'Reparto justo y recordatorios',
      'lote': 'Táperes y congelador organizados',
      'other': 'Presupuesto y tickets',
    });
    return '$_temp0';
  }

  @override
  String cookingLabel(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Cada día',
      'lote': 'En lote',
      'mixto': 'Un poco de todo',
      'other': 'Casi nunca',
    });
    return '$_temp0';
  }

  @override
  String cookingHint(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'diario': 'Cocino lo del momento',
      'lote': 'Preparo varios días de una vez',
      'mixto': 'Algunos días en lote',
      'other': 'Como fuera o algo rápido',
    });
    return '$_temp0';
  }

  @override
  String homeGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Buenos días',
      'afternoon': 'Buenas tardes',
      'other': 'Buenas noches',
    });
    return '$_temp0';
  }

  @override
  String get homeCustomize => 'Personalizar Hoy';

  @override
  String get homeYourData => 'Tus datos';

  @override
  String get homeYourHome => 'Tu hogar';

  @override
  String homeTodayTag(String meal) {
    return 'Hoy · $meal';
  }

  @override
  String mealType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Desayuno',
      'lunch': 'Comida',
      'snack': 'Merienda',
      'dinner': 'Cena',
      'dessert': 'Postre',
      'drink': 'Bebida',
      'other': 'Comida',
    });
    return '$_temp0';
  }

  @override
  String get homeEatingOut => 'Fuera de casa';

  @override
  String get homeWhatToEat => '¿Qué comemos hoy?';

  @override
  String get homeNothingPlanned => 'Aún no hay nada planificado para hoy.';

  @override
  String get homePlan => 'Planificar';

  @override
  String get homeWithWhatIHave => 'Con lo que tengo';

  @override
  String get homeExpiring => 'Por caducar';

  @override
  String homeTasksToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tareas hoy',
      one: 'Tarea hoy',
    );
    return '$_temp0';
  }

  @override
  String get homeInShopping => 'En la compra';

  @override
  String get homeShortcuts => 'Atajos';

  @override
  String get homeForToday => 'Para hoy';

  @override
  String get homeSeeAll => 'Ver todo';

  @override
  String get homeYourDay => 'Tu día';

  @override
  String get homeNextUp => 'Lo siguiente';

  @override
  String get homeNextDone => 'Hecho';

  @override
  String get homeNextLater => 'Más tarde';

  @override
  String get homeNextOpen => 'Ver';

  @override
  String homeDefrost(String names) {
    return 'Saca del congelador: $names';
  }

  @override
  String homeExpiringLine(String names) {
    return 'Caduca pronto: $names';
  }

  @override
  String homeExpiredLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos caducados',
      one: '1 producto caducado',
    );
    return '$_temp0';
  }

  @override
  String homeExpiredShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caducados',
      one: '1 caducado',
    );
    return '$_temp0';
  }

  @override
  String homeMoreTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'y $count tareas más',
      one: 'y 1 tarea más',
    );
    return '$_temp0';
  }

  @override
  String homeShoppingLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos en la lista de la compra',
      one: '1 producto en la lista de la compra',
    );
    return '$_temp0';
  }

  @override
  String get homeAllDone => 'La casa está al día';

  @override
  String get homeAllDoneSub => 'No queda nada pendiente para hoy.';

  @override
  String homePoints(int points) {
    return '$points pts';
  }

  @override
  String homePointsSnack(int points) {
    return '+$points puntos';
  }

  @override
  String get homeToday => 'Hoy';

  @override
  String get homeTomorrow => 'Mañana';

  @override
  String get homeCaloriesTitle => 'Calcula tu objetivo de calorías';

  @override
  String get homeCaloriesHint =>
      'Responde unas preguntas rápidas y adaptaré PrezHome a ti.';

  @override
  String homeOf(String total) {
    return 'de $total';
  }

  @override
  String get homeCaloriesToday => 'Calorías de hoy';

  @override
  String homeKcal(int kcal) {
    return '$kcal kcal';
  }

  @override
  String homeKcalLeft(int kcal) {
    return 'Te quedan $kcal kcal';
  }

  @override
  String homeKcalOver(int kcal) {
    return 'Te has pasado $kcal kcal';
  }

  @override
  String get homeMonthSpend => 'Gasto del mes';

  @override
  String homeMoneyLeft(String amount) {
    return 'Te quedan $amount';
  }

  @override
  String homeMoneyOver(String amount) {
    return 'Te has pasado $amount del presupuesto';
  }

  @override
  String get save => 'Guardar';

  @override
  String get homeCardsSection => 'Tarjetas (arrastra para ordenar)';

  @override
  String get homeQuickSection => 'Accesos rápidos';

  @override
  String get homeQuickHint => 'Elige los atajos que verás arriba de Hoy.';

  @override
  String dashCard(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'meals': 'Comidas de hoy',
      'calories': 'Calorías de hoy',
      'tasks': 'Tareas',
      'other': 'Gasto del mes',
    });
    return '$_temp0';
  }

  @override
  String quickAction(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'add_inventory': 'Añadir a despensa',
      'scan_ticket': 'Escanear ticket',
      'shopping': 'Lista de la compra',
      'add_recipe': 'Nueva receta',
      'meal_plan': 'Plan semanal',
      'other': 'Diario de calorías',
    });
    return '$_temp0';
  }

  @override
  String get shopPickStore => 'Elegir supermercado';

  @override
  String get shopStoreModeOn => 'Estoy en la tienda';

  @override
  String get shopStoreModeOff => 'Salir del modo tienda';

  @override
  String get shopAddFromPlan => 'Añadir lo del plan de la semana';

  @override
  String get shopListOptions => 'Opciones de la lista';

  @override
  String get shopAllInCart => 'Todo en el carro';

  @override
  String shopPending(int pending, int done) {
    return '$pending por comprar · $done en el carro';
  }

  @override
  String shopUnpriced(int count) {
    return ' · $count sin precio';
  }

  @override
  String get shopAddProduct => 'Añadir producto';

  @override
  String get shopSearchStore => 'Buscar en el súper';

  @override
  String get shopAddDetailed => 'Añadir con detalles';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get less => 'Menos';

  @override
  String get more => 'Más';

  @override
  String shopAdded(String name) {
    return '$name, añadido';
  }

  @override
  String shopAdd(String name) {
    return 'Añadir $name';
  }

  @override
  String get shopLiveOffline =>
      'Sin conexión en vivo ahora mismo; se actualizará al recargar.';

  @override
  String get couldNotUpdate => 'No se pudo actualizar';

  @override
  String shopSavedToPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos guardados en casa',
      one: '1 producto guardado en casa',
    );
    return '$_temp0';
  }

  @override
  String get shopRemoveFromList => 'Quitar de la lista';

  @override
  String shopRemovedOne(String name) {
    return 'Quitado \"$name\"';
  }

  @override
  String get couldNotChangePhoto => 'No se pudo cambiar la foto';

  @override
  String get shopAddToList => 'Añadir a la lista';

  @override
  String get shopTypeFood => 'Comida';

  @override
  String get shopTypeHome => 'Hogar/Limpieza';

  @override
  String get name => 'Nombre';

  @override
  String get product => 'Producto';

  @override
  String get quantity => 'Cantidad';

  @override
  String get unit => 'Unidad';

  @override
  String get cancel => 'Cancelar';

  @override
  String get add => 'Añadir';

  @override
  String get nameEmpty => 'El nombre no puede estar vacío.';

  @override
  String get couldNotAdd => 'No se pudo añadir';

  @override
  String get shopPlanAllAtHome => 'Ya tienes en casa todo lo del plan';

  @override
  String shopAddedFromPlan(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadidos $count productos del plan',
      one: 'Añadido 1 producto del plan',
    );
    return '$_temp0';
  }

  @override
  String get shopListTitle => 'Lista de la compra';

  @override
  String get shopMainList => 'Lista principal';

  @override
  String get couldNotCreateList => 'No se pudo crear la lista';

  @override
  String get shopRecipesUseStore =>
      'Los productos de tu lista se buscarán en este súper. Las recetas sirven para cualquiera.';

  @override
  String get shopStoreSaveError =>
      'No se pudo guardar el supermercado. Inténtalo de nuevo.';

  @override
  String get shopGroupByAisle => 'Agrupar por pasillo';

  @override
  String get shopGroupHint => 'Verduras, carne, limpieza…';

  @override
  String get shopShowPhotos => 'Mostrar fotos de los productos';

  @override
  String get shopShowIcons => 'Mostrar dibujos cuando no hay foto';

  @override
  String get shopMyLists => 'Mis listas';

  @override
  String get categories => 'Categorías';

  @override
  String get shopFinish => 'Terminar compra';

  @override
  String shopFinishCount(int count) {
    return 'Terminar compra ($count)';
  }

  @override
  String get shopScanTicket => 'Escanear ticket';

  @override
  String get shopAllBought => 'Todo al carrito';

  @override
  String get shopToBuy => 'Por comprar';

  @override
  String get shopUsual => 'Lo habitual';

  @override
  String get shopInCart => 'En el carrito';

  @override
  String shopRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quitados $count productos',
      one: 'Quitado 1 producto',
    );
    return '$_temp0';
  }

  @override
  String get couldNotRemove => 'No se pudo quitar';

  @override
  String get undo => 'Deshacer';

  @override
  String get couldNotUndo => 'No se pudo deshacer';

  @override
  String get shopToCart => 'Al carrito';

  @override
  String get shopFromPlan => 'Del plan';

  @override
  String get shopCountIn => 'Contar en';

  @override
  String get shopCountPack => 'Envases del súper';

  @override
  String get shopCountPiece => 'Piezas';

  @override
  String get shopCountWeight => 'Peso o volumen';

  @override
  String get shopPackNotFound =>
      'No encuentro el envase de este producto en tu súper';

  @override
  String shopPackNeed(String need) {
    return 'para $need';
  }

  @override
  String get changePhoto => 'Cambiar foto';

  @override
  String get shopEmptyTitle => 'Tu lista está vacía';

  @override
  String get shopEmptyHint =>
      'Escribe arriba lo que necesitas o trae lo del plan.';

  @override
  String get shopFromPlanAction => 'Desde el plan';

  @override
  String get shopDoneTitle => 'Compra completada';

  @override
  String get shopDoneHint => 'Ya tienes todo lo de la lista. ¡Buen trabajo!';

  @override
  String panUsedInOne(String meal) {
    return 'Quitado lo que usaste en $meal';
  }

  @override
  String panUsedInMany(int count) {
    return 'Quitado lo que usaste en $count comidas del plan';
  }

  @override
  String get view => 'Ver';

  @override
  String get couldNotDelete => 'No se pudo eliminar';

  @override
  String panNoLongerShop(String name) {
    return '$name ya no aparecerá en la compra.';
  }

  @override
  String panBackToShop(String name) {
    return '$name volverá a aparecer en la compra.';
  }

  @override
  String panCouldNotMarkOut(String name) {
    return 'No se pudo marcar $name como agotado';
  }

  @override
  String panMarkedOut(String name) {
    return 'He marcado $name como agotado.';
  }

  @override
  String panOutNotAdded(String name) {
    return '$name quedó agotado, pero no pude añadirlo a la compra';
  }

  @override
  String panAlreadyInList(String name) {
    return '$name ya está en tu lista de la compra.';
  }

  @override
  String panAddedToShop(String name) {
    return 'He añadido $name a la compra';
  }

  @override
  String get panAddManual => 'Añadir a mano';

  @override
  String get panScanBarcode => 'Escanear código de barras';

  @override
  String get panFreezeDish => 'Plato cocinado al congelador';

  @override
  String get panFreezeDishHint => 'Elige la receta y cuántas raciones';

  @override
  String get panSaveRecipeFirst => 'Primero guarda alguna receta.';

  @override
  String get panWhichDish => '¿Qué plato vas a congelar?';

  @override
  String get panHowManyServings => '¿Cuántas raciones congelas?';

  @override
  String get panTitle => 'Despensa y nevera';

  @override
  String get panAddTooltip => 'Añadir a la despensa';

  @override
  String get panLoadError => 'No se pudo cargar el inventario';

  @override
  String get panEmptyTitle => 'Tu despensa está vacía';

  @override
  String get panEmptyHint =>
      'Añade lo que tienes en casa o tacha la compra y llegará solo.';

  @override
  String get panAddProduct => 'Añadir producto';

  @override
  String get panWhatToCook => '¿Qué cocino con esto?';

  @override
  String panReviewTitle(int position, int total) {
    return 'Repaso rápido · $position de $total';
  }

  @override
  String panReviewAsk(String name) {
    return '¿Sigue bien: $name?';
  }

  @override
  String panReviewExpiredAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return 'Caducó hace $_temp0';
  }

  @override
  String get panReviewOk => 'Sigue bien';

  @override
  String get panReviewUsed => 'Se acabó';

  @override
  String get panReviewThrown => 'A la basura';

  @override
  String get panExpiringHeader => 'Caducados y a punto de caducar';

  @override
  String get panNothingHere => 'Aquí no hay nada.';

  @override
  String kitchenZone(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'nevera': 'Nevera',
      'congelador': 'Congelador',
      'despensa': 'Despensa',
      'bebidas': 'Bebidas',
      'especias': 'Condimentos',
      'limpieza': 'Limpieza',
      'hogar': 'Varios',
      'other': '$zone',
    });
    return '$_temp0';
  }

  @override
  String get kitchenReview => 'Revisar';

  @override
  String expiryGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'expired': 'Caducado',
      'week': 'Esta semana',
      'later': 'Más adelante',
      'other': 'Sin fecha',
    });
    return '$_temp0';
  }

  @override
  String panExpiredAgo(int days) {
    return 'Caducó hace $days días';
  }

  @override
  String get panExpiredYesterday => 'Caducó ayer';

  @override
  String get panExpiresToday => 'Caduca hoy';

  @override
  String get panExpiresTomorrow => 'Caduca mañana';

  @override
  String panExpiresIn(int days) {
    return 'Caduca en $days días';
  }

  @override
  String panDays(int days) {
    return '$days días';
  }

  @override
  String get panNotBought => 'No se compra';

  @override
  String get panConsumed => 'Consumido';

  @override
  String get panToShopping => 'A la compra';

  @override
  String panCouldNotAddToShop(String name) {
    return 'No pude añadir $name a la compra';
  }

  @override
  String panExpiredDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caducados eliminados',
      one: 'Caducado eliminado',
    );
    return '$_temp0';
  }

  @override
  String get panMyKitchen => 'Mi cocina';

  @override
  String get panUsedHistory => 'Lo que se ha gastado';

  @override
  String get panNothingExpired => 'Nada caducado';

  @override
  String panDeleteExpired(int count) {
    return 'Eliminar caducados ($count)';
  }

  @override
  String panEmptyZone(String where) {
    return 'Vaciar $where';
  }

  @override
  String panEmptyAsk(String where) {
    return '¿Vaciar $where?';
  }

  @override
  String panWillDelete(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se eliminarán $count productos.',
      one: 'Se eliminará 1 producto.',
    );
    return '$_temp0';
  }

  @override
  String get panEmpty => 'Vaciar';

  @override
  String panDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos eliminados',
      one: '1 producto eliminado',
    );
    return '$_temp0';
  }

  @override
  String get edit => 'Editar';

  @override
  String get panShopAgain => 'Volver a añadir a la compra';

  @override
  String get panDontShop => 'No añadir a la compra';

  @override
  String get panStapleHint => 'Para básicos que siempre tienes';

  @override
  String get panWillAddToShop => 'Lo añadiré a la compra';

  @override
  String get delete => 'Eliminar';

  @override
  String panDeleteAsk(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String panConsumedOn(String name, String day) {
    return '$name, consumido $day';
  }

  @override
  String get todayLower => 'hoy';

  @override
  String get yesterdayLower => 'ayer';

  @override
  String panOnDate(int day, int month) {
    return 'el $day/$month';
  }

  @override
  String get panWhen => '¿Cuándo?';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get panOtherDay => 'Otro día';

  @override
  String get panWhichDay => '¿Qué día?';

  @override
  String get panHowMany => '¿Cuántos?';

  @override
  String panAll(String qty) {
    return 'Todo ($qty)';
  }

  @override
  String get couldNotLoad => 'No se pudo cargar';

  @override
  String get panNothingYet => 'Aún no hay nada.';

  @override
  String get panWhenCooking => 'Al cocinar';

  @override
  String get planHowLong => '¿Para cuánto tiempo?';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String planWeeks(int count) {
    return '$count semanas';
  }

  @override
  String get planMonth4 => 'Un mes (4 semanas)';

  @override
  String get planPickDates => 'Elegir fechas';

  @override
  String get planDates => 'Fechas del plan';

  @override
  String get planMaxTwoMonths => 'Como mucho dos meses de una vez.';

  @override
  String planCostEstimate(String amount) {
    return 'Este plan te costará unos $amount en ingredientes.';
  }

  @override
  String get planReadyAllHome =>
      'Plan listo. Ya tienes en casa todo lo que necesitas';

  @override
  String planListReady(int count) {
    return 'Plan listo. Lista de la compra con $count productos';
  }

  @override
  String get planBackInPlan => 'Vuelve a estar en el plan';

  @override
  String planEntryTitle(String meal, String recipe) {
    return '$meal · $recipe';
  }

  @override
  String get planNoRecipe => 'Sin receta';

  @override
  String get planChangeRecipe => 'Cambiar receta';

  @override
  String get planWhoEats => 'Quién come';

  @override
  String get planMarkHome => 'Marcar en casa';

  @override
  String get planMarkOut => 'Marcar como fuera';

  @override
  String get planStopRepeat => 'Dejar de repetir';

  @override
  String get planStopRepeatHint => 'Quita las siguientes veces';

  @override
  String get planRepeat => 'Repetir';

  @override
  String get planRepeatHint => 'Cada día, cada semana… o para siempre';

  @override
  String get planRemove => 'Quitar del plan';

  @override
  String planRepeatTitle(String meal) {
    return 'Repetir $meal';
  }

  @override
  String get planHowOften => '¿Cada cuánto?';

  @override
  String planEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Cada $days días',
      one: 'Cada día',
    );
    return '$_temp0';
  }

  @override
  String planEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Cada $weeks semanas',
      one: 'Cada semana',
    );
    return '$_temp0';
  }

  @override
  String get planUntilWhen => '¿Hasta cuándo?';

  @override
  String get planForever => 'Para siempre';

  @override
  String planMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String get planRepeatDone =>
      'Hecho. Lo verás en el plan las próximas semanas; si un día ya tiene otra cosa, se respeta.';

  @override
  String get planWhoAtHome => '¿Quién come en casa?';

  @override
  String get planCalendarPermission =>
      'Da permiso al calendario en los ajustes del móvil';

  @override
  String get planInFast => 'Cae en el ayuno';

  @override
  String get planSettings => 'Ajustes del plan';

  @override
  String get planBatchCook => 'Cocino en tanda';

  @override
  String get planBatchCookHint => 'Día de compra, de cocina y tápers';

  @override
  String get planAddDish => 'Añadir otro plato';

  @override
  String get planAutoDessert => 'Postre automático';

  @override
  String get planAutoDessertHint => 'El plan pone un postre en estas comidas';

  @override
  String get planBoughtReady => 'Comprado hecho';

  @override
  String get planBoughtReadyHint => 'Un preparado del súper, sin cocinar';

  @override
  String get planYourReady => 'Tus preparados';

  @override
  String get planReadySearch => 'Buscar en el súper';

  @override
  String get planReadyEmpty =>
      'Aún no tienes preparados de confianza. Búscalos en el catálogo del súper.';

  @override
  String get planReadyMain => 'Plato';

  @override
  String get planReadyDessert => 'Postre';

  @override
  String get planReadyKcal => 'Calorías por ración (opcional)';

  @override
  String get planReadyRemove => 'Quitar de tus preparados';

  @override
  String get planTimes => 'Horas';

  @override
  String get planFasting => 'Ayuno intermitente';

  @override
  String get no => 'No';

  @override
  String planEatWindow(String from, String to) {
    return 'Comes de $from a $to. Se mueve con la hora de la cena.';
  }

  @override
  String get planCalendar => 'Calendario';

  @override
  String get planToCalendar => 'Pasar al calendario';

  @override
  String get planCalendarLinked => 'Calendario conectado';

  @override
  String get planCalendarHint =>
      'Comidas y tareas con hora, en el calendario del móvil (Google, Outlook…)';

  @override
  String get planCalendarUpdates => 'Se actualiza al abrir el plan';

  @override
  String get remove => 'Quitar';

  @override
  String get planPickRecipe => 'Elige una receta';

  @override
  String get planDayFull => 'Ese día ya tiene todas las comidas.';

  @override
  String get planWhichMeal => '¿Qué comida añades?';

  @override
  String get planTitle => 'Plan semanal';

  @override
  String get planNoHome => 'No perteneces a ningún hogar.';

  @override
  String get planMake => 'Hacer plan';

  @override
  String get planRemake => 'Rehacer plan';

  @override
  String get planNeedRecipes => 'Añade algunas recetas primero';

  @override
  String get planNeedRecipesHint =>
      'El planificador reparte tus recetas por la semana. Guarda unas cuantas en Recetas o empieza con unas caseras y te preparo la semana y la compra.';

  @override
  String get planPrevWeek => 'Semana anterior';

  @override
  String get planNextWeekLabel => 'La próxima semana';

  @override
  String get planLastWeek => 'La semana pasada';

  @override
  String get planWeek => 'Semana';

  @override
  String get planBackToToday => 'Volver a hoy';

  @override
  String get planNextWeek => 'Semana siguiente';

  @override
  String get planDay => 'Día';

  @override
  String get planMonthCalendar => 'Calendario del mes';

  @override
  String get planNoPlanYet => 'Aún no hay plan para esta semana.';

  @override
  String get recipe => 'Receta';

  @override
  String get planCookMode => 'Modo cocina';

  @override
  String get planCookWeek => 'Cocina la semana de una vez';

  @override
  String get planBatch => 'Cocina en lote';

  @override
  String planCookDays(int days, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días de cocina',
      one: '1 día de cocina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: '$recipes recetas',
      one: '1 receta',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get planBatchEmpty =>
      'Con el plan hecho te digo cuándo comprar, cuándo cocinar y qué va a la nevera o al congelador.';

  @override
  String get planCookedToFreezer => 'Ya cocinado · al congelador';

  @override
  String planFrozen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count platos guardados en el congelador.',
      one: 'Guardado en el congelador con su foto.',
    );
    return '$_temp0';
  }

  @override
  String get planEnergyLow => 'Poco';

  @override
  String get planEnergyNormal => 'Normal';

  @override
  String get planEnergyHigh => 'Mucho';

  @override
  String get planEnergyHint =>
      'Con \"poco\" el plan elige recetas rápidas y tira del congelador y de tus preparados.';

  @override
  String get planHowMuchCook => 'Cuánto cocinar';

  @override
  String planServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raciones',
      one: '1 ración',
    );
    return '$_temp0';
  }

  @override
  String get close => 'Cerrar';

  @override
  String get planSearchRecipe => 'Buscar receta...';

  @override
  String get planNoMatch => 'Sin recetas que coincidan.';

  @override
  String get diaDeleteError => 'No se pudo borrar la comida.';

  @override
  String get diaManual => 'A mano';

  @override
  String get diaManualHint => 'Escribe el nombre y las calorías';

  @override
  String get diaFromRecipe => 'Desde una receta';

  @override
  String get diaFromRecipeHint => 'Registra una receta tuya como comida';

  @override
  String get diaWithPhoto => 'Con una foto';

  @override
  String get diaWithPhotoHint =>
      'Haz una foto al plato y calculamos las calorías';

  @override
  String get diaAddManual => 'Añadir a mano';

  @override
  String get diaKcalField => 'Calorías (kcal)';

  @override
  String get diaMealTypeOptional => 'Tipo de comida (opcional)';

  @override
  String get diaNoType => 'Sin tipo';

  @override
  String get diaProteinG => 'Proteína (g)';

  @override
  String get diaCarbsG => 'Carbos (g)';

  @override
  String get diaFatG => 'Grasa (g)';

  @override
  String get diaNeedNameKcal => 'Pon al menos un nombre y las calorías.';

  @override
  String get diaSaveError => 'No se pudo guardar la comida.';

  @override
  String get diaRecipesLoadError => 'No se pudieron cargar las recetas.';

  @override
  String get diaNoRecipes => 'Aún no tienes recetas que registrar.';

  @override
  String diaKcalPerServing(int kcal) {
    return '$kcal kcal por ración';
  }

  @override
  String get diaNoKcal => 'Sin calorías registradas';

  @override
  String get diaServings => 'Raciones';

  @override
  String get diaServingsError => 'Pon un número de raciones mayor que 0.';

  @override
  String get diaLog => 'Registrar';

  @override
  String get diaRecipeLogError => 'No se pudo registrar la receta.';

  @override
  String get diaTitle => 'Mi diario';

  @override
  String get diaAddMeal => 'Añadir comida';

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Siguiente';

  @override
  String get diaDayCalories => 'Calorías del día';

  @override
  String diaOfTarget(int kcal) {
    return 'de $kcal kcal';
  }

  @override
  String get diaNoTarget =>
      'Completa tu perfil para fijar un objetivo diario de calorías y ver cuánto te queda cada día.';

  @override
  String get diaCompleteProfile => 'Completar mi perfil';

  @override
  String get diaOthers => 'Otras';

  @override
  String get diaMeal => 'Comida';

  @override
  String get diaLast7 => 'Tus últimos 7 días';

  @override
  String diaTargetPerDay(int kcal) {
    return 'Objetivo: $kcal kcal al día';
  }

  @override
  String get diaTarget => 'Objetivo';

  @override
  String get diaTodaySplit => 'Reparto de hoy';

  @override
  String get diaNoMacros => 'Aún no hay macros registrados hoy.';

  @override
  String get diaProtein => 'Proteína';

  @override
  String get diaCarbs => 'Carbos';

  @override
  String get diaFat => 'Grasa';

  @override
  String get diaAteThePlan => '¿Has comido lo del plan?';

  @override
  String diaAskLine(String day, String meal, String name, int kcal) {
    return '$day, $meal: $name · $kcal kcal';
  }

  @override
  String get yes => 'Sí';

  @override
  String get diaAnswerError => 'No se pudo guardar la respuesta.';

  @override
  String get diaAskFirst => 'Preguntarme antes de apuntar el plan';

  @override
  String get diaAskOn => 'Te preguntamos si has comido cada comida del plan.';

  @override
  String get diaAskOff =>
      'Las comidas del plan se apuntan solas al pasar su hora.';

  @override
  String get diaSettingError => 'No se pudo guardar el ajuste.';

  @override
  String get diaEmpty =>
      'Aún no has apuntado nada este día.\nAñade tu primera comida.';

  @override
  String get diaKcalLeft => 'kcal te quedan hoy';

  @override
  String get diaKcalLeftPast => 'kcal te quedaron';

  @override
  String get diaKcalOver => 'kcal de más';

  @override
  String get diaKcalLogged => 'kcal apuntadas';

  @override
  String get diaKcalAverage => 'kcal de media al día';

  @override
  String get diaEatenToday => 'Hoy has comido';

  @override
  String get diaUsual => 'Lo de siempre';

  @override
  String get diaFewer => 'Menos raciones';

  @override
  String get diaMore => 'Más raciones';

  @override
  String get diaLogMeal => 'Apuntar comida';

  @override
  String diaLogged(String name) {
    return 'Apuntado: $name';
  }

  @override
  String get diaMacrosAverage => 'De media al día';

  @override
  String get recUnfavorite => 'Quitar de favoritas';

  @override
  String get recFavorite => 'Marcar como favorita';

  @override
  String get recDelete => 'Eliminar receta';

  @override
  String get recDeleteAsk => '¿Eliminar receta?';

  @override
  String recRemoveAsk(String name) {
    return 'Se borrará \"$name\" y sus ingredientes.';
  }

  @override
  String recDeleted(String name) {
    return '\"$name\" eliminada.';
  }

  @override
  String get recTitle => 'Recetas';

  @override
  String get recNew => 'Nueva receta';

  @override
  String get recLoadError => 'No he podido cargar las recetas';

  @override
  String get recEmptyTitle => 'Aún no hay recetas';

  @override
  String get recEmptyHint => 'Crea la primera o pide ideas con lo que tienes.';

  @override
  String get recIdeas => 'Ideas con lo que tengo';

  @override
  String get recNoResults => 'Sin resultados';

  @override
  String recCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas',
      one: '1 receta',
    );
    return '$_temp0';
  }

  @override
  String get recWhatToCook => '¿Qué cocino con lo que tengo?';

  @override
  String get recPantryIdeas => 'Ideas con lo que hay en tu despensa';

  @override
  String get recAll => 'Todas';

  @override
  String get recFavorites => 'Favoritas';

  @override
  String get recReadyNow => 'Puedes hacerlas ya';

  @override
  String get recHaveAll => 'Tienes todo';

  @override
  String get recMissingOne => 'Falta 1';

  @override
  String get recOther => 'Otras';

  @override
  String recSeeAll(int count) {
    return 'Ver las $count';
  }

  @override
  String get recNoFilter =>
      'No hay recetas con este filtro.\nPrueba con otra categoría.';

  @override
  String get clear => 'Limpiar';

  @override
  String recNoMatch(String query) {
    return 'No hay recetas que coincidan con\n\"$query\".';
  }

  @override
  String get rdPhoto => 'Foto de la receta';

  @override
  String get rdAutoPhoto => 'Buscar otra foto automática';

  @override
  String get rdAutoPhotoHint => 'Busca una imagen nueva por el nombre';

  @override
  String get rdGallery => 'Elegir de la galería';

  @override
  String get rdAiPhoto => 'Crear foto del plato';

  @override
  String get rdAiPhotoHint =>
      'Genera una foto nueva del plato. Usa 1 foto del mes';

  @override
  String get rdAiPhotoWorking => 'Creando la foto del plato…';

  @override
  String get rdAiPhotoError => 'No se pudo crear la foto';

  @override
  String get rdNoBetterPhoto => 'No he encontrado otra foto mejor por ahora';

  @override
  String get rdRemovePhoto => 'Quitar la foto';

  @override
  String get rdRemovePhotoHint => 'Se verá el dibujo del plato';

  @override
  String get rdUploadError => 'No se pudo subir la foto';

  @override
  String rdShareText(String title, String code) {
    return 'Te paso mi receta de $title en PrezHome. En la app, ve a Recetas, toca Añadir receta y luego Con un código: $code';
  }

  @override
  String get rdSavedFreezer => 'Guardado en el congelador.';

  @override
  String get couldNotSave => 'No se pudo guardar';

  @override
  String get rdVideoError => 'No se pudo abrir el enlace del video';

  @override
  String get rdWatchVideo => 'Ver vídeo';

  @override
  String get share => 'Compartir';

  @override
  String get rdEdit => 'Editar receta';

  @override
  String get rdMinutes => 'Minutos';

  @override
  String get rdKcalServing => 'Kcal/ración';

  @override
  String get rdPerServingShort => 'por ración';

  @override
  String rdServingWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Raciones',
      one: 'Ración',
    );
    return '$_temp0';
  }

  @override
  String get rdFreezable => 'Congelable';

  @override
  String get rdIngredients => 'Ingredientes';

  @override
  String get rdStepsWord => 'Pasos';

  @override
  String rdSteps(int count) {
    return 'Pasos ($count)';
  }

  @override
  String get rdNutrition => 'Nutrición';

  @override
  String get rdNoIngredients => 'Sin ingredientes registrados.';

  @override
  String rdOriginal(String servings) {
    return 'Receta original: $servings';
  }

  @override
  String rdForHome(String servings) {
    return 'Para tu hogar hoy: $servings';
  }

  @override
  String get rdHaveAll => 'Tienes todo en casa';

  @override
  String rdHaveSome(int have, int total) {
    return 'Tienes $have de $total en casa';
  }

  @override
  String rdMissing(int count) {
    return 'Faltan $count';
  }

  @override
  String get rdCook => 'Cocinar';

  @override
  String rdAddNToShop(int count) {
    return 'Añadir $count a la compra';
  }

  @override
  String get rdAtHome => 'En casa';

  @override
  String get rdLacking => 'Falta';

  @override
  String get rdNoSteps =>
      'Esta receta no tiene pasos. Puedes añadirlos editándola.';

  @override
  String get rdPerServingTitle => 'Por ración';

  @override
  String get rdNoNutrition => 'Sin datos de nutrición.';

  @override
  String rdPerServing(String amount) {
    return '$amount por ración';
  }

  @override
  String rdTotal(String amount) {
    return '≈ $amount total';
  }

  @override
  String get rdApproxCost =>
      'Coste aproximado. Escanea tickets para afinarlo con tus precios reales.';

  @override
  String get rdStartCooking => 'Empezar a cocinar';

  @override
  String rdAddedMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadidos $count productos a la compra',
      one: 'Añadido a la lista de la compra',
    );
    return '$_temp0';
  }

  @override
  String get rdNeedProfile =>
      'Completa un perfil nutricional para ver cuántos gramos y calorías corresponden a cada persona.';

  @override
  String get rdMember => 'Miembro';

  @override
  String get rdAdjustSplit =>
      'Ajusta el reparto de calorías por comida en el perfil para este tipo de receta.';

  @override
  String get rdByProfile => 'Según el perfil de cada uno';

  @override
  String get rdByProfileHint =>
      'Cantidad y calorías por persona para esta comida.';

  @override
  String get arWriteName => 'Escribe el nombre';

  @override
  String get arWriteNameHint => 'Escribe el nombre o pega una receta entera…';

  @override
  String get arGenerate => 'Generar';

  @override
  String get arFilled => 'Receta rellenada. Revísala antes de guardar.';

  @override
  String get arFillError => 'No se pudo completar la receta';

  @override
  String get arImport => 'Importar receta';

  @override
  String get arPasteRecipe => 'Pega la receta';

  @override
  String get arOpenPost => 'Abrir el post';

  @override
  String get arInstaHint =>
      'Instagram no deja leer este post desde fuera. Ábrelo, copia la descripción y vuelve: se pega sola.';

  @override
  String get arImportHint =>
      'Pega el enlace de TikTok, YouTube o una web, o el texto de la receta. En Instagram copia la descripción del post y pégala aquí.';

  @override
  String get arLinkOrText => 'Enlace o texto de la receta';

  @override
  String get arRecipeText => 'Texto de la receta';

  @override
  String get paste => 'Pegar';

  @override
  String get arImportBtn => 'Importar';

  @override
  String get arNeedLink => 'Pega un enlace o el texto completo de la receta.';

  @override
  String get arImported => 'Receta importada. Revísala antes de guardar.';

  @override
  String get arImportLinkError => 'No pude importar la receta de ese enlace';

  @override
  String get arImportError => 'No se pudo importar';

  @override
  String get arPickMealType => 'Elige al menos un tipo de comida.';

  @override
  String get arVideoNotUrl =>
      'El enlace de video no parece una URL, pero lo guardamos igual.';

  @override
  String get arRecalculated =>
      'Calorías y macros recalculadas con los ingredientes.';

  @override
  String arPhotoFailed(String error) {
    return 'Receta guardada, pero la foto no se pudo subir: $error';
  }

  @override
  String get arSaveError => 'Error al guardar';

  @override
  String get arReadingVideo => 'Leyendo la receta del vídeo…';

  @override
  String get arCompleting => 'Completando la receta…';

  @override
  String get arAddPhoto => 'Añadir foto (opcional)';

  @override
  String get arTitleField => 'Título';

  @override
  String get arTitleRequired => 'Ponle un título';

  @override
  String get arDescription => 'Descripción (opcional)';

  @override
  String get arVideoLink => 'Enlace de video (opcional)';

  @override
  String get arMealTypes => 'Tipo de comida (puedes elegir varios)';

  @override
  String get arAuto => 'Auto';

  @override
  String get arServingsHelper => 'Para cuántas es';

  @override
  String get arGramsServing => 'Gramos / ración';

  @override
  String get arNutritionTitle => 'Valores nutricionales (por ración)';

  @override
  String get arCooking => 'Cocina';

  @override
  String get arPrepMin => 'Preparación (min)';

  @override
  String get arCookMin => 'Cocción (min)';

  @override
  String get arAppliance => 'Aparato principal';

  @override
  String get arFreezable => 'Es congelable';

  @override
  String get arAddIngredient => 'Añadir ingrediente';

  @override
  String get arStepsTitle => 'Pasos de preparación';

  @override
  String get arStepsHint => 'Escribe los pasos, uno por línea…';

  @override
  String get arSaveChanges => 'Guardar cambios';

  @override
  String get arSaveRecipe => 'Guardar receta';

  @override
  String get arIngredient => 'Ingrediente';

  @override
  String get tskWhoDid => '¿Quién hizo la tarea?';

  @override
  String get tskTheHome => 'el hogar';

  @override
  String tskPointsFor(int points, String who) {
    return '+$points puntos para $who';
  }

  @override
  String tskPointsForPantry(int points, String who, int count) {
    return '+$points puntos para $who. $count productos a la despensa';
  }

  @override
  String tskYou(String name) {
    return '$name (tú)';
  }

  @override
  String get tskThisMember => 'este miembro';

  @override
  String get tskResetPoints => 'Reiniciar puntos';

  @override
  String tskResetAsk(String name) {
    return 'Se pondrán a 0 los puntos de $name. Esto no se puede deshacer. ¿Seguro?';
  }

  @override
  String get tskReset => 'Reiniciar';

  @override
  String tskResetDone(String name) {
    return 'Puntos de $name reiniciados.';
  }

  @override
  String get tskDeleteTitle => '¿Eliminar tarea?';

  @override
  String tskDeleteAsk(String title) {
    return 'Se borrará \"$title\".';
  }

  @override
  String tskClaimed(String title) {
    return '\"$title\" es tuya';
  }

  @override
  String get tskDone => 'Hecha';

  @override
  String get tskToTomorrow => 'Pasar a mañana';

  @override
  String get tskToNextWeek => 'Pasar a la próxima semana';

  @override
  String get tskTitle => 'Tareas';

  @override
  String get tskEmptyTitle => 'No hay tareas todavía';

  @override
  String get tskEmptyHint => 'Añade la primera.';

  @override
  String get tskNew => 'Nueva tarea';

  @override
  String get tskAnyone => 'Cualquiera';

  @override
  String get tskRotates => 'Por turnos';

  @override
  String get tskRotatesHint => 'Al hacerla, le toca a la siguiente persona';

  @override
  String tskTurnOf(String name) {
    return 'Turno de $name';
  }

  @override
  String get tskForToday => 'Para hoy';

  @override
  String get tskUpcoming => 'Próximos días';

  @override
  String get tskPoolEmpty => 'Nada en la bolsa. Todo tiene dueño.';

  @override
  String get tskSwipeToClaim => 'Desliza a la izquierda para pedírtela.';

  @override
  String get tskNothingDone => 'Hoy aún no hay nada hecho.';

  @override
  String get tskAll => 'Todas';

  @override
  String get tskMine => 'Mías';

  @override
  String get tskAllDoneToday => 'Hoy está todo hecho';

  @override
  String get tskNextBelow => 'Lo siguiente, abajo.';

  @override
  String get tskNothingLeft => 'No queda nada pendiente.';

  @override
  String get tskScoreboard => 'Marcador';

  @override
  String get tskPointsPerPerson => 'Puntos por persona';

  @override
  String get tskNoPoints => 'Aún no hay puntos';

  @override
  String get tskNoPointsHint => 'Completa tareas para ir sumando.';

  @override
  String get tskSomeDays => 'Algunos días';

  @override
  String get tskOnce => 'Una vez';

  @override
  String get tskNothingToday => 'Nada para hoy';

  @override
  String get tskAllDone => 'Todo hecho';

  @override
  String tskLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count',
      one: 'Queda 1',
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
    return 'Marcar $title como hecha';
  }

  @override
  String tskClaim(String title) {
    return 'Pedirme $title';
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
      'pending': 'Pendientes',
      'pool': 'Sin asignar',
      'other': 'Hechas',
    });
    return '$_temp0';
  }

  @override
  String get tskOtherDay => 'Otro día';

  @override
  String get tskEdit => 'Editar tarea';

  @override
  String get tskNameHint => 'Nombre de la tarea';

  @override
  String get tskOrTypeAnother => 'O escribe otra';

  @override
  String get tskWhen => 'Cuándo';

  @override
  String get tomorrow => 'Mañana';

  @override
  String get tskNoDate => 'Sin fecha';

  @override
  String get tskRepeats => 'Se repite';

  @override
  String get tskWho => 'Quién';

  @override
  String get tskMe => 'Yo';

  @override
  String get tskAddPersonHint =>
      'Para asignarla a alguien, añade a esa persona en Hogar (aunque no tenga cuenta).';

  @override
  String get tskDetails => 'Detalles';

  @override
  String get tskNoTime => 'Sin hora';

  @override
  String get tskRemoveTime => 'Quitar hora';

  @override
  String tskFreeAt(String time) {
    return 'Libre a las $time';
  }

  @override
  String get tskNotes => 'Notas';

  @override
  String get tskPoints => 'Puntos';

  @override
  String get tskAdd => 'Añadir tarea';

  @override
  String get arcTitle => 'Añadir receta';

  @override
  String get arcLinkTitle => 'Pegar enlace de vídeo';

  @override
  String get arcLinkSub => 'De TikTok o YouTube, o el texto de Instagram';

  @override
  String get arcNameTitle => 'Escribe el nombre';

  @override
  String get arcNameSub => 'Se completa con ingredientes, pasos y macros';

  @override
  String get arcIdeasTitle => 'Ideas para ti';

  @override
  String get arcIdeasSub => 'Según tu súper, objetivo y presupuesto';

  @override
  String get arcManualTitle => 'A mano';

  @override
  String get arcManualSub => 'Rellena tú cada campo';

  @override
  String get arcCodeTitle => 'Con un código';

  @override
  String get arcCodeSub => 'Guarda una receta que te han compartido';

  @override
  String get arcCodeDialog => 'Código de la receta';

  @override
  String get search => 'Buscar';

  @override
  String get arcNoCode => 'No hay ninguna receta con ese código';

  @override
  String arcIngredientsAsk(int count) {
    return '$count ingredientes. ¿La guardas en tus recetas?';
  }

  @override
  String get arcSaved => 'Receta guardada';

  @override
  String get nutLoadError => 'Error al cargar el perfil';

  @override
  String get nutSaved => 'Perfil guardado';

  @override
  String get nutSaveError => 'Error al guardar';

  @override
  String get nutBirthDate => 'Fecha de nacimiento';

  @override
  String get nutTitle => 'Mi perfil nutricional';

  @override
  String get nutDiary => 'Diario de calorías';

  @override
  String get nutWizard => 'Configurar paso a paso';

  @override
  String get nutWizardSub =>
      'Un asistente te hace unas preguntas y calcula tu objetivo.';

  @override
  String get nutHowCook => '¿Cómo cocinas?';

  @override
  String get nutDaily => 'Del día';

  @override
  String get nutDailySub => 'Cocino cada día';

  @override
  String get nutBatch => 'Cocinar en lote';

  @override
  String get nutBatchSub => 'Cocino de una vez para varios días';

  @override
  String get nutAmounts => 'Cantidades';

  @override
  String get nutPractical => 'Prácticas';

  @override
  String get nutPracticalSub => 'Formatos de súper';

  @override
  String get nutExact => 'Exactas';

  @override
  String get nutExactSub => 'Al gramo';

  @override
  String get nutSex => 'Sexo';

  @override
  String get nutFemale => 'Mujer';

  @override
  String get nutMale => 'Hombre';

  @override
  String get nutSelect => 'Seleccionar…';

  @override
  String nutAge(int age) {
    return '($age años)';
  }

  @override
  String get nutHeight => 'Altura (cm)';

  @override
  String get nutWeight => 'Peso (kg)';

  @override
  String get nutActivityLevel => 'Nivel de actividad';

  @override
  String get nutGoalLabel => 'Objetivo';

  @override
  String nutActivity(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'sedentary': 'Sedentario (poco o nada de ejercicio)',
      'light': 'Ligero (1-3 días/semana)',
      'moderate': 'Moderado (3-5 días/semana)',
      'active': 'Activo (6-7 días/semana)',
      'other': 'Muy activo (ejercicio intenso o trabajo físico)',
    });
    return '$_temp0';
  }

  @override
  String nutGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Perder peso',
      'gain': 'Ganar peso',
      'other': 'Mantener peso',
    });
    return '$_temp0';
  }

  @override
  String get nutSplit => 'Reparto de calorías por comida';

  @override
  String nutTotal(int pct) {
    return 'Total: $pct%';
  }

  @override
  String get nutSplitHint =>
      'Pon 0% en las comidas que no haces. La suma debería ser 100%.';

  @override
  String get nutAtHome => 'Comidas en casa';

  @override
  String get nutAtHomeHint =>
      'Marca los días que haces cada comida en casa. Si comes fuera (p. ej. en el trabajo), desmarca ese día y no se contará.';

  @override
  String get nutShare => 'Compartir mi perfil con el hogar';

  @override
  String get nutShareSub => 'Si está desactivado, tu perfil es privado.';

  @override
  String get nutSave => 'Guardar perfil';

  @override
  String get nutIncomplete =>
      'Completa sexo, fecha de nacimiento, altura y peso para calcular tus calorías y macros diarios.';

  @override
  String get nutDailyTarget => 'Tu objetivo diario (aprox.)';

  @override
  String nutKcalDay(int kcal) {
    return '$kcal kcal / día';
  }

  @override
  String nutPerMeal(int kcal, int meals) {
    return '≈ $kcal kcal por comida ($meals comidas)';
  }

  @override
  String get ecoBudgetTitle => 'Presupuesto mensual';

  @override
  String ecoAmount(String symbol) {
    return 'Importe ($symbol)';
  }

  @override
  String get ecoDeleteTicket => '¿Eliminar ticket?';

  @override
  String get ecoDeleteTicketSub => 'Dejará de contar en tus gastos.';

  @override
  String ecoRedeemed(String title) {
    return 'Has canjeado \"$title\"';
  }

  @override
  String get ecoRedeemFail =>
      'No se ha podido canjear. Puede que te falte saldo.';

  @override
  String get ecoNewReward => 'Nueva recompensa';

  @override
  String get ecoRewardTitle => 'Título';

  @override
  String get ecoRewardDesc => 'Descripción (opcional)';

  @override
  String get ecoRewardCost => 'Coste en puntos';

  @override
  String get ecoTitle => 'Gastos y tickets';

  @override
  String get ecoStats => 'Estadísticas de la compra';

  @override
  String get ecoScan => 'Escanear ticket';

  @override
  String ecoTicketsOf(String month) {
    return 'Tickets de $month';
  }

  @override
  String get ecoPointsBalance => 'Balanza de puntos';

  @override
  String get ecoPointsBalanceSub =>
      'Saldo de cada miembro para canjear recompensas.';

  @override
  String get ecoNoPoints => 'Aún no hay puntos que repartir';

  @override
  String get ecoNoPointsSub =>
      'Completad tareas del hogar para llenar la balanza.';

  @override
  String get ecoRewards => 'Recompensas';

  @override
  String ecoBalance(int points) {
    return 'Tu saldo: $points pts';
  }

  @override
  String get ecoRedeem => 'Canjear';

  @override
  String get ecoNoRewards => 'Todavía no hay recompensas';

  @override
  String get ecoNoRewardsSub =>
      'Crea la primera con el botón \"Nueva recompensa\".';

  @override
  String get ecoTotalSpent => 'Gasto total registrado';

  @override
  String ecoTicketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tickets en total',
      one: '1 ticket en total',
    );
    return '$_temp0';
  }

  @override
  String get ecoThisMonth => 'Este mes';

  @override
  String ecoBudget(String amount) {
    return 'Presupuesto: $amount';
  }

  @override
  String get ecoSetBudget => 'Fijar presupuesto';

  @override
  String ecoOver(String amount) {
    return 'Te has pasado $amount del presupuesto';
  }

  @override
  String ecoLeft(String amount) {
    return 'Te quedan $amount';
  }

  @override
  String get ecoLastMonths => 'Gasto de los últimos meses';

  @override
  String ecoBudgetPerMonth(String amount) {
    return 'Presupuesto: $amount al mes';
  }

  @override
  String get ecoBudgetShort => 'Presupuesto';

  @override
  String get ecoNoTrend =>
      'Aún no hay gasto registrado en los últimos meses.\nCuando escanees tickets verás aquí tu tendencia.';

  @override
  String get ecoTicket => 'Ticket';

  @override
  String get ecoNoTickets =>
      'Aún no hay tickets este mes.\nEscanea el primero.';

  @override
  String get stOthers => 'Otros';

  @override
  String get stNoCategory => 'Sin categoría';

  @override
  String get stThisWeek => 'Esta';

  @override
  String get stTitle => 'Tus datos';

  @override
  String get stSpendByMonth => 'Gasto por mes';

  @override
  String get stForecastFooter => 'En claro, lo que falta para la previsión';

  @override
  String get stNoSpend => 'Escanea un ticket y verás tu gasto mes a mes.';

  @override
  String get stWhereSpend => 'En qué gastas este mes';

  @override
  String get stNoTicketsMonth => 'Aún no hay tickets este mes.';

  @override
  String get stTopProducts => 'Lo que más compras';

  @override
  String get stTopProductsFooter =>
      'Veces en tus tickets de los últimos 3 meses';

  @override
  String get stTopProductsEmpty => 'Saldrá cuando escanees tickets.';

  @override
  String get stPantry => 'Tu despensa';

  @override
  String get stMealsHome => 'Comidas en casa';

  @override
  String get stPerWeek => 'Por semana';

  @override
  String stMealsOut(int count) {
    return 'Por semana · $count fuera de casa';
  }

  @override
  String get stMealsEmpty =>
      'Planifica comidas y verás cuántas hacéis en casa.';

  @override
  String get stTasksDone => 'Tareas hechas';

  @override
  String get stTasksFooter => 'Por semana y quién ha hecho más este mes';

  @override
  String get stTasksEmpty => 'Cuando completéis tareas aparecerán aquí.';

  @override
  String get stSoFar => 'Llevas este mes';

  @override
  String get stForecast => 'Previsión: ';

  @override
  String stMoreThanAvg(int pct) {
    return ', un $pct % más que tu media';
  }

  @override
  String stLessThanAvg(int pct) {
    return ', un $pct % menos que tu media';
  }

  @override
  String get stTickets => 'Tickets';

  @override
  String get stExpired => 'Caducado';

  @override
  String get stExpiringSoon => 'Caduca pronto';

  @override
  String get stFresh => 'Bien';

  @override
  String stOverForecast(String amount) {
    return 'A este ritmo te pasarás $amount del presupuesto';
  }

  @override
  String stForecastTip(String amount) {
    return 'Previsión $amount';
  }

  @override
  String get pwPickOption => 'Elige una opción para continuar.';

  @override
  String get pwPickBirth => 'Selecciona tu fecha de nacimiento.';

  @override
  String get pwBadHeight => 'Escribe una altura válida en centímetros.';

  @override
  String get pwBadWeight => 'Escribe un peso válido en kilos.';

  @override
  String get pwCompleteStep => 'Completa este paso para continuar.';

  @override
  String get pwStart => 'Empezar a usar PrezHome';

  @override
  String get pwSeeGoal => 'Ver mi objetivo';

  @override
  String get pwFinish => 'Terminar';

  @override
  String get pwIntroTitle => 'Vamos a conocerte';

  @override
  String get pwIntroSub =>
      'Unas preguntas rápidas para adaptar PrezHome a ti. Puedes cambiarlo cuando quieras.';

  @override
  String get pwTrackKcal => 'Quiero llevar la cuenta de calorías';

  @override
  String get pwTrackKcalSub =>
      'Las comidas del plan se apuntan solas al pasar.';

  @override
  String get pwOnlyHome => 'Solo organizar la casa';

  @override
  String get pwOnlyHomeSub => 'Sin peso ni medidas.';

  @override
  String get pwSex => 'Tu sexo';

  @override
  String get pwSexSub =>
      'Lo usamos para calcular tu metabolismo con más precisión.';

  @override
  String get pwPickDate => 'Seleccionar fecha';

  @override
  String get pwBirthTitle => '¿Cuándo naciste?';

  @override
  String get pwBirthSub => 'La edad nos ayuda a afinar el cálculo de calorías.';

  @override
  String pwAgeYears(int age) {
    return '$age años';
  }

  @override
  String get pwHeightTitle => '¿Cuánto mides?';

  @override
  String get pwHeightSub => 'Indica tu altura en centímetros.';

  @override
  String get pwWeightTitle => '¿Cuánto pesas?';

  @override
  String get pwWeightSub => 'Indica tu peso actual en kilos.';

  @override
  String get pwActivityTitle => 'Tu nivel de actividad';

  @override
  String get pwActivitySub => 'Elige la opción que mejor describa tu semana.';

  @override
  String get pwGoalTitle => '¿Cuál es tu objetivo?';

  @override
  String get pwGoalSub =>
      'Ajustaremos tus calorías según lo que quieras conseguir.';

  @override
  String pwGoalDesc(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Déficit suave para bajar de peso poco a poco.',
      'gain': 'Superávit suave para ganar masa de forma sana.',
      'other': 'Mantener tu peso actual y sentirte bien.',
    });
    return '$_temp0';
  }

  @override
  String get pwDietTitle => '¿Cómo te alimentas?';

  @override
  String get pwDietSub => 'Las recetas se adaptarán a tu dieta.';

  @override
  String pwDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegetariana': 'Vegetariana',
      'vegana': 'Vegana',
      'pescetariana': 'Pescetariana',
      'baja_carbo': 'Baja en carbohidratos',
      'sin_gluten': 'Sin gluten',
      'other': 'De todo',
    });
    return '$_temp0';
  }

  @override
  String get pwAllergiesTitle => 'Alergias o intolerancias';

  @override
  String get pwOptional => 'Opcional.';

  @override
  String pwAllergy(String allergy) {
    String _temp0 = intl.Intl.selectLogic(allergy, {
      'frutossecos': 'frutos secos',
      'lactosa': 'lactosa',
      'gluten': 'gluten (celiaquía)',
      'huevo': 'huevo',
      'marisco': 'marisco',
      'soja': 'soja',
      'other': 'pescado',
    });
    return '$_temp0';
  }

  @override
  String get pwCuisinesTitle => '¿Qué te gusta comer?';

  @override
  String get pwCuisinesSub => 'Elige las que quieras.';

  @override
  String pwCuisine(String cuisine) {
    String _temp0 = intl.Intl.selectLogic(cuisine, {
      'casera': 'Casera de siempre',
      'mediterranea': 'Mediterránea',
      'ligera': 'Ligera',
      'rapida': 'Rápida y sencilla',
      'italiana': 'Italiana',
      'asiatica': 'Asiática',
      'mexicana': 'Mexicana',
      'other': 'De todo el mundo',
    });
    return '$_temp0';
  }

  @override
  String get pwAppliancesTitle => '¿Qué tienes en la cocina?';

  @override
  String get pwAppliancesSub => 'El plan solo usará recetas que puedas hacer.';

  @override
  String appliance(String appliance) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Horno',
      'stovetop': 'Sartén',
      'pot': 'Olla',
      'airfryer': 'Airfryer',
      'microwave': 'Microondas',
      'blender': 'Batidora',
      'other': 'Ninguno',
    });
    return '$_temp0';
  }

  @override
  String get pwDislikedTitle => 'Ingredientes que no te gustan';

  @override
  String get pwDislikedSub => 'Separados por comas. Opcional.';

  @override
  String get pwDislikedHint => 'cebolla, cilantro...';

  @override
  String get pwCookTimeTitle => '¿Cuánto tiempo quieres cocinar?';

  @override
  String get pwCookTimeSub =>
      'Así ajusto las recetas a tu ritmo. Puedes dejarlo sin elegir.';

  @override
  String pwCookTime(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Rápido (menos de 20 min)',
      'elaborado': 'Elaborado (me gusta cocinar)',
      'other': 'Normal',
    });
    return '$_temp0';
  }

  @override
  String pwCookTimeDesc(String time) {
    String _temp0 = intl.Intl.selectLogic(time, {
      'rapido': 'Platos resueltos en poco tiempo.',
      'elaborado': 'Disfruto cocinando con calma.',
      'other': 'Un equilibrio entre rápido y elaborado.',
    });
    return '$_temp0';
  }

  @override
  String get pwCookStyleTitle => '¿Cómo prefieres cocinar?';

  @override
  String get pwChangeAnytime => 'Puedes cambiarlo cuando quieras.';

  @override
  String cookStyle(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'En lote',
      'mixed': 'Mixto',
      'other': 'Diario',
    });
    return '$_temp0';
  }

  @override
  String cookStyleSub(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'batch': 'Cocino en tandas para varios días',
      'mixed': 'Combino tandas y cocina del día',
      'other': 'Cocino cada día lo del momento',
    });
    return '$_temp0';
  }

  @override
  String get pwModulesTitle => '¿Qué quieres activar?';

  @override
  String get pwModulesSub => 'Lo que apagues no se mostrará.';

  @override
  String homeModule(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Modo puntos',
      'tasks': 'Tareas',
      'other': 'Cocina en lote',
    });
    return '$_temp0';
  }

  @override
  String homeModuleDesc(String module) {
    String _temp0 = intl.Intl.selectLogic(module, {
      'points': 'Gana puntos y recompensas por tus tareas.',
      'tasks': 'Organiza las tareas del hogar.',
      'other': 'Cocina en tandas y planifica preparaciones.',
    });
    return '$_temp0';
  }

  @override
  String get pwAllSet => 'Todo listo';

  @override
  String get pwAllSetSub =>
      'Recetas, plan y compra se adaptan a lo que has contado.';

  @override
  String get pwDailyGoal => 'Tu objetivo diario';

  @override
  String get pwKcalDay => 'kcal / día';

  @override
  String get pwEstimate =>
      'Es una estimación para empezar. Las comidas del plan se apuntarán solas en tu diario cuando pasen.';

  @override
  String get phCantAnalyze => 'No se pudo analizar la comida';

  @override
  String phAnalyzeError(String error) {
    return 'Error al analizar la foto: $error';
  }

  @override
  String get phAnalyzeFail => 'Error al analizar la foto';

  @override
  String get phAddOne => 'Añade al menos un alimento con nombre.';

  @override
  String get phTitle => 'Registrar con foto';

  @override
  String get phLooking => 'Mirando el plato…';

  @override
  String get phStartTitle => 'Haz una foto a tu plato';

  @override
  String get phStartSub =>
      'Calculamos los alimentos y sus calorías. Podrás corregirlo antes de guardar.';

  @override
  String get takePhoto => 'Hacer foto';

  @override
  String get phReview => 'Revisa y corrige lo detectado';

  @override
  String get phApprox => 'Las calorías son aproximadas.';

  @override
  String get phMealType => 'Tipo de comida (opcional)';

  @override
  String get phNoType => 'Sin tipo';

  @override
  String get day => 'Día';

  @override
  String get phNothing =>
      'No se ha reconocido ningún alimento. Añádelos a mano.';

  @override
  String phFoods(int count) {
    return 'Alimentos ($count)';
  }

  @override
  String get phAddFood => 'Añadir alimento';

  @override
  String get phFood => 'Alimento';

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
  String get phSave => 'Guardar en el diario';

  @override
  String get stkOpenError => 'No se pudo abrir el ticket';

  @override
  String get stkReadError => 'No se pudo leer el ticket';

  @override
  String get stkSlow =>
      'El ticket está tardando demasiado. Prueba otra vez o con una foto más nítida.';

  @override
  String get stkScanError => 'Error al escanear';

  @override
  String get stkPantryError =>
      'El ticket se guardó, pero no se pudo actualizar la despensa';

  @override
  String stkCrossed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos tachados de la lista',
      one: '1 producto tachado de la lista',
    );
    return '$_temp0';
  }

  @override
  String get stkEdit => 'Editar ticket';

  @override
  String get stkReading => 'Leyendo el ticket…';

  @override
  String get stkStartTitle => 'Escanea el ticket de la compra';

  @override
  String get stkStartSub =>
      'Sacamos los productos y precios. Podrás revisarlo después.';

  @override
  String get stkReview => 'Revisa y corrige lo que haga falta';

  @override
  String get stkRemember =>
      'Tus correcciones se recordarán para la próxima vez.';

  @override
  String get stkStore => 'Tienda';

  @override
  String get date => 'Fecha';

  @override
  String get stkAddPantry => 'Añadir a la despensa';

  @override
  String get stkAddPantrySub => 'Cada producto va a su zona';

  @override
  String stkProducts(int count) {
    return 'Productos ($count)';
  }

  @override
  String stkRaw(String name) {
    return 'Ticket: \"$name\"';
  }

  @override
  String get category => 'Categoría';

  @override
  String get stkQty => 'Cant.';

  @override
  String get stkSave => 'Guardar ticket';

  @override
  String foodCategory(String cat) {
    String _temp0 = intl.Intl.selectLogic(cat, {
      'verdura': 'Verduras',
      'fruta': 'Frutas',
      'carne': 'Carne',
      'pescado': 'Pescado',
      'lacteos': 'Lácteos',
      'preparados': 'Platos preparados',
      'panaderia': 'Panadería',
      'cereales': 'Pasta, arroz y legumbres',
      'conservas': 'Conservas',
      'congelados': 'Congelados',
      'dulces': 'Dulces y snacks',
      'bebidas': 'Bebidas',
      'especias': 'Especias y condimentos',
      'higiene': 'Higiene',
      'limpieza': 'Limpieza',
      'hogar': 'Hogar',
      'other': 'Otros',
    });
    return '$_temp0';
  }

  @override
  String get cookMode => 'Modo cocina';

  @override
  String get bpMeanwhile => 'Mientras tanto';

  @override
  String bpTapers(String title) {
    return 'Tápers · $title';
  }

  @override
  String get bpBatchCook => 'Cocina en tanda';

  @override
  String get bpStart => 'Empezar paso a paso';

  @override
  String bpHeroTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas de una vez',
      one: '1 receta de una vez',
    );
    return '$_temp0';
  }

  @override
  String bpSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasos',
      one: '1 paso',
    );
    return '$_temp0';
  }

  @override
  String get bpStepsTitle => 'Así irá la tanda';

  @override
  String get bpCooking => 'Qué vas a cocinar';

  @override
  String get cmTimer => 'Temporizador';

  @override
  String cmIngredientsReady(int done, int total) {
    return '$done de $total listos';
  }

  @override
  String get bpEmpty => 'No hay nada que cocinar ahora mismo';

  @override
  String get bpEmptySub =>
      'Cuando tengas recetas planificadas, aquí te prepararé un plan de cocina para hacerlo todo de una vez.';

  @override
  String get bpNeed => 'Lo que necesitas';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get ready => 'Listo';

  @override
  String get pause => 'Pausar';

  @override
  String get start => 'Iniciar';

  @override
  String get reset => 'Reiniciar';

  @override
  String cmStep(int n) {
    return 'Paso $n';
  }

  @override
  String get cmTime => 'Tiempo';

  @override
  String get cmSeeStep => 'Ver paso';

  @override
  String get ok => 'Vale';

  @override
  String get cmMicPermission =>
      'Para usar la voz, permite el micrófono en Ajustes.';

  @override
  String get ingredients => 'Ingredientes';

  @override
  String get cmExit => 'Salir del modo cocina';

  @override
  String get cmHandsFreeOff => 'Quitar manos libres';

  @override
  String get cmHandsFree => 'Manos libres';

  @override
  String get cmVoiceHint =>
      'Di «siguiente», «repite», «¿cuánta sal?» o «pon 10 minutos»';

  @override
  String get cmStop => 'Parar';

  @override
  String cmStepOf(int n, int total) {
    return 'Paso $n de $total';
  }

  @override
  String get cmTimerRunning => 'Temporizador en marcha';

  @override
  String get cmThen => 'Luego';

  @override
  String get cmBeforeStart => 'Antes de empezar';

  @override
  String get cmPrepTitle => 'Ten a mano los ingredientes';

  @override
  String get cmLetsGo => 'Empezar a cocinar';

  @override
  String get cmAllSteps => 'Todos los pasos';

  @override
  String get shopSugDue => 'Te toca';

  @override
  String get shopSugOut => 'Te falta en casa';

  @override
  String get shopOutAtHome => 'Agotado en casa';

  @override
  String get shopGridView => 'Ver en cuadrícula';

  @override
  String get shopGridHint => 'Fotos grandes, dos por fila';

  @override
  String get shopShowSuggestions => 'Mostrar sugerencias';

  @override
  String get shopSuggestionsHint =>
      'Lo que te toca reponer y lo que se acabó en casa';

  @override
  String get shopShowPrices => 'Mostrar precios';

  @override
  String shopEveryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Cada $n días',
      one: 'Cada día',
    );
    return '$_temp0';
  }

  @override
  String get slNewList => 'Nueva lista';

  @override
  String get slMyLists => 'Mis listas';

  @override
  String get slActive => 'Activa';

  @override
  String get slNewCat => 'Nueva categoría';

  @override
  String get slRenameCat => 'Renombrar categoría';

  @override
  String get slCategories => 'Categorías';

  @override
  String get slAddCat => 'Añadir categoría';

  @override
  String get slNoCats =>
      'Aún no hay categorías. Añade la primera con el botón de abajo.';

  @override
  String get rename => 'Renombrar';

  @override
  String ppDayMeals(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas',
      one: '1 comida',
    );
    return '$day, $_temp0';
  }

  @override
  String ppFastTime(String time) {
    return '$time · Ayuno';
  }

  @override
  String get ppEatOut => '· Fuera';

  @override
  String mealAdd(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'breakfast': 'Añadir desayuno',
      'lunch': 'Añadir comida',
      'snack': 'Añadir merienda',
      'dinner': 'Añadir cena',
      'dessert': 'Añadir postre',
      'other': 'Añadir comida',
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
      one: '1 ración',
    );
    return '$_temp0';
  }

  @override
  String get ppFresh => 'Recién hecho';

  @override
  String ppFridge(String days) {
    return 'Nevera · $days';
  }

  @override
  String ppFreezer(String days) {
    return 'Congelador · $days';
  }

  @override
  String get ppTapersAuto => 'Los tápers se apuntan solos en Mi cocina';

  @override
  String drGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'lose': 'Perder grasa',
      'gain': 'Ganar músculo',
      'protein': 'Alta proteína',
      'other': 'Mantener',
    });
    return '$_temp0';
  }

  @override
  String drDiet(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'veg': 'Vegetariana',
      'vegan': 'Vegana',
      'quick': 'Rápida',
      'lowcarb': 'Baja en carbohidratos',
      'other': 'Sin restricción',
    });
    return '$_temp0';
  }

  @override
  String drFreeOf(String allergen) {
    String _temp0 = intl.Intl.selectLogic(allergen, {
      'gluten': 'Sin gluten (celiaquía)',
      'lactosa': 'Sin lactosa',
      'huevo': 'Sin huevo',
      'marisco': 'Sin marisco',
      'soja': 'Sin soja',
      'other': 'Sin frutos secos',
    });
    return '$_temp0';
  }

  @override
  String get drAnyType => 'Cualquiera';

  @override
  String get drNoIdeas => 'No se recibieron ideas';

  @override
  String get drSaved => 'Guardada en tus recetas';

  @override
  String get drSearchSuper => 'Buscar supermercado...';

  @override
  String get drNoSuper => 'No encontramos ese súper.';

  @override
  String get drTitlePantry => '¿Qué cocino con esto?';

  @override
  String get drTitle => 'Ideas personalizadas';

  @override
  String get drNewIdeas => 'Ideas nuevas';

  @override
  String get drWithPantry => 'Con lo que tengo';

  @override
  String get drPantryLoading => 'Mirando tu despensa…';

  @override
  String get drPantryEmpty =>
      'Tu despensa está vacía: añade lo que tienes en casa para recibir ideas con ello.';

  @override
  String drPantryUse(int count) {
    return 'Usaremos $count alimentos de tu despensa, empezando por lo que caduca antes.';
  }

  @override
  String get drCraving => '¿Qué te apetece?';

  @override
  String get drSupers => 'Supermercados';

  @override
  String get drSupersHint =>
      'Opcional. Si no eliges ninguno, las recetas valen para cualquier súper.';

  @override
  String get drGoalTitle => 'Objetivo';

  @override
  String get drDietTitle => 'Dieta';

  @override
  String drDietLocked(String diet) {
    return 'Usamos la dieta de tu perfil: $diet';
  }

  @override
  String get drAllergyTitle => 'Intolerancias y alergias';

  @override
  String get drAllergyHint => 'Nunca saldrán en las recetas.';

  @override
  String get drAppliances => 'Electrodomésticos';

  @override
  String get drMaxCost => 'Coste máximo por ración';

  @override
  String get drMaxCostHint => 'Opcional, p. ej. 2,50';

  @override
  String get drSearching => 'Buscando ideas…';

  @override
  String get drSeeIdeas => 'Ver ideas';

  @override
  String drAddedToShop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadidos $count productos a la compra',
      one: 'Añadido a la lista de la compra',
    );
    return '$_temp0';
  }

  @override
  String get drAddFail =>
      'No se pudo añadir a la compra. Revisa la conexión e inténtalo de nuevo.';

  @override
  String drProteinShort(String grams) {
    return 'P: ${grams}g';
  }

  @override
  String get drCostTip =>
      'Orientativo: precios de tus tickets o, si no, precios medios de supermercado.';

  @override
  String drPerServing(String price) {
    return '≈ $price/ración';
  }

  @override
  String get drHave => 'Tienes:';

  @override
  String get drMissing => 'Te falta:';

  @override
  String get drAddedShort => 'Añadido a la compra';

  @override
  String get drAddMissing => 'Añadir lo que falta';

  @override
  String get drSavedShort => 'Guardada';

  @override
  String get drSaveToRecipes => 'Guardar en mis recetas';

  @override
  String taskKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bano': 'Baño',
      'ropa': 'Ropa',
      'compra': 'Compra',
      'basura': 'Basura',
      'platos': 'Platos',
      'limpieza': 'Limpieza',
      'plantas': 'Plantas',
      'cama': 'Cama',
      'mascota': 'Mascota',
      'cocinar': 'Cocinar',
      'pagos': 'Pagos',
      'mantenimiento': 'Mantenimiento',
      'other': 'Tarea',
    });
    return '$_temp0';
  }

  @override
  String taskPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'dishes': 'Fregar los platos',
      'vacuum': 'Aspirar',
      'bathroom': 'Limpiar el baño',
      'laundry': 'Poner lavadora',
      'trash': 'Sacar la basura',
      'shopping': 'Hacer la compra',
      'plants': 'Regar las plantas',
      'other': 'Cambiar sábanas',
    });
    return '$_temp0';
  }

  @override
  String get recQuick => 'Rápidas';

  @override
  String get recLight => 'Ligeras';

  @override
  String get recFreezer => 'Congelables';

  @override
  String get recSearchHint => 'Busca por nombre o ingrediente';

  @override
  String get recSort => 'Ordenar';

  @override
  String get recSortRecent => 'Más nuevas';

  @override
  String get recSortAz => 'De la A a la Z';

  @override
  String get recSortFastest => 'Más rápidas primero';

  @override
  String get recSortLightest => 'Menos calorías primero';

  @override
  String get recClearFilters => 'Quitar filtros';

  @override
  String get recMore => 'Más';

  @override
  String get recLess => 'Menos';

  @override
  String get planBusyAware => 'Organizar según mi calendario';

  @override
  String get planBusyAwareHint =>
      'Los días cargados tocan recetas rápidas o del congelador, se cocina en el día más libre y las tareas sin hora van a un hueco. Se aplica al hacer el plan.';

  @override
  String get planBusyDay => 'Día cargado';

  @override
  String get nutAlternate => 'Cada dos días';

  @override
  String get nutAlternateSub =>
      'Cocino de más y al día siguiente como las sobras';

  @override
  String get planHowYouCook => 'Cómo cocinas';

  @override
  String get planModeDaily => 'Cada día';

  @override
  String get planModeAlternate => 'Cada 2 días';

  @override
  String get planModeBatch => 'En lote';

  @override
  String get planLeftoverMeals => 'Qué se repite al día siguiente';

  @override
  String get planLeftover => 'Sobras de ayer';

  @override
  String get planOldTapersTitle => 'Tápers del plan anterior';

  @override
  String planOldTapersBody(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'quedan $count tápers',
      one: 'queda 1 táper',
    );
    return 'En la nevera $_temp0 que el plan nuevo ya no usa: $names. ¿Los quitas de Mi cocina?';
  }

  @override
  String get planOldTapersKeep => 'Dejarlos';

  @override
  String get hhCreateError => 'No se pudo crear el hogar';

  @override
  String get hhJoinTitle => 'Unirme a un hogar';

  @override
  String get hhInviteCode => 'Código de invitación';

  @override
  String get hhJoin => 'Unirme';

  @override
  String get hhCodeFormat => 'El código tiene 8 letras y números';

  @override
  String get hhCodeInvalid => 'Código no válido o caducado';

  @override
  String get hhCodeCreateError => 'No se pudo crear el código';

  @override
  String get hhThisMember => 'este miembro';

  @override
  String hhRemoveMemberTitle(String name) {
    return '¿Quitar a $name del hogar?';
  }

  @override
  String get hhRemoveMemberBody =>
      'Dejará de ver la compra, la despensa y el plan.';

  @override
  String get hhRemoveError => 'No se pudo quitar';

  @override
  String get hhAddGuestTitle => 'Añadir persona sin cuenta';

  @override
  String get hhAddGuestBody =>
      'Para alguien de casa que no usa la app. Podrás asignarle tareas y apuntar las que haga.';

  @override
  String get hhAddError => 'No se pudo añadir';

  @override
  String hhRemoveGuestTitle(String name) {
    return '¿Quitar a $name?';
  }

  @override
  String get hhRemoveGuestBody =>
      'Se borrarán sus puntos y sus tareas quedarán sin asignar.';

  @override
  String get hhLeaveTitle => '¿Salir del hogar?';

  @override
  String get hhLeaveBody =>
      'Dejarás de ver sus datos. Para volver necesitarás un código nuevo.';

  @override
  String get hhLeave => 'Salir';

  @override
  String get hhLeaveError => 'No se pudo salir del hogar';

  @override
  String get hhNameTitle => 'Nombre del hogar';

  @override
  String get hhRenameError => 'No se pudo renombrar';

  @override
  String get hhDeleteAccountTitle => '¿Borrar tu cuenta?';

  @override
  String get hhDeleteAccountBody =>
      'Se borran tu cuenta y tus datos. Si eres la única persona del hogar, también el hogar entero. No se puede deshacer.';

  @override
  String get hhDeleteConfirm => 'Borrar';

  @override
  String get hhDeleteAccountError => 'No se pudo borrar la cuenta';

  @override
  String get hhDeleteAccount => 'Borrar mi cuenta';

  @override
  String get hhMyHome => 'Mi hogar';

  @override
  String get hhSignOut => 'Cerrar sesión';

  @override
  String get hhNoHome => 'Aún no perteneces a ningún hogar.';

  @override
  String get hhCreateHome => 'Crear un hogar nuevo';

  @override
  String get hhJoinExisting => 'Unirme a un hogar existente';

  @override
  String get hhRename => 'Renombrar hogar';

  @override
  String hhPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Un hogar de $count personas.',
      one: 'Tu hogar, de momento para ti.',
    );
    return '$_temp0';
  }

  @override
  String hhMembers(int count) {
    return 'Miembros ($count)';
  }

  @override
  String get hhAdmin => 'Administrador';

  @override
  String get hhRemoveFromHome => 'Quitar del hogar';

  @override
  String get hhYou => 'Tú';

  @override
  String get hhNoAccount => 'Sin cuenta';

  @override
  String get hhLeaveHome => 'Salir del hogar';

  @override
  String get hhSettings => 'Hogar y ajustes';

  @override
  String get modeTitle => 'Cómo usas PrezHome';

  @override
  String get modeHint =>
      'Elige qué quieres ver. Puedes cambiarlo cuando quieras.';

  @override
  String get modeCustomHint =>
      'Lo has ajustado a tu manera. Elige un modo para volver a uno de estos.';

  @override
  String get modeEssential => 'Esencial';

  @override
  String get modeEssentialSub => 'Compra, despensa y qué comer';

  @override
  String get modeKitchen => 'Cocina';

  @override
  String get modeKitchenSub => 'Lo esencial, más cocina en lote y calorías';

  @override
  String get modeComplete => 'Completo';

  @override
  String get modeCompleteSub => 'Todo: tareas por turnos, puntos y cocina';

  @override
  String get hhAppearance => 'Apariencia';

  @override
  String get hhPhoneAlerts => 'Avisos en el móvil';

  @override
  String get hhYourData => 'Tus datos';

  @override
  String get hhYourDataSub => 'Gráficas de gasto, compra, cocina y tareas';

  @override
  String get hhExpenses => 'Gastos y tickets';

  @override
  String get hhExpensesSub => 'Presupuesto, tickets escaneados y gasto por mes';

  @override
  String get hhYourPlan => 'Tu plan';

  @override
  String get hhYourPlanSub => 'Usos que te quedan este mes';

  @override
  String get hhNutrition => 'Mi perfil nutricional';

  @override
  String get hhNutritionSub => 'Objetivo de calorías, preferencias y asistente';

  @override
  String get hhInvite => 'Invitar a alguien';

  @override
  String get hhCreateCode => 'Crear código';

  @override
  String get hhCopy => 'Copiar';

  @override
  String get hhCodeCopied => 'Código copiado';

  @override
  String hhValidUntil(String date) {
    return 'Vale hasta el $date';
  }

  @override
  String get hhNewCode => 'Nuevo código';

  @override
  String get hhChoose => 'Elegir';

  @override
  String get hhSupersHint =>
      'Las recetas se adaptarán a lo que haya en tus súper. Es opcional.';

  @override
  String get hhNoSuper => 'Sin supermercado elegido.';

  @override
  String get hhCountryError => 'No se pudo cambiar el país';

  @override
  String get hhWhereShop => '¿Dónde compráis?';

  @override
  String get hhPickMany => 'Puedes elegir varios. Es opcional.';

  @override
  String get hhSaveError => 'No se pudo guardar';

  @override
  String themeMode(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'claro': 'Claro',
      'oscuro': 'Oscuro',
      'other': 'Sistema',
    });
    return '$_temp0';
  }

  @override
  String get bcNotFound =>
      'No conozco ese código. Búscalo en el súper o escríbelo: la próxima vez lo reconoceré.';

  @override
  String get bcTitle => 'Escanear código';

  @override
  String get bcSearching => 'Buscando el producto…';

  @override
  String get bcNoPermission =>
      'Necesito permiso para usar la cámara y poder escanear el código. Puedes concederlo en los ajustes del teléfono.';

  @override
  String get bcCameraError =>
      'No pude abrir la cámara para escanear. Puedes añadir el producto a mano desde el inventario.';

  @override
  String planFeature(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'scan_ticket': 'Escanear tickets',
      'recipes': 'Ideas y recetas',
      'meal_photo': 'Fotos del plato, la nevera y el botiquín',
      'other': 'Recetas desde un enlace',
    });
    return '$_temp0';
  }

  @override
  String puPlanName(String plan) {
    String _temp0 = intl.Intl.selectLogic(plan, {
      'pro': 'Plan Pro',
      'other': 'Plan gratis',
    });
    return '$_temp0';
  }

  @override
  String get puExplain =>
      'La despensa, la compra, las tareas y el plan no tienen límite. Esto es lo que te queda este mes; se renueva el día 1. Si algo falla, no cuenta.';

  @override
  String get puGoPro => 'Pasar a Pro';

  @override
  String puLeft(int left, int limit) {
    return 'Te quedan $left de $limit';
  }

  @override
  String get psTitle => 'Estadísticas de la compra';

  @override
  String get psMostBought => 'Lo que más compras';

  @override
  String get psMostSpent => 'En lo que más gastas';

  @override
  String get psPriciest => 'Los más caros (por unidad)';

  @override
  String get psHistory => 'Tu historial de compra';

  @override
  String psTotal(String amount) {
    return 'Gasto total registrado: $amount';
  }

  @override
  String get psNoPrices => 'Aún no hay suficientes datos de precios.';

  @override
  String get psEmptyTitle => 'Aún no hay estadísticas';

  @override
  String get psEmptyBody =>
      'Escanea tickets de la compra y aquí verás lo que más compras, en qué gastas más y los productos más caros.';

  @override
  String get meals => 'Comidas';

  @override
  String get mcNoHome => 'No perteneces a ningún hogar.';

  @override
  String mcPrep(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'compra': 'Compra',
      'cocina': 'Cocinar',
      'other': 'Sacar',
    });
    return '$_temp0';
  }

  @override
  String get mcPlanIt => 'Planificar';

  @override
  String get mcSeeInPlan => 'Ver en el plan';

  @override
  String get mcNothing => 'Nada planificado este día.';

  @override
  String get tasks => 'Tareas';

  @override
  String proPeriod(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'annual': 'Al año',
      'sixMonth': 'Cada 6 meses',
      'threeMonth': 'Cada 3 meses',
      'twoMonth': 'Cada 2 meses',
      'monthly': 'Al mes',
      'weekly': 'A la semana',
      'lifetime': 'Para siempre',
      'other': 'Pro',
    });
    return '$_temp0';
  }

  @override
  String get proAlready => 'Ya tienes Pro';

  @override
  String get proMoreUses => 'Más usos cada mes';

  @override
  String get proRestSame =>
      'Lo demás sigue igual: sin límite y para todo el hogar.';

  @override
  String get proFree => 'Gratis';

  @override
  String get proSoon => 'Pro estará disponible muy pronto.';

  @override
  String get proNothingToRestore => 'No hay compras que restaurar.';

  @override
  String get proRestore => 'Restaurar compras';

  @override
  String get proRenews =>
      'Se renueva solo. Puedes cancelar cuando quieras desde la tienda.';

  @override
  String get proTerms => 'Condiciones';

  @override
  String get proPrivacy => 'Privacidad';

  @override
  String get aiSaveError => 'Error al guardar';

  @override
  String get aiStoreProduct => 'Producto del súper';

  @override
  String get aiRemoveProduct => 'Quitar producto';

  @override
  String get aiEditTitle => 'Editar producto';

  @override
  String get aiAddTitle => 'Añadir al inventario';

  @override
  String get aiChangePhoto => 'Cambiar foto';

  @override
  String get aiProductType => 'Tipo de producto';

  @override
  String get aiWhatIsIt => '¿Qué es?';

  @override
  String aiDishKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'ingredient': 'Ingrediente para cocinar',
      'base': 'Base ya preparada',
      'other': 'Plato listo para comer',
    });
    return '$_temp0';
  }

  @override
  String get aiSearchStore => 'Buscar en el súper';

  @override
  String get aiSearchStoreLong => 'Buscar el producto del súper con foto';

  @override
  String get aiQuickAdd => 'Añade los de siempre con un toque';

  @override
  String get aiLocation => 'Ubicación';

  @override
  String get aiCategory => 'Categoría';

  @override
  String get aiQuantity => 'Cantidad';

  @override
  String get aiUnit => 'Unidad';

  @override
  String get aiServings => 'Raciones que representa (opcional)';

  @override
  String get aiFrozenDate => 'Fecha de congelación';

  @override
  String get aiFrozenOn => 'Congelado el (opcional)';

  @override
  String get aiWillEstimate => 'Calcularemos cuánto aguanta en el congelador.';

  @override
  String aiBestBefore(String date) {
    return 'Mejor consumir antes del $date (aprox.).';
  }

  @override
  String get aiExpiryDate => 'Fecha de caducidad';

  @override
  String get aiExpires => 'Caduca el';

  @override
  String get aiExpiresApprox => 'Caduca el (aprox.)';

  @override
  String get aiNotToList => 'No añadir a la compra';

  @override
  String get aiStaplesSub => 'Básicos que siempre tienes';

  @override
  String get aiSaveChanges => 'Guardar cambios';

  @override
  String get aiSaveNew => 'Guardar en el inventario';

  @override
  String get kzMyKitchen => 'Mi cocina';

  @override
  String kzSoonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caducan pronto',
      one: '1 caduca pronto',
    );
    return '$_temp0';
  }

  @override
  String kzExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caducados',
      one: '1 caducado',
    );
    return '$_temp0';
  }

  @override
  String get kzEmpty => 'Vacía';

  @override
  String get kzAllGood => 'Al día';

  @override
  String get phStore => 'Elegir producto del súper';

  @override
  String get phCamera => 'Hacer una foto';

  @override
  String get phGallery => 'Elegir de la galería';

  @override
  String get phError => 'No se pudo cambiar la foto';

  @override
  String get psStoreTitle => 'Productos del súper';

  @override
  String psStoreTitleOf(String store) {
    return 'Productos de $store';
  }

  @override
  String get psHint => 'Leche, yogur griego, detergente…';

  @override
  String get psTypeHint => 'Escribe un producto y pulsa buscar.';

  @override
  String get psThrottled =>
      'Demasiadas búsquedas seguidas. Prueba en un minuto.';

  @override
  String get psOffline =>
      'Sin conexión a internet. Puedes añadirlo igualmente.';

  @override
  String get psDown =>
      'El buscador de productos no responde ahora. Prueba en un rato o añádelo igualmente.';

  @override
  String get psNotInStore => 'No está en el súper. Puedes añadirlo igualmente.';

  @override
  String psNoResultsIn(String store) {
    return 'Sin resultados en $store. Estos son de otros súper.';
  }

  @override
  String psNotYet(String store) {
    return 'Aún no tenemos los productos de $store. Estos son de otros súper.';
  }

  @override
  String get psOffData => 'Datos de Open Food Facts.';

  @override
  String psMemberPrice(String price) {
    return '$price con Lidl Plus';
  }

  @override
  String psPriceFrom(String date) {
    return 'desde el $date';
  }

  @override
  String psAddAsIs(String q) {
    return 'Añadir \"$q\" sin elegir producto';
  }

  @override
  String get offlineExplain =>
      'La compra y la despensa siguen funcionando; se enviará al volver.';

  @override
  String get offlineNow => 'Sin conexión ahora mismo';

  @override
  String streakMilestone(int days) {
    return '¡$days días seguidos!';
  }

  @override
  String streakMilestoneSub(int next) {
    return 'Hito conseguido. Siguiente: $next días.';
  }

  @override
  String streakDoneSub(int next) {
    return 'Hoy ya cuenta. Próximo hito: $next días.';
  }

  @override
  String get streakKeepSub =>
      'Tacha una tarea o apunta una comida para seguir.';

  @override
  String get streakStart => 'Empieza tu racha';

  @override
  String get streakStartSub => 'Tacha una tarea o apunta una comida hoy.';

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días seguidos',
      one: '1 día seguido',
    );
    return '$_temp0';
  }

  @override
  String get syncSaved => 'Guardado. Se sincronizará al volver la conexión.';

  @override
  String get fzTitle => '¿Guardas raciones en el congelador?';

  @override
  String get fzSave => 'Guardar en el congelador';

  @override
  String get notNow => 'Ahora no';

  @override
  String get fastIn => 'En ayuno';

  @override
  String get fastCanEat => 'Puedes comer';

  @override
  String fastLeft(String left, String time) {
    return 'Quedan $left · Comes a las $time';
  }

  @override
  String fastUntil(String time) {
    return 'Hasta las $time';
  }

  @override
  String get shWeekReady =>
      'Tu semana está lista: comidas, cenas y lista de la compra';

  @override
  String get comingSoon => 'Próximamente';

  @override
  String psSummary(int distinct, int lines) {
    return '$distinct productos distintos · $lines compras';
  }

  @override
  String get errNoConnection =>
      'Parece que no hay conexión. Inténtalo de nuevo en un momento.';

  @override
  String get errBadLogin => 'El correo o la contraseña no son correctos.';

  @override
  String get errConfirmEmail =>
      'Confirma tu correo (revisa tu bandeja de entrada) y vuelve a intentarlo.';

  @override
  String get errSession => 'Tu sesión ha caducado. Vuelve a iniciar sesión.';

  @override
  String get errPermission =>
      'No tienes permiso para hacer esto en este hogar.';

  @override
  String get errRateLimit =>
      'Demasiadas peticiones seguidas. Prueba en un rato.';

  @override
  String get errExists => 'Eso ya existe.';

  @override
  String get errUpload =>
      'No se pudo subir la imagen. Prueba con otra más pequeña.';

  @override
  String get errGeneric => 'Algo ha fallado. Inténtalo de nuevo.';

  @override
  String get errBadQuantity => 'Introduce una cantidad válida.';

  @override
  String get errRecipeComplete => 'No se pudo completar la receta';

  @override
  String get errRecipeImport => 'No pude importar la receta de ese enlace';

  @override
  String get someone => 'Alguien';

  @override
  String get reward => 'Recompensa';

  @override
  String remKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tasks': 'Tareas con hora',
      'notes': 'Apuntes con aviso',
      'kitchen': 'Congelador y cocina',
      'expiry': 'Productos que caducan',
      'house': 'Mascotas, facturas y más',
      'meds': 'Tomas de medicinas',
      'other': 'Semana de la casa',
    });
    return '$_temp0';
  }

  @override
  String remTaskOne(String title) {
    return 'Toca: $title';
  }

  @override
  String remTaskMany(int count) {
    return 'Tocan $count tareas';
  }

  @override
  String get remTaskOneBody => 'Cuando la acabes, táchala para sumar puntos.';

  @override
  String remTaskManyBody(String list) {
    return '$list. Táchalas al acabar para sumar puntos.';
  }

  @override
  String remExpiryOne(String name) {
    return 'Mañana caduca: $name';
  }

  @override
  String remExpiryMany(int count) {
    return 'Mañana caducan $count productos';
  }

  @override
  String get remExpiryBody =>
      'Cocina hoy con ello o congela lo que no vayas a usar.';

  @override
  String remStreakMilestone(int days) {
    return 'Hoy llegas a $days días';
  }

  @override
  String get remStreakMilestoneBody =>
      'Tacha una tarea o apunta una comida y lo celebras.';

  @override
  String remStreakDays(int days) {
    return 'Llevas $days días con la casa al día';
  }

  @override
  String get remStreakDaysBody =>
      'Tacha una tarea o apunta una comida para no perder la racha.';

  @override
  String get remHowIsHome => '¿Cómo va la casa hoy?';

  @override
  String get remHowIsHomeBody =>
      'Un gesto basta para sumar un día más a tu racha.';

  @override
  String get remStreakAlive => 'Tu racha sigue viva';

  @override
  String get remStreakAliveBody =>
      'Apunta lo que has comido o tacha una tarea antes de dormir.';

  @override
  String listAnd(String head, String last) {
    return '$head y $last';
  }

  @override
  String listMore(String items, int count) {
    return '$items y $count más';
  }

  @override
  String get planMovedLater => 'Lo dejo para otro momento';

  @override
  String get planTheDish => 'el plato';

  @override
  String planMovedTo(String recipe, String day) {
    return 'Movido $recipe al $day';
  }

  @override
  String weekday(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'lunes',
      '2': 'martes',
      '3': 'miércoles',
      '4': 'jueves',
      '5': 'viernes',
      '6': 'sábado',
      'other': 'domingo',
    });
    return '$_temp0';
  }

  @override
  String weekdayShortName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'lun',
      '2': 'mar',
      '3': 'mié',
      '4': 'jue',
      '5': 'vie',
      '6': 'sáb',
      'other': 'dom',
    });
    return '$_temp0';
  }

  @override
  String get prepShopTitle => 'Hacer la compra';

  @override
  String prepShopLine(String day) {
    return 'Para cocinar en tanda el $day';
  }

  @override
  String get prepCookTitle => 'Cocinar en tanda';

  @override
  String get prepAutoTapers => 'Los tápers se apuntan solos en Mi cocina';

  @override
  String get prepThawTitle => 'Del congelador a la nevera';

  @override
  String prepThawLine(String recipe, int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tápers',
      one: '1 táper',
    );
    return '$recipe: $_temp0 para el $day';
  }

  @override
  String get taperFresh => 'recién hecho';

  @override
  String taperFridge(String days) {
    return 'nevera para el $days';
  }

  @override
  String taperFreezer(String days) {
    return 'congelador para el $days';
  }

  @override
  String stepPrepare(String recipe) {
    return 'Preparar $recipe';
  }

  @override
  String stepUseAppliance(String appliance, String recipes) {
    String _temp0 = intl.Intl.selectLogic(appliance, {
      'oven': 'Enciende el horno',
      'stovetop': 'Enciende los fogones',
      'pot': 'Enciende la olla',
      'airfryer': 'Enciende la freidora de aire',
      'microwave': 'Enciende el microondas',
      'blender': 'Enciende la batidora',
      'other': 'Usa $appliance',
    });
    return '$_temp0 para $recipes';
  }

  @override
  String comidasTab(String tab) {
    String _temp0 = intl.Intl.selectLogic(tab, {
      'plan': 'Plan',
      'recipes': 'Recetas',
      'other': 'Diario',
    });
    return '$_temp0';
  }

  @override
  String bannerExpiring(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Caducan pronto',
      one: 'Caduca pronto',
    );
    return '$_temp0';
  }

  @override
  String get bannerIdeas => 'Ideas';

  @override
  String get bannerHide => 'Ocultar hasta mañana';

  @override
  String get loading => 'Cargando';

  @override
  String get mascot => 'Mascota';

  @override
  String voiceStep(int n) {
    return 'Paso $n.';
  }

  @override
  String voiceTime(String what) {
    return 'Tiempo. $what.';
  }

  @override
  String get voiceLastStep => 'Es el último paso.';

  @override
  String get voiceNoTime => 'Este paso no tiene tiempo.';

  @override
  String voiceTimer(int minutes) {
    return 'Temporizador de $minutes minutos.';
  }

  @override
  String get voiceNoTimers => 'No hay temporizadores.';

  @override
  String get voiceStopped => 'Parado.';

  @override
  String get voiceNoIngredients => 'No hay lista de ingredientes.';

  @override
  String unitOne(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'unidad',
      'diente': 'diente',
      'loncha': 'loncha',
      'lata': 'lata',
      'bote': 'bote',
      'bolsa': 'bolsa',
      'comida': 'comida',
      'cucharada': 'cucharada',
      'cucharadita': 'cucharadita',
      'pizca': 'pizca',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitMany(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'unidades',
      'diente': 'dientes',
      'loncha': 'lonchas',
      'lata': 'latas',
      'bote': 'botes',
      'bolsa': 'bolsas',
      'comida': 'comidas',
      'cucharada': 'cucharadas',
      'cucharadita': 'cucharaditas',
      'pizca': 'pizcas',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitShort(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'unidad': 'ud',
      'cucharada': 'cda',
      'cucharadita': 'cdta',
      'other': '$unit',
    });
    return '$_temp0';
  }

  @override
  String unitToTaste(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'a_ojo': 'a ojo',
      'other': 'al gusto',
    });
    return '$_temp0';
  }

  @override
  String aiItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'hogar': 'Hogar/Limpieza',
      'other': 'Comida',
    });
    return '$_temp0';
  }

  @override
  String aiKindShort(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'prep': 'Preparado',
      'dish': 'Plato listo',
      'other': 'Ingrediente',
    });
    return '$_temp0';
  }

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get hhSettingsSub => 'Modo de uso, apariencia, avisos y país';

  @override
  String get hhCustomizeHomeSub => 'Tarjetas y atajos que ves en Hoy';

  @override
  String get tskWeekShare => 'Reparto de la semana';

  @override
  String get tskWeekShareEmpty => 'Aún nadie ha hecho tareas esta semana.';

  @override
  String get tskYourTurn => 'Te toca a ti';

  @override
  String get tskYouShort => 'Tú';

  @override
  String get shopInStore => 'Modo tienda';

  @override
  String shopInStoreAt(String store) {
    return 'Estás en $store';
  }

  @override
  String get planCookNow => 'Toca cocinar';

  @override
  String get planEaten => 'Comido';

  @override
  String get rdToShopping => 'A la compra';

  @override
  String get rdInList => 'En la lista';

  @override
  String get shopCompare => 'Comparar súpers';

  @override
  String get shopCompareTitle => '¿Dónde sale más barata?';

  @override
  String get shopCompareCheapest => 'Lo más barato';

  @override
  String shopCompareFound(int found, int total) {
    return '$found de $total productos';
  }

  @override
  String shopCompareCommon(int count) {
    return 'Comparado con los $count productos que hay en todos';
  }

  @override
  String get shopComparePartial => 'Con pocos productos';

  @override
  String get shopComparePartialWhy =>
      'Su web casi no publica precios. Escanea un ticket de allí y saldrán los tuyos.';

  @override
  String get shopCompareFromTickets => 'Precio de tickets';

  @override
  String get shopCompareSetMain => 'Comprar aquí';

  @override
  String get shopCompareIsMain => 'Tu súper';

  @override
  String get shopCompareNote =>
      'Precios de la web de cada súper (se actualizan cada lunes) y de tickets escaneados. En tienda pueden cambiar.';

  @override
  String get shopCompareEmpty =>
      'No hemos encontrado tus productos en ningún súper.';

  @override
  String get shopCompareError => 'No se ha podido comparar.';

  @override
  String get shopCompareRetry => 'Reintentar';

  @override
  String shopCompareMissing(String names) {
    return 'Sin encontrar: $names';
  }

  @override
  String get shopCompareOneStore => '1 súper';

  @override
  String get shopCompareTwoStores => 'Repartir en 2';

  @override
  String shopCompareSplitSave(String amount) {
    return 'Ahorras ≈ $amount';
  }

  @override
  String get shopCompareSplitSame => 'Mismo precio repartiendo o en 1 súper';

  @override
  String shopCompareSplitCombined(String total) {
    return 'Total entre los 2: ≈ $total';
  }

  @override
  String get shopCompareSplitOnlyHere => 'Solo aquí';

  @override
  String shopCompareMissingOne(String name) {
    return 'falta $name';
  }

  @override
  String shopCompareMissingMany(int count) {
    return 'faltan $count';
  }

  @override
  String get shopCompareNotHere => 'Sin datos';

  @override
  String get shopCompareNotCounted => 'fuera del total';

  @override
  String shopCompareSplitMissing(String names) {
    return 'Se quedan en esta lista: $names';
  }

  @override
  String get shopCompareSplitBtn => 'Separar en 2 listas';

  @override
  String shopCompareSplitDone(
    String storeA,
    int countA,
    String storeB,
    int countB,
  ) {
    return 'Lista separada: $storeA ($countA) y $storeB ($countB)';
  }

  @override
  String get shopCompareScopeNearby => 'Cerca de ti';

  @override
  String get shopCompareScopeMine => 'Tus súpers';

  @override
  String get shopCompareScopeAll => 'Todos';

  @override
  String get shopCompareLocating => 'Buscando súpers en tu zona…';

  @override
  String shopCompareNearbyCount(int count) {
    return '$count súpers en la zona';
  }

  @override
  String get shopCompareChangePlace => 'Cambiar zona';

  @override
  String get shopCompareUseGps => 'Usar mi ubicación';

  @override
  String get shopComparePlaceHint => 'Ciudad o código postal (ej. Barcelona)';

  @override
  String get shopCompareSearch => 'Buscar';

  @override
  String get shopCompareLocationDenied =>
      'Sin acceso a tu ubicación. Escribe una ciudad o código postal:';

  @override
  String get shopComparePlaceNotFound =>
      'No encontramos esa zona. Prueba con otra ciudad o código postal.';

  @override
  String shopCompareNearbyNoCatalog(String names) {
    return 'También cerca (sin catálogo online): $names. Escanea un ticket suyo para incluir sus precios.';
  }

  @override
  String shopCompareNearbyEmpty(String place) {
    return 'En $place aún no tenemos catálogo con precios para comparar esta lista.';
  }

  @override
  String get shopCompareShowAll => 'Ver todos los súpers';

  @override
  String get hhDetectNearby => 'Detectar por mi zona';

  @override
  String hhDetectedIn(String place) {
    return 'Encontrados en $place';
  }

  @override
  String get tskCatchUp => 'Ponerme al día';

  @override
  String get tskCatchUpExplain =>
      'Las tareas que se repiten saltan a su próxima vez y las puntuales pasan a hoy. No se marcan como hechas ni suman puntos.';

  @override
  String get tskCaughtUp => 'Listo, estás al día';

  @override
  String get captureTitle => 'Apuntar';

  @override
  String get captureToShopping => 'Compra';

  @override
  String get captureToPantry => 'En casa';

  @override
  String get captureToTask => 'Tarea';

  @override
  String get captureHintShopping => 'Leche, pan y huevos';

  @override
  String get captureHintPantry => 'Lo que acabas de comprar';

  @override
  String get captureHintTask => 'Llamar al fontanero';

  @override
  String get captureSave => 'Apuntar';

  @override
  String captureDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apuntados',
      one: 'Apuntado',
    );
    return '$_temp0';
  }

  @override
  String get onbFoodTitle => '¿Hay algo que no se pueda comer en casa?';

  @override
  String get onbFoodHint =>
      'El plan de comidas nunca lo propondrá. Lo puedes cambiar en tu perfil.';

  @override
  String get onbFoodNone => 'Comemos de todo';

  @override
  String get onbFoodAllergies => 'Alergias o intolerancias';

  @override
  String get onbFoodDiet => 'Dieta';

  @override
  String get onbFoodVeg => 'Vegetariana';

  @override
  String get onbFoodVegan => 'Vegana';

  @override
  String rdAllergyWarn(String allergen) {
    return 'Lleva $allergen y alguien en casa no puede tomarlo.';
  }

  @override
  String rdDietWarn(String diet) {
    String _temp0 = intl.Intl.selectLogic(diet, {
      'vegana': 'vegana',
      'pescetariana': 'pescetariana',
      'other': 'vegetariana',
    });
    return 'No encaja con la dieta de casa ($_temp0).';
  }

  @override
  String remDefrostOne(String name) {
    return 'Saca $name del congelador';
  }

  @override
  String remDefrostMany(int count) {
    return 'Saca $count platos del congelador';
  }

  @override
  String get remDefrostBody =>
      'Déjalo en la nevera esta noche y mañana estará listo.';

  @override
  String get remBatchTomorrow => 'Mañana toca cocinar en lote';

  @override
  String remBatchTomorrowBody(int servings) {
    return '$servings raciones. Mira si tienes todo antes de dormir.';
  }

  @override
  String get shopShareList => 'Mandar la lista';

  @override
  String shopShareTitle(String name) {
    return 'Lista de la compra: $name';
  }

  @override
  String get shopShareFooter => 'Hecha con PrezHome';

  @override
  String get shopShareCopied => 'Lista copiada: pégala donde quieras';

  @override
  String get hhSendInvite => 'Mandar invitación';

  @override
  String hhInviteMessage(String code) {
    return '¡Únete a nuestra casa en PrezHome! Así compartimos el plan de comidas, la lista de la compra y las tareas.\n\n1. Instala PrezHome y crea tu cuenta.\n2. Copia este mensaje y toca \"Me han invitado a un hogar\": el código se pondrá solo.\n\nCódigo: $code';
  }

  @override
  String homeDefrostTomorrow(String names) {
    return 'Para mañana, saca del congelador: $names';
  }

  @override
  String get homeDefrostTomorrowSub =>
      'A la nevera esta noche y mañana estará listo';

  @override
  String homeOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas atrasadas',
      one: '1 tarea atrasada',
    );
    return '$_temp0';
  }

  @override
  String get homeOverdueSub =>
      'Las que se repiten pasan a su próxima vez y las puntuales, a hoy';

  @override
  String homeTomorrowTag(String meal) {
    return 'Mañana · $meal';
  }

  @override
  String get homeYouHaveAll => 'Tienes todo en casa';

  @override
  String homePutFor(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'lunch': 'Para comer hoy',
      'other': 'Para cenar hoy',
    });
    return '$_temp0';
  }

  @override
  String get homeNextWeekEmpty => 'La semana que viene está vacía';

  @override
  String get homeNextWeekSub =>
      'La preparo con lo que más os ha gustado y te dejo la lista hecha.';

  @override
  String get homeNextWeekGo => 'Prepararla';

  @override
  String get winsTitle => 'Tu mes en casa';

  @override
  String get winsRescued => 'aprovechados antes de caducar';

  @override
  String get winsThrown => 'a la basura';

  @override
  String get winsMeals => 'comidas en casa';

  @override
  String get winsTasks => 'tareas hechas';

  @override
  String winsThrownLess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos menos a la basura que el mes pasado',
      one: '1 producto menos a la basura que el mes pasado',
    );
    return '$_temp0';
  }

  @override
  String get winsEmpty =>
      'Cuando uses la despensa, el plan y las tareas, aquí verás lo que llevas este mes.';

  @override
  String get proHeadline => 'Más ayuda para lo que más tiempo te quita';

  @override
  String get proHeadlineSub =>
      'Lee más tickets, saca más recetas de enlaces y fotos y te propone más ideas cada mes. Una suscripción vale para todo el hogar.';

  @override
  String pantryShelf(String shelf) {
    String _temp0 = intl.Intl.selectLogic(shelf, {
      'preparados': 'Platos y preparados',
      'verduraFruta': 'Verdura y fruta',
      'carnePescado': 'Carne y pescado',
      'lacteos': 'Lácteos y huevos',
      'bebidas': 'Bebidas',
      'panCereales': 'Pan, pasta y arroz',
      'conservas': 'Conservas',
      'dulces': 'Dulces y picoteo',
      'otros': 'Otros',
      'other': '$shelf',
    });
    return '$_temp0';
  }

  @override
  String homeDoneOf(int done, int total) {
    return '$done de $total hecho';
  }

  @override
  String get shopPackSizeEdit => 'Lo que trae cada envase…';

  @override
  String shopPackSizeTitle(String name) {
    return '¿Cuánto trae cada envase de $name?';
  }

  @override
  String get shopPackSizeHint =>
      'Por ejemplo, 570 g, o 2 ud en una caja de 2 coulants. La compra contará envases enteros y la despensa restará solo lo que gaste cada receta.';

  @override
  String get shopLeaveStore => 'Salir del modo tienda';

  @override
  String shopAllBoughtAsk(int count) {
    return '¿Pasar los $count productos al carrito?';
  }

  @override
  String get shopAllBoughtAskHint =>
      'Luego los guardas en casa o escaneas el ticket.';

  @override
  String get panLevelHalf => 'A medias';

  @override
  String get panLevelLow => 'Se acaba';

  @override
  String get planShowWeek => 'Ver la semana';

  @override
  String get planShowDay => 'Ver el día';

  @override
  String get compraSubList => 'Lista';

  @override
  String get compraSubHome => 'En casa';

  @override
  String get shopSaveToHome => 'Guardar en casa';

  @override
  String shopSaveToHomeCount(int count) {
    return 'Guardar en casa ($count)';
  }

  @override
  String get stkAlreadyInPantryNotice =>
      'Ya guardaste esta compra en casa hace poco. Por defecto solo guardaremos los precios para no duplicar.';

  @override
  String get panSearchHint => 'Buscar en casa…';

  @override
  String get panSearchEmpty => 'No encuentro nada con ese nombre.';

  @override
  String get panUseSoonTitle => 'Para gastar ya';

  @override
  String get panOpenedBadge => 'Abierto';

  @override
  String panPackLabel(String size) {
    return 'Envase $size';
  }

  @override
  String get panMoveZone => 'Mover de zona';

  @override
  String panMovedTo(String zone) {
    return 'Movido a $zone';
  }

  @override
  String get panThawToFridge => 'A nevera';

  @override
  String get captureVoiceTooltip => 'Dictar por voz';

  @override
  String get captureVoiceListening => 'Escuchando…';

  @override
  String get captureBarcode => 'Código de barras';

  @override
  String get captureTicket => 'Ticket';

  @override
  String get captureRecipe => 'Receta';

  @override
  String get captureMeal => 'Lo que he comido';

  @override
  String get mealQuickTitle => 'Apuntar lo que he comido';

  @override
  String get mealQuickHint => 'Un mantecado, 2 tostadas con aceite…';

  @override
  String get mealQuickSave => 'Apuntar';

  @override
  String get mealQuickPhoto => 'Con una foto';

  @override
  String get mealQuickRepeat => 'Lo de siempre';

  @override
  String mealQuickDone(String name, String kcal) {
    return 'Apuntado: $name · $kcal kcal';
  }

  @override
  String mealQuickDoneNoKcal(String name) {
    return 'Apuntado: $name. No he podido calcular las calorías; ponlas desde el diario.';
  }

  @override
  String get mealQuickError => 'No se pudo apuntar. Inténtalo otra vez.';

  @override
  String get onbCountryLabel => 'País';

  @override
  String get onbPickCountry => 'Elige tu país';

  @override
  String get onbSummaryTitle => 'Así queda tu casa';

  @override
  String get recFilterReady => 'Con lo que tengo';

  @override
  String recPantryReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas listas para hacer',
      one: '1 receta lista para hacer',
    );
    return '$_temp0';
  }

  @override
  String get rdCookedIt => 'Ya lo cociné';

  @override
  String get rdCookedShort => 'Hecho';

  @override
  String get pcTitle => '¡Buen provecho!';

  @override
  String get pcDeductTitle => 'Descontar de En casa';

  @override
  String pcDeductSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se actualizarán $count ingredientes',
      one: 'Se actualizará 1 ingrediente',
    );
    return '$_temp0';
  }

  @override
  String get pcNoIngredients => 'No hay ingredientes que descontar en En casa.';

  @override
  String get pcAddFromPantry => 'Añadir algo de la despensa';

  @override
  String get pcEditHint =>
      'Toca las cantidades si gastaste otra cosa: la app lo aprenderá.';

  @override
  String get pcLearnNote =>
      'Hecho. La próxima vez que cocines esta receta lo haré así.';

  @override
  String get pcNotUsed => 'No se toca';

  @override
  String get pcPickTitle => '¿Qué más has usado?';

  @override
  String get pcSearchPantry => 'Buscar en la despensa';

  @override
  String pcMoreItems(int count) {
    return 'y $count más';
  }

  @override
  String get pcLeftoversTitle => '¿Sobran raciones?';

  @override
  String get pcLeftoversHint => 'Guárdalas como plato listo en En casa';

  @override
  String get pcFridgeLabel => 'Nevera (táper)';

  @override
  String get pcFridgeHint => 'Aguanta ~3 días';

  @override
  String get pcFreezerLabel => 'Congelador';

  @override
  String get pcFreezerGreat => 'Se congela genial';

  @override
  String get pcFreezerHint => 'Listo para otro día';

  @override
  String pcServingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raciones',
      one: '1 ración',
      zero: '0',
    );
    return '$_temp0';
  }

  @override
  String get pcConfirm => 'Guardar en En casa';

  @override
  String get pcJustClose => 'Listo';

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
      other: '$count raciones en nevera',
      one: '1 ración en nevera',
    );
    return '$_temp0';
  }

  @override
  String pcSummaryFreezer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raciones al congelador',
      one: '1 ración al congelador',
    );
    return '$_temp0';
  }

  @override
  String get pcUndone => 'Cambios deshechos';

  @override
  String get arImportFromPhoto => 'Subir captura o foto';

  @override
  String get arImportPhotoHint =>
      'Si la receta solo sale en el vídeo o en papel, sube una captura.';

  @override
  String get hhPacks => 'Envases habituales';

  @override
  String get hhPacksSub =>
      'Lo que trae cada envase que compras siempre igual: garbanzos 570 g, leche 1 L. La compra cuenta envases enteros y En casa resta lo que gasta cada receta.';

  @override
  String get packsEmpty =>
      'Aún no hay envases guardados. Añade los que compras siempre del mismo tamaño.';

  @override
  String get packsAdd => 'Añadir envase';

  @override
  String get packsNameHint => 'Producto (p. ej. garbanzos)';

  @override
  String get hhLearned => 'Lo que ha aprendido la app';

  @override
  String get hhLearnedShort => 'Envases por súper y lo que gastas al cocinar';

  @override
  String get hhLearnedSub =>
      'Lo que la app ha aprendido de cómo compras y cocinas. Toca para cambiarlo, o bórralo y la app lo volverá a calcular sola.';

  @override
  String get learnedWhichStore => '¿En qué súper?';

  @override
  String get learnedAnyStore => 'En cualquier súper';

  @override
  String get learnedCooking => 'Al cocinar';

  @override
  String get learnedCookingSub =>
      'Lo que corregiste en «Descontar de En casa». Se usa cada vez que cocinas esa receta, también al descontar el plan.';

  @override
  String learnedPerRecipe(String amount) {
    return '$amount por receta';
  }

  @override
  String get learnedCounting => 'Cómo lo cuentas';

  @override
  String get learnedCountingSub =>
      'Lo que elegiste en «Contar en» de la lista de la compra.';

  @override
  String get learnedZones => 'Dónde lo guardas';

  @override
  String get learnedZonesSub =>
      'Los productos que cambiaste de sitio. La próxima vez que entren en casa irán ahí (los tápers y platos no cuentan).';

  @override
  String get learnedExpiry => 'Cuánto te duran';

  @override
  String get learnedExpirySub =>
      'Lo que duran los productos cuando corregiste su fecha, contando desde que entran en casa.';

  @override
  String learnedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get learnedEmpty =>
      'Aún no ha aprendido nada. Cuando cambies un envase en la compra o corrijas lo que sale de la despensa al cocinar, aparecerá aquí.';

  @override
  String packsForStore(String store) {
    return 'En $store';
  }

  @override
  String get hhPacksShort => 'Garbanzos 570 g, leche 1 L…';

  @override
  String get captureToNote => 'Nota';

  @override
  String get captureHintNote => 'Lo que tengas en la cabeza';

  @override
  String get inboxTitle => 'Para ordenar';

  @override
  String get inboxHint =>
      'Lo que apuntaste con el +. Tócalo para pasarlo a la compra, hacerlo tarea o que te avise.';

  @override
  String get inboxEmptyTitle => 'Nada por ordenar';

  @override
  String get inboxEmptyHint =>
      'Apunta cualquier cosa con el + y decide luego qué es.';

  @override
  String get inboxToShopping => 'A la compra';

  @override
  String get inboxToTask => 'Hacerlo tarea';

  @override
  String get inboxRemind => 'Avisarme…';

  @override
  String get inboxDone => 'Ya está (borrar)';

  @override
  String get inboxToShoppingDone => 'Pasado a la compra';

  @override
  String get inboxToTaskDone => 'Ya es una tarea';

  @override
  String inboxPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cosas por ordenar',
      one: '1 cosa por ordenar',
    );
    return '$_temp0';
  }

  @override
  String get inboxPendingSub => 'Lo que apuntaste con el +';

  @override
  String get remNoteBody => 'Lo apuntaste para ahora.';

  @override
  String planEveryMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Cada $months meses',
      one: 'Cada mes',
    );
    return '$_temp0';
  }

  @override
  String planEveryYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Cada $years años',
      one: 'Cada año',
    );
    return '$_temp0';
  }

  @override
  String maintPreset(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'fridge': 'Limpiar la nevera',
      'washer': 'Limpiar la lavadora',
      'filters': 'Limpiar los filtros',
      'oven': 'Limpiar el horno',
      'mattress': 'Girar el colchón',
      'curtains': 'Lavar las cortinas',
      'boiler': 'Revisar la caldera',
      'smoke': 'Probar el detector de humo',
      'radiators': 'Purgar los radiadores',
      'heater': 'Revisar el termo',
      'other': 'Pasar la ITV',
    });
    return '$_temp0';
  }

  @override
  String get tskMaintTitle => 'Mantenimiento de la casa';

  @override
  String get tskMaintHint =>
      'Lo que toca cada pocos meses. Te lo recordamos cuando llegue.';

  @override
  String get tskMaintSuggest => 'Añadir con un toque';

  @override
  String tskMaintNext(String date) {
    return 'Toca el $date';
  }

  @override
  String get tskMaintAsk => '¿Cuándo lo hiciste por última vez?';

  @override
  String get tskMaintDueNow => 'Toca ya';

  @override
  String get tskMaintDueNowSub => 'Aparecerá hoy en tus tareas';

  @override
  String get tskMaintRecent => 'Lo hice hace poco';

  @override
  String tskMaintRecentSub(String when) {
    return 'Volverá el $when';
  }

  @override
  String get tskMaintAdded => 'Añadida a mantenimiento';

  @override
  String get tskMaintHide => 'Ocultar sugerencias';

  @override
  String tskMaintMore(int count) {
    return 'Ver $count más';
  }

  @override
  String get pcDiaryTitle => 'Apuntar en mi diario';

  @override
  String pcDiarySub(int kcal) {
    return '1 ración · $kcal kcal, en la comida que toca ahora';
  }

  @override
  String get pcDiaryOnly => 'Apuntar en mi diario';

  @override
  String get pcSummaryDiary => 'Apuntado en tu diario';

  @override
  String get hhLookTitle => 'Estilo';

  @override
  String hhLookName(String look) {
    String _temp0 = intl.Intl.selectLogic(look, {
      'calida': 'Cocina cálida',
      'other': 'Clásico',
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
      other: '$n raciones',
      one: '1 ración',
    );
    return '$_temp0';
  }

  @override
  String get warmCookNow => 'Cocinar ahora';

  @override
  String get warmSeePlan => 'Ver el plan';

  @override
  String get warmToBuy => 'Por comprar';

  @override
  String get warmUseUp => 'Gástalo ya';

  @override
  String get warmTasks => 'Tareas pendientes';

  @override
  String warmDoneToday(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hechas hoy',
      one: '1 hecha hoy',
    );
    return '$_temp0';
  }

  @override
  String get warmNothingPlanned => 'Sin plan todavía';

  @override
  String get gsTitle => 'Buscar';

  @override
  String get gsHint => 'Recetas, productos, tareas…';

  @override
  String get gsTip =>
      'Busca en tu lista, en lo que tienes en casa, en tus recetas y en las tareas.';

  @override
  String get gsClear => 'Borrar';

  @override
  String gsSection(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'shopping': 'En la lista',
      'pantry': 'En casa',
      'recipe': 'Recetas',
      'other': 'Tareas',
    });
    return '$_temp0';
  }

  @override
  String gsNothing(String q) {
    return 'No hay nada con «$q».';
  }

  @override
  String gsAddToList(String q) {
    return 'Añadir «$q» a la lista';
  }

  @override
  String gsAdded(String q) {
    return '«$q» está en la lista';
  }

  @override
  String get gsAddFailed => 'No se pudo añadir. Inténtalo otra vez.';

  @override
  String get gsBought => 'en el carro';

  @override
  String wToBuy(int n) {
    return '$n por comprar';
  }

  @override
  String wTasks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tareas pendientes',
      one: '1 tarea pendiente',
    );
    return '$_temp0';
  }

  @override
  String get wsTitle => 'Tu semana en casa';

  @override
  String get wsClose => 'Cerrar el resumen';

  @override
  String get wsMeals => 'comidas en casa';

  @override
  String get wsSpent => 'en tickets';

  @override
  String get wsRescued => 'aprovechado a tiempo';

  @override
  String get wsTasks => 'tareas hechas';

  @override
  String wsThrownLess(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Habéis tirado $n cosas menos que la semana pasada.',
      one: 'Habéis tirado 1 cosa menos que la semana pasada.',
    );
    return '$_temp0';
  }

  @override
  String get wsNothingThrown => 'No se ha tirado nada esta semana.';

  @override
  String wsThrown(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Se han tirado $n cosas.',
      one: 'Se ha tirado 1 cosa.',
    );
    return '$_temp0';
  }

  @override
  String get colTitle => 'Mi colección';

  @override
  String colIntro(int won, int total) {
    return 'Tienes $won de $total. Cada semana de la casa completa (6 de 7 días al día) os acerca a una ilustración nueva.';
  }

  @override
  String colWon(int n) {
    return 'Ganada con $n semanas completas';
  }

  @override
  String colLocked(int n, int left) {
    return 'Con $n semanas completas. Os faltan $left.';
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
  String get colWonShort => 'Ganada';

  @override
  String colMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Faltan $n semanas',
      one: 'Falta 1 semana',
    );
    return '$_temp0';
  }

  @override
  String get wtTitle => 'Tu peso';

  @override
  String get wtEmpty => 'Apúntalo de vez en cuando y verás cómo cambia.';

  @override
  String wtChange(String kg) {
    return '$kg kg en un mes';
  }

  @override
  String get wtAdd => 'Apuntar';

  @override
  String get wtDialogTitle => 'Tu peso de hoy';

  @override
  String get wtInvalid => 'Escribe un peso entre 20 y 400 kg';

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
      'Calorías de una ración de lo planificado, frente a tu objetivo diario. Al crear el plan se eligen platos que encajan con él';

  @override
  String get sxTitle => 'Gastos compartidos';

  @override
  String get sxTile => 'Gastos compartidos';

  @override
  String get sxTileSub => 'Quién ha pagado qué y quién debe a quién';

  @override
  String get sxYou => 'Tú';

  @override
  String get sxAdd => 'Añadir gasto';

  @override
  String get sxEmpty =>
      'Apunta aquí lo que paga cada uno para la casa y la app os dice cómo quedar en paz.';

  @override
  String get sxPending => 'Sin saldar';

  @override
  String get sxEven => 'Estáis en paz';

  @override
  String get sxToSettle => 'Para quedar en paz';

  @override
  String sxTotal(String total, int n) {
    return '$total entre $n personas, a partes iguales';
  }

  @override
  String sxOwes(String from, String amount, String to) {
    return '$from le da $amount a $to';
  }

  @override
  String get sxSettle => 'Saldar cuentas';

  @override
  String get sxSettleTitle => '¿Saldar cuentas?';

  @override
  String get sxSettleBody =>
      'Haced los pagos de arriba. Todos los gastos pendientes quedarán como saldados.';

  @override
  String sxPaidBy(String name, String date) {
    return 'Pagó $name · $date';
  }

  @override
  String get sxDelete => 'Borrar gasto';

  @override
  String get sxAmount => 'Importe';

  @override
  String get sxAmountInvalid => 'Escribe un importe mayor que 0';

  @override
  String get sxConcept => 'Concepto';

  @override
  String get sxConceptHint => 'Compra, luz, internet…';

  @override
  String get sxDefaultConcept => 'Gasto de casa';

  @override
  String get sxWhoPaid => '¿Quién pagó?';

  @override
  String get pushChannel => 'Avisos de casa';

  @override
  String get pushShoppingTitle => 'Va a hacer la compra';

  @override
  String pushShoppingBody(String who) {
    return '$who va al súper. ¿Falta algo? Añádelo a la lista.';
  }

  @override
  String get pushTaskTitle => 'Tienes una tarea nueva';

  @override
  String pushTaskBody(String who, String task) {
    return '$who te ha puesto: $task';
  }

  @override
  String get pushShopAction => 'Avisar a casa de que vas al súper';

  @override
  String get pushShopSent => 'Avisado. Lo que añadan saldrá en la lista.';

  @override
  String get pushShopNobody =>
      'Nadie más de casa tiene los avisos activados todavía.';

  @override
  String get pushNotReady => 'Los avisos aún no están activados.';

  @override
  String get pushShopFailed => 'No se pudo avisar. Inténtalo otra vez.';

  @override
  String get kindReady => 'Preparado del súper';

  @override
  String get kindFromFreezer => 'Del congelador';

  @override
  String get kindNoCook => 'Sin cocinar';

  @override
  String get kindSeeRecipe => 'Ver receta';

  @override
  String get kindNow => 'Ahora';

  @override
  String get kindDone => 'Hecho';

  @override
  String get kindNoCookSwitch => 'No hace falta cocinar';

  @override
  String get kindNoCookSwitchSub =>
      'Como un café o un yogur: no sale en el modo cocina ni en la cocina en lote.';

  @override
  String get ncAction => 'Hoy no me apetece';

  @override
  String get ncTitle => '¿Qué te apetece entonces?';

  @override
  String get ncBody =>
      'Esto es lo que ya tienes listo. La receta de hoy pasa al siguiente día libre de la semana.';

  @override
  String get ncDishes => 'Ya hecho en casa';

  @override
  String get ncFrozen => 'En el congelador, hay que descongelarlo';

  @override
  String get ncFridge => 'En la nevera';

  @override
  String get ncReady => 'Tus preparados';

  @override
  String get ncAtHome => 'Lo tienes en casa';

  @override
  String get ncNotAtHome => 'No queda en casa';

  @override
  String get ncQuick => 'Algo rápido';

  @override
  String get ncNothing =>
      'No hay tápers, preparados ni recetas rápidas. Los preparados del súper que guardes en el plan saldrán aquí.';

  @override
  String get ncOut => 'Hoy comemos fuera';

  @override
  String get ncDoneNoMove => 'Hecho, hoy no toca cocinar.';

  @override
  String ncDoneMoved(String title, String day) {
    return 'Hecho. $title pasa al $day.';
  }

  @override
  String get recUsual => 'Las de siempre';

  @override
  String get apTitle => 'Poner en el plan';

  @override
  String get apDay => 'Día';

  @override
  String get apMeal => 'Comida';

  @override
  String get apToday => 'Hoy';

  @override
  String get apTomorrow => 'Mañana';

  @override
  String get apAdd => 'Añadir al plan';

  @override
  String apDone(String meal, String day) {
    return 'Puesta en $meal del $day.';
  }

  @override
  String get recReadyMeals => 'Tus preparados';

  @override
  String get recReadyRemove => 'Quitar de tus preparados';

  @override
  String get rlTitle => '¿Lo guardo en tus preparados?';

  @override
  String get rlBody =>
      'Esto lo has comprado ya hecho. Si lo guardas, te lo propondré los días que no apetezca cocinar.';

  @override
  String get rlYes => 'Guardar';

  @override
  String get rlNo => 'Ahora no';

  @override
  String get pgStepRecipes => 'Mirando tus recetas y lo que tienes en casa…';

  @override
  String get pgStepWeek => 'Repartiendo las comidas de la semana…';

  @override
  String get pgStepShopping => 'Preparando la lista de la compra…';

  @override
  String pgEmpty(int count, String meals) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas se han quedado vacías',
      one: '1 comida se ha quedado vacía',
    );
    return '$_temp0 porque faltan recetas de $meals.';
  }

  @override
  String get pgEmptyAction => 'Ideas';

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
  String get hiTitle => 'Ficha de la casa';

  @override
  String get hiTile => 'Ficha de la casa';

  @override
  String get hiTileSub => 'Wifi, contactos útiles y garantías';

  @override
  String get hiIntro =>
      'Lo que toda la gente de casa necesita tener a mano. Lo ve todo el hogar.';

  @override
  String get hiWifi => 'Wifi';

  @override
  String get hiContacts => 'Contactos';

  @override
  String get hiAppliances => 'Electrodomésticos';

  @override
  String get hiNotes => 'Notas';

  @override
  String get hiAdd => 'Añadir';

  @override
  String get hiEdit => 'Editar';

  @override
  String get hiDelete => 'Borrar';

  @override
  String get hiSave => 'Guardar';

  @override
  String get hiDeleted => 'Borrado';

  @override
  String get hiCopied => 'Copiado';

  @override
  String get hiCopy => 'Copiar';

  @override
  String get hiCopyKey => 'Copiar contraseña';

  @override
  String get hiShareWifi => 'Pasar el wifi a una visita';

  @override
  String get hiCall => 'Llamar';

  @override
  String get hiWifiNetwork => 'Red';

  @override
  String get hiWifiKey => 'Contraseña';

  @override
  String get hiFieldWho => 'Quién (casero, fontanero…)';

  @override
  String get hiFieldAppliance => 'Electrodoméstico';

  @override
  String get hiFieldTitle => 'Título';

  @override
  String get hiFieldModel => 'Marca, modelo o dónde está la factura';

  @override
  String get hiFieldNote => 'Nota';

  @override
  String get hiFieldPhone => 'Teléfono';

  @override
  String get hiFieldWarranty => 'Garantía hasta…';

  @override
  String hiWarrantyUntil(String date) {
    return 'Garantía hasta el $date';
  }

  @override
  String hiWarrantyExpired(String date) {
    return 'La garantía acabó el $date';
  }

  @override
  String get hiSugWifi => 'Wifi de casa';

  @override
  String get hiSugLandlord => 'Casero';

  @override
  String get hiSugPlumber => 'Fontanero';

  @override
  String get hiSugInsurance => 'Seguro del hogar';

  @override
  String get hiSugBuilding => 'Comunidad';

  @override
  String get hiSugWasher => 'Lavadora';

  @override
  String get hiSugFridge => 'Nevera';

  @override
  String get hiSugBoiler => 'Caldera';

  @override
  String get hiSugBins => 'Días de basura y reciclaje';

  @override
  String get dxTile => 'Descargar mis datos';

  @override
  String get dxTileSub =>
      'Recetas, despensa, plan, compras y más en un archivo';

  @override
  String get dxWorking => 'Preparando tus datos…';

  @override
  String get dxError => 'No se pudieron descargar tus datos';

  @override
  String get fsFacts => 'Datos curiosos';

  @override
  String get stTabMoney => 'Dinero';

  @override
  String get stTabKitchen => 'Cocina';

  @override
  String get fsSecMoney => 'Dinero y compra';

  @override
  String get fsSecKitchen => 'Cocina y despensa';

  @override
  String get fsSecHome => 'Casa';

  @override
  String get fsSecYou => 'Tú';

  @override
  String get fsSecYouNote => 'Solo lo ves tú';

  @override
  String get fsFactBoughtCaption => 'Comprados este mes';

  @override
  String fsFactStoreShare(int count) {
    return '$count de cada 10 tickets';
  }

  @override
  String get fsFactShopDay => 'Tu día de ir a comprar';

  @override
  String fsFactRecord(String place) {
    return 'Ticket récord · $place';
  }

  @override
  String fsFactTopRecipe(int count) {
    return 'Lo que más coméis · $count veces';
  }

  @override
  String get fsFactRescued => 'Salvados de caducar este mes';

  @override
  String fsFactStreak(int best) {
    return 'Días seguidos · tu mejor racha: $best';
  }

  @override
  String fsDayPart(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'De mañanas',
      'afternoon': 'De tardes',
      'other': 'De noches',
    });
    return '$_temp0';
  }

  @override
  String fsFactDayPart(int count) {
    return '$count de cada 10 tareas';
  }

  @override
  String get fsFactDistinct => 'Productos distintos en 6 meses';

  @override
  String get fsFactKcal => 'Kcal de media al día';

  @override
  String fsFactWeight(String date) {
    return 'Desde el $date';
  }

  @override
  String get fsByStore => 'Por supermercado';

  @override
  String fsByStoreFooter(String avg, int count) {
    return 'Ticket medio $avg · $count tickets en 6 meses';
  }

  @override
  String get fsShopDays => 'Qué día compras';

  @override
  String get fsShopDaysFooter => 'Tickets por día de la semana, 6 meses';

  @override
  String get fsPrices => 'Precios que cambian';

  @override
  String get fsPricesFooter =>
      'En el mismo súper, de la primera a la última compra';

  @override
  String fsPriceSince(String before, String now, String date) {
    return '$before → $now · desde $date';
  }

  @override
  String get fsCheaper => 'Dónde sale más barato';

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
  String get fsCheaperFooter => 'Último precio en cada súper';

  @override
  String get fsBoughtMonth => 'Llevas comprado este mes';

  @override
  String get fsBoughtFooter => 'Unidades en tus tickets';

  @override
  String get fsTopRecipes => 'Lo que más coméis';

  @override
  String fsTopRecipesFooter(int now, int before) {
    return 'Platos distintos: $now este mes, $before el pasado';
  }

  @override
  String get fsTopRecipesEmpty =>
      'Planifica comidas y verás vuestros platos estrella.';

  @override
  String get fsWaste => 'Aprovechado y tirado';

  @override
  String get fsRescued => 'Aprovechado';

  @override
  String get fsThrown => 'Tirado';

  @override
  String fsMostThrown(String list) {
    return 'Lo que más se tira: $list';
  }

  @override
  String get fsWasteFooter =>
      'Aprovechado: gastado cuando estaba a punto de caducar';

  @override
  String get fsTaskTop => 'Las tareas que más se hacen';

  @override
  String get fsTaskTopFooter => 'Veces en los últimos 3 meses';

  @override
  String get fsTaskWhen => 'Cuándo se hacen las tareas';

  @override
  String get fsMorning => 'Mañana';

  @override
  String get fsAfternoon => 'Tarde';

  @override
  String get fsNight => 'Noche';

  @override
  String fsTaskWhenFooter(String day) {
    return 'El día que más se hace: $day';
  }

  @override
  String get fsActivity => 'Tu actividad';

  @override
  String get fsActivityFooter =>
      'Tareas hechas y comidas apuntadas, 12 semanas';

  @override
  String fsActivityA11y(int days, int weeks) {
    return '$days días con actividad en $weeks semanas';
  }

  @override
  String get fsStreakNow => 'Racha';

  @override
  String get fsStreakBest => 'Mejor racha';

  @override
  String get fsDaysActive => 'Días activos';

  @override
  String fsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get fsKcal => 'Tus calorías';

  @override
  String get fsKcalFooter => 'Últimos 30 días';

  @override
  String get fsKcalAvg => 'Media';

  @override
  String get fsKcalLogged => 'Apuntados';

  @override
  String get fsKcalOnTarget => 'En objetivo';

  @override
  String get fsGoal => 'Objetivo';

  @override
  String fsMacros(int p, int c, int f) {
    return 'Proteína $p % · Hidratos $c % · Grasa $f %';
  }

  @override
  String fsTopFoods(String list) {
    return 'Lo que más apuntas: $list';
  }

  @override
  String get fsWeight => 'Tu peso';

  @override
  String fsWeightChange(String change, String date) {
    return '$change desde el $date';
  }

  @override
  String get tskSplitTitle => 'Reparto de la semana';

  @override
  String get tskSplitBalanced => 'Equilibrado';

  @override
  String get tskSplitUneven => 'Algo desigual';

  @override
  String tskSplitCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas',
      one: '1 tarea',
    );
    return '$name · $_temp0';
  }

  @override
  String tskDoneOf(int done, int total) {
    return '$done de $total hechas';
  }

  @override
  String tskMaintInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Toca en $days días',
      one: 'Toca mañana',
      zero: 'Toca hoy',
    );
    return '$_temp0';
  }

  @override
  String get warmInList => 'en la lista';

  @override
  String get warmAllDone => 'todo al día';

  @override
  String get warmTapToPlan => 'Toca para planificar';

  @override
  String get hhOwnStores => 'Tus tiendas de barrio';

  @override
  String get hhOwnStoresHint =>
      'Verdulería, carnicería, mercado… Si escaneas un ticket de una tienda nueva, se añade sola.';

  @override
  String get hhOwnStoreName => 'Nombre (p. ej. Frutería Mari)';

  @override
  String get hhOwnStoreAdd => 'Añadir';

  @override
  String get lsTitle => 'Ficha de la tienda';

  @override
  String get lsAddress => 'Dirección';

  @override
  String get lsFindAddress => 'Buscar dirección';

  @override
  String get lsHere => 'Estoy aquí';

  @override
  String get lsOpenMaps => 'Ver en Maps';

  @override
  String get lsPhoto => 'Foto de la tienda';

  @override
  String get lsPhotoAdd => 'Añadir foto';

  @override
  String get lsPhotoChange => 'Cambiar foto';

  @override
  String get lsPhotoRemove => 'Quitar foto';

  @override
  String get lsShared => 'Que salga a quien busque súpers cerca';

  @override
  String get lsSharedHint =>
      'Se ven el nombre y dónde está, nunca quién la añadió. Si compartes precios, sus tickets ayudan a otros (siempre anónimos).';

  @override
  String get lsOnMap => 'En el mapa';

  @override
  String get lsNoPlace => 'Aún sin ubicación';

  @override
  String get lsNotFound => 'No encontramos esa dirección';

  @override
  String get lsRemove => 'Quitar tienda';

  @override
  String stkNewStore(String name) {
    return '«$name» añadida a tus tiendas';
  }

  @override
  String get hhSharePrices => 'Compartir precios de mis tickets';

  @override
  String get hhSharePricesHint =>
      'Ayuda a que todos tengan precios al día, también de tiendas de barrio. Es anónimo: solo se usa la media cuando 3 o más casas compran lo mismo.';

  @override
  String get stEditName => 'Cambiar tu nombre';

  @override
  String get stNameHint => 'Así te verán en tu casa';

  @override
  String get stNameSaved => 'Nombre guardado';

  @override
  String get stSecApp => 'La app';

  @override
  String get stSecAlerts => 'Avisos';

  @override
  String get stSecHome => 'Tu casa';

  @override
  String get stSecData => 'Tus datos';

  @override
  String get stSecAccount => 'Cuenta';

  @override
  String get stSecHelp => 'Ayuda';

  @override
  String get stLanguage => 'Idioma';

  @override
  String get stLanguageAuto => 'El del móvil';

  @override
  String get stSupport => 'Escribir a soporte';

  @override
  String get stSupportSub => 'Dudas, fallos o ideas para la app';

  @override
  String get stPersonalTitle => 'Tu alimentación';

  @override
  String get stPrivacy => 'Privacidad';

  @override
  String get stPrivacySub => 'Qué datos guarda la app y para qué';

  @override
  String get stTerms => 'Condiciones de uso';

  @override
  String get stTermsSub => 'Las normas para usar PrezHome y Pro';

  @override
  String stkCartLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos del carrito no salen en el ticket',
      one: '1 producto del carrito no sale en el ticket',
    );
    return '$_temp0';
  }

  @override
  String get stkCartLeftHint => 'Puede que vengan con otro nombre.';

  @override
  String get stkCartLeftDrop => 'Ya venían en el ticket';

  @override
  String get stkCartLeftSave => 'Guardarlos también';

  @override
  String get stkCartLeftKeep => 'Dejarlos';

  @override
  String get hwTitle => 'Semana de la casa';

  @override
  String hwDaysDone(int n) {
    return '$n de 7';
  }

  @override
  String get hwTodayDone => 'Hoy ya cuenta. Con 6 días se completa.';

  @override
  String get hwTodayPending => 'Tacha una tarea o apunta una comida hoy.';

  @override
  String get hwComplete => '¡Semana completa! Mira tu colección.';

  @override
  String get aisleFruitVeg => 'Frutas y verduras';

  @override
  String get aisleMeatFish => 'Carnes y pescados';

  @override
  String get aisleDairy => 'Lácteos';

  @override
  String get aisleReady => 'Platos preparados';

  @override
  String get aisleBakery => 'Panadería';

  @override
  String get aisleFrozen => 'Congelados';

  @override
  String get aisleTins => 'Conservas';

  @override
  String get aislePastaCereal => 'Pastas y cereales';

  @override
  String get aisleSweets => 'Dulces y snacks';

  @override
  String get aisleDrinks => 'Bebidas';

  @override
  String get aisleHygiene => 'Higiene';

  @override
  String get aisleCleaning => 'Limpieza y hogar';

  @override
  String get aisleSpices => 'Condimentos';

  @override
  String get aisleOther => 'Sin categorizar';

  @override
  String zoneItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos',
      one: '1 producto',
    );
    return '$_temp0';
  }

  @override
  String get bpToFreezer => 'Al congelador';

  @override
  String get bpToFridge => 'A la nevera';

  @override
  String get bpSameDay => 'Lo haces el mismo día';

  @override
  String get bpTodayShort => 'hoy';

  @override
  String bpFreshLine(String days, int minutes) {
    return '$days · $minutes min';
  }

  @override
  String get keepFreezer => 'Congelador';

  @override
  String get keepFridge => 'Nevera';

  @override
  String get keepFresh => 'Al momento';

  @override
  String get keepCardTitle => 'Para cocinar en lote';

  @override
  String get keepChange => 'Cambiar';

  @override
  String get keepSheetTitle => 'Dónde va cada parte';

  @override
  String get keepSheetHint =>
      'Lo que elijas aquí se usa al repartir los tápers.';

  @override
  String keepFreezesBetter(String part) {
    return '$part (mejora)';
  }

  @override
  String keepFridgeOnly(String part, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return '$part ($_temp0)';
  }

  @override
  String keepFreshPart(String part, int minutes) {
    return '$part ($minutes min)';
  }

  @override
  String get keepTipPotato =>
      'La patata queda arenosa al congelar: añádela al recalentar.';

  @override
  String get keepTipBoiledEgg =>
      'El huevo cocido se queda gomoso: ponlo al servir.';

  @override
  String get keepTipCreamSauce =>
      'La nata o el yogur pueden cortarse: remueve al calentar.';

  @override
  String get keepTipMayo => 'Con mayonesa no se congela.';

  @override
  String get keepTipCrispy =>
      'Lo frito pierde lo crujiente: fríelo el mismo día.';

  @override
  String get keepTipRawVeg => 'Lo crudo, el mismo día para que esté fresco.';

  @override
  String get keepTipPasta => 'Cuece la pasta mientras se calienta lo demás.';

  @override
  String get keepTipRice =>
      'El arroz cocido aguanta un día en la nevera: hazlo mientras se calienta lo demás.';

  @override
  String get kindFromTaper => 'Del táper';

  @override
  String homeMakeFresh(String part, int minutes) {
    return 'Haz $part ($minutes min)';
  }

  @override
  String thawRateLine(String name) {
    return '$name descongelado: ¿qué tal estaba?';
  }

  @override
  String thawRateTitle(String name) {
    return '$name: ¿qué tal estaba?';
  }

  @override
  String get thawRateHint =>
      'Era del congelador. Con tu respuesta, la próxima tanda lo guarda donde mejor queda.';

  @override
  String get thawRateGood => 'Bien, como recién hecho';

  @override
  String get thawRateBad => 'Regular, mejor no congelarlo';

  @override
  String thawRateSaved(String name) {
    return 'Hecho: $name irá a la nevera.';
  }

  @override
  String get planStarterRecipes => 'Empezar con recetas caseras';

  @override
  String get shopPlanEmpty =>
      'El plan no tiene comidas para estos días. Hazlo en Comida y la compra sale sola.';

  @override
  String stkFromList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De tu lista: $count productos',
      one: 'De tu lista: 1 producto',
    );
    return '$_temp0';
  }

  @override
  String get stkFromListHint =>
      'Se tachan de la lista al guardar. Desmarca lo que no quieras tachar.';

  @override
  String stkFromListLeft(String qty) {
    return 'Quedan $qty en la lista';
  }

  @override
  String get stkPackSize => 'Tamaño';

  @override
  String get stkPackSizeHint =>
      'Ej.: 500 g o 1,5 L. Lo recordaré la próxima vez';

  @override
  String get rdAddIngredients => 'Añadir ingredientes';

  @override
  String get hhSecHouse => 'La casa';

  @override
  String get hhSecNumbers => 'Dinero y números';

  @override
  String get hhSecPrices => 'Precios';

  @override
  String get stSecForYou => 'Para ti';

  @override
  String get stSecLook => 'Cómo se ve';

  @override
  String get cmDoneTitle => '¡A comer!';

  @override
  String cmDoneSub(int steps, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps pasos',
      one: '1 paso',
    );
    return '$_temp0 en $minutes min';
  }

  @override
  String get cmDoneSave => 'Apuntarlo y descontar de casa';

  @override
  String get cmDoneLater => 'Ahora no';

  @override
  String get cmFinish => 'Terminar';

  @override
  String get swSaveWeek => 'Guardar esta semana';

  @override
  String get swSavedWeeks => 'Semanas guardadas';

  @override
  String swDefaultName(String date) {
    return 'Semana del $date';
  }

  @override
  String get swNameHint => 'Ej.: Semana de invierno';

  @override
  String swSaved(String name) {
    return '«$name» guardada. La tienes en ⋯ > Semanas guardadas.';
  }

  @override
  String get swEmpty =>
      'Aún no has guardado ninguna. Cuando una semana te guste, ⋯ > Guardar esta semana.';

  @override
  String get swPickHint =>
      'Toca una para ponerla en esta semana. Luego cambia a mano lo que quieras.';

  @override
  String swMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas',
      one: '1 comida',
    );
    return '$_temp0';
  }

  @override
  String swApplyTitle(String name) {
    return 'Poner «$name»';
  }

  @override
  String get swApplyHint =>
      'Esta semana ya tiene comidas. ¿Llenas solo los huecos o la sustituyes entera? Las comidas que se repiten se quedan.';

  @override
  String get swFillEmpty => 'Solo huecos';

  @override
  String get swReplace => 'Sustituir';

  @override
  String get swNothingToAdd => 'No había huecos libres para esa semana.';

  @override
  String get phPortion => '¿Cuánto te has comido?';

  @override
  String recAutoName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'winter': 'De invierno',
      'summer': 'De verano',
      'spoon': 'De cuchara',
      'beef': 'Con ternera',
      'chicken': 'Con pollo',
      'pork': 'Con cerdo',
      'fish': 'Pescado y marisco',
      'legumes': 'Legumbres',
      'pasta': 'Pasta',
      'rice': 'Arroces',
      'oven': 'Al horno',
      'airfryer': 'En freidora de aire',
      'other': 'Otras',
    });
    return '$_temp0';
  }

  @override
  String get recAutoTag => 'Automática';

  @override
  String get recYourBook => 'Tu recetario';

  @override
  String get recViewList => 'Lista';

  @override
  String get recViewPhotos => 'Fotos';

  @override
  String get recSortUsual => 'Las que más hacéis';

  @override
  String get recFilterTitle => 'Filtrar recetas';

  @override
  String get recFilterDone => 'Listo';

  @override
  String get recOrganize => 'Organizar';

  @override
  String get recOrganizeTitle => 'Organizar recetario';

  @override
  String get recOrganizeHint =>
      'Arrastra para cambiar el orden y oculta lo que no uses. Es igual para toda tu casa.';

  @override
  String get recOrganizeAutoHint =>
      'Las automáticas las rellena la app sola con tus recetas. Si quieres elegir tú cuáles van, conviértela en tuya desde su menú.';

  @override
  String recSecOwnSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas',
      one: '1 receta',
    );
    return '$_temp0 · tuya';
  }

  @override
  String recSecAutoSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas',
      one: '1 receta',
    );
    return 'Automática · $_temp0';
  }

  @override
  String get recSecOutOfSeason => 'Automática · fuera de temporada';

  @override
  String recSuggestText(int count, String name) {
    return 'Tienes $count recetas que encajan en «$name». ¿Las juntamos en una sección tuya?';
  }

  @override
  String get recSuggestCreate => 'Crear sección';

  @override
  String get recSuggestLater => 'Ahora no';

  @override
  String get recNewSection => 'Nueva sección';

  @override
  String get recSectionNameHint => 'Recetas de la abuela, Cocidos…';

  @override
  String get recSectionName => 'Nombre de la sección';

  @override
  String get recSaveIn => 'Guardar en…';

  @override
  String get recSaveInHint => 'Puede estar en varias a la vez.';

  @override
  String get recSaveInNone =>
      'Aún no tienes secciones tuyas. Crea la primera, por ejemplo «Recetas de la abuela».';

  @override
  String recAlsoAuto(String names) {
    return 'Ya sale sola en: $names.';
  }

  @override
  String get recDone => 'Hecho';

  @override
  String get recSecRename => 'Cambiar nombre';

  @override
  String get recSecAddRecipes => 'Añadir recetas';

  @override
  String get recSecPlan => 'Planificar con estas';

  @override
  String get recSecMakeOwn => 'Hacerla mía';

  @override
  String get recSecHide => 'Ocultar sección';

  @override
  String get recSecDelete => 'Borrar sección';

  @override
  String recSecDeleteConfirm(String name) {
    return '¿Borrar la sección «$name»? Las recetas no se borran.';
  }

  @override
  String recSecRemoveFrom(String name) {
    return 'Quitar de «$name»';
  }

  @override
  String get recSecEmpty =>
      'Aún no tiene recetas. Añádelas aquí o desde cada receta con «Guardar en…».';

  @override
  String recPickTitle(String name) {
    return 'Añadir a «$name»';
  }

  @override
  String recPickSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardar $count recetas',
      one: 'Guardar 1 receta',
      zero: 'Guardar',
    );
    return '$_temp0';
  }

  @override
  String recPlanFocusTitle(String name) {
    return '¿Rehacer el plan dando prioridad a «$name»?';
  }

  @override
  String get recPlanFocusBody =>
      'Eliges para cuánto tiempo y el plan tira sobre todo de estas recetas. Los huecos que no cubran se rellenan con el resto.';

  @override
  String get recPlanFocusGo => 'Elegir fechas';

  @override
  String planFocusOn(String name) {
    return 'Con prioridad para «$name»';
  }

  @override
  String get recShowSection => 'Mostrar';

  @override
  String get recHideSection => 'Ocultar';

  @override
  String get recSecMenu => 'Opciones de la sección';

  @override
  String get ppTitle => 'Foto de la nevera';

  @override
  String get ppMenu => 'Foto de la nevera o la despensa';

  @override
  String get ppMenuHint => 'Revisas lo que sale antes de guardarlo';

  @override
  String get ppStartTitle => 'Haz una foto a la nevera o la despensa';

  @override
  String get ppStartSub =>
      'Saldrá una lista con lo que se ve. Eliges qué guardar, cuántos y dónde.';

  @override
  String get ppLooking => 'Mirando lo que hay…';

  @override
  String get ppCantRead => 'No se pudo leer la foto';

  @override
  String get ppSaveError => 'No se pudo guardar';

  @override
  String get ppReview => 'Revisa lo que se ve';

  @override
  String get ppReviewSub =>
      'Puede faltar algo o haber un nombre mal, y las fechas son aproximadas.';

  @override
  String get ppPlace => 'La foto es de';

  @override
  String get ppNothing =>
      'No se ha reconocido ningún producto. Añádelos a mano.';

  @override
  String get ppAddRow => 'Añadir producto';

  @override
  String get ppChangeZone => 'Cambiar dónde se guarda';

  @override
  String get ppChangeDate => 'Cambiar la fecha';

  @override
  String get ppNoDate => 'Sin fecha';

  @override
  String get ppHave => 'Ya lo tienes';

  @override
  String get ppName => 'Producto';

  @override
  String get ppLess => 'Uno menos';

  @override
  String get ppMore => 'Uno más';

  @override
  String ppExpires(String date) {
    return 'hasta el $date';
  }

  @override
  String ppBestBefore(String date) {
    return 'congelado, hasta el $date';
  }

  @override
  String ppSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardar $count productos en casa',
      one: 'Guardar 1 producto en casa',
    );
    return '$_temp0';
  }

  @override
  String ppAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos guardados en casa',
      one: '1 producto guardado en casa',
    );
    return '$_temp0';
  }

  @override
  String get bwMenu => 'Semana equilibrada a medida';

  @override
  String get bwTitle => 'Semana equilibrada';

  @override
  String get bwExplain =>
      'Te preparo esta semana con recetas nuevas, pensadas para quien vive en casa: edad, objetivo, calorías, alergias y lo que no os gusta. Legumbre, pescado y huevo repartidos y verdura cada día.\n\nSustituye las comidas de esta semana (las que se repiten se quedan) y rehace la compra. Usa 1 semana a medida del mes.';

  @override
  String get bwGo => 'Prepárala';

  @override
  String get bwWorking =>
      'Preparando una semana equilibrada… tarda hasta un minuto.';

  @override
  String bwDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas en tu semana',
      one: '1 comida en tu semana',
    );
    return '$_temp0';
  }

  @override
  String get bwDoneHint =>
      'Son recetas nuevas: no salen en Recetas hasta que las guardes desde la propia receta. Cambia a mano la comida que quieras.';

  @override
  String get bwTrialHint =>
      'Receta nueva de tu semana equilibrada. ¿Te la quedas?';

  @override
  String get bwKeep => 'Guardar';

  @override
  String get bwKept => 'Guardada en tus recetas';

  @override
  String get phEditFood => 'Corregir alimento';

  @override
  String get phLess => '10 g menos';

  @override
  String get phMore => '10 g más';

  @override
  String get onbMe => 'Tú';

  @override
  String onbMeNamed(String name) {
    return '$name (tú)';
  }

  @override
  String get onbMeHint => 'Toca para poner tu nombre';

  @override
  String get onbAddPerson => 'Añadir a alguien';

  @override
  String get onbPersonName => 'Nombre';

  @override
  String get onbYourName => 'Tu nombre';

  @override
  String get onbRemovePerson => 'Quitar';

  @override
  String get onbBornIn => '¿Cuándo nació?';

  @override
  String ageGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Bebé (menos de 3 años)',
      'child': 'Niño o niña (3 a 12)',
      'teen': 'Adolescente',
      'other': 'Adulto',
    });
    return '$_temp0';
  }

  @override
  String ageGroupShort(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Bebé',
      'child': 'Niño o niña',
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
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String get onbYou => 'Tú';

  @override
  String get onbNewPerson => 'Alguien más en casa';

  @override
  String get onbAgeTitle => 'Edad';

  @override
  String ageGroupRange(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'baby': 'Hasta 3 años',
      'child': 'De 3 a 12',
      'teen': 'De 12 a 17',
      'other': '18 o más',
    });
    return '$_temp0';
  }

  @override
  String get onbCookTimeTitle => 'Entre semana, para cocinar tenéis';

  @override
  String get onbAppliancesTitle => 'En la cocina hay';

  @override
  String get onbSummaryEditHint => 'Toca cualquier línea para cambiarla.';

  @override
  String get onbSumGoalsNone => 'Un poco de todo';

  @override
  String get onbSumGoalsSub => 'Lo que quieres quitarte de la cabeza';

  @override
  String get onbSumBasicKitchen => 'Fuego y olla';

  @override
  String get onbSumFoodSub => 'Lo que no se come en casa';

  @override
  String get onbSumNoStores => 'Sin súper elegido';

  @override
  String get fsTitle => 'Primeros pasos';

  @override
  String get fsSubtitle => 'Lo justo para que la app te sirva desde hoy.';

  @override
  String fsProgress(int done, int total) {
    return '$done de $total';
  }

  @override
  String get fsHide => 'Ocultar';

  @override
  String get fsPlan => 'Mira tu semana de comidas';

  @override
  String get fsPlanSub => 'Cambia lo que no te apetezca.';

  @override
  String get fsList => 'Repasa la lista de la compra';

  @override
  String get fsListSub => 'Sale sola del plan. Quita lo que ya tengas.';

  @override
  String get fsPantry => 'Mira qué tienes en casa';

  @override
  String get fsPantrySub => 'Apunta lo que hay y no lo comprarás dos veces.';

  @override
  String get fsInvite => 'Invita a quien vive contigo';

  @override
  String get fsInviteSub => 'Compartiréis plan, lista y tareas.';

  @override
  String get hintComidas =>
      'Aquí está tu semana. Toca una comida para cambiarla o ver la receta.';

  @override
  String get hintCompra =>
      'Lo que tachas va al carrito. Al volver, «Guardar en casa» y pasa a En casa.';

  @override
  String get hintTareas =>
      'Toca una tarea para marcarla hecha. Las que se repiten vuelven solas.';

  @override
  String get hintOk => 'Entendido';

  @override
  String get tourSkip => 'Saltar';

  @override
  String get tourNext => 'Siguiente';

  @override
  String get tourBack => 'Atrás';

  @override
  String get tourDone => 'Empezar';

  @override
  String get tourHoyTitle => 'Hoy';

  @override
  String get tourHoyBody =>
      'Tu día de un vistazo: qué se come, qué toca hacer y qué caduca pronto.';

  @override
  String get tourComidaTitle => 'Comida';

  @override
  String get tourComidaBody =>
      'Tu semana de comidas. Toca una para cambiarla, ver la receta o cocinarla paso a paso.';

  @override
  String get tourListaTitle => 'Lista de la compra';

  @override
  String get tourListaBody =>
      'Sale sola del plan. Lo que tachas va al carrito y, al guardar, pasa a En casa.';

  @override
  String get tourEnCasaTitle => 'En casa';

  @override
  String get tourEnCasaBody =>
      'Lo que tienes por zonas y cuándo caduca, para no comprar dos veces.';

  @override
  String get tourTareasTitle => 'Casa';

  @override
  String get tourTareasBody =>
      'Las tareas y todo lo de casa: mascotas, facturas, plantas o el coche. Lo que se repite vuelve solo.';

  @override
  String get tourMasTitle => 'El botón +';

  @override
  String get tourMasBody =>
      'Para apuntar lo que sea desde cualquier pantalla: algo que falta, una tarea, el ticket del súper o la foto de un plato.';

  @override
  String get tourCasaTitle => 'Y cuando quieras, más';

  @override
  String tourCasaBody(
    String home,
    String extras,
    String settings,
    String help,
  ) {
    return 'Mascotas, facturas, plantas o el coche se encienden en $home > $extras. Este tour está en $settings > $help.';
  }

  @override
  String get stTour => 'Ver el tour de la app';

  @override
  String get stTourSub => 'Un repaso rápido de cada pestaña';

  @override
  String get pqTitle => 'Peques';

  @override
  String get pqAgeTitle => 'Ojo a su edad';

  @override
  String get pqDoctor =>
      'Guía general basada en la AEP y la AESAN. Ante cualquier duda, pregunta a su pediatra.';

  @override
  String pqRule(String rule) {
    String _temp0 = intl.Intl.selectLogic(rule, {
      'milkOnly':
          'Hasta los 6 meses, solo leche (materna o de fórmula). Su pediatra te dirá cuándo empezar con lo demás.',
      'honey': 'Nada de miel antes del año.',
      'saltSugar': 'Sin sal ni azúcar añadidos hasta el año.',
      'cowMilk': 'La leche de vaca, todavía no como bebida (hasta el año).',
      'leafy': 'Ni espinacas ni acelgas antes del año.',
      'bigFish':
          'Nada de pez espada, tiburón, atún rojo ni lucio hasta los 3 años.',
      'bigFishLimit':
          'Pez espada, tiburón, atún rojo o lucio: como mucho 50 g a la semana hasta los 12 años.',
      'nuts':
          'Frutos secos solo molidos o en crema, nunca enteros, hasta los 5 años.',
      'other':
          'Uvas, tomates cherry y aceitunas, siempre cortados en cuartos a lo largo.',
    });
    return '$_temp0';
  }

  @override
  String get pqFoodsTitle => 'Alimentos nuevos';

  @override
  String pqTriedCount(int n, int total) {
    return '$n de $total probados';
  }

  @override
  String get pqFoodsHint =>
      'Toca lo que ya ha probado y verás de un vistazo lo que falta.';

  @override
  String pqFoodGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'allergen': 'Alérgenos',
      'veg': 'Verduras',
      'fruit': 'Frutas',
      'other': 'Y además',
    });
    return '$_temp0';
  }

  @override
  String get pqAllergenHint =>
      'De uno en uno, con unos días entre uno nuevo y el siguiente.';

  @override
  String pqFood(String food) {
    String _temp0 = intl.Intl.selectLogic(food, {
      'egg': 'Huevo',
      'fish': 'Pescado blanco',
      'gluten': 'Gluten (pan, pasta)',
      'dairy': 'Yogur natural',
      'peanut': 'Crema de cacahuete',
      'nuts': 'Frutos secos molidos',
      'soy': 'Soja',
      'sesame': 'Sésamo (tahini)',
      'zucchini': 'Calabacín',
      'carrot': 'Zanahoria',
      'pumpkin': 'Calabaza',
      'broccoli': 'Brócoli',
      'potato': 'Patata',
      'greenBeans': 'Judías verdes',
      'banana': 'Plátano',
      'pear': 'Pera',
      'apple': 'Manzana',
      'avocado': 'Aguacate',
      'orange': 'Naranja',
      'strawberry': 'Fresas',
      'chicken': 'Pollo',
      'beef': 'Ternera',
      'lentils': 'Lentejas',
      'chickpeas': 'Garbanzos',
      'rice': 'Arroz',
      'other': 'Avena',
    });
    return '$_temp0';
  }

  @override
  String get pqBabyTitle => 'Lo del bebé';

  @override
  String get pqBabyHint =>
      'Lo que se acaba sin avisar. Un toque y va a la lista.';

  @override
  String pqBabyItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'diapers': 'Pañales',
      'wipes': 'Toallitas',
      'formula': 'Leche de fórmula',
      'other': 'Crema del pañal',
    });
    return '$_temp0';
  }

  @override
  String get pqAddToList => 'A la lista';

  @override
  String get pqInList => 'En la lista';

  @override
  String pqAdded(String name) {
    return '$name, a la lista';
  }

  @override
  String get pqOpen => 'Abrir Peques';

  @override
  String get stDrawings => 'Dibujos en el día a día';

  @override
  String get stDrawingsSub =>
      'El gato y los dibujos (Hoy, Comida, Compra, Casa). Sin ellos, más sobria.';

  @override
  String homeDayRing(int done, int total) {
    return 'Hoy llevas $done de $total tareas';
  }

  @override
  String get homeDayRingToday => 'hoy';

  @override
  String get onbStyleTitle => '¿Cómo la quieres ver?';

  @override
  String get onbStyleDrawings => 'Con dibujos';

  @override
  String get onbStyleDrawingsSub => 'Hoy y la compra, ilustrados';

  @override
  String get onbStyleSober => 'Sobria';

  @override
  String get onbStyleSoberSub => 'Limpia, solo lo justo';

  @override
  String get onbStyleHint => 'Lo puedes cambiar cuando quieras en Ajustes.';

  @override
  String get dlyTitle => 'Lo de cada día';

  @override
  String get dlyTileSub => 'Lo que haces o tomáis a diario: kéfir, pan, café…';

  @override
  String get dlyEmpty =>
      'Apunta lo que haces o tomáis cada día. La app lo lleva sola: lo descuenta de En casa, lo apunta en el diario y te avisa en la compra antes de que se acabe.';

  @override
  String get dlyAdd => 'Añadir';

  @override
  String get dlyNew => 'Nuevo';

  @override
  String get dlyName => 'Qué es';

  @override
  String get dlyNameHint => 'Kéfir, pan, café…';

  @override
  String get dlyMade => 'Lo hago yo';

  @override
  String get dlyBought => 'Lo compro';

  @override
  String get dlyRecipe => 'Receta';

  @override
  String get dlyRecipeNone => 'Sin receta';

  @override
  String get dlyRecipeHint =>
      'Al marcarlo hecho, gasta sus ingredientes de En casa';

  @override
  String get dlySearchRecipe => 'Buscar receta';

  @override
  String get dlyEvery => 'Cada cuánto lo haces';

  @override
  String dlyEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count días',
      one: 'Todos los días',
    );
    return '$_temp0';
  }

  @override
  String get dlyLess => 'Menos';

  @override
  String get dlyMore => 'Más';

  @override
  String get dlyBatch => 'Cuánto sale cada vez';

  @override
  String get dlyUnit => 'Cómo lo cuentas';

  @override
  String get dlyPortion => 'Cuánto toma cada persona al día';

  @override
  String get dlyWho => 'Quién lo toma';

  @override
  String get dlyMeal => 'Cuándo';

  @override
  String get dlyMe => 'Yo';

  @override
  String get dlyDiary => 'Apuntarlo en mi diario';

  @override
  String get dlyDiarySub => 'Cada día, a su hora';

  @override
  String get dlyKcal => 'Por toma';

  @override
  String get dlyActive => 'Activo';

  @override
  String get dlyActiveSub => 'Apágalo si lo dejas una temporada';

  @override
  String get dlyPaused => 'En pausa';

  @override
  String dlyEach(String qty) {
    return '$qty cada uno';
  }

  @override
  String dlyPeople(int count) {
    return '$count personas';
  }

  @override
  String dlyDeleteQ(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get dlyDone => 'Hecho';

  @override
  String get dlyDue => 'Toca hacerlo hoy';

  @override
  String get dlyMadeToday => 'Hecho hoy';

  @override
  String dlyNext(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toca en $count días',
      one: 'Toca mañana',
    );
    return '$_temp0';
  }

  @override
  String dlyMadeSnack(String name) {
    return '$name: hecho';
  }

  @override
  String dlyUsed(String list) {
    return 'Gastado: $list';
  }

  @override
  String dlyToFridge(String qty) {
    return '$qty a la nevera';
  }

  @override
  String dlyShopFor(String name) {
    return 'Para hacer $name';
  }

  @override
  String get dlyShopDaily => 'Lo tomáis cada día';

  @override
  String get dlyFromRecipe => 'Lo hago cada día';

  @override
  String get xtTile => 'Más cosas de casa';

  @override
  String get xtTileSub => 'Mascotas, facturas y viajes';

  @override
  String get xtTileAll => 'Elige qué apartados se ven';

  @override
  String get xtSheetTitle => '¿Qué más hay en tu casa?';

  @override
  String get xtSheetSub => 'Enciende solo lo que uses. Apagarlo no borra nada.';

  @override
  String get xtPets => 'Mascotas';

  @override
  String get xtPetsSub => 'Comida, veterinario y vacunas';

  @override
  String get xtBills => 'Facturas y contratos';

  @override
  String get xtBillsSub => 'Luz, agua, seguros y renovaciones';

  @override
  String get xtTodayLabel => 'Para la casa';

  @override
  String xtTodayMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count más',
      one: '1 más',
    );
    return '$_temp0';
  }

  @override
  String get xtDueToday => 'Hoy';

  @override
  String get xtDueTomorrow => 'Mañana';

  @override
  String xtDueIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count días',
      one: 'Mañana',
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
      'dog': 'Perro',
      'cat': 'Gato',
      'bird': 'Pájaro',
      'fish': 'Peces',
      'rodent': 'Roedor',
      'other': 'Otra',
    });
    return '$_temp0';
  }

  @override
  String get petAdd => 'Añadir mascota';

  @override
  String petDeleteQ(String name) {
    return '¿Eliminar a $name?';
  }

  @override
  String get petDeleteBody => 'Se borran también sus cuidados.';

  @override
  String get petEmptyTitle => '¿Quién más vive en casa?';

  @override
  String get petEmptyMsg =>
      'Apunta su comida, su veterinario y sus vacunas. Te avisamos cuando toque.';

  @override
  String get petName => 'Nombre';

  @override
  String get petBirth => 'Fecha de nacimiento (opcional)';

  @override
  String get petFood => 'Su comida';

  @override
  String get petFoodHint => 'Pienso, latas, arena…';

  @override
  String get petFoodDays => '¿Cuántos días le dura un paquete?';

  @override
  String petFoodRunsOut(String date) {
    return 'Se acaba hacia el $date';
  }

  @override
  String get petFoodOut => 'Se acaba ya';

  @override
  String get petToShopping => 'A la compra';

  @override
  String petAddedToShopping(String food) {
    return '$food, en la lista de la compra';
  }

  @override
  String get petAddFood => 'Su comida';

  @override
  String get petAddVet => 'Veterinario';

  @override
  String get petVet => 'Veterinario';

  @override
  String get petVetName => 'Clínica o veterinario';

  @override
  String get petCall => 'Llamar';

  @override
  String get petCareAdd => 'Cuidado';

  @override
  String careAddFor(String name) {
    return '¿Qué le toca a $name?';
  }

  @override
  String get careHint => 'Pon las fechas que te diga tu veterinario.';

  @override
  String get careWhat => 'Qué toca';

  @override
  String get careRhythm => 'Se repite';

  @override
  String get careOnce => 'Una vez';

  @override
  String get careYear => 'Cada año';

  @override
  String careEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count meses',
      one: 'Cada mes',
    );
    return '$_temp0';
  }

  @override
  String get careNextPick => '¿Cuándo toca?';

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
    return 'Tocaba el $date';
  }

  @override
  String get careDone => 'Hecho';

  @override
  String careDoneSnack(String title, String date) {
    return '$title, hecho. La próxima, el $date';
  }

  @override
  String careDoneOnce(String title) {
    return '$title, hecho';
  }

  @override
  String get careRabies => 'Vacuna de la rabia';

  @override
  String get careVaccineDog => 'Vacuna polivalente';

  @override
  String get careVaccineCat => 'Vacuna trivalente';

  @override
  String get careDewormIn => 'Desparasitación interna';

  @override
  String get careDewormOut => 'Pipeta o collar';

  @override
  String get careCheckup => 'Revisión en el veterinario';

  @override
  String get careGrooming => 'Peluquería';

  @override
  String billKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'power': 'Luz',
      'water': 'Agua',
      'gas': 'Gas',
      'internet': 'Internet',
      'mobile': 'Móvil',
      'home_insurance': 'Seguro de hogar',
      'car_insurance': 'Seguro del coche',
      'health_insurance': 'Seguro de salud',
      'life_insurance': 'Seguro de vida',
      'rent': 'Alquiler',
      'mortgage': 'Hipoteca',
      'subscription': 'Suscripción',
      'other': 'Otro',
    });
    return '$_temp0';
  }

  @override
  String get billOther => 'Otro';

  @override
  String get billChangeKind => 'Cambiar tipo';

  @override
  String get billCompany => 'Compañía';

  @override
  String get billAmount => 'Importe (€)';

  @override
  String billEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count meses',
      one: 'Al mes',
    );
    return '$_temp0';
  }

  @override
  String get billYear => 'Al año';

  @override
  String get billRenewPick => 'Fecha de renovación (opcional)';

  @override
  String billRenews(String date) {
    return 'Renueva el $date';
  }

  @override
  String billRenewsSoon(String date) {
    return 'Renueva el $date: mira si te conviene';
  }

  @override
  String get billNotice => 'Avisarme antes';

  @override
  String billNoticeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get billPhone => 'Teléfono de atención';

  @override
  String get billRef => 'Nº de contrato o de cliente';

  @override
  String get billCopyRef => 'Copiar nº de contrato';

  @override
  String get billMonthly => 'Fijos al mes';

  @override
  String billYearly(String amount) {
    return 'Unos $amount al año';
  }

  @override
  String get billEmptyTitle => 'Lo que pagas, a mano';

  @override
  String get billEmptyMsg =>
      'Apunta cada factura y cuándo renueva. Te avisamos antes para que mires si te conviene seguir.';

  @override
  String billDeleteQ(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String remCare(String title, String pet) {
    return '$title de $pet: toca hoy';
  }

  @override
  String get remCareBody =>
      'Cuando esté hecho, márcalo y te avisamos la próxima vez.';

  @override
  String remFood(String pet) {
    return 'A $pet le queda poca comida';
  }

  @override
  String remFoodBody(String food) {
    return 'Añádela a la compra: $food.';
  }

  @override
  String remRenewal(String what, String date) {
    return '$what renueva el $date';
  }

  @override
  String get remRenewalBody =>
      'Buen momento para mirar si te conviene seguir o cambiar.';

  @override
  String get onbPetsTitle => 'Hay mascotas en casa';

  @override
  String get onbPetsHint =>
      'Te recordamos su pienso, el veterinario y sus cuidados.';

  @override
  String get xtTrips => 'Nos vamos de viaje';

  @override
  String get xtTripsSub => 'Pausa el plan y prepara la casa';

  @override
  String get awWhen => '¿Cuándo os vais?';

  @override
  String get awEmptyTitle => '¿Os vais unos días?';

  @override
  String get awEmptyMsg =>
      'Pon las fechas: el plan no pondrá comidas esos días, te diremos qué caduca antes de volver y tendrás la lista para cerrar la casa.';

  @override
  String awLeaveIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Os vais en $count días',
      one: 'Os vais mañana',
    );
    return '$_temp0';
  }

  @override
  String get awLeaveTomorrow => 'Os vais mañana';

  @override
  String get awLeaveToday => 'Os vais hoy';

  @override
  String awAwayUntil(String date) {
    return 'De viaje hasta el $date';
  }

  @override
  String awRange(String from, String until, int nights) {
    return 'Del $from al $until · $nights días';
  }

  @override
  String get awWhatChanges =>
      'Esos días el plan no pone comidas y no hay avisos de cocina ni de caducidades.';

  @override
  String get awChangeDates => 'Cambiar fechas';

  @override
  String get awCancel => 'Ya no nos vamos';

  @override
  String get awCancelQ => '¿Quitar el viaje?';

  @override
  String get awCancelBody => 'El plan vuelve a contar con esos días.';

  @override
  String get awBeforeLeaving => 'Gastar o congelar antes de iros';

  @override
  String get awNothingExpires => 'Nada caduca antes de volver.';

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
  String get awCloseHouse => 'Para cerrar la casa';

  @override
  String awChecklistCount(int done, int total) {
    return 'Llevas $done de $total';
  }

  @override
  String get awAddItem => 'Añadir a la lista';

  @override
  String get awPaused => 'Plan y avisos en pausa';

  @override
  String awChk(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'fridge': 'Gastar o congelar lo que caduca',
      'trash': 'Sacar la basura',
      'plants': 'Regar las plantas o pedir que las rieguen',
      'pets': 'Quién cuida de las mascotas',
      'windows': 'Cerrar ventanas y bajar persianas',
      'plugs': 'Desenchufar lo que no haga falta',
      'heating': 'Apagar la calefacción o el aire',
      'water': 'Cerrar la llave del agua y del gas',
      'keys': 'Dejar llaves a alguien de confianza',
      'other': 'Otra cosa',
    });
    return '$_temp0';
  }

  @override
  String get remTripTomorrow => 'Mañana os vais';

  @override
  String get remTripTomorrowBody => 'Repasa la lista para cerrar la casa.';

  @override
  String get remTripBack => 'Hoy volvéis a casa';

  @override
  String get remTripBackBody =>
      'Mira qué hay en casa y haz la compra de vuelta.';

  @override
  String get xtGuests => 'Invitados';

  @override
  String get xtGuestsSub => 'Menú para todos, compra y tareas';

  @override
  String get xtPlants => 'Plantas';

  @override
  String get xtPlantsSub => 'Riego y abono en Casa';

  @override
  String get xtCar => 'Coche';

  @override
  String get xtCarSub => 'ITV, taller, ruedas e impuesto';

  @override
  String carEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count años',
      one: 'Cada año',
    );
    return '$_temp0';
  }

  @override
  String carDeleteQ(String name) {
    return '¿Quitar $name?';
  }

  @override
  String get carDeleteBody =>
      'Se borran también sus revisiones. El seguro sigue en Facturas.';

  @override
  String carInsuranceRenews(String date) {
    return 'Seguro · renueva el $date';
  }

  @override
  String carCareKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'itv': 'ITV',
      'service': 'Revisión del taller',
      'tyres': 'Cambiar ruedas',
      'tax': 'Impuesto de circulación',
      'other': 'Otra cosa',
    });
    return '$_temp0';
  }

  @override
  String get carCareOther => 'Otra cosa';

  @override
  String get carAdd => 'Añadir coche';

  @override
  String get carEmptyTitle => 'Que no se pase la ITV';

  @override
  String get carEmptyMsg =>
      'Apunta el coche y te avisamos de la ITV, el taller, las ruedas y el impuesto antes de que toquen.';

  @override
  String get carName => 'Cómo lo llamáis';

  @override
  String get carNameHint => 'El coche, la furgo, la moto…';

  @override
  String get carPlate => 'Matrícula (opcional)';

  @override
  String carCareAddFor(String name) {
    return '¿Qué le toca a $name?';
  }

  @override
  String get carItvHint =>
      'Pon la fecha de la pegatina. Los primeros 4 años no pasa; luego cada 2 años y desde los 10, cada año.';

  @override
  String get carCareHint =>
      'Pon cuándo toca y cada cuánto. Te avisamos ese día y en Hoy.';

  @override
  String get carAmount => 'Lo que suele costar (€, opcional)';

  @override
  String plantMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'y $count más',
      one: 'y 1 más',
    );
    return '$_temp0';
  }

  @override
  String get plantAnd => 'y';

  @override
  String plantWaterTask(String names) {
    return 'Regar: $names';
  }

  @override
  String plantFeedTask(String names) {
    return 'Abonar: $names';
  }

  @override
  String plantWaterEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Riego cada $count días',
      one: 'Riego a diario',
    );
    return '$_temp0';
  }

  @override
  String plantFeedEvery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abono cada $count días',
      one: 'Abono a diario',
    );
    return '$_temp0';
  }

  @override
  String plantEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count días',
      one: 'A diario',
    );
    return '$_temp0';
  }

  @override
  String get plantAdd => 'Añadir planta';

  @override
  String get plantEmptyTitle => 'Que no se quede ninguna sin regar';

  @override
  String get plantEmptyMsg =>
      'Apunta tus plantas y cada cuánto se riegan. Las tareas de riego y abono aparecen solas en Casa.';

  @override
  String get plantTasksTitle => 'En Casa';

  @override
  String get plantTasksHint =>
      'Las plantas que se riegan igual van en una sola tarea.';

  @override
  String get plantPresetHint =>
      'Elige qué planta es y ponemos su riego habitual. Lo puedes cambiar.';

  @override
  String plantKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'pothos': 'Potos',
      'monstera': 'Monstera',
      'ficus': 'Ficus',
      'calathea': 'Calathea',
      'orchid': 'Orquídea',
      'snake': 'Sansevieria',
      'succulent': 'Suculenta',
      'cactus': 'Cactus',
      'herbs': 'Aromáticas',
      'other': 'Otra',
    });
    return '$_temp0';
  }

  @override
  String get plantName => 'Nombre';

  @override
  String get plantRoom => 'Dónde está (opcional)';

  @override
  String get plantRoomHint => 'Salón, terraza…';

  @override
  String get plantWater => 'Riego';

  @override
  String get plantFeed => 'Abono';

  @override
  String get plantNoFeed => 'Sin abono';

  @override
  String get plantTaskNote =>
      'En invierno suelen pedir menos agua: cámbialo cuando quieras.';

  @override
  String guSavedSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menú en el plan para $count',
      one: 'Menú en el plan para 1',
    );
    return '$_temp0';
  }

  @override
  String get guToShopping => 'Lo que falta, a la compra';

  @override
  String get guNothingMissing => 'Tienes todo en casa o ya en la lista';

  @override
  String guAddedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos a la compra',
      one: '1 producto a la compra',
    );
    return '$_temp0';
  }

  @override
  String guDeleteQ(String title) {
    return '¿Anular «$title»?';
  }

  @override
  String get guDeleteBody =>
      'Se quitan sus platos del plan y las tareas que no estén hechas.';

  @override
  String guMeal(String meal) {
    String _temp0 = intl.Intl.selectLogic(meal, {
      'breakfast': 'Desayuno',
      'lunch': 'Comida',
      'dinner': 'Cena',
      'snack': 'Merienda',
      'other': 'Comida',
    });
    return '$_temp0';
  }

  @override
  String guPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get guCancel => 'Anular';

  @override
  String get guNoMenu => 'Aún sin menú';

  @override
  String guTasksDone(int done, int total) {
    return '$done de $total tareas hechas';
  }

  @override
  String get guAddMenu => 'Poner el menú';

  @override
  String get guAdd => 'Vienen invitados';

  @override
  String get guEmptyTitle => '¿Viene gente a comer?';

  @override
  String get guEmptyMsg =>
      'Di cuándo y cuántos sois, elige el menú y te lo dejamos en el plan, con lo que falta para la compra y las tareas de antes y después.';

  @override
  String get guAddDish => 'Añadir un plato';

  @override
  String guDefaultTitle(String meal) {
    return '$meal con invitados';
  }

  @override
  String guTask(String key, String event) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Limpiar la casa para $event',
      'drinks': 'Comprar bebida y hielo para $event',
      'table': 'Poner la mesa para $event',
      'cook': 'Cocinar para $event',
      'dishes': 'Recoger y fregar después de $event',
      'leftovers': 'Guardar las sobras de $event',
      'other': '$event',
    });
    return '$_temp0';
  }

  @override
  String guTaskChip(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'clean': 'Limpiar la víspera',
      'drinks': 'Bebida y hielo',
      'table': 'Poner la mesa',
      'cook': 'Cocinar',
      'dishes': 'Recoger y fregar',
      'leftovers': 'Guardar sobras',
      'other': 'Otra',
    });
    return '$_temp0';
  }

  @override
  String get guTitle => 'Qué es';

  @override
  String get guTitleHint => 'Cena con los primos, cumple de Leo…';

  @override
  String get guHowMany => 'Cuántos sois';

  @override
  String get guHowManyHint => 'Contando a los de casa';

  @override
  String get guLess => 'Uno menos';

  @override
  String get guMore => 'Uno más';

  @override
  String get guMenu => 'Menú';

  @override
  String guMenuHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Va al plan de ese día para $count personas.',
      one: 'Va al plan de ese día para 1 persona.',
    );
    return '$_temp0';
  }

  @override
  String get guTasks => 'Tareas';

  @override
  String get guTasksHint =>
      'Se apuntan en Casa el día que toca: la víspera, ese día o el siguiente.';

  @override
  String xtGuestsDue(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: '1 persona',
    );
    return '$title · $_temp0';
  }

  @override
  String get remCarBody =>
      'Márcalo hecho en Coche y te avisamos la próxima vez.';

  @override
  String remCarSoon(String title, String car) {
    return 'En una semana: $title ($car)';
  }

  @override
  String get remCarSoonBody => 'Buen momento para pedir cita.';

  @override
  String remGuests(String title) {
    return 'Mañana: $title';
  }

  @override
  String remGuestsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Para $count. Mira el menú, la compra y las tareas.',
      one: 'Para 1. Mira el menú, la compra y las tareas.',
    );
    return '$_temp0';
  }

  @override
  String get medTitle => 'Botiquín';

  @override
  String get medExtraSub => 'Medicinas, caducidad y avisos de toma';

  @override
  String get medZoneSub => 'Medicinas y tiritas';

  @override
  String get medNoDateHint =>
      'Apunta la fecha de la caja y te avisa antes de que caduque';

  @override
  String medRemoved(String name) {
    return '$name, fuera del botiquín';
  }

  @override
  String medLeft(String n) {
    return 'Quedan $n';
  }

  @override
  String get medNoneLeft => 'No queda';

  @override
  String medRunningLow(String name) {
    return 'Se acaba: $name';
  }

  @override
  String medAddedToShopping(String name) {
    return '$name, en la lista (Farmacia)';
  }

  @override
  String get medReminderOn => 'Aviso guardado. Solo lo ves tú';

  @override
  String get medReminderOff => 'Aviso quitado';

  @override
  String medExpired(String month) {
    return 'Caducó en $month';
  }

  @override
  String medExpires(String month) {
    return 'Caduca $month';
  }

  @override
  String get medNoDate => 'Sin fecha';

  @override
  String medReminderTip(String times) {
    return 'Aviso a las $times';
  }

  @override
  String get medActions => 'Opciones';

  @override
  String get medTakeOne => 'Gastar una';

  @override
  String get medRemind => 'Aviso de toma';

  @override
  String get medRemindEdit => 'Cambiar el aviso';

  @override
  String get medAdd => 'Añadir medicamento';

  @override
  String get medEmptyTitle => 'El botiquín, a mano';

  @override
  String get medEmptyMsg =>
      'Apunta lo que tienes en casa y te avisa antes de que caduque o se acabe.';

  @override
  String get medAll => 'Todo';

  @override
  String get medForAll => 'De todos';

  @override
  String get medExpiredNote =>
      'Lo caducado se lleva a la farmacia: allí lo recogen.';

  @override
  String get medNoAdvice =>
      'La app no da consejos médicos. Sigue lo que te digan tu médico o tu farmacéutico.';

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
      other: '$count caducados',
      one: '1 caducado',
    );
    return '$_temp0';
  }

  @override
  String medCountSoon(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caducan pronto',
      one: '1 caduca pronto',
    );
    return '$_temp0';
  }

  @override
  String medCountLow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count se acaban',
      one: '1 se acaba',
    );
    return '$_temp0';
  }

  @override
  String get medAllGood => 'Todo en fecha';

  @override
  String get medName => 'Nombre';

  @override
  String medForm(String form) {
    String _temp0 = intl.Intl.selectLogic(form, {
      'pills': 'Pastillas',
      'syrup': 'Jarabe',
      'sachets': 'Sobres',
      'drops': 'Gotas',
      'cream': 'Crema',
      'spray': 'Spray',
      'inhaler': 'Inhalador',
      'firstaid': 'Curas',
      'other': 'Otro',
    });
    return '$_temp0';
  }

  @override
  String get medPickExpiry => 'Fecha de caducidad';

  @override
  String get medFor => 'Para quién';

  @override
  String get medHowMany => 'Cuánto queda';

  @override
  String get medUnitsLeft => 'Quedan';

  @override
  String get medPackUnits => 'Una caja trae';

  @override
  String get medLowAt => 'Avisar cuando queden';

  @override
  String get medNotes => 'Notas';

  @override
  String get medExpiryTitle => 'Caduca';

  @override
  String get medExpiryHint => 'Viene en la caja como CAD o EXP';

  @override
  String get medRemindTitle => 'Aviso de toma';

  @override
  String get medRemindPrivate => 'Solo lo ves tú';

  @override
  String get medRemindTimes => 'A qué horas';

  @override
  String get medRemindAddTime => 'Añadir hora';

  @override
  String get medDose => 'Qué tomas (opcional)';

  @override
  String get medRemindNoEnd => 'Sin fecha de fin';

  @override
  String medRemindUntil(String date) {
    return 'Hasta el $date';
  }

  @override
  String get medRemindRemove => 'Quitar el aviso';

  @override
  String medNotifTitle(String name) {
    return 'Toca: $name';
  }

  @override
  String get medNotifBody => 'Tu aviso de toma';

  @override
  String medToCabinet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cosas de farmacia, al botiquín',
      one: '1 cosa de farmacia, al botiquín',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoCamera => 'Foto de la caja';

  @override
  String get medPhotoCameraSub => 'Lee el nombre, lo que trae y la caducidad';

  @override
  String get medPhotoGallery => 'Elegir una foto';

  @override
  String get medWriteIt => 'Escribirlo';

  @override
  String get medPhotoNone => 'No se lee ningún medicamento en la foto';

  @override
  String get medPhotoReading => 'Leyendo la caja…';

  @override
  String medPhotoSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guardados en el botiquín',
      one: '1 guardado en el botiquín',
    );
    return '$_temp0';
  }

  @override
  String get medPhotoReview => 'Revisa lo que se lee';

  @override
  String get medPhotoReviewSub =>
      'Toca uno para corregirlo antes de guardarlo.';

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
  String get medPhotoAdds => 'Ya lo tienes: se suma';

  @override
  String medPhotoBox(String n) {
    return 'Trae $n';
  }

  @override
  String get medPhotoNoDate => 'Sin fecha: mírala en la caja';

  @override
  String get homeNumbersTitle => 'Tus números';

  @override
  String get homeNumbersSub => 'La semana de la casa, calorías y gasto';

  @override
  String get shopSyncPlan => 'Actualizar con el plan';

  @override
  String get casaAddMore => 'Añadir más';

  @override
  String get casaYourHome => 'Tu casa';

  @override
  String get casaToDo => 'Por hacer';

  @override
  String get planChipAi => 'Semanas listas';

  @override
  String get planChipMonth => 'Mes';

  @override
  String get planChipSaved => 'Mis semanas';

  @override
  String get frzTitle => 'Mi congelador';

  @override
  String frzReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raciones listas',
      one: '1 ración lista',
    );
    return '$_temp0';
  }

  @override
  String frzLegendDishes(int count) {
    return '$count de platos';
  }

  @override
  String frzLegendKits(int count) {
    return '$count en bolsas';
  }

  @override
  String frzLegendCombos(int count) {
    return '$count para montar';
  }

  @override
  String get frzEmptyTitle => 'Tu congelador, a tu favor';

  @override
  String get frzEmptyMsg =>
      'Guarda tus comidas preparadas, marinados listos para cocinar e ingredientes picados para tener siempre algo a mano.';

  @override
  String get frzSessionTitle => 'Sesión de preparar';

  @override
  String get frzSessionHint => 'La app la arma con tu tiempo y lo que falta';

  @override
  String get frzWeek => 'Esta semana sacas';

  @override
  String get frzThawNight => 'A la nevera la noche antes';

  @override
  String get frzCombos => 'Monta un táper';

  @override
  String get frzCombosHint => 'con lo que ya tienes';

  @override
  String frzComboCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Da para $count tápers',
      one: 'Da para 1 táper',
    );
    return '$_temp0';
  }

  @override
  String get frzComboOwn => 'Montar otro';

  @override
  String get frzUseSoon => 'Gástalo antes';

  @override
  String frzSince(String date) {
    return 'Desde el $date';
  }

  @override
  String get frzToPlan => 'Al plan';

  @override
  String get frzDishes => 'Platos listos';

  @override
  String get frzKits => 'Bolsas para cocinar';

  @override
  String get frzPieces => 'Para combinar';

  @override
  String frzRole(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'kit': 'Bolsa para cocinar',
      'wrapped': 'Envuelto, uno a uno',
      'base': 'Base',
      'protein': 'Proteína',
      'sauce': 'Salsa',
      'veg': 'Verdura',
      'chopped': 'Verdura troceada',
      'other': 'Plato listo',
    });
    return '$_temp0';
  }

  @override
  String frzBags(int bags, int portions) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags bolsas',
      one: '1 bolsa',
    );
    return '$_temp0 · $portions raciones';
  }

  @override
  String frzPortions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raciones',
      one: '1 ración',
    );
    return '$_temp0';
  }

  @override
  String frzOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Y $count productos comprados más, en En casa',
      one: 'Y 1 producto comprado más, en En casa',
    );
    return '$_temp0';
  }

  @override
  String frzEntrySub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raciones listas',
      one: '1 ración lista',
      zero: 'Comidas, marinados e ingredientes',
    );
    return '$_temp0';
  }

  @override
  String get frzComboSub => 'Elige una de cada. Todo sale de tu congelador.';

  @override
  String get frzComboNone => 'Sin';

  @override
  String get frzComboNeed =>
      'Para montar un táper hace falta una base (arroz, pasta) y una proteína en el congelador.';

  @override
  String get frzComboNow => 'Para ahora';

  @override
  String get frzComboFridge => 'A la nevera para mañana';

  @override
  String get frzComboDoneNow => 'Hecho: descontado del congelador';

  @override
  String get frzComboDoneFridge => 'Táper en la nevera para mañana';

  @override
  String frzComboFacts(int kcal, int protein) {
    return '$kcal kcal · $protein g de proteína';
  }

  @override
  String get frzComboMicro => 'Unos 5 min de micro';

  @override
  String get frzAnd => 'y';

  @override
  String frzSessionSub(int minutes) {
    return 'Unos $minutes min';
  }

  @override
  String frzSessionSaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas resueltas para entre semana',
      one: '1 comida resuelta para entre semana',
    );
    return '$_temp0';
  }

  @override
  String frzBestDay(String day) {
    return 'Mejor el $day: es tu día más libre';
  }

  @override
  String get frzTime30 => '30 min';

  @override
  String get frzTime60 => '1 hora';

  @override
  String get frzTime120 => '2 horas';

  @override
  String get frzProcessor => 'Tengo procesadora';

  @override
  String get frzOut => 'Sale de aquí';

  @override
  String get frzOrder => 'En este orden';

  @override
  String frzStepCook(String title, int minutes) {
    return 'Pon a cocinar $title ($minutes min)';
  }

  @override
  String frzStepChop(String list) {
    return 'Pica de una vez: $list';
  }

  @override
  String frzStepChopProc(String list) {
    return 'Tritura de una vez en la procesadora: $list';
  }

  @override
  String frzStepFill(String title, int bags) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: 'Llena $bags bolsas',
      one: 'Llena 1 bolsa',
    );
    return '$_temp0: $title';
  }

  @override
  String get frzStepCool =>
      'Deja enfriar lo cocinado, como mucho 1 hora fuera, y repártelo en raciones';

  @override
  String get frzStepLabel =>
      'Aplana las bolsas y al congelador: la app apunta las fechas';

  @override
  String get frzNew => 'Nueva';

  @override
  String frzShopping(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A la compra ($count)',
      one: 'A la compra (1)',
      zero: 'Tienes de todo',
    );
    return '$_temp0';
  }

  @override
  String frzShoppingDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cosas a la compra',
      one: '1 cosa a la compra',
    );
    return '$_temp0';
  }

  @override
  String get frzDone => 'Hecho, al congelador';

  @override
  String frzDoneMsg(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cosas nuevas en tu congelador',
      one: '1 cosa nueva en tu congelador',
    );
    return '$_temp0';
  }

  @override
  String get frzSessionEmpty => 'En ese tiempo no cabe nada. Prueba con más.';

  @override
  String frzOutKit(int bags, int per) {
    String _temp0 = intl.Intl.pluralLogic(
      bags,
      locale: localeName,
      other: '$bags bolsas',
      one: '1 bolsa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      per,
      locale: localeName,
      other: '$per raciones por bolsa',
      one: '1 ración por bolsa',
    );
    return '$_temp0 · $_temp1 · se cocina otro día';
  }

  @override
  String get frzRemove => 'Quitar';

  @override
  String get frzFill => 'Llenar las bolsas';

  @override
  String frzNoCookTime(int minutes) {
    return '$minutes min · sin cocinar';
  }

  @override
  String get frzLater => 'El día que toque';

  @override
  String get frzToday => 'Hoy';

  @override
  String frzCookMinutes(int minutes) {
    return '$minutes min al fuego';
  }

  @override
  String get frzPrepare => 'Preparar y al congelador';

  @override
  String get frzPrepareTitle => '¿Cuántas raciones van al congelador?';

  @override
  String frzBagSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bolsas de $count raciones',
      one: 'Bolsas de 1 ración',
    );
    return '$_temp0';
  }

  @override
  String get frzPrepared => 'Al congelador. Lo tienes en Mi congelador.';

  @override
  String get frzEditorLabel => 'Para el congelador';

  @override
  String get frzEditorHint =>
      'Una bolsa se llena en crudo y se cocina otro día; una pieza se combina en tápers.';

  @override
  String get frzEditorNone => 'No';

  @override
  String get frzRecipesSection => 'Para el congelador';

  @override
  String get frzPieceHint => 'Se reparte en raciones para montar tápers';

  @override
  String get frzRestock => 'Te queda poco en el congelador';

  @override
  String get frzActionPlan => 'Ponerlo en el plan';

  @override
  String get frzActionRecipe => 'Ver la receta';

  @override
  String get frzWrapped => 'Envueltos, uno a uno';

  @override
  String get frzNoThaw => 'Al horno o al micro, sin descongelar';

  @override
  String frzStepWrap(String title, int count) {
    return 'Envuelve uno a uno en film o papel de aluminio: $title ($count)';
  }

  @override
  String get frzWrappedHint => 'Uno por persona; se calienta sin descongelar';

  @override
  String frzUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unidades',
      one: '1 unidad',
    );
    return '$_temp0';
  }

  @override
  String get frzGroupReady => 'Comidas preparadas';

  @override
  String get frzGroupReadyHint => 'Calentar y comer';

  @override
  String get frzGroupSemi => 'Listo para cocinar';

  @override
  String get frzGroupSemiHint => 'Marinados y bolsas en crudo';

  @override
  String get frzGroupIng => 'Ingredientes y bases';

  @override
  String get frzGroupIngHint => 'Cebolla picada, sofrito, salsas y bases';

  @override
  String get frzFilterAll => 'Todo';

  @override
  String get frzOthersTitle => 'Otros en el congelador';

  @override
  String get frzOthersHint => 'De En casa · toca para organizar';

  @override
  String get frzAdd => 'Añadir';

  @override
  String get frzAddTitle => 'Añadir al congelador';

  @override
  String get frzAddNameHint => 'Ej. Lentejas, pollo marinado, cebolla picada…';

  @override
  String get frzAddSave => 'Guardar en el congelador';

  @override
  String get frzAddSaved => 'Guardado en Mi congelador';

  @override
  String get frzActionUse => 'Usar 1';

  @override
  String get frzActionUsed => 'Descontado del congelador';

  @override
  String get frzActionAddOne => 'Añadir 1 más';

  @override
  String get frzActionMove => 'Tipo en el congelador';

  @override
  String get frzActionDelete => 'Quitar del congelador';

  @override
  String get frzIdeasTitle => 'Ideas para preparar';

  @override
  String get frzPickMore => 'Añadir otra idea';

  @override
  String get frzPickerTitle => 'Elegir qué preparar';

  @override
  String get frzPreviewIngredients => 'Ingredientes';

  @override
  String get frzPreviewSteps => 'Cómo prepararlo';

  @override
  String get frzPreviewRecipeNote =>
      'Al guardar en el congelador se añadirá también a tus recetas.';

  @override
  String get frzShoppingSheetTitle => 'Ingredientes que te faltan';

  @override
  String frzShoppingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadir $count a la compra',
      one: 'Añadir 1 a la compra',
    );
    return '$_temp0';
  }

  @override
  String get adTitle => 'Adaptar receta';

  @override
  String get adEntryHint => 'Cambia ingredientes, dieta o picante';

  @override
  String adEntryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Te faltan $count: cámbialos por lo que tienes',
      one: 'Te falta 1: cámbialo por lo que tienes',
    );
    return '$_temp0';
  }

  @override
  String get adMissingTitle => 'No tengo';

  @override
  String get adMissingHint => 'Lo cambio por algo que tengas en casa.';

  @override
  String get adGoalsTitle => 'Hazla';

  @override
  String adGoal(String goal) {
    String _temp0 = intl.Intl.selectLogic(goal, {
      'vegetarian': 'Vegetariana',
      'vegan': 'Vegana',
      'glutenFree': 'Sin gluten',
      'lactoseFree': 'Sin lactosa',
      'lighter': 'Más ligera',
      'moreProtein': 'Más proteína',
      'lessSpicy': 'Menos picante',
      'quicker': 'Más rápida',
      'kids': 'Para peques',
      'cheaper': 'Más barata',
      'other': 'Otra',
    });
    return '$_temp0';
  }

  @override
  String get adNote => 'Otra cosa (opcional)';

  @override
  String get adGo => 'Adaptar';

  @override
  String get adCost => 'Gasta 1 uso del mes.';

  @override
  String get adWorking => 'Adaptando la receta…';

  @override
  String get adResultTitle => 'Así queda';

  @override
  String get adIngredients => 'Ver todos los ingredientes';

  @override
  String get adSaveNew => 'Guardar como receta nueva';

  @override
  String get adReplace => 'Cambiar esta receta';

  @override
  String get adReplaceTitle => '¿Cambiar la receta?';

  @override
  String get adReplaceBody =>
      'La versión de ahora se pierde. Para conservar las dos, guárdala como receta nueva.';

  @override
  String get adSavedNew => 'Guardada como receta nueva';

  @override
  String get adReplaced => 'Receta cambiada';

  @override
  String get ptTitle => 'Semanas listas';

  @override
  String get ptHint =>
      'Recetas nuevas para quien vive en casa. Cambia las comidas de esta semana (las que se repiten se quedan) y rehace la compra. Gasta 1 uso del mes.';

  @override
  String ptName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Equilibrada',
      'cheap': 'Barata',
      'quick': 'Rápida',
      'protein': 'Alta en proteína',
      'veggie': 'Vegetariana',
      'light': 'Ligera',
      'noOven': 'Sin horno',
      'lunchbox': 'Para el táper',
      'kids': 'Para peques',
      'pantry': 'Con lo de casa',
      'other': 'Semana',
    });
    return '$_temp0';
  }

  @override
  String ptBlurb(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'balanced': 'Legumbre, pescado y verdura bien repartidos',
      'cheap': 'De temporada y sin que sobre nada',
      'quick': 'Todo en 30 minutos o menos',
      'protein': '30 g o más por plato',
      'veggie': 'Sin carne ni pescado',
      'light': 'Menos calorías y cenas suaves',
      'noOven': 'Sartén, olla o microondas',
      'lunchbox': 'Comidas que aguantan para llevar',
      'kids': 'Platos que gustan a los niños',
      'pantry': 'Gasta lo que tienes y compra poco',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String ptWorking(String name) {
    return 'Preparando la semana «$name»… tarda hasta un minuto.';
  }

  @override
  String roomName(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Cocina',
      'bathroom': 'Baño',
      'bedroom': 'Dormitorio',
      'living': 'Salón',
      'laundry': 'Lavadero',
      'outside': 'Terraza y jardín',
      'other': 'Toda la casa',
    });
    return '$_temp0';
  }

  @override
  String get roomSection => 'Por habitación';

  @override
  String get roomOther => 'Otra habitación';

  @override
  String get roomPick => '¿Qué habitación?';

  @override
  String roomDueToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count para hoy',
      one: '1 para hoy',
    );
    return '$_temp0';
  }

  @override
  String roomDoneOf(int done, int total) {
    return '$done de $total hoy';
  }

  @override
  String get roomUpToDate => 'Al día';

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
  String get roomTasks => 'Tareas';

  @override
  String get roomNoTasks => 'Aún no hay tareas aquí.';

  @override
  String get roomNewTask => 'Nueva tarea aquí';

  @override
  String repasoTitle(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen': 'Repaso de la cocina',
      'bathroom': 'Repaso del baño',
      'bedroom': 'Repaso del dormitorio',
      'living': 'Repaso del salón',
      'laundry': 'Repaso del lavadero',
      'outside': 'Repaso de la terraza',
      'other': 'Repaso de la casa',
    });
    return '$_temp0';
  }

  @override
  String repasoSteps(String zone) {
    String _temp0 = intl.Intl.selectLogic(zone, {
      'kitchen':
          'Recoger la encimera: platos al lavavajillas, cada cosa a su sitio|Limpiar la vitro|Pasar un paño a la encimera y la mesa|Vaciar y secar el fregadero|Sacar la basura si está llena|Barrer el suelo',
      'bathroom':
          'Ventilar|Recoger: toallas a su sitio, ropa al cesto|Lavabo y grifo|Espejo|Váter|Ducha o bañera: pasar la rasqueta|Barrer y fregar el suelo',
      'bedroom':
          'Abrir cortinas y ventilar|Hacer la cama|Mesillas: vasos a la cocina, papeles a la basura, superficie limpia|Ropa a su sitio: la sucia al cesto|Cómoda: despejar y pasar un paño|Quitar el polvo',
      'living':
          'Ventilar|Recoger: cada cosa a su sitio|Cojines y mantas en su sitio|Mesa: despejar y pasar un paño|Quitar el polvo|Aspirar',
      'laundry':
          'Poner o tender la lavadora|Doblar y guardar la ropa seca|Limpiar el filtro de la secadora|Ordenar los productos',
      'outside':
          'Recoger|Regar las plantas|Limpiar la mesa y las sillas|Barrer',
      'other': 'Ventilar|Recoger|Quitar el polvo|Aspirar',
    });
    return '$_temp0';
  }

  @override
  String repasoInfo(int steps, int minutes) {
    return '$steps pasos · unos $minutes min';
  }

  @override
  String get repasoStart => 'Empezar repaso';

  @override
  String get repasoAdd => 'Añadir repaso';

  @override
  String get repasoAddHint =>
      'Una lista corta para dejarla lista en unos minutos. Puedes cambiar los pasos.';

  @override
  String repasoAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Repaso hace $days días',
      one: 'Repaso hecho ayer',
      zero: 'Repaso hecho hoy',
    );
    return '$_temp0';
  }

  @override
  String get repasoNever => 'Sin repasar todavía';

  @override
  String repasoLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count',
      one: 'Queda 1',
      zero: 'Todo hecho',
    );
    return '$_temp0';
  }

  @override
  String get repasoFinish => 'Terminar repaso';

  @override
  String get repasoFinishEarly => 'Terminar aunque falte algo';

  @override
  String get tskWhere => '¿Dónde?';

  @override
  String get tskSteps => 'Pasos del repaso';

  @override
  String get tskStepsHint =>
      'Uno por línea. «Mesilla: vasos a la cocina» añade detalle.';

  @override
  String tskStepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasos',
      one: '1 paso',
    );
    return '$_temp0';
  }

  @override
  String get hiDocuments => 'Papeles';

  @override
  String get hiFieldDocument => 'Qué papel es';

  @override
  String get hiFieldLocation => 'Dónde está el original';

  @override
  String get hiFieldBackup => 'Dónde está la copia';

  @override
  String get hiFieldExpiry => 'Fecha de caducidad';

  @override
  String hiExpires(String date) {
    return 'Caduca el $date';
  }

  @override
  String hiExpired(String date) {
    return 'Caducó el $date';
  }

  @override
  String hiCopyAt(String where) {
    return 'Copia: $where';
  }

  @override
  String hiDocGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'identity': 'Identidad',
      'health': 'Salud',
      'money': 'Dinero y seguros',
      'home': 'Casa y coche',
      'other': 'Otros',
    });
    return '$_temp0';
  }

  @override
  String hiDocPreset(String doc) {
    String _temp0 = intl.Intl.selectLogic(doc, {
      'dni': 'DNI',
      'passport': 'Pasaporte',
      'license': 'Carnet de conducir',
      'health': 'Tarjeta sanitaria',
      'family': 'Libro de familia',
      'deeds': 'Escrituras de la casa',
      'car': 'Permiso de circulación',
      'other': 'Papel',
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
  String get remDocBody => 'Pide cita para renovarlo con tiempo.';

  @override
  String kidSnackProduct(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'bocadillo': 'Pan de bocadillo',
      'sandwich': 'Pan de molde',
      'fruta': 'Fruta',
      'yogur': 'Yogur bebible',
      'galletas': 'Galletas',
      'york': 'Jamón cocido',
      'pavo': 'Pechuga de pavo',
      'queso': 'Queso en lonchas',
      'serrano': 'Jamón serrano',
      'tortilla': 'Huevos',
      'other': 'Chorizo',
    });
    return '$_temp0';
  }

  @override
  String kidSnackItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'bocadillo': 'Bocadillo',
      'sandwich': 'Sándwich',
      'fruta': 'Fruta',
      'yogur': 'Yogur',
      'other': 'Galletas',
    });
    return '$_temp0';
  }

  @override
  String kidFilling(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Jamón york',
      'pavo': 'Pavo',
      'queso': 'Queso',
      'serrano': 'Jamón serrano',
      'tortilla': 'Tortilla',
      'other': 'Chorizo',
    });
    return '$_temp0';
  }

  @override
  String kidSandwichItem(String filling) {
    String _temp0 = intl.Intl.selectLogic(filling, {
      'york': 'Bocadillos de jamón york',
      'pavo': 'Bocadillos de pavo',
      'queso': 'Bocadillos de queso',
      'serrano': 'Bocadillos de jamón serrano',
      'tortilla': 'Bocadillos de tortilla',
      'chorizo': 'Bocadillos de chorizo',
      'other': 'Bocadillos',
    });
    return '$_temp0';
  }

  @override
  String get kidSchoolTitle => 'Comedor';

  @override
  String kidHolidaysUntil(String date) {
    return 'De vacaciones hasta el $date';
  }

  @override
  String get kidHolidaysHint =>
      'Sin comedor, almuerzo ni extraescolares hasta ese día.';

  @override
  String get kidHolidaysEnd => 'Ya hay cole';

  @override
  String get kidSnackTitle => 'Almuerzo para el cole';

  @override
  String get kidSnackDays => 'Qué días';

  @override
  String get kidSnackWhat => 'Qué se lleva';

  @override
  String get kidSnackFillings => 'Relleno';

  @override
  String kidFrozenCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bocadillos congelados',
      one: '1 bocadillo congelado',
      zero: 'Ningún bocadillo congelado',
    );
    return '$_temp0';
  }

  @override
  String get kidFrozenAdd => 'Apuntar';

  @override
  String get kidFrozenHow =>
      'Envuélvelos uno a uno, sin lechuga, tomate ni mayonesa. Aguantan un mes. Sácalo por la mañana y a la hora del recreo está listo.';

  @override
  String get kidFrozenSave => 'Guardar en el congelador';

  @override
  String kidFrozenSaved(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bocadillos en el congelador',
      one: '1 bocadillo en el congelador',
    );
    return '$_temp0';
  }

  @override
  String get kidHowMany => 'Cuántos';

  @override
  String get kidActivitiesTitle => 'Extraescolares';

  @override
  String get kidActivitiesEmpty => 'Salen en Hoy el día que toca.';

  @override
  String get kidActivityAdd => 'Añadir extraescolar';

  @override
  String get kidActivityName => 'Qué es';

  @override
  String get kidActivityDays => 'Qué días';

  @override
  String get kidActivityTime => 'A qué hora';

  @override
  String get kidActivityNoTime => 'Sin hora';

  @override
  String get kidActivityBring => 'Qué hay que llevar (opcional)';

  @override
  String kidActivityDelete(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String kidActivitySuggest(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'natacion': 'Natación',
      'futbol': 'Fútbol',
      'ingles': 'Inglés',
      'musica': 'Música',
      'baile': 'Baile',
      'other': 'Judo',
    });
    return '$_temp0';
  }

  @override
  String kidActivityLine(String name, String kid, String time) {
    return '$name de $kid a las $time';
  }

  @override
  String kidActivityLineNoTime(String name, String kid) {
    return 'Hoy $name de $kid';
  }

  @override
  String kidActivityBringLine(String what) {
    return 'Llevar: $what';
  }

  @override
  String kidSandwichToday(String names) {
    return 'Saca del congelador el bocadillo de $names';
  }

  @override
  String kidSandwichTomorrow(String names) {
    return 'Mañana: bocadillo del congelador para $names';
  }

  @override
  String get kidSandwichTaken => 'Sacado del congelador';

  @override
  String kidSnackToday(String names, String what) {
    return 'Almuerzo de $names: $what';
  }

  @override
  String get kidPlanSnack => 'Almuerzo del cole';

  @override
  String kidPlanCanteen(String names) {
    return 'Comedor: $names';
  }

  @override
  String remSandwich(String names) {
    return 'Saca el bocadillo de $names';
  }

  @override
  String get remSandwichBody =>
      'Del congelador a la mochila: al recreo estará listo.';

  @override
  String remActivityBody(String what) {
    return 'Recuerda: $what';
  }

  @override
  String kidSnackWith(String item, String filling) {
    return '$item de $filling';
  }

  @override
  String get kidOther => 'Otro…';

  @override
  String get kidOtherSnack => '¿Qué más se lleva?';

  @override
  String get kidOtherFilling => 'Otro relleno';

  @override
  String kidSandwichCustom(String filling) {
    return 'Bocadillos de $filling';
  }

  @override
  String get kidFrozenSheetTitle => 'Bocadillos congelados';

  @override
  String get kidWeekTitle => 'Su semana';

  @override
  String get kidWeekHint => 'Toca un día para cambiarlo';

  @override
  String get kidAtHome => 'En casa';

  @override
  String get kidSnackShort => 'Almuerzo';

  @override
  String get kidSnackNone => 'No se lleva almuerzo';

  @override
  String get kidTapToSet => 'Toca para elegir';

  @override
  String get kidSnackStop => 'No se lleva nada';

  @override
  String get kidHolidaysTitle => 'Vacaciones';

  @override
  String get kidSchoolOn => 'Hay cole';

  @override
  String get kidHolidaysTap => 'Toca si está de vacaciones';

  @override
  String shopCartCount(int count) {
    return '$count en el carro';
  }

  @override
  String get shopCompareShort => 'Comparar';

  @override
  String get tskStartTypical => 'Empezar con las de siempre';

  @override
  String get savedSharesTitle => 'Recetas que guardaste';

  @override
  String get savedSharesHint =>
      'Las guardaste desde Compartir sin salir de la app. Impórtalas cuando quieras.';

  @override
  String get savedSharesLater => 'Luego';

  @override
  String get kidCanteenAsk => '¿Come en el comedor entre semana?';

  @override
  String get kidCanteenWeekdays => 'Sí, entre semana';

  @override
  String get kidCanteenNever => 'No, en casa';

  @override
  String get shopRangeTitle => '¿Para cuántos días?';

  @override
  String get shopRangeHint =>
      'La lista trae lo que piden las comidas del plan en esos días.';

  @override
  String get shopRangeTwo => 'Hoy y mañana';

  @override
  String get shopRangeThree => 'Los próximos 3 días';

  @override
  String get shopRangeWeek => 'Toda la semana';

  @override
  String get avPhotoGallery => 'Tu foto';

  @override
  String get avPhotoCamera => 'Hacer foto';

  @override
  String get hiFieldOwner => '¿De quién es?';

  @override
  String get hiOwnerHome => 'De la casa';

  @override
  String hiOwnerOf(String name) {
    return 'De $name';
  }

  @override
  String get billPayDay => 'Día de cobro';

  @override
  String get billPayDayNone => 'Sin día fijo';

  @override
  String billPaysOn(int day) {
    return 'Se cobra el día $day';
  }

  @override
  String modPetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mascotas',
      one: '1 mascota',
    );
    return '$_temp0';
  }

  @override
  String get modPetsSub => 'Comida, vacunas y veterinario, a mano';

  @override
  String modCarsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coches',
      one: '1 coche',
    );
    return '$_temp0';
  }

  @override
  String get modCarsSub => 'ITV, seguro y revisiones sin sustos';

  @override
  String modGuestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas con invitados',
      one: '1 comida con invitados',
      zero: 'Nada a la vista',
    );
    return '$_temp0';
  }

  @override
  String get modGuestsSub => 'Menú, compra y tareas de cada comida';

  @override
  String modBillsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facturas y contratos',
      one: '1 factura o contrato',
    );
    return '$_temp0';
  }

  @override
  String get modBillsSub => 'Lo que pagas y cuándo renueva';

  @override
  String get warmNothingSoon => 'todo en fecha';

  @override
  String get casaAlsoForHome => 'Para tu casa también';

  @override
  String get casaTurnOn => 'Activar';

  @override
  String get casaManage => 'Añadir o quitar apartados';

  @override
  String get loginCheckEmailTitle => 'Mira tu correo';

  @override
  String loginCheckEmailBody(String email) {
    return 'Te hemos enviado un enlace a $email. Ábrelo desde este móvil y entrarás directamente.';
  }

  @override
  String get loginCheckEmailDone => 'Ya lo he confirmado';

  @override
  String get loginEmailResend => 'Reenviar el correo';

  @override
  String get loginEmailResent => 'Te lo hemos vuelto a enviar.';

  @override
  String planPastEmpty(String meals) {
    return 'Ya pasó sin apuntar: $meals';
  }

  @override
  String get planPastEmptyAdd => 'Apuntar';

  @override
  String get planFillThisDay => 'Rellenar este día';

  @override
  String planFillDays(int count) {
    return 'Rellenar estos $count días';
  }

  @override
  String tskSplitFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas sin asignar',
      one: '1 tarea sin asignar',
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
      other: '$count tareas repartidas, a partes iguales',
      one: '1 tarea repartida',
    );
    return '$_temp0';
  }

  @override
  String homeFreezeFirst(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Congélalos ya: $names. Caducan antes del día del plan',
      one: 'Congélalo ya: $names. Caduca antes del día del plan',
    );
    return '$_temp0';
  }

  @override
  String get homeFreezeFirstSub => 'Pásalo al congelador y sácalo la víspera';

  @override
  String get homeJoinName => 'Tu nombre';

  @override
  String get homeJoinNameNeeded =>
      'Dinos tu nombre para que en casa sepan quién eres';

  @override
  String get cmTimeUp => 'Se acabó el tiempo';

  @override
  String get cmResume => 'Seguir cocinando';

  @override
  String get cmLateAlarm => 'Con el móvil bloqueado puede sonar con retraso.';

  @override
  String get cmAllow => 'Permitir';

  @override
  String get cmLess => 'Menos tiempo';

  @override
  String get cmMore => 'Más tiempo';

  @override
  String voiceLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Quedan $minutes minutos',
      one: 'Queda 1 minuto',
    );
    return '$_temp0.';
  }

  @override
  String get cmNextShort => 'Siguiente';

  @override
  String cmSetTimer(int minutes) {
    return 'Poner $minutes min';
  }

  @override
  String get homeCookedDone => 'Ya está hecha';

  @override
  String get pcPlanDeducted => 'El plan ya lo descontó de En casa a su hora.';

  @override
  String get fsTasks => 'Pon las tareas de casa';

  @override
  String get fsTasksSub =>
      'Empieza con las de siempre y quita las que no hagáis.';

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
