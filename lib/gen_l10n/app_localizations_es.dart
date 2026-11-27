// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Códice';

  @override
  String get codyTitle => 'cody';

  @override
  String get codySubtitle => 'Encuentra nuevas historias deslizando el dedo';

  @override
  String get publish => 'Publicar';

  @override
  String get selectStoryOptional => '1. Seleccione Historia (Opcional)';

  @override
  String get noStoryNeeded =>
      'No es necesario que vincules tu publicación a una historia.';

  @override
  String get independentPost => 'Publicación independiente';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get sendMessage => 'Enviar como mensaje';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\n¡Descubrí a este gran Cody en la aplicación Codex! ✨\nDescargar ahora: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'crear cody';

  @override
  String get livePreview => 'VISTA PREVIA EN VIVO';

  @override
  String get quoteHint => 'Escribe una cita sorprendente aquí...';

  @override
  String get gradientPresets => 'Ajustes preestablecidos de degradado';

  @override
  String get codySuccess => '¡Cody agregó con éxito! 🎉';

  @override
  String get codyEmpty => 'Ningún Cody todavía.';

  @override
  String get saved => 'Guardado';

  @override
  String get savedTeasersSubtitle => 'Tus publicaciones guardadas';

  @override
  String get noSavedTeasers => 'Aún no has guardado ninguna publicación.';

  @override
  String get readingList => 'MI LISTA DE LECTURA';

  @override
  String get premiumMembership => 'Membresía Premium';

  @override
  String get premiumBenefit => 'Lectura y escritura ilimitadas';

  @override
  String get readingHistory => 'Historia de la lectura';

  @override
  String get coinStore => 'Tienda de monedas';

  @override
  String get dayMode => 'Modo día';

  @override
  String get nightMode => 'Modo nocturno';

  @override
  String get helpSupport => 'Ayuda y soporte';

  @override
  String get shareApp => 'Compartir aplicación';

  @override
  String get viewProfile => 'Ir al Perfil';

  @override
  String get shareAppText =>
      'Codex - Plataforma de lectura y escritura de cuentos\n\nDescubre miles de historias, ¡escribe la tuya propia!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Descubrir';

  @override
  String get noDiscoverContent => 'Aún no hay contenido por descubrir.';

  @override
  String sharedTeaser(String title) {
    return 'Compartió un Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Enviado a $name';
  }

  @override
  String get sendToFriend => 'Enviar a un amigo';

  @override
  String get searchFriend => 'Buscar amigos...';

  @override
  String get ok => 'Aceptar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String error(String errorMessage) {
    return 'Error: $errorMessage';
  }

  @override
  String get loading => 'Cargando...';

  @override
  String get trendingStories => 'Historias en Tendencia 🔥';

  @override
  String get bestOfWeek => 'Lo Mejor de la Semana';

  @override
  String get bestOfWeekDesc => 'Lo más leído de esta semana';

  @override
  String get hiddenGems => 'Joyas Ocultas';

  @override
  String get hiddenGemsDesc => 'Obras maestras esperando ser descubiertas';

  @override
  String get shortAndSweet => 'Corto y Dulce';

  @override
  String get shortAndSweetDesc =>
      'Historias que puedes terminar de una sentada';

  @override
  String get featuredCollections => 'Colecciones Destacadas';

  @override
  String get freshAuthors => 'AUTORES NUEVOS 🌟';

  @override
  String get waitingToBeDiscovered => 'POR DESCUBRIR 💎';

  @override
  String get whatsYourMood => '¿Cuál es tu estado de ánimo?';

  @override
  String get moodSad => 'Triste';

  @override
  String get moodExciting => 'Emocionante';

  @override
  String get moodRomantic => 'Romántico';

  @override
  String get moodScary => 'Terrorífico';

  @override
  String get moodRelaxing => 'Relajante';

  @override
  String get moodMysterious => 'Misterioso';

  @override
  String get moodFunny => 'Divertido';

  @override
  String get processing => 'Procesando...';

  @override
  String get save => 'Guardar';

  @override
  String get update => 'Actualizar';

  @override
  String get add => 'Agregar';

  @override
  String get close => 'Cerrar';

  @override
  String get send => 'Enviar';

  @override
  String get share => 'Compartir';

  @override
  String get message => 'Mensaje';

  @override
  String get linkCopied => 'Enlace copiado al portapapeles';

  @override
  String get edit => 'Editar';

  @override
  String get remove => 'Quitar';

  @override
  String get unknown => 'Desconocido';

  @override
  String get status => 'Estado';

  @override
  String get reject => 'Rechazar';

  @override
  String get pay => 'Pagar';

  @override
  String get price => 'Precio';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get all => 'Todo';

  @override
  String loginFailed(String error) {
    return 'Error de inicio de sesión: $error';
  }

  @override
  String generalError(String message) {
    return 'Error General: $message';
  }

  @override
  String get googleUser => 'Usuario de Google';

  @override
  String get defaultBioReader => '¡Hola, soy un nuevo lector!';

  @override
  String get defaultBioWriter => '¡Hola, soy un nuevo escritor!';

  @override
  String get fillAllFields => 'Por favor, complete todos los campos.';

  @override
  String get ageRestrictionError =>
      'Debes tener al menos 13 años para usar la aplicación.';

  @override
  String get unknownError => 'Ocurrió un error, por favor inténtalo de nuevo.';

  @override
  String get login => 'Iniciar Sesión';

  @override
  String get signup => 'Registrarse';

  @override
  String get email => 'Correo Electrónico';

  @override
  String get invalidEmail => 'Has ingresado un correo electrónico no válido.';

  @override
  String get username => 'Nombre de Usuario';

  @override
  String get usernameHint => 'Ej: ratondebiblioteca';

  @override
  String get usernameLengthError => 'Mínimo 4 caracteres.';

  @override
  String get usernameSpaceError => 'No puede contener espacios.';

  @override
  String get password => 'Contraseña';

  @override
  String get passwordLengthError => 'Mínimo 6 caracteres.';

  @override
  String get gender => 'Género';

  @override
  String get female => 'Mujer';

  @override
  String get male => 'Hombre';

  @override
  String get preferNotToSay => 'Prefiero no decirlo';

  @override
  String get birthDate => 'Fecha de Nacimiento';

  @override
  String get select => 'Seleccionar';

  @override
  String get or => 'o';

  @override
  String get google => 'google';

  @override
  String get noAccountSignup => '¿No tienes cuenta? Regístrate';

  @override
  String get haveAccountLogin => '¿Ya tienes cuenta? Inicia Sesión';

  @override
  String get oneLastStep => '¡Un último paso! 🎉';

  @override
  String get completeInfoToContinue =>
      'Completa tu información para continuar.';

  @override
  String get chooseUsername => 'Elige un Nombre de Usuario';

  @override
  String get completeRegistration => 'Completar Registro';

  @override
  String get loginNeededTitle => 'Iniciar sesión requerido';

  @override
  String get loginNeededSubtitle =>
      'Debes iniciar sesión para realizar esta acción.';

  @override
  String get signInWithGoogle => 'Iniciar sesión con Google';

  @override
  String get signInWithApple => 'Iniciar sesión con Apple';

  @override
  String get otherLoginOptions => 'Otras opciones de inicio de sesión';

  @override
  String get writerPortal => 'Portal del Escritor';

  @override
  String get continuingStories => 'EN CURSO';

  @override
  String get completedStories => 'COMPLETADAS';

  @override
  String get saving => 'GUARDANDO...';

  @override
  String get storyPublished => '¡HISTORIA PUBLICADA!';

  @override
  String get draftCreated => '¡BORRADOR CREADO!';

  @override
  String get writeNewStory => 'ESCRIBIR NUEVA HISTORIA';

  @override
  String get noCompletedStories => 'No se encontraron historias completadas.';

  @override
  String get noStoriesYet => 'Aún no hay historias.';

  @override
  String get untitled => 'Sin título';

  @override
  String get draft => 'Borrador';

  @override
  String get createNewStory => 'Crear Nueva Historia';

  @override
  String get create => 'Crear';

  @override
  String get selectCover => 'ELEGIR PORTADA';

  @override
  String get storyTitleLabel => 'TÍTULO DE LA HISTORIA (TEMA)';

  @override
  String get categoriesLabel => 'CATEGORÍAS (SOLO 1 SELECCIÓN)';

  @override
  String get selectCategory => 'SELECCIONE CATEGORÍA';

  @override
  String get selectCategorySingle => 'ELEGIR CATEGORÍA (SOLO 1)';

  @override
  String get heroes => 'HÉROES';

  @override
  String get addCharacterName => 'AÑADIR NOMBRE DE PERSONAJE';

  @override
  String get targetAudience => 'PÚBLICO OBJETIVO';

  @override
  String get adultLabel => 'ADULTO (+18)';

  @override
  String get descriptionIntro => 'DESCRIPCIÓN / INTRODUCCIÓN';

  @override
  String get writeIntroWithAI => 'Escribir Intro con IA';

  @override
  String get summaryHint =>
      'Escribe una introducción o resumen que cautive a los lectores...';

  @override
  String get addTagHint => 'Añadir Etiqueta (Enter)';

  @override
  String get copyrights => 'DERECHOS DE AUTOR';

  @override
  String get copyrightType => 'TIPO DE DERECHOS';

  @override
  String get allRightsReserved => 'Todos los Derechos Reservados';

  @override
  String get allRightsReservedDesc =>
      'El autor posee todos los derechos sobre este trabajo. Ninguna parte del mismo puede reproducirse sin permiso.';

  @override
  String get publicDomain => 'Dominio público';

  @override
  String get publicDomainDesc =>
      'Este trabajo está libre de restricciones de derechos de autor. Cualquiera puede usarlo, modificarlo y distribuirlo.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Atribución)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Otros pueden compartir y adaptar este trabajo siempre que den el crédito apropiado al autor.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (no comercial)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Otros pueden compartir y adaptar este trabajo únicamente con fines no comerciales, con crédito.';

  @override
  String get copyrightAccept =>
      'He leído las reglas de derechos de autor y acepto que mi historia es original.';

  @override
  String get aiRequirementWarning =>
      'Para la IA, ingrese Título, Categoría y al menos un Personaje.';

  @override
  String get aiGenerating => 'IA escribiendo intro de la historia... 🤖';

  @override
  String get introCreated => '¡Introducción creada! ✨';

  @override
  String get aiNoResponse => 'La IA no pudo responder.';

  @override
  String get draftManagement => 'GESTIÓN DE BORRADORES';

  @override
  String get published => 'PUBLICADO';

  @override
  String get completed => 'COMPLETADO';

  @override
  String get storyCompletedMsg =>
      'La historia se marcará como COMPLETADA.\nEsto indica que la historia ha terminado y no habrá nuevos capítulos.\n\nLa historia se moverá a la pestaña \'Completadas\'.';

  @override
  String get storyContinuingMsg =>
      'La historia se marcará nuevamente como EN CURSO y se moverá a la pestaña correspondiente.';

  @override
  String get completeStoryQuestion => '¿Completar Historia?';

  @override
  String get continueStoryQuestion => '¿Continuar Historia?';

  @override
  String get storyCompletedSuccess => '¡Historia completada! 🎉';

  @override
  String get storyReactivated => 'Historia reactivada.';

  @override
  String get editStoryDetails => 'EDITAR DETALLES DE LA HISTORIA';

  @override
  String get isStoryPaidQuestion => '¿Será esta una historia de pago?';

  @override
  String get publishing => 'Publicando...';

  @override
  String get storyPublishedSuccess => '¡Historia Publicada!';

  @override
  String get chapterUpdated => '¡Capítulo actualizado!';

  @override
  String get chapterAdded => 'Capítulo Añadido';

  @override
  String get wordCountBonus => '¡🌟 Más de 1000 palabras! Puntos ganados.';

  @override
  String get chapterDeleted => 'Capítulo eliminado.';

  @override
  String get deleteStoryQuestion => '¿ELIMINAR HISTORIA?';

  @override
  String get deleteStoryWarning =>
      'Esta acción no se puede deshacer.\n\n- La historia se eliminará de la base de datos.\n- Se eliminarán todos los capítulos.\n- Se quitará de la biblioteca de los lectores.\n\n¿Estás seguro?';

  @override
  String get yesDelete => 'SÍ, ELIMINAR';

  @override
  String get generalStats => 'ESTADÍSTICAS GENERALES';

  @override
  String get totalWords => 'PALABRAS TOTALES';

  @override
  String get totalComments => 'COMENTARIOS TOTALES';

  @override
  String get totalLikes => 'ME GUSTA TOTALES';

  @override
  String get readDuration => 'TIEMPO DE LECTURA';

  @override
  String get chapterInteractionAnalysis =>
      'ANÁLISIS DE INTERACCIÓN POR CAPÍTULO';

  @override
  String get mostRatedChapter => 'CAPÍTULO MEJOR CALIFICADO';

  @override
  String get mostCommentedChapter => 'CAPÍTULO MÁS COMENTADO';

  @override
  String get scopeAnalysis => 'ANÁLISIS DE ALCANCE';

  @override
  String get longestChapter => 'CAPÍTULO MÁS LARGO';

  @override
  String get shortestChapter => 'CAPÍTULO MÁS CORTO';

  @override
  String get noData => 'Sin Datos';

  @override
  String get noChaptersAdded => 'AÚN NO SE HAN AÑADIDO CAPÍTULOS.';

  @override
  String get scheduled => 'PROGRAMADO';

  @override
  String get publishToAddChapters =>
      'PUBLICA LA HISTORIA PRIMERO PARA AÑADIR CAPÍTULOS.';

  @override
  String get writeNewChapter => 'ESCRIBIR NUEVO CAPÍTULO';

  @override
  String get untitledChapter => 'Capítulo sin nombre';

  @override
  String get editorLoadError => 'Error al cargar el editor';

  @override
  String get chapterUpper => 'CAPÍTULO';

  @override
  String get aiWriterAssistant => '✨ Asistente de Escritura IA';

  @override
  String get continueStory => 'Continuar Historia';

  @override
  String get aiContinueDesc => 'Escribe analizando los capítulos anteriores.';

  @override
  String get createDraftScene => 'Crear Borrador / Escena';

  @override
  String get aiDraftDesc =>
      'Escribe una escena proporcionando el tema y los personajes.';

  @override
  String get fixGrammar => 'Corregir Ortografía y Estilo';

  @override
  String get aiFixDesc => 'Edita el texto existente.';

  @override
  String get sceneCreator => 'Creador de Escenas';

  @override
  String get sceneTopic => 'Tema de la Escena / Suceso';

  @override
  String get sceneTopicHint => 'Ej: Ahmet encuentra un viejo cofre...';

  @override
  String get sceneCharacters => 'Personajes en la Escena';

  @override
  String get sceneCharactersHint => 'Ej: Ahmet, Ayşe...';

  @override
  String get aiReadingHistory =>
      'Leyendo capítulos anteriores y continuando... 📖';

  @override
  String get storyContinued => '¡Historia continuada! ✨';

  @override
  String get turkish => 'Turco';

  @override
  String get english => 'Inglés';

  @override
  String get russian => 'Ruso';

  @override
  String get german => 'Alemán';

  @override
  String get french => 'Francés';

  @override
  String get spanish => 'Español';

  @override
  String get italian => 'Italiano';

  @override
  String get aiThinking => 'IA pensando... 🤖';

  @override
  String get added => 'Añadido';

  @override
  String get aiResults => 'Resultados de IA';

  @override
  String get publishingOptions => 'Opciones de Publicación';

  @override
  String get publishNow => 'Publicar Ahora';

  @override
  String get publishNowDesc => 'El capítulo será visible de inmediato.';

  @override
  String get schedulePublish => 'Programar Publicación';

  @override
  String get schedulePublishDesc => 'Selecciona fecha y hora.';

  @override
  String get selectDate => 'Seleccionar Fecha';

  @override
  String get deleteChapter => 'Eliminar Capítulo';

  @override
  String get deleteChapterConfirm =>
      'Este capítulo se eliminará permanentemente. ¿Estás seguro?';

  @override
  String get draftSaved => 'Borrador guardado.';

  @override
  String get editChapter => 'Editar Capítulo';

  @override
  String get newChapter => 'Nuevo Capítulo';

  @override
  String get chapterTitleLabel => 'Título del Capítulo';

  @override
  String wordCount(int count) {
    return 'Palabras: $count';
  }

  @override
  String get attention => '¡ATENCIÓN!';

  @override
  String get seederWarning =>
      'Esta operación añadirá 50 usuarios y cientos de historias a la base de datos. ¿Continuar?';

  @override
  String get seederSuccess => '¡Datos de prueba creados con éxito!';

  @override
  String get fixingData => 'Reparando datos... Por favor, espere.';

  @override
  String get dataFixed =>
      '¡Datos reparados con éxito! Ya puedes realizar búsquedas.';

  @override
  String get logoUpdated => '¡LOGO ACTUALIZADO!';

  @override
  String get logoReset => 'LOGO POR DEFECTO RESTABLECIDO.';

  @override
  String get paymentSuccess => 'PAGO REALIZADO CON ÉXITO.';

  @override
  String get requestRejected => 'SOLICITUD RECHAZADA';

  @override
  String get userVerified => '¡USUARIO VERIFICADO! SE OTORGÓ LA INSIGNIA AZUL.';

  @override
  String get featuredLimitError =>
      'SOLO PUEDES TENER HASTA 5 LIBROS EN EL ESCAPARATE.';

  @override
  String get addedToFeatured => '¡LIBRO AÑADIDO AL ESCAPARATE!';

  @override
  String get removedFromFeatured => '¡LIBRO ELIMINADO DEL ESCAPARATE!';

  @override
  String get addNewPackage => 'AÑADIR NUEVO PAQUETE';

  @override
  String get editPackage => 'EDITAR PAQUETE';

  @override
  String get coinAmountHint => 'CANTIDAD DE COINS (EJ: 100)';

  @override
  String get priceHint => 'PRECIO (TL) (EJ: 39.99)';

  @override
  String get deleteConfirmation => 'Confirmación de Eliminación';

  @override
  String get packageDeleteWarning => 'ESTE PAQUETE SE ELIMINARÁ DE LA TIENDA.';

  @override
  String get adminPanel => 'PANEL DE ADMINISTRACIÓN';

  @override
  String get dashboard => 'RESUMEN';

  @override
  String get sales => 'VENTAS';

  @override
  String get payments => 'PAGOS';

  @override
  String get approvals => 'APROBACIONES';

  @override
  String get store => 'TIENDA';

  @override
  String get showcase => 'ESCAPARATE';

  @override
  String get settings => 'AJUSTES';

  @override
  String get generalStatus => 'ESTADO GENERAL';

  @override
  String get totalRevenue => 'INGRESOS TOTALES';

  @override
  String get totalExpense => 'GASTOS TOTALES';

  @override
  String get netProfit => 'BENEFICIO NETO (CAJA)';

  @override
  String get totalSales => 'VENTAS TOTALES';

  @override
  String get paidRequests => 'SOLICITUDES PAGADAS';

  @override
  String get databaseTools => 'HERRAMIENTAS DE BASE DE DATOS';

  @override
  String get createTestData => 'CREAR DATOS DE PRUEBA (50 USUARIOS)';

  @override
  String get fixData => 'REPARAR DATOS EXISTENTES (Añadir Keywords)';

  @override
  String get searchNameOrEmail => 'BUSCAR POR NOMBRE O CORREO';

  @override
  String get noRecordFound => 'REGISTRO NO ENCONTRADO.';

  @override
  String get noRequests => 'SIN SOLICITUDES.';

  @override
  String get noPendingRequests => 'SIN SOLICITUDES PENDIENTES.';

  @override
  String get noEmail => 'SIN CORREO';

  @override
  String get noPackagesAdd => 'SIN PAQUETES. AÑADIR (+)';

  @override
  String get codexCoin => 'MONEDA DEL CÓDEX';

  @override
  String get searchBookTitle => 'BUSCAR TÍTULO DE LIBRO...';

  @override
  String get bookNotFound => 'LIBRO NO ENCONTRADO.';

  @override
  String showcaseNumber(int number) {
    return 'Número de Escaparate: $number';
  }

  @override
  String get addToShowcase => 'PONER EN ESCAPARATE';

  @override
  String get full5of5 => 'LLENO (5/5)';

  @override
  String get appearanceLogo => 'APARIENCIA Y LOGO';

  @override
  String get currentLogo => 'LOGO ACTUAL';

  @override
  String get uploadLogo => 'SUBIR LOGO';

  @override
  String get resetToDefault => 'RESTABLECER';

  @override
  String logoSize(int size) {
    return 'TAMAÑO LOGO: ${size}px';
  }

  @override
  String get themeColors => 'COLORES DEL TEMA';

  @override
  String get primaryColor => 'COLOR PRIMARIO';

  @override
  String get backgroundColor => 'COLOR DE FONDO';

  @override
  String get pickColor => 'ELEGIR COLOR';

  @override
  String get editorsChoice => 'SELECCIÓN DEL EDITOR';

  @override
  String get readNow => 'LEER AHORA';

  @override
  String get storiesOfTheDay => 'HISTORIAS DEL DÍA 📅';

  @override
  String get completedStoriesSection => 'HISTORIAS COMPLETADAS ✅';

  @override
  String get codexPicks => 'CODEX ELIGIÓ PARA TI ✨';

  @override
  String get immersiveStories => 'NO PODRÁS DEJAR DE LEER 😲';

  @override
  String get codexOriginals => 'ORIGINALES DEL CÓDEX';

  @override
  String get popularTrend => 'POPULAR Y TENDENCIA';

  @override
  String get browseCategories => 'EXPLORAR CATEGORÍAS';

  @override
  String get homeTab => 'INICIO';

  @override
  String get exploreTab => 'EXPLORAR';

  @override
  String get writeTab => 'ESCRIBIR';

  @override
  String get libraryTab => 'BIBLIOTECA';

  @override
  String get profileTab => 'PERFIL';

  @override
  String get codexAiEnabled => 'CODEX AI ACTIVADO';

  @override
  String get aiRequirementTitle => '💡 Requisitos del Sistema';

  @override
  String get aiRequirementBody =>
      'Codex AI es una inteligencia de alto rendimiento que permite la interacción en tiempo real con los personajes de la historia. Para la mejor experiencia, recomendamos las siguientes especificaciones:';

  @override
  String get aiWarningRisk =>
      '⚠️ Advertencia: Los dispositivos por debajo de los requisitos pueden experimentar retrasos o cierres inesperados.';

  @override
  String get aiMinRam => '• Mínimo 4GB RAM (6GB+ recomendado)';

  @override
  String get aiGpuRequired => '• GPU con soporte OpenCL';

  @override
  String get startAiChat => 'Iniciar Chat de IA';

  @override
  String get writersOfWeek => 'ESCRITORES DE LA SEMANA';

  @override
  String get mostActive => 'MÁS ACTIVOS';

  @override
  String get continueReading => 'CONTINUAR LEYENDO';

  @override
  String get whereYouLeftOff => 'Donde lo dejaste';

  @override
  String get noStories => 'Aún no hay historias.';

  @override
  String get writersFlow => 'Flujo de Escritores de la Semana';

  @override
  String get storyDownloading => 'Descargando Historia...';

  @override
  String get downloadComplete => '¡Descarga completada!';

  @override
  String get deleteConfirmationTitle => '¿Eliminar?';

  @override
  String get deleteConfirmationBody =>
      'Esta historia se eliminará de tu dispositivo y no podrás leerla sin conexión.';

  @override
  String get downloadsDeleted => 'Descargas Eliminadas.';

  @override
  String get addedToLibrary => '¡Añadido a la Biblioteca!';

  @override
  String get removedFromLibrary => 'Eliminado de la Biblioteca.';

  @override
  String get offlineWarning =>
      'No hay internet y la historia no se ha descargado.';

  @override
  String get offlineSelectChapter =>
      'Modo Offline: Seleccione un capítulo de la lista.';

  @override
  String get noChapters => 'Aún no hay capítulos.';

  @override
  String get chapter => 'Capítulo';

  @override
  String get chapters => 'Capítulos';

  @override
  String get chapterNotDownloaded => '¡Este capítulo no está descargado!';

  @override
  String get lockedChapter => 'Capítulo Bloqueado';

  @override
  String get lockedContentWarning =>
      'Este es contenido de Codex Original. Debes desbloquearlo para leerlo.';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get unlockCost => 'Costo: 5 Coins';

  @override
  String get chapterUnlockedEnjoy => '¡Desbloqueado! Disfruta la lectura.';

  @override
  String get insufficientCoins => 'Coins Insuficientes';

  @override
  String get insufficientCoinsBody =>
      'No tienes saldo suficiente. ¿Quieres ir a la tienda?';

  @override
  String get goToStore => 'Ir a la Tienda';

  @override
  String get tipSent => '¡Propina Enviada!';

  @override
  String get supportAuthor => 'Apoyar al Autor';

  @override
  String get supportAuthorBody =>
      'Si te gustó esta historia, puedes agradecer al autor enviándole Coins.';

  @override
  String get likes => 'Me Gusta';

  @override
  String get comments => 'Comentarios';

  @override
  String get views => 'Vistas';

  @override
  String get readingTime => 'Tiempo de Lectura';

  @override
  String get offlineMode => 'Modo Offline';

  @override
  String get storyDownloadedOfflineMsg =>
      'Esta historia ha sido descargada. Puedes empezar a leer.';

  @override
  String get deleteOfflineData => 'Eliminar Historia (Datos Offline)';

  @override
  String get noInternetOrStoryNotFound =>
      'Sin internet o historia no encontrada.';

  @override
  String get author => 'Autor';

  @override
  String get noSummary => 'Sin resumen.';

  @override
  String get summary => 'Descripción';

  @override
  String get characters => 'Héroes';

  @override
  String get adultWarning => 'ADULTO (+18)';

  @override
  String get general => 'General';

  @override
  String get copyrightUnknown => 'Derechos de autor no especificados';

  @override
  String get startReading => 'Empezar a Leer';

  @override
  String get youMayAlsoLike => 'También te podría gustar';

  @override
  String get cost5Coins => 'Costo: 5 Coins';

  @override
  String get chapterUnlockedMsg => '¡Desbloqueado! Disfruta la lectura.';

  @override
  String get tipSentMsg => '¡Propina Enviada!';

  @override
  String get downloadCompleteMsg => '¡Descarga Completada!';

  @override
  String get insufficientBalance => 'SALDO INSUFICIENTE';

  @override
  String get tipSentSuccess => '¡PROPINA ENVIADA! 🎉';

  @override
  String get chapterLockedTitle => 'Este Capítulo está Bloqueado';

  @override
  String get chapterLockedDesc =>
      'Para leer este capítulo de la serie Codex Original, debes desbloquearlo.';

  @override
  String get unlockWith5Coins => 'Desbloquear con 5 Coins';

  @override
  String get addInlineComment => 'Añadir Comentario en Línea';

  @override
  String get commentedText => 'Texto Comentado:';

  @override
  String get yourComment => 'Tu Comentario:';

  @override
  String get writeYourOpinion => 'Escribe tu opinión...';

  @override
  String get saveComment => 'Guardar Comentario';

  @override
  String get inlineCommentSaved => '¡Tu comentario en línea ha sido guardado!';

  @override
  String get chapterComments => 'Comentarios del Capítulo';

  @override
  String get inlineComments => 'Comentarios en Línea';

  @override
  String get beFirstToComment => '¡Sé el primero en comentar!';

  @override
  String get noInlineComments =>
      'Aún no hay comentarios en línea. ¡Selecciona un texto y presiona el botón de comentar!';

  @override
  String get writeChapterComment => 'Escribe tu comentario del capítulo...';

  @override
  String get commentSent => '¡Comentario enviado!';

  @override
  String get appearanceSettings => 'Ajustes de Apariencia';

  @override
  String get theme => 'tema';

  @override
  String get dayTheme => 'Día';

  @override
  String get sepiaTheme => 'sepia';

  @override
  String get nightTheme => 'Noche';

  @override
  String get fontSize => 'Tamaño de Letra';

  @override
  String get fontType => 'Tipo de Letra';

  @override
  String get defaultFont => 'Predeterminado';

  @override
  String get serifFont => 'Serifa';

  @override
  String get monospaceFont => 'Monoespaciado';

  @override
  String get supportWriterTitle => 'APOYAR AL ESCRITOR 🎁';

  @override
  String get supportWriterDesc =>
      'Puedes agradecer al escritor enviándole coins.';

  @override
  String get editProfile => 'EDITAR PERFIL';

  @override
  String get setProfilePic => 'Cambiar Foto de Perfil';

  @override
  String get setCoverPic => 'Cambiar Foto de Portada';

  @override
  String get usernameError =>
      'El nombre de usuario debe tener al menos 4 caracteres y no contener espacios.';

  @override
  String get basicInfo => 'Información Básica';

  @override
  String get displayName => 'Nombre para Mostrar';

  @override
  String get usernameLabel => 'Nombre de Usuario';

  @override
  String get bioLabel => 'Biografía';

  @override
  String get details => 'Detalles';

  @override
  String get location => 'Ubicación';

  @override
  String get birthDateLabel => 'Fecha de Nacimiento';

  @override
  String get writingStyle => 'Estilo de Escritura';

  @override
  String get website => 'Sitio Web';

  @override
  String get favGenre => 'Géneros Favoritos';

  @override
  String get updateFullStory => 'ACTUALIZAR TODA LA HISTORIA';

  @override
  String get updated => '¡Actualizado!';

  @override
  String get writerWallet => 'Billetera del Escritor 💰';

  @override
  String get pleaseLogin => 'Por favor, inicie sesión.';

  @override
  String get walletNotFound => 'No se encontraron datos de la billetera.';

  @override
  String get activateWallet => 'Activar Billetera';

  @override
  String get totalEarnings => 'Ganancias Totales';

  @override
  String get earned => 'Ganado';

  @override
  String get commission => 'Comisión';

  @override
  String get net => 'Neto';

  @override
  String get withdrawMoney => 'Retirar Dinero';

  @override
  String get lastTransactions => 'Últimas Transacciones';

  @override
  String get noTransactions => 'Aún no hay transacciones.';

  @override
  String get boughtChapter => 'compró un capítulo';

  @override
  String get withdrawalRequest => 'Solicitud de Retiro';

  @override
  String withdrawableAmount(double amount) {
    return 'Monto Retirable: $amount ₺';
  }

  @override
  String get fullName => 'Nombre Completo';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Monto (TL)';

  @override
  String get submitRequest => 'Enviar Solicitud';

  @override
  String get requestReceived => '¡Tu solicitud de retiro ha sido recibida!';

  @override
  String get newFollower => 'Nuevo Seguidor 🎉';

  @override
  String get startedFollowingYou => '¡comenzó a seguirte!';

  @override
  String get unfollow => 'DEJAR DE SEGUIR';

  @override
  String get follow => 'SEGUIR';

  @override
  String get weeklyRank => 'CLASIFICACIÓN SEMANAL';

  @override
  String youAreRanked(int rank) {
    return 'ESTÁS EN EL PUESTO #$rank';
  }

  @override
  String get readingStats => 'ESTADÍSTICAS DE LECTURA';

  @override
  String get words => 'PALABRAS';

  @override
  String get books => 'LIBROS';

  @override
  String get points => 'PUNTOS';

  @override
  String get streak => 'RACHA';

  @override
  String get badgeCollection => 'COLECCIÓN DE INSIGNIAS';

  @override
  String get favGenres => 'GÉNEROS FAVORITOS';

  @override
  String get viewTable => 'VER TABLA';

  @override
  String get stories => 'HISTORIAS';

  @override
  String get boards => 'TABLEROS';

  @override
  String get achievements => 'LOGROS';

  @override
  String get about => 'ACERCA DE';

  @override
  String get addNewPhoto => 'AÑADIR NUEVA FOTO';

  @override
  String get uploading => 'Subiendo...';

  @override
  String get boardEmpty => 'TABLERO VACÍO';

  @override
  String get sharePhoto => 'COMPARTIR FOTO';

  @override
  String get writeDescription => 'Escribe una descripción...';

  @override
  String get fastUploadStarted => 'Subida rápida iniciada...';

  @override
  String get success => '¡ÉXITO!';

  @override
  String get deletePhotoWarning =>
      'Esta foto se eliminará permanentemente de tu tablero.';

  @override
  String get photoDeleted => 'Foto eliminada.';

  @override
  String get wordHunter => 'CAZADOR DE PALABRAS';

  @override
  String get chapterBeast => 'BESTIA DE CAPÍTULOS';

  @override
  String get masterWriter => 'MAESTRO ESCRITOR';

  @override
  String get wordWizard => 'MAGO DE PALABRAS';

  @override
  String get commentator => 'COMENTARISTA';

  @override
  String get critic => 'CRÍTICO';

  @override
  String get phenomenon => 'FENÓMENO';

  @override
  String get explorer => 'EXPLORADOR';

  @override
  String get streakCatcher => 'ATRAPA-RACHAS';

  @override
  String get librarian => 'BIBLIOTECARIO';

  @override
  String noStoriesInCat(String category) {
    return 'No hay historias en la categoría \'$category\'.';
  }

  @override
  String get messages => 'Mensajes';

  @override
  String get noMessagesYet => 'Aún no tienes mensajes.';

  @override
  String get searchUser => 'Buscar usuario...';

  @override
  String get userNotFound => 'Usuario no encontrado';

  @override
  String get noChatHistory => 'Aún no hay mensajes. ¡Di hola! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Escribir mensaje...';

  @override
  String get rooms => 'Salas';

  @override
  String get pinnedMessages => 'Mensajes Fijados';

  @override
  String slowModeHint(int count) {
    return 'Modo lento (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Enviar mensaje a la sala # $roomName';
  }

  @override
  String get searchMessagesHint => 'Buscar en mensajes...';

  @override
  String get channelType => 'Tipo de Canal';

  @override
  String get generalChannel => 'general';

  @override
  String get announcementChannel => 'Anuncio (Solo administradores)';

  @override
  String get onlyAdminsCanPost =>
      'Solo los administradores pueden publicar en este canal.';

  @override
  String get channelName => 'Nombre del Canal';

  @override
  String get readingBuddy => 'Compañero de Lectura';

  @override
  String get matchModeClosed => 'Modo Match Desactivado';

  @override
  String get matchModeDesc =>
      'Al activar el sistema de match, puedes conocer personas que leen tus mismos libros.\n\nTus fotos y contenidos interesantes aparecerán en tu tarjeta.';

  @override
  String get startMatching => 'Empezar a Buscar Match';

  @override
  String get whoAreYouLookingFor => '¿A quién buscas?';

  @override
  String get everyone => 'Todos';

  @override
  String get matchFound => '🔥 ¡MATCH!';

  @override
  String matchedWith(String name) {
    return '¡Hiciste match con $name!';
  }

  @override
  String get startChattingDesc =>
      'Puedes empezar a hablar en la pantalla de chats.';

  @override
  String get keepSwiping => 'Seguir Deslizando';

  @override
  String get writeMessageBtn => 'Escribir Mensaje';

  @override
  String get noOneLeft => 'No hay nadie más con quien hacer match por ahora.';

  @override
  String noOneInCat(String category) {
    return 'No se encontró a nadie en la categoría $category.';
  }

  @override
  String get resetHistoryRetry => 'Restablecer historial y reintentar';

  @override
  String get sameBookReason => 'Leyendo el mismo libro 📖';

  @override
  String get commonInterestsReason => 'Intereses comunes 🎭';

  @override
  String get discoverNewReason => 'Descubre a alguien nuevo 👋';

  @override
  String get myLibrary => 'MI BIBLIOTECA';

  @override
  String get downloads => 'DESCARGAS';

  @override
  String get libraryEmpty =>
      'Tu biblioteca está vacía.\n¡Añade nuevas historias desde Explorar!';

  @override
  String get downloadsEmpty =>
      'No hay historias descargadas.\nPuedes descargar desde los detalles de la historia.';

  @override
  String get deletingAllNotifications =>
      'Eliminando todas tus notificaciones...';

  @override
  String get noNotificationsToDelete => 'No hay notificaciones para eliminar.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count notificaciones eliminadas con éxito.';
  }

  @override
  String deleteError(String error) {
    return 'Error al eliminar: $error';
  }

  @override
  String get notifications => 'Notificaciones';

  @override
  String get deleteAllConfirm => 'Eliminar Todo';

  @override
  String get deleteAllWarning =>
      '¿Estás seguro de que deseas eliminar todas las notificaciones?';

  @override
  String get profileInfoMissing =>
      'Falta información del perfil. Registro de notificación fallido.';

  @override
  String get noNotifications => 'Aún no hay notificaciones.';

  @override
  String get newChapterPrefix => 'Nuevo Capítulo: ';

  @override
  String get newInlineCommentTitle => 'Nuevo Comentario en Línea 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name comentó en tu selección.';
  }

  @override
  String get deleteAccountWarning =>
      'Si vuelves a iniciar sesión en 30 días, puedes recuperar tu cuenta.\nAl final de los 30 días, todos tus datos serán ELIMINADOS PERMANENTEMENTE.';

  @override
  String get continueBtn => 'CONTINUAR';

  @override
  String get securityCheck => 'CONTROL DE SEGURIDAD';

  @override
  String get enterPasswordConfirm =>
      'Por favor, introduce tu contraseña para confirmar.';

  @override
  String get verificationRequest => 'SOLICITUD DE VERIFICACIÓN';

  @override
  String get verificationRequestDesc =>
      '¿Confirmas que tu cuenta es original y notable?\n\nAl enviar la solicitud, se creará una petición en el Panel de Administración.';

  @override
  String get submitApplication => 'ENVIAR SOLICITUD';

  @override
  String get applicationSent => '¡Tu solicitud ha sido enviada con éxito!';

  @override
  String get verifiedAccount => 'CUENTA VERIFICADA';

  @override
  String get applicationUnderReview => 'SOLICITUD EN REVISIÓN';

  @override
  String get requestVerification => 'SOLICITAR VERIFICACIÓN';

  @override
  String get account => 'CUENTA';

  @override
  String get logout => 'CERRAR SESIÓN';

  @override
  String get codexStore => 'Tienda Codex 💎';

  @override
  String get webPaymentNotSupported => 'Pago no compatible en versión Web';

  @override
  String get useMobileForCoins =>
      'Por favor, utiliza nuestra aplicación móvil\npara comprar Coins o ver anuncios.';

  @override
  String get paymentFailed => 'El pago ha fallado.';

  @override
  String coinsLoadedSuccess(int amount) {
    return '¡Éxito! Se han cargado $amount Coins.';
  }

  @override
  String get freeCoin => 'Coin Gratis';

  @override
  String get watchAdEarnCoin => '¡Mira un anuncio, gana 1 Coin!';

  @override
  String get watch => 'VER';

  @override
  String get googlePlayPackages => 'Paquetes de Google Play';

  @override
  String get appStorePackages => 'Paquetes de App Store';

  @override
  String get productNotFound => 'Producto no encontrado.';

  @override
  String get storeConnectionFailed =>
      'No se pudo establecer conexión con la tienda.';

  @override
  String get leaderboard => 'Tabla de Clasificación 🏆';

  @override
  String get metricWord => 'Palabra';

  @override
  String get metricRating => 'Calificación';

  @override
  String get metricFollower => 'Seguidor';

  @override
  String shareImageText(String url) {
    return 'Echa un vistazo a esta imagen en la app Codex: $url';
  }

  @override
  String get ended => 'FINALIZADO';

  @override
  String get continueReadingBtn => 'Continuar Leyendo';

  @override
  String get newMatchGreeting => '¡Nuevo match! Di hola 👋';

  @override
  String get ongoing => 'En curso';

  @override
  String get newStory => 'Nueva Historia';

  @override
  String get categorySelectLabel => 'Selección de Categoría';

  @override
  String get youngAdult => 'Juvenil';

  @override
  String get newAdult => 'Nuevo adulto';

  @override
  String get adult => 'Adulto';

  @override
  String get createStoryTitle => 'Crear Historia';

  @override
  String get createButton => 'Crear';

  @override
  String get coverSelect => 'Elegir Portada';

  @override
  String get pickCategory => 'Elegir Categoría';

  @override
  String get addCharacterLabel => 'Añadir Personaje';

  @override
  String get targetAudienceLabel => 'Público Objetivo';

  @override
  String get descriptionIntroLabel => 'Texto de Presentación';

  @override
  String get aiIntroButton => 'Escribir Presentación con IA';

  @override
  String get introHint => 'Presenta brevemente tu historia a los lectores...';

  @override
  String get addTagLabel => 'Añadir Etiqueta';

  @override
  String get copyrightsLabel => 'Derechos de Autor';

  @override
  String get copyrightTypeLabel => 'Tipo de Derechos de Autor';

  @override
  String get copyrightAcceptLabel =>
      'Acepto los derechos de autor y las reglas.';

  @override
  String get searchHint => 'Buscar libro, tema o etiqueta...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Buscar en la categoría $categoryName...';
  }

  @override
  String get works => 'Obras';

  @override
  String get woman => 'Mujer';

  @override
  String get man => 'Hombre';

  @override
  String get startChatting => 'Empezar Chat';

  @override
  String get matchScreenTitle => 'Pantalla de Match';

  @override
  String get filter => 'Filtrar';

  @override
  String get noMatchesLeft => 'No quedan Matches';

  @override
  String noMatchesFilter(String gender) {
    return 'No hay matches en la categoría $gender';
  }

  @override
  String get resetHistory => 'Restablecer Historial';

  @override
  String get notSpecified => 'No especificado';

  @override
  String get catAction => 'Acción';

  @override
  String get catSciFi => 'Ciencia Ficción';

  @override
  String get catDystopia => 'Distopía';

  @override
  String get catFantasy => 'Fantasía';

  @override
  String get catTeen => 'Ficción Juvenil';

  @override
  String get catChickLit => 'Ficción Femenina';

  @override
  String get catThriller => 'Suspenso';

  @override
  String get catMystery => 'Misterio';

  @override
  String get catHorror => 'Terror';

  @override
  String get catWerewolf => 'Hombres Lobo';

  @override
  String get catNonFiction => 'No Ficción';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormal';

  @override
  String get catRomance => 'romance';

  @override
  String get catSpiritual => 'Espiritual';

  @override
  String get catPoetry => 'Poesía';

  @override
  String get catHistorical => 'Ficción Histórica';

  @override
  String get catVampire => 'Vampiros';

  @override
  String get catLiterary => 'Ficción Literaria';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futurista';

  @override
  String get catClassics => 'Clásicos Universales';

  @override
  String get catBiography => 'Biografía / Autobiografía';

  @override
  String get catPhilosophy => 'Filosofía';

  @override
  String get catNovella => 'Novela corta';

  @override
  String get cantStopReading => 'No podrás dejar de leer';

  @override
  String get home => 'Inicio';

  @override
  String get explore => 'Explorar';

  @override
  String get write => 'Escribir';

  @override
  String get library => 'Biblioteca';

  @override
  String get profile => 'Perfil';

  @override
  String get writersOfTheWeek => 'Escritores de la Semana';

  @override
  String get downloaded => 'Descargados';

  @override
  String get emptyLibrary =>
      'Tu biblioteca está vacía. Puedes añadir nuevas historias desde la sección Explorar.';

  @override
  String get emptyDownloads => 'Aún no hay historias descargadas.';

  @override
  String get sendTip => 'Enviar Propina';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get followers => 'seguidores';

  @override
  String get following => 'Siguiendo';

  @override
  String get readingLists => 'COLECCIONES';

  @override
  String get aboutMe => 'Sobre mí';

  @override
  String get joined => 'Miembro desde';

  @override
  String get logOut => 'CERRAR SESIÓN';

  @override
  String get deleteAccount => 'Eliminar Cuenta';

  @override
  String get noWorksYet => 'Aún no hay obras compartidas.';

  @override
  String get noReadingLists => 'Aún no hay listas de lectura creadas.';

  @override
  String get editProfileTitle => 'Editar Perfil';

  @override
  String get changeProfilePhoto => 'Cambiar Foto de Perfil';

  @override
  String get changeCoverPhoto => 'Cambiar Foto de Portada';

  @override
  String get enterUsername => 'Ingrese nombre de usuario';

  @override
  String get bioHint => 'Cuéntanos brevemente sobre ti...';

  @override
  String get websiteHint => 'Sitio web o enlace de redes sociales';

  @override
  String get locationHint => 'Ciudad, País';

  @override
  String get saveChanges => 'Guardar Cambios';

  @override
  String get profileUpdated => '¡Perfil actualizado con éxito!';

  @override
  String get uploadingImage => 'Subiendo foto...';

  @override
  String get imageUploadError => 'Error al subir la foto.';

  @override
  String get enterValidUrl =>
      'Por favor, ingrese una dirección de internet válida.';

  @override
  String get createdBoards => 'Tableros Creados';

  @override
  String get earnedBadges => 'Insignias Ganadas';

  @override
  String get totalPoints => 'Puntos Totales';

  @override
  String get userBio => 'Biografía del Usuario';

  @override
  String get noBadgesYet => 'Aún no se han ganado insignias.';

  @override
  String get supportButton => 'Apoyar';

  @override
  String get sendGift => 'Enviar Regalo';

  @override
  String get gift => 'Regalo';

  @override
  String get supportConfirmTitle => 'Apoyo al Escritor';

  @override
  String get supportConfirmMsg =>
      '¿Quieres enviar Coins para apoyar esta historia?';

  @override
  String get giftSentThanks => '¡Gracias por tu apoyo! 🎁';

  @override
  String get onlineStatus => 'En línea';

  @override
  String get offlineStatus => 'Desconectado';

  @override
  String get typingStatus => 'Escribiendo...';

  @override
  String lastSeen(String time) {
    return 'Última vez visto: $time';
  }

  @override
  String get typeSomething => 'Escribe algo...';

  @override
  String get deleteChatTitle => 'Eliminar Chat';

  @override
  String get deleteChatConfirm =>
      'Este chat se eliminará permanentemente. ¿Estás seguro?';

  @override
  String get blockUserTitle => 'Bloquear Usuario';

  @override
  String get blockUserConfirm =>
      '¿Estás seguro de que quieres bloquear a este usuario?';

  @override
  String get muteNotifications => 'Silenciar Notificaciones';

  @override
  String get unmuteNotifications => 'Activar Notificaciones';

  @override
  String get yesterday => 'Ayer';

  @override
  String get audioMessage => 'Mensaje de Voz';

  @override
  String get videoMessage => 'vídeo';

  @override
  String get fileMessage => 'Archivo';

  @override
  String get markAllRead => 'Marcar todo como leído';

  @override
  String get clearAll => 'Limpiar Todo';

  @override
  String get notificationSettings => 'Ajustes de Notificación';

  @override
  String newFollowerNotif(String name) {
    return '$name comenzó a seguirte.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name le dio me gusta a tu historia: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name comentó en tu historia.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return '¡Se ha publicado un nuevo capítulo en la historia \"$storyTitle\"!';
  }

  @override
  String get systemMessage => 'Mensaje del Sistema';

  @override
  String get earlier => 'Anteriormente';

  @override
  String get newNotif => 'Nuevo';

  @override
  String get monthlyRank => 'Clasificación Mensual';

  @override
  String get allTimeRank => 'Todo el Tiempo';

  @override
  String get topWriters => 'Mejores Escritores';

  @override
  String get topReaders => 'Mejores Lectores';

  @override
  String get rankColumn => 'Pos.';

  @override
  String get scoreColumn => 'Pts.';

  @override
  String get userColumn => 'Usuario';

  @override
  String get retention => 'Retención';

  @override
  String get audience => 'Audiencia';

  @override
  String get avgReadingTime => 'Tiempo Promedio de Lectura';

  @override
  String get readerRetention => 'Retención de Lectores';

  @override
  String get ageGroups => 'Grupos de Edad';

  @override
  String get dailyReadsTitle => 'Lecturas Diarias (Últimos 14 Días)';

  @override
  String get noDailyData => 'Aún no hay datos diarios.';

  @override
  String get dailyDataDesc =>
      'A medida que comiencen las lecturas, verás gráficos basados en fechas.';

  @override
  String get noReadingData => 'Aún no hay datos de lectura.';

  @override
  String get readingDataDesc =>
      'El gráfico se formará a medida que los lectores lean los capítulos.';

  @override
  String get realReadingStats => 'Números de lectura reales por capítulo';

  @override
  String get noAudienceData => 'No hay suficientes datos de audiencia.';

  @override
  String get audienceDataDesc =>
      'Estos datos se formarán a medida que crezca tu audiencia.';

  @override
  String get writerSubscription => 'Suscripción de Escritor';

  @override
  String get subscribe => 'SUSCRIBIRSE';

  @override
  String get subscribed => 'Suscrito';

  @override
  String subscriptionInfo(int amount) {
    return 'Suscripción: $amount Coins / Mes';
  }

  @override
  String get subscribeConfirm => '¿Deseas suscribirte?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Puedes apoyar al escritor $name suscribiéndote mensualmente.\n\nCosto: $amount Coins';
  }

  @override
  String get insufficientCoinsSub =>
      'Saldo insuficiente. ¿Quieres ir a la tienda?';

  @override
  String get subscriptionSuccess => '¡Te has suscrito con éxito!';

  @override
  String get subscriptionRevenue => 'Ingresos por Suscripción';

  @override
  String get shareQuote => 'Compartir Cita';

  @override
  String get shareAsImage => 'Compartir como Imagen';

  @override
  String get shareOnInstagram => 'Compartir';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Una cita de la historia $storyTitle...';
  }

  @override
  String get codexOriginal => 'ORIGINALES DEL CODEX';

  @override
  String get subscriptionApply => 'SOLICITAR SUSCRIPCIÓN';

  @override
  String get subscriptionActive => 'SUSCRIPCIÓN ACTIVA';

  @override
  String get subscriptionPending => 'SUSCRIPCIÓN EN REVISIÓN';

  @override
  String get subscriptionDialogTitle => 'SOLICITUD DE SUSCRIPCIÓN';

  @override
  String get subscriptionRequirementMsg =>
      'Para obtener ingresos y abrir suscripciones, debes cumplir estas condiciones:';

  @override
  String get subscriptionRequirement1 => 'Publicar al menos 1 libro';

  @override
  String get subscriptionRequirement2 => '10.000 lecturas totales';

  @override
  String get verificationRequirement3 => '1.000 Seguidores';

  @override
  String get verificationRequirementMsg =>
      'Para la insignia de verificación (Check Azul), debes cumplir estas condiciones:';

  @override
  String get verificationApply => 'SOLICITAR VERIFICACIÓN';

  @override
  String get verificationPending => 'VERIFICACIÓN EN REVISIÓN';

  @override
  String get verificationActive => 'CUENTA VERIFICADA';

  @override
  String get sendApplication => 'ENVIAR SOLICITUD';

  @override
  String get cleanupFeatured => 'LIMPIAR REGISTROS INVÁLIDOS';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Se limpiaron $count registros inválidos del escaparate.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '¡Suscríbete a $name!';
  }

  @override
  String get subscribeBenefit =>
      'Accede a contenido exclusivo y apoya a tu escritor.';

  @override
  String get startSubscription => 'INICIAR SUSCRIPCIÓN';

  @override
  String get searchPlaceholder => 'Buscar libro o escritor...';

  @override
  String get noResultsFound => 'No se encontraron resultados.';

  @override
  String get offlineSyncError =>
      'No se pudieron sincronizar los datos offline.';

  @override
  String get minWithdrawLimit => 'Límite mínimo de retiro';

  @override
  String get minWithdrawLimitShort => 'Min. Retiro';

  @override
  String get insufficientLimit => 'Límite Insuficiente';

  @override
  String get giftAndSales => 'Regalos y Ventas de Capítulos';

  @override
  String get subscriptionEarnings => 'Ganancias por Suscripción';

  @override
  String get grossEarnings => 'Ganancia Bruta:';

  @override
  String get deductionRate => 'Tasa de Deducción:';

  @override
  String get netEarnings => 'Ganancia Neta:';

  @override
  String get subscriptionIncome => 'Ingreso por Suscripción';

  @override
  String get chapterSaleIncome => 'Ingreso por Venta de Capítulos';

  @override
  String get unknownReader => 'Lector Desconocido';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / ID de billetera';

  @override
  String get sponsoredAd => 'Anuncio Patrocinado';

  @override
  String get adDescription =>
      '¡Puedes eliminar los anuncios adquiriendo la versión Premium!';

  @override
  String get lookNow => 'Echar un Vistazo';

  @override
  String crossedPathMsg(String roadName) {
    return 'Tus caminos se cruzaron en la calle $roadName';
  }

  @override
  String get reportUser => 'Reportar Usuario';

  @override
  String get reportReasonDesc => 'Por favor, indique el motivo del reporte:';

  @override
  String get reason => 'Motivo...';

  @override
  String get userUnblocked => 'Usuario desbloqueado';

  @override
  String get youBlockedThisUser => 'Has bloqueado a este usuario';

  @override
  String get editMessage => 'Editar';

  @override
  String get deleteMessage => 'Eliminar Mensaje';

  @override
  String get replyMessage => 'Responder';

  @override
  String get messageDeleted => 'Este mensaje fue eliminado';

  @override
  String get messageEdited => '(editado)';

  @override
  String get you => 'Tú';

  @override
  String get privacyPolicyTitle => 'POLÍTICA DE PRIVACIDAD';

  @override
  String get termsOfUseTitle => 'TÉRMINOS DE USO';

  @override
  String get privacyPolicyContent =>
      'POLÍTICA DE PRIVACIDAD\nÚltima actualización: 27.12.2025\n\n1. INTRODUCCIÓN\nCodex (\"Aplicación\", \"Nosotros\"), se compromete a proteger la privacidad de nuestros usuarios (\"Usuario\", \"Usted\"). Esta Política de Privacidad explica detalladamente cómo se recopilan, procesan, almacenan y comparten sus datos personales cuando utiliza nuestra aplicación móvil.\n\n2. INFORMACIÓN RECOPILADA\nRecopilamos los siguientes tipos de datos para ofrecer y mejorar nuestros servicios:\n\nA. Información que Usted Proporciona:\n• Información de la Cuenta: Dirección de correo electrónico, Nombre de Usuario, Contraseña (encriptada) y Foto de Perfil proporcionadas al registrarse.\n• Contenido del Usuario (UGC): Historias escritas, libros, contenidos de capítulos, comentarios, comentarios en línea y listas de lectura creadas.\n• Comunicación: Correspondencia con nuestro equipo de soporte.\n\nB. Información Recopilada Automáticamente:\n• Información del Dispositivo: Modelo del dispositivo, versión del sistema operativo, identificadores únicos del dispositivo (Device ID), dirección IP.\n• Datos de Uso: Tiempos de lectura, páginas vistas, clics, interacciones y movimientos dentro de la aplicación.\n• Datos de Ubicación: Datos de ubicación general (país/ciudad) pueden utilizarse con fines analíticos (no se rastrea ubicación exacta por GPS).\n\n3. FINALIDAD DEL USO DE LOS DATOS\nUtilizamos los datos recopilados para los siguientes fines:\n• Prestación del Servicio: Proporcionar las funciones básicas de la aplicación (leer/escribir historias).\n• Personalización: Recomendar libros adecuados a sus intereses y mostrar anuncios.\n• Seguridad: Prevenir fraudes, bloquear contenidos spam y garantizar la seguridad de la cuenta.\n• Análisis: Medir el rendimiento de la aplicación y corregir errores.\n• Obligaciones Legales: Responder a requerimientos legales.\n\n4. SERVICIOS DE TERCEROS Y DIVULGACIÓN\nSus datos pueden ser compartidos con los siguientes proveedores de servicios externos confiables para el funcionamiento de la aplicación:\n\n• Google Firebase:\n  - Authentication: Para la seguridad de la autenticación de identidad.\n  - Firestore & Storage: Para almacenar sus datos e imágenes en la nube.\n  - Analytics: Para analizar estadísticas de uso de forma anónima.\n  - Crashlytics: Para examinar informes de errores de la aplicación.\n\n• Google AdMob:\n  - Utiliza identificadores de dispositivo (Advertising ID) para ofrecer anuncios personalizados dentro de la aplicación.\n\n5. SEGURIDAD DE LOS DATOS\nSus datos están protegidos con protocolos de seguridad estándar de la industria (cifrado SSL/TLS). Se almacenan en servidores seguros sobre la infraestructura de Firebase. Sin embargo, no se puede garantizar que ninguna transmisión de datos a través de internet sea 100% segura.\n\n6. PRIVACIDAD DE LOS NIÑOS\nNuestra aplicación no está dirigida a niños menores de 13 años. Si recopilamos conscientemente datos personales de alguien menor de 13 años, eliminaremos esos datos de inmediato.\n\n7. ELIMINACIÓN DE DATOS (ELIMINAR CUENTA)\nLos usuarios pueden eliminar permanentemente su cuenta y todos sus datos personales en cualquier momento utilizando la opción \"Eliminar Cuenta\" en el menú Ajustes. El proceso de eliminación es irreversible y todos los contenidos (historias, comentarios) se eliminan de la base de datos o se anonimizan.\n\n8. CONTACTO\nSi tiene preguntas sobre esta política, por favor contacte con nosotros:\nCorreo: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'TÉRMINOS DE USO (EULA)\nÚltima actualización: 27.12.2025\n\n1. PARTES Y ACEPTACIÓN\nEstos Términos de Uso son un contrato vinculante entre cualquier persona que descargue y use la aplicación Codex (\"Usuario\") y Codex (\"Empresa\"). Al usar la aplicación, se considera que ha aceptado estos términos de antemano.\n\n2. SEGURIDAD DE LA CUENTA\n• El usuario es personalmente responsable de la seguridad de su cuenta.\n• Está prohibido compartir la contraseña.\n• No se pueden abrir cuentas en nombre de otros ni crear cuentas falsas.\n\n3. POLÍTICA DE CONTENIDO Y COMPORTAMIENTO DEL USUARIO (UGC)\nCodex permite a los usuarios producir contenido. Las siguientes acciones están ESTRICTAMENTE PROHIBIDAS y resultarán en el cierre permanente (baneo) de la cuenta:\n\nA. Contenidos Prohibidos:\n• Discurso de Odio: Discriminación e insultos basados en raza, religión, género, orientación sexual o origen étnico.\n• Violencia y Acoso: Textos que contengan amenazas, acoso, incitación al suicidio o violencia extrema.\n• Pornografía: Materiales de contenido sexual y cualquier tipo de contenido que incluya abuso infantil.\n• Actividades Ilegales: Drogas, venta de armas o incitación al delito.\n\nB. Spam y Manipulación:\n• Comentarios repetitivos, números de lectura falsos o manipulación del sistema.\n\n4. PROPIEDAD INTELECTUAL Y DERECHOS DE AUTOR\n• Derechos del Autor: Los derechos de autor de las historias y libros que escribas en Codex te pertenecen al 100%. Codex no reclama propiedad sobre tus obras.\n• Concesión de Licencia: Al cargar tu contenido en la aplicación, otorgas a Codex una licencia mundial y libre de regalías para mostrar, publicar, promocionar y almacenar este contenido dentro de la aplicación.\n• Infracción de Derechos de Autor: Está prohibido copiar la obra de otro sin permiso (plagio). En las denuncias de infracción de derechos de autor, se elimina el contenido infractor y, en caso de reincidencia, se cierra la cuenta del usuario.\n\n5. SUSCRIPCIÓN Y PRODUCTOS VIRTUALES (COIN)\n• Sistema de Coins: Los \"Coins\" comprados dentro de la aplicación son productos virtuales y no son una moneda real.\n• Política de Devolución: Al ser productos digitales, las compras de Coins no son reembolsables.\n• Modelo de Ingresos: Los escritores pueden solicitar los ingresos obtenidos a través del sistema de suscripción dentro del marco de los umbrales de pago y las reglas establecidas por Codex.\n\n6. EXENCIÓN DE RESPONSABILIDAD\nLa aplicación se ofrece \"TAL CUAL\". Codex no garantiza que la aplicación funcione sin interrupciones, esté libre de errores o que no haya pérdida de datos. Codex no puede ser responsabilizado por los contenidos compartidos por los usuarios.\n\n7. CAMBIOS\nCodex se reserva el derecho de actualizar estos términos en cualquier momento. Los cambios importantes se notificarán dentro de la aplicación.';

  @override
  String get genreTraveler => 'Viajero de Géneros';

  @override
  String get marathonRunner => 'Corredor de Maratón';

  @override
  String get speedReader => 'Consumidor Rápido';

  @override
  String get libraryWorm => 'Gusano de Biblioteca';

  @override
  String get loyalReader => 'Lector Fiel';

  @override
  String get consistencyKing => 'Rey de la Constancia';

  @override
  String get bestSeller => 'Superventas';

  @override
  String get lordOfWords => 'Señor de las Palabras';

  @override
  String get firstStep => 'Primer Paso';

  @override
  String get sharer => 'Compartidor';

  @override
  String get patron => 'Mecenas';

  @override
  String get founder => 'Miembro Fundador';

  @override
  String get level => 'Nivel';

  @override
  String get locked => 'BLOQUEADO';

  @override
  String get writersOfTheDay => 'Escritores del Día';

  @override
  String get noCommentsYet => 'Aún no hay comentarios.';

  @override
  String get storyWorld => 'Mundo de la Historia';

  @override
  String get exploreStoryWorld => 'Explorar Mundo de la Historia';

  @override
  String get worldAndGlossary => 'Mundo y Glosario';

  @override
  String get timeline => 'Línea de Tiempo';

  @override
  String get addCharacter => 'Añadir Personaje';

  @override
  String get editCharacter => 'Editar Personaje';

  @override
  String get charNameLabel => 'Nombre';

  @override
  String get charRoleLabel => 'Rol (Ej: Protagonista)';

  @override
  String get charDescLabel => 'Rasgos/Personalidad';

  @override
  String get noCharactersYet => 'Aún no se han añadido personajes.';

  @override
  String get unnamed => 'Sin nombre';

  @override
  String get newEntry => 'Nueva Entrada';

  @override
  String get termNameLabel => 'Término/Nombre';

  @override
  String get descriptionLabel => 'Descripción';

  @override
  String get typeLocation => 'Ubicación';

  @override
  String get typeTerm => 'Término';

  @override
  String get typeLocationLabel => 'Lugar';

  @override
  String get typeTermLabel => 'Término';

  @override
  String get typeItem => 'Objeto';

  @override
  String get typeMagic => 'Magia/Poder';

  @override
  String get noDescription => 'No hay descripción.';

  @override
  String get addEvent => 'Añadir Evento';

  @override
  String get eventHint => '¿Cuál es el evento?';

  @override
  String get addToPlaylist => 'Añadir a la Lista';

  @override
  String get createPlaylist => 'Crear Nueva Lista';

  @override
  String get playlistNameHint =>
      'Nombre de la Lista (Ej: Mejores Historias de Terror)';

  @override
  String get noPlaylists => 'Aún no tienes una lista.';

  @override
  String get noPublicPlaylists => 'Este usuario no tiene listas públicas.';

  @override
  String get addedToPlaylist => 'Añadido a la lista';

  @override
  String get removedFromPlaylist => 'Eliminado de la lista';

  @override
  String get deletePlaylistQuestion =>
      '¿Estás seguro de que quieres eliminar esta lista de lectura?';

  @override
  String get discussionTitle => 'Discusión';

  @override
  String get discussionPlaceholder => 'Comparte tus ideas...';

  @override
  String get globalFeed => 'Explorar';

  @override
  String get followingFeed => 'Siguiendo';

  @override
  String get repost => 'Republicar';

  @override
  String get reply => 'Responder';

  @override
  String get loadMore => 'Cargar más';

  @override
  String characterLimit(int count) {
    return 'Restante: $count';
  }

  @override
  String get reposted => 'Republicado';

  @override
  String get discussionDetailTitle => 'Detalle de Discusión';

  @override
  String get discussionDeleted => 'Esta discusión ha sido eliminada.';

  @override
  String get commentsTitle => 'Comentarios';

  @override
  String get noComments => 'Aún no hay comentarios.';

  @override
  String get writeComment => 'Escribir comentario...';

  @override
  String replyingTo(String userName) {
    return 'Respondiendo a $userName';
  }

  @override
  String get hintReply => 'Escribe tu respuesta...';

  @override
  String get hintComment => 'Haz un comentario...';

  @override
  String get selectStory => 'Seleccionar Historia';

  @override
  String get searchBook => 'Buscar libro...';

  @override
  String get noResults => 'Sin resultados.';

  @override
  String get anonymous => 'Anónimo';

  @override
  String get emptyFollowing => 'El flujo de seguidos está vacío.';

  @override
  String get quoteShared => '¡Cita compartida!';

  @override
  String get quote => 'Citar';

  @override
  String get quoteSubtitle => 'Compartir con un comentario';

  @override
  String get reportReason => 'Motivo del reporte...';

  @override
  String get writeSomething => 'Escribe algo...';

  @override
  String get authorLabel => 'Autor';

  @override
  String get readButton => 'LEER';

  @override
  String shareText(String content) {
    return '$content \n\nCompartido en la aplicación Codex.';
  }

  @override
  String get timeJustNow => 'Recién';

  @override
  String timeMinutes(int count) {
    return 'hace $count minutos';
  }

  @override
  String timeHours(int count) {
    return 'hace $count horas';
  }

  @override
  String timeDays(int count) {
    return 'hace $count días';
  }

  @override
  String get popularSearches => 'Búsquedas Populares';

  @override
  String get discussionsTab => 'Discusiones';

  @override
  String get booksTab => 'Libros';

  @override
  String get noDiscussionFound => 'No se encontraron discusiones coincidentes.';

  @override
  String get incomeSection => 'Ingresos y Solicitudes';

  @override
  String get blockUser => 'Usuarios Bloqueados';

  @override
  String get noBlockedUsers => 'No hay nadie bloqueado.';

  @override
  String get unblockSuccess => 'Se ha desbloqueado al usuario.';

  @override
  String get userBlocked => 'Usuario Bloqueado';

  @override
  String get reportSent => 'Tu reporte ha sido enviado.';

  @override
  String get userBlockedDescription =>
      'No puedes ver el contenido del perfil porque has bloqueado a este usuario.';

  @override
  String get unblockUserCapital => 'DESBLOQUEAR';

  @override
  String get addToList => 'Añadir a la Lista';

  @override
  String get createNewList => 'Crear Nueva Lista';

  @override
  String get listNameHint => 'Nombre de la Lista (Ej: Historias Tristes)';

  @override
  String get noListsYet => 'Aún no tienes una lista.';

  @override
  String get untitledList => 'Lista sin nombre';

  @override
  String get seeAll => 'Ver Todo';

  @override
  String get noTrendingTags => 'Aún no hay tendencias';

  @override
  String get quickSearch => 'Búsqueda Rápida';

  @override
  String get trendingTitle => 'Tendencias para ti';

  @override
  String get confirmPassword => 'Confirmar Contraseña';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String get usernameAlreadyExists =>
      'Este nombre de usuario ya está en uso, por favor prueba otro.';

  @override
  String get googleAccountRestored =>
      'Tu antigua cuenta ha sido restaurada con éxito.';

  @override
  String get ageRequiredForGoogle =>
      'Por favor, selecciona tu fecha de nacimiento para continuar.';

  @override
  String get emailAlreadyInUse =>
      'Este correo electrónico ya está siendo usado por otra cuenta.';

  @override
  String get weakPassword =>
      'Contraseña muy débil. Por favor elige una más fuerte.';

  @override
  String get passwordWrong => 'La contraseña ingresada es incorrecta.';

  @override
  String get logoutConfirmation =>
      '¿Estás seguro de que quieres cerrar sesión?';

  @override
  String get pioneerBadge => 'Pionero';

  @override
  String get pioneerBadgeDesc => 'Miembro temprano de Codex';

  @override
  String registrationRank(int rank) {
    return 'Orden de Registro: $rank';
  }

  @override
  String get verifiedBadge => 'Verificado';

  @override
  String get verifiedBadgeDesc => 'Escritor Verificado';

  @override
  String get wordHunterDesc => 'Encontró 10.000 palabras';

  @override
  String get chapterBeastDesc => 'Leyó 50 capítulos';

  @override
  String get genreTravelerDesc => 'Leyó en 5 géneros diferentes';

  @override
  String get marathonRunnerDesc => 'Leyó durante 3 horas seguidas';

  @override
  String get speedReaderDesc => 'Terminó un libro en un día';

  @override
  String get libraryWormDesc => 'Añadió 20 libros a su biblioteca';

  @override
  String get loyalReaderDesc => 'Inició sesión 7 días seguidos';

  @override
  String get consistencyKingDesc => 'Escribió todos los días durante un mes';

  @override
  String get bestSellerDesc => 'Alcanzó los 1.000 lectores';

  @override
  String get lordOfWordsDesc => 'Escribió más de 100.000 palabras';

  @override
  String get firstStepDesc => 'Publicó su primera historia';

  @override
  String get sharerDesc => 'Compartió 10 historias con sus amigos';

  @override
  String get patronDesc => 'Apoyó a un escritor con tokens';

  @override
  String get founderDesc => 'Uno de los primeros 100 miembros';

  @override
  String get like => 'Me gusta';

  @override
  String get nope => 'Pasar';

  @override
  String get superLike => 'Súper Like';

  @override
  String get swipeLimitReached =>
      '¡Has alcanzado el límite diario de marcadores!';

  @override
  String get hour => 'hora';

  @override
  String get minute => 'mín.';

  @override
  String get second => 'seg';

  @override
  String get charImageLabel => 'Imagen del Personaje';

  @override
  String get editEntry => 'Editar Entrada';

  @override
  String get type => 'Tipo';

  @override
  String get noEntriesYet => 'Aún no hay entradas.';

  @override
  String get editEvent => 'Editar Evento';

  @override
  String get noEventsYet => 'Aún no hay eventos.';

  @override
  String get search => 'Buscar';

  @override
  String get matureContentInfo =>
      '¿Contiene esta historia contenido para adultos (violencia, lenguaje fuerte o sexualidad)?';

  @override
  String get freeChaptersCount => 'Número de Capítulos Gratuitos';

  @override
  String get storyTitleHint => 'Dale un título a tu historia...';

  @override
  String get freeChaptersCountLabel => 'Número de Capítulos Gratuitos';

  @override
  String get storySummaryHint =>
      'Escribe un breve resumen que atraiga a los lectores a tu historia.';

  @override
  String get trending => 'Tendencias';

  @override
  String get newLabel => 'NUEVO';

  @override
  String get mostPopularWork => 'Obra más Popular';

  @override
  String get joinedAt => 'Fecha de Unión';

  @override
  String get socialMedia => 'Redes Sociales';

  @override
  String get months => 'meses';

  @override
  String get paymentMethodInfo => 'Información del Método de Pago';

  @override
  String get paymentMethodHint => 'Seleccione o añada un método de pago';

  @override
  String get systemDeduction => 'Deducción del Sistema';

  @override
  String get popularFeed => 'Flujo Popular';

  @override
  String get discussionSearchHint => 'Buscar libro, tema o etiqueta...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $count respuestas',
      one: 'Ver 1 respuesta',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Historias',
      one: '1 Historia',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '¡Echa un vistazo a la lista \'$name\'! Contiene $count historias.';
  }

  @override
  String get sharePost => 'Compartir';

  @override
  String get noDiscussions => 'Aún no hay voces. ¡Rompe el silencio!';

  @override
  String get social => 'Social';

  @override
  String get system => 'Sistema';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get unblockUser => 'Desbloquear Usuario';

  @override
  String get charactersLabel => 'Personajes';

  @override
  String get today => 'Hoy';

  @override
  String get startDiscussion => 'Iniciar Discusión';

  @override
  String get reportPost => 'Reportar';

  @override
  String get legalSection => 'Legal';

  @override
  String get noTrending => 'Aún no hay tendencias';

  @override
  String get amount => 'Monto';

  @override
  String get invalidFeaturedCleared =>
      'Se limpiaron los registros inválidos del escaparate.';

  @override
  String get blockConfirmation =>
      '¿Estás seguro de que quieres bloquear a este usuario?';

  @override
  String get recommendationsForYou => 'Recomendaciones para ti';

  @override
  String get noRecommendations => 'Aún no hay recomendaciones.';

  @override
  String get noStoriesFound => 'No se encontraron historias.';

  @override
  String get users => 'Usuarios';

  @override
  String get searchForUsers => 'Escribe para buscar usuarios...';

  @override
  String get noUsersFound => 'Usuario no encontrado.';

  @override
  String get requests => 'Solicitudes';

  @override
  String get matches => 'Partidos';

  @override
  String get noMatchesYet => 'Aún no hay matches.';

  @override
  String get selected => 'Seleccionado';

  @override
  String get mostLikedChapter => 'Capítulo más Gustado';

  @override
  String get cantMessage => 'No puedes enviar mensajes';

  @override
  String get copy => 'Copiar';

  @override
  String get addSection => 'Añadir Sección';

  @override
  String get popularTags => 'Etiquetas Populares';

  @override
  String get writerStats => 'Estadísticas del Escritor';

  @override
  String get mustLogin => 'Debes Iniciar Sesión';

  @override
  String get readyToExploreWorld => '¿Listo para descubrir nuevos mundos?';

  @override
  String get viewWorld => 'Ver Mundo';

  @override
  String get resume => 'Reanudar';

  @override
  String get finish => 'Finalizar';

  @override
  String get tags => 'Etiquetas';

  @override
  String get adultContentWarning =>
      'Advertencia de Contenido para Adultos (+18)';

  @override
  String get freeChapters => 'Capítulos Gratuitos';

  @override
  String get codexPremium => 'PREMIUM DEL CODEX';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Usuario';

  @override
  String get photoSent => '📸 envió una foto';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'No se pudo cargar el contenido.';

  @override
  String get paymentError => 'Error de pago: error';

  @override
  String get errorGeneric => 'Error';

  @override
  String get storyLanguage => 'Idioma de la Historia';

  @override
  String get contentLanguagePref => 'Preferencia de Idioma de Contenido';

  @override
  String get contentLangDesc => '¿En qué idioma quieres ver las historias?';

  @override
  String get contentSection => 'CONTENIDO';

  @override
  String get chinese => 'Chino';

  @override
  String get hindi => 'hindi';

  @override
  String get portuguese => 'Portugués';

  @override
  String get japanese => 'Japonés';

  @override
  String get arabic => 'Árabe';

  @override
  String get korean => 'Coreano';

  @override
  String get sendFeedback => 'Enviar Comentarios';

  @override
  String get feedbackPlaceholder => 'Escribe tus comentarios aquí...';

  @override
  String get feedbackSent => '¡Comentarios enviados!';

  @override
  String get noFeedback => 'Aún no hay comentarios.';

  @override
  String get writeReply => 'Escribe tu respuesta...';

  @override
  String get replySent => '¡Respuesta enviada!';

  @override
  String get systemAndFeedback => 'Sistema y Comentarios';

  @override
  String get signature => 'Firma';

  @override
  String get codexTeam => 'Equipo CODEX';

  @override
  String get feedbackTitle => 'Comentarios';

  @override
  String get feedbackSubtitle => '¡Nos encantaría escuchar tus ideas!';

  @override
  String get feedbackHint => 'Escribe tus comentarios aquí...';

  @override
  String get feedbackError =>
      'No se pudieron enviar los comentarios. Por favor, inténtalo más tarde.';

  @override
  String get feedbackTypeLabel => 'Tipo de Comentario';

  @override
  String get bugReport => 'Reporte de Error';

  @override
  String get featureRequest => 'Solicitud de Función';

  @override
  String get generalFeedback => 'Comentario General';

  @override
  String get selectFeedbackType => 'Seleccione el tipo de comentario';

  @override
  String get feedbackTypeRequired => 'El tipo de comentario es obligatorio.';

  @override
  String get yourMessage => 'Tu Mensaje';

  @override
  String get adminReply => 'Respuesta del Administrador';

  @override
  String get waitingForReply => 'Esperando respuesta...';

  @override
  String get updateAvailableTitle => '¡Nueva Actualización Disponible!';

  @override
  String get updateAvailableDesc =>
      'Descarga la actualización para obtener nuevas funciones y mejoras para una mejor experiencia.';

  @override
  String get updateRequiredDesc =>
      'Es necesario instalar esta actualización para continuar usando la aplicación.';

  @override
  String get updateNowButton => 'Actualizar Ahora';

  @override
  String get updateLaterButton => 'Más Tarde';

  @override
  String get updateRequiredWarning => 'Esta actualización es obligatoria';

  @override
  String get tutorialHomeWalletTitle => 'Billetera y Mercado';

  @override
  String get tutorialHomeWalletDesc =>
      'Desde aquí puedes ver tu saldo de Codex Coins y comprar nuevos coins en el mercado.';

  @override
  String get tutorialHomeNotificationsTitle => 'Notificaciones';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Mantente informado al instante sobre novedades en tus historias y nuevos seguidores.';

  @override
  String get tutorialHomeChatTitle => 'Mensajes';

  @override
  String get tutorialHomeChatDesc =>
      'Puedes mensajear con otros escritores y lectores desde aquí.';

  @override
  String get tutorialHomeForumTitle => 'Foro y Discusión';

  @override
  String get tutorialHomeForumDesc =>
      'Usa este espacio para interactuar con la comunidad y debatir sobre diversos temas.';

  @override
  String get tutorialHomeWriteTitle => 'Escribir Historia';

  @override
  String get tutorialHomeWriteDesc =>
      'Haz clic en este botón para crear tu propia historia y darla a conocer al mundo.';

  @override
  String get tutorialHomeProfileTitle => 'Mi Perfil';

  @override
  String get tutorialHomeProfileDesc =>
      'Ve aquí para gestionar tus historias y realizar ajustes en tu perfil.';

  @override
  String get tutorialHomeMatchTitle => 'Match de Escritores';

  @override
  String get tutorialHomeMatchDesc =>
      '¡Usa este botón para descubrir nuevos escritores y hacer match! Vamos a probarlo.';

  @override
  String get tutorialChatNewMsgTitle => 'Nuevo Mensaje';

  @override
  String get tutorialChatNewMsgDesc =>
      'Desde aquí puedes iniciar un nuevo chat.';

  @override
  String get tutorialChatSearchTitle => 'Buscar';

  @override
  String get tutorialChatSearchDesc => 'Busca entre tus chats existentes.';

  @override
  String get tutorialProfileEditTitle => 'Editar Perfil';

  @override
  String get tutorialProfileEditDesc =>
      'Aquí puedes actualizar tu biografía, nombre de usuario y fotos de perfil.';

  @override
  String get tutorialProfileSettingsTitle => 'Ajustes';

  @override
  String get tutorialProfileSettingsDesc =>
      'Configura tus preferencias de la app, ajustes de privacidad y elección de tema desde aquí.';

  @override
  String get tutorialSearchTitle => 'Búsqueda Exhaustiva';

  @override
  String get tutorialSearchDesc =>
      'Busca por nombre de historia, autor o palabras clave.';

  @override
  String get tutorialSearchCategoriesTitle => 'Categorías';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtra las historias seleccionando los géneros que te interesan.';

  @override
  String get tutorialDiscussionTitle => 'Temas de Discusión';

  @override
  String get tutorialDiscussionDesc =>
      'Aquí puedes ver los debates actuales para interactuar con la comunidad.';

  @override
  String get tutorialDiscussionAddTitle => 'Abrir Nuevo Tema';

  @override
  String get tutorialDiscussionAddDesc =>
      'Usa este botón para iniciar tu propio tema de discusión.';

  @override
  String get tutorialCoinPackagesTitle => 'Paquetes de Codex Coins';

  @override
  String get tutorialCoinPackagesDesc =>
      'Consigue coins para acceder a historias originales y apoyar a los escritores.';

  @override
  String get tutorialCoinFreeTitle => 'Coins Gratis';

  @override
  String get tutorialCoinFreeDesc =>
      'Gana coins gratis viendo anuncios o con bonos diarios.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filtros de Clasificación';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Mira los mejores de la semana, del mes o de todos los tiempos.';

  @override
  String get tutorialLeaderboardListTitle => 'Podio de Líderes';

  @override
  String get tutorialLeaderboardListDesc =>
      'Descubre los escritores e historias más populares de la aplicación.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Portada de la Historia';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Sube una foto de portada impactante para atraer a los lectores.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Detalles de la Historia';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Define tu historia eligiendo el título, resumen y género.';

  @override
  String get tutorialWriteStatsTitle => 'Estadísticas del Escritor';

  @override
  String get tutorialWriteStatsDesc =>
      'Sigue aquí el número total de lecturas, me gusta y seguidores de tus historias.';

  @override
  String get tutorialWriteCreateTitle => 'Crear Nueva Historia';

  @override
  String get tutorialWriteCreateDesc =>
      '¡Libera tu imaginación! Usa este botón para empezar a escribir una nueva historia.';

  @override
  String get tutorialReadingSettingsTitle => 'Ajustes de Apariencia';

  @override
  String get tutorialReadingSettingsDesc =>
      'Ajusta el tamaño de letra, la fuente y el color de fondo como prefieras.';

  @override
  String get tutorialReadingTtsTitle => 'Lectura en Voz Alta';

  @override
  String get tutorialReadingTtsDesc =>
      '¿Quieres sentarte y escuchar la historia? Puedes iniciar la lectura en voz alta con este botón.';

  @override
  String get tutorialReadingLikeTitle => 'Me gusta y Comentar';

  @override
  String get tutorialReadingLikeDesc =>
      'Puedes darle me gusta a la historia y compartir tus ideas en los comentarios para apoyar al escritor.';

  @override
  String get tutorialMatchCardTitle => 'Tarjetas de Escritores';

  @override
  String get tutorialMatchCardDesc =>
      'Puedes ver los perfiles y las historias populares de los escritores aquí.';

  @override
  String get tutorialMatchLikeTitle => 'Me gusta';

  @override
  String get tutorialMatchLikeDesc =>
      'Desliza a la derecha o pulsa este botón para que te guste el escritor.';

  @override
  String get tutorialMatchDislikeTitle => 'Pasar';

  @override
  String get tutorialMatchDislikeDesc =>
      'Si no te interesa, desliza a la izquierda o pulsa este botón.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Súper Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      '¡Si te gustó mucho, lanza un Súper Like para llamar la atención!';

  @override
  String get tutorialSkip => 'SALTAR';

  @override
  String get tutorialContinueReadingTitle => 'Continuar Leyendo';

  @override
  String get tutorialContinueReadingDesc =>
      'Continúa tus historias desde donde las dejaste.';

  @override
  String get tutorialStoryCardsTitle => 'Tarjetas de Historias';

  @override
  String get tutorialStoryCardsDesc =>
      'Toca para empezar a leer o ver los detalles.';

  @override
  String get tutorialLibraryTitle => 'Tu Biblioteca';

  @override
  String get tutorialLibraryDesc =>
      'Accede aquí a tus historias guardadas, descargadas y listas de lectura.';

  @override
  String get tutorialMenuSettingsTitle => 'Menú y Ajustes';

  @override
  String get tutorialMenuSettingsDesc =>
      'Encuentra ajustes, opciones de tema, tabla de clasificación y más en este menú.';

  @override
  String get tutorialWelcomeTitle => '¡Bienvenido a Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Permítenos presentarte la aplicación. Toca en cualquier lugar para continuar o salta el recorrido.';

  @override
  String get totalLabel => 'total';

  @override
  String get reactionsLabel => 'Reacciones';

  @override
  String get voiceNotesLabel => 'Notas de Voz';

  @override
  String get recordLabel => 'Grabación';

  @override
  String get noVoiceNotes => 'Aún no hay notas de voz';

  @override
  String get firstVoiceNotePrompt => '¡Sé el primero en dejar una nota de voz!';

  @override
  String get microphonePermissionRequired => 'Se requiere permiso de micrófono';

  @override
  String get saveVoiceNote => 'Guardar Nota de Voz';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Grabación de voz para el párrafo $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Máx: 30:00';
  }

  @override
  String get startRecordingPrompt => 'Toca el botón para iniciar la grabación';

  @override
  String get voiceNoteUploadError => 'No se pudo subir la nota de voz';

  @override
  String get report => 'Reportar';

  @override
  String get podcastStudio => 'Estudio de Podcast';

  @override
  String get soundEffects => 'Efectos de Sonido';

  @override
  String get startNarrationPrompt =>
      'Toca el botón de grabar para empezar a leer el capítulo en voz alta';

  @override
  String get narrationUploading => 'Subiendo narración...';

  @override
  String get narrationUploadSuccess => '¡Subido con éxito!';

  @override
  String get narrationUploadError => 'La subida ha fallado';

  @override
  String get selectNarration => 'Seleccionar Narración';

  @override
  String narratorLabel(String name) {
    return 'Narrador: $name';
  }

  @override
  String get noNarrations => 'Aún no hay narraciones';

  @override
  String get firstNarrationPrompt => '¡Sé el primero en grabar un audiolibro!';

  @override
  String get pendingNarrationsEmpty => 'No hay narraciones pendientes';

  @override
  String get approve => 'Aprobar';

  @override
  String get nowPlaying => 'REPRODUCIENDO AHORA';

  @override
  String get sleepTimer => 'Temporizador de Apagado';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get endOfChapter => 'Al final del capítulo';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Se detendrá en $minutes minutos';
  }

  @override
  String get newAudioChapter => 'Nuevo Capítulo de Audio';

  @override
  String get editAudioChapter => 'Editar Capítulo';

  @override
  String get recordingStatusLabel => 'Grabando...';

  @override
  String get recordingCompleteLabel => 'Grabación Completada';

  @override
  String get rerecordLabel => 'Grabar de Nuevo';

  @override
  String get readyToRecordLabel => 'Listo para Grabar';

  @override
  String get startRecordingActionLabel =>
      'Toca el botón para iniciar la grabación';

  @override
  String get storyFormat => 'Formato de Historia';

  @override
  String get writtenStory => 'Historia Escrita';

  @override
  String get writeText => 'Escribir capítulos como texto';

  @override
  String get audioStory => 'Historia de Audio';

  @override
  String get recordAudio => 'Grabar narración de voz';

  @override
  String get audioStoryInfo =>
      'En el modo Historia de Audio, puedes grabar tu propia voz para cada capítulo.';

  @override
  String get effectRain => 'Lluvia';

  @override
  String get effectThunder => 'Trueno';

  @override
  String get effectWind => 'Viento';

  @override
  String get effectFire => 'Fuego';

  @override
  String get effectOcean => 'Olas del Mar';

  @override
  String get effectBirds => 'Canto de Pájaros';

  @override
  String get effectFootsteps => 'Pasos';

  @override
  String get effectDoor => 'Puerta Abriéndose';

  @override
  String get effectKnock => 'Puerta Golpeando';

  @override
  String get effectGlass => 'Cristal Rompiéndose';

  @override
  String get effectSuspense => 'Suspenso';

  @override
  String get effectRomantic => 'Romántico';

  @override
  String get effectHappy => 'Alegre';

  @override
  String get effectSad => 'Melancólico';

  @override
  String get effectHorror => 'Terror';

  @override
  String get effectCrowd => 'Multitud';

  @override
  String get effectCity => 'Ciudad';

  @override
  String get effectForest => 'Bosque';

  @override
  String get anonymousLabel => 'Anónimo';

  @override
  String get categoryNature => 'Naturaleza';

  @override
  String get categoryAction => 'Acción';

  @override
  String get categoryMusic => 'Música';

  @override
  String get categoryAmbience => 'Ambiente';

  @override
  String get pleaseEnterChapterTitle =>
      'Por favor, ingrese el título del capítulo';

  @override
  String get pleaseRecordAudio => 'Por favor, realice una grabación de voz';

  @override
  String get paragraph => 'Párrafo';

  @override
  String get noPendingNarrations => 'No hay narraciones pendientes';

  @override
  String effectsCount(int count) {
    return '$count efectos';
  }

  @override
  String get studioGain => 'Ganancia';

  @override
  String get studioReverb => 'Reverberación';

  @override
  String get studioNoiseReduction => 'Reducción de Ruido';

  @override
  String get micSettings => 'Ajustes de Micrófono';

  @override
  String get waveform => 'Onda de Sonido';

  @override
  String get fromYourVoice => 'Desde tu Voz';

  @override
  String get listenNow => 'Escuchar Ahora';

  @override
  String get minutes => 'Minutos';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Velocidad';

  @override
  String get likeVerb => 'Me gusta';

  @override
  String get studioRecording => 'Grabando';

  @override
  String get studioPaused => 'Pausado';

  @override
  String get studioResume => 'Continuar';

  @override
  String get studioStop => 'Detener';

  @override
  String get studioTrimStart => 'Inicio de Recorte';

  @override
  String get studioTrimEnd => 'Fin de Recorte';

  @override
  String get studioDeleteSegment => 'Eliminar Segmento';

  @override
  String get studioNoiseRemoval => 'Eliminación de Ruido';

  @override
  String get studioAudioCleaning => 'Limpieza de Audio';

  @override
  String get studioEffectsLibrary => 'Biblioteca de Efectos';

  @override
  String get authorNote => 'Nota del Autor';

  @override
  String get listenAuthorNote => 'Escuchar nota de voz del autor';

  @override
  String get addToCollection => 'Añadir a la Colección';

  @override
  String get createCollection => 'Crear Colección';

  @override
  String get collectionName => 'Nombre de la Colección';

  @override
  String get myCollections => 'Mis Colecciones';

  @override
  String get readyToRecord => 'Listo para Grabar';

  @override
  String get script => 'Guion';

  @override
  String get autoScroll => 'Auto Desplazamiento';

  @override
  String get discardRecordingTitle => '¿Borrar Grabación?';

  @override
  String get discardRecordingDesc => 'Esta grabación se eliminará...';

  @override
  String get uploadSuccess => '¡Narración Publicada!';

  @override
  String uploadFailed(String error) {
    return 'La subida ha fallado: $error';
  }

  @override
  String get narrationPublishedTitle => '¡Narración Publicada!';

  @override
  String get narrationPublishedDesc =>
      'Tu narración ha sido subida con éxito y los lectores ya pueden escucharla.';

  @override
  String get micPermissionRequired => 'Se requiere permiso de micrófono';

  @override
  String get giftLabel => 'Regalo';

  @override
  String get bookmark => 'Añadir Marcador';

  @override
  String get bookmarkAdded => 'Marcador añadido';

  @override
  String get bookmarkRemoved => 'Marcador eliminado';

  @override
  String get selectGift => 'Elegir Regalo';

  @override
  String giftSent(String name) {
    return '¡Regalo enviado!';
  }

  @override
  String get premiumListening => 'Escucha Premium';

  @override
  String get noCollectionsYet => 'Aún no hay colecciones';

  @override
  String get createFirstCollection => '¡Crea tu primera colección!';

  @override
  String storiesCount(int count) {
    return '$count historias';
  }

  @override
  String get addedToCollection => 'Añadido a la colección';

  @override
  String get removedFromCollection => 'Eliminado de la colección';

  @override
  String get reviewRecording => 'Revisar Grabación';

  @override
  String get rerecord => 'Grabar de Nuevo';

  @override
  String get exitRecordingTitle => 'Grabación en Curso';

  @override
  String get exitRecordingMessage =>
      'Si sales, se perderá la grabación actual. ¿Estás seguro de que quieres salir?';

  @override
  String get effectAdded => 'Efecto añadido';

  @override
  String get cutRegions => 'Secciones Recortadas';

  @override
  String get recording => 'Grabación';

  @override
  String get ready => 'Listo';

  @override
  String get voiceNote => 'Nota de Voz';

  @override
  String get ecoCancellation => 'Cancelación de Eco';

  @override
  String get audioCompression => 'Compresión de Audio';

  @override
  String get scriptReading => 'Lectura';

  @override
  String get scriptWriting => 'Escritura';

  @override
  String get scriptWritingHint =>
      'Texto que los oyentes seguirán. Deja una línea en blanco entre párrafos.';

  @override
  String get enterScriptHint => 'Escribe el texto de la historia aquí...';

  @override
  String get audioEditor => 'Edición de Audio';

  @override
  String get trimAudio => 'Recorte';

  @override
  String get audioEffects => 'Efectos de Audio';

  @override
  String get fadeEffects => 'Efectos de Fade';

  @override
  String get backgroundMusic => 'Sonido de Fondo';

  @override
  String get noiseReduction => 'Reducción de Ruido';

  @override
  String get bassBoost => 'Refuerzo de Bajos';

  @override
  String get reverb => 'Reverberación';

  @override
  String get duration => 'Duración';

  @override
  String get applyChanges => 'Aplicar Cambios';

  @override
  String get bgMusicRain => 'Lluvia';

  @override
  String get bgMusicForest => 'Bosque';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'lofi';

  @override
  String get bgMusicOcean => 'Océano';

  @override
  String get bgMusicCafe => 'Café';

  @override
  String get equalizer => 'Ecualizador';

  @override
  String get bass => 'Bajos';

  @override
  String get treble => 'Agudos';

  @override
  String get reset => 'Restablecer';

  @override
  String get addBookmark => 'Añadir Marcador';

  @override
  String get bookmarks => 'Marcadores';

  @override
  String get noBookmarks => 'Aún no hay marcadores';

  @override
  String get downloadForOffline => 'Descargar para Offline';

  @override
  String get downloading => 'Descargando...';

  @override
  String get deleteDownload => 'Eliminar Descarga';

  @override
  String get deleteDownloadConfirm => '¿Deseas eliminar el archivo offline?';

  @override
  String get shareAtTime => 'Compartir este Minuto';

  @override
  String get searchWord => 'Buscar esta palabra en el diccionario';

  @override
  String get chapterTitle => 'Título del Capítulo';

  @override
  String get apply => 'Aplicar';

  @override
  String get maxDistance => 'Distancia Máxima';

  @override
  String get defaultUserName => 'Usuario';

  @override
  String get insufficientCoinsForSuperLike =>
      '¡Coins insuficientes para Selección del Editor!';

  @override
  String get km => 'kilómetros';

  @override
  String get storyNotFound => 'Historia no encontrada';

  @override
  String get continueListening => 'Continuar Escuchando';

  @override
  String get continueReadingPrefix => 'Donde lo dejaste: ';

  @override
  String get startListening => 'EMPEZAR A ESCUCHAR';

  @override
  String get minutesAbbr => 'mín.';

  @override
  String get audioNote => 'Nota de Audio';

  @override
  String get commentAction => 'Comentar';

  @override
  String get commentNotificationTitle => '¡Nuevo comentario en tu historia! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username comentó en una cita: \"$comment\"';
  }

  @override
  String get tokenError => 'No se pudo obtener la información del token.';

  @override
  String get socialLikeNotifTitle => 'Nuevo Me Gusta';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name le dio me gusta a tu publicación: \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nueva Respuesta';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name respondió a tu publicación: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Citado';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name citó tu publicación: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'Republicado';

  @override
  String socialRepostNotifBody(String name) {
    return '$name republicó tu publicación.';
  }

  @override
  String get codexCoinRateTR => '1 moneda del Códice = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 moneda del Códice = 0,20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount CODEX COINS';
  }

  @override
  String get adminPanelSubtitle => 'Gestión del Sistema y Estadísticas';

  @override
  String get loginRequired => 'Por favor, inicia sesión';

  @override
  String get noDrafts => 'No se encontraron borradores.';

  @override
  String get defaultShareText => 'Una cita de las historias de Codex...';

  @override
  String get requiredField => 'Este campo es obligatorio';

  @override
  String get passwordMismatch => 'Las contraseñas no coinciden';

  @override
  String get other => 'Otros';

  @override
  String get postUpdated => '¡Publicación actualizada!';

  @override
  String get commentDeleted => '¡Comentario eliminado!';

  @override
  String get editComment => 'Editar Comentario';

  @override
  String get commentUpdated => '¡Comentario actualizado!';

  @override
  String get userBlockedYou => 'Este usuario te ha bloqueado';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get premiumSubscription => 'Códice Premium';

  @override
  String get premiumActive => 'ACTIVO';

  @override
  String get premiumFeatureNoAds => 'Experiencia sin anuncios';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins cada mes';

  @override
  String get premiumFeatureBadge => 'Insignia premium exclusiva';

  @override
  String premiumExpiryDate(String date) {
    return 'Vence: $date';
  }

  @override
  String get purchaseButton => 'Comprar';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get coinPackageSubtitle => 'Paquete de Codex Coins';

  @override
  String get premiumActivated => '¡Membresía Premium activada! 🎉';

  @override
  String get giftReceivedTitle => '¡Recibiste un Regalo! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '¡$senderName te envió $amount Coins de regalo por \'$storyTitle\'!';
  }

  @override
  String get giftSentTitle => 'Regalo Enviado ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Has regalado $amount Coins al escritor $authorName.';
  }

  @override
  String get premiumActiveTitle => '¡Premium Activo! 🌟';

  @override
  String get premiumActiveBody =>
      'Tu membresía Codex Premium ha comenzado con éxito. ¡Gracias!';

  @override
  String get coinsLoadedTitle => 'Coins Cargados 💰';

  @override
  String coinsLoadedBody(int amount) {
    return 'Se han añadido $amount Coins a tu cuenta. ¡Disfruta la lectura!';
  }

  @override
  String get editorsChoiceDesc => 'Lo que definitivamente no te puedes perder';

  @override
  String get channels => 'Canales';

  @override
  String get createChannel => 'Crear Canal';

  @override
  String get channelDesc => 'Descripción';

  @override
  String get channelNameHint => 'Ej: Club de Lectura';

  @override
  String get joinChannel => 'Unirse al Canal';

  @override
  String get channelMembers => 'Miembros';

  @override
  String get noChannels => 'No se encontraron canales';

  @override
  String get createChannelTitle => 'Crear Canal';

  @override
  String get noPinnedMessages => 'No hay mensajes fijados';

  @override
  String pinnedBy(String senderName) {
    return 'Fijado por $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Modo lento activo. Espere ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Subiendo archivo...';

  @override
  String get shareImage => 'Compartir Imagen';

  @override
  String get shareVideo => 'Compartir Video';

  @override
  String get camera => 'Cámara';

  @override
  String get moderationSettings => 'Ajustes de Moderación';

  @override
  String get slowMode => 'Modo Lento';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'Tiempo de espera de ${seconds}s entre mensajes';
  }

  @override
  String get selectDuration => 'Seleccionar Duración';

  @override
  String userMutedFor(String duration) {
    return 'Usuario silenciado por $duration';
  }

  @override
  String get myProfile => 'Mi Perfil';

  @override
  String get promoteToAdmin => 'Hacer Administrador';

  @override
  String get demoteAdmin => 'Quitar de Administrador';

  @override
  String get muteUser => 'Silenciar';

  @override
  String get kick => 'Expulsar';

  @override
  String get ban => 'Banear';

  @override
  String get unpinMessage => 'Desfijar Mensaje';

  @override
  String get pinMessage => 'Fijar Mensaje';

  @override
  String welcomeToRoom(String roomName) {
    return '¡Bienvenidos a la sala # $roomName!';
  }

  @override
  String get startConversation => 'Inicia la conversación.';

  @override
  String get typeToSearch => 'Escribe para buscar';

  @override
  String noResultsFor(String query) {
    return 'No se encontraron resultados para \"$query\"';
  }

  @override
  String get changePassword => 'Cambiar Contraseña';

  @override
  String get oldPassword => 'Antigua Contraseña';

  @override
  String get newPassword => 'Nueva Contraseña';

  @override
  String get passwordRequired => 'Contraseña obligatoria';

  @override
  String get incorrectPassword => 'Contraseña Incorrecta';

  @override
  String get passwordUpdated => 'Contraseña actualizada con éxito';

  @override
  String enterRoomPassword(String roomName) {
    return 'Ingrese Contraseña para #$roomName';
  }

  @override
  String get textChannels => 'CANALES DE TEXTO';

  @override
  String get createTextChannel => 'Crear Canal de Texto';

  @override
  String get textChannel => 'Canal de Texto';

  @override
  String get lockedChannel => 'Canal Bloqueado (Con contraseña)';

  @override
  String get editChannel => 'Editar Canal';

  @override
  String get channelDescription => 'Descripción del Canal';

  @override
  String get members => 'MIEMBROS';

  @override
  String get online => 'EN LÍNEA';

  @override
  String get offline => 'DESCONECTADO';

  @override
  String get owner => 'Fundador';

  @override
  String get admin => 'Administrador';

  @override
  String slowModeDesc(int seconds) {
    return 'Los miembros pueden enviar un mensaje cada $seconds segundos.';
  }

  @override
  String get channelCreated => 'Canal creado con éxito';

  @override
  String get channelDeleted => 'Canal eliminado';

  @override
  String get deleteChannelConfirm =>
      '¿Estás seguro de que quieres eliminar este canal? Esta acción no se puede deshacer.';

  @override
  String get leaveChannelConfirm =>
      '¿Estás seguro de que quieres salir de este canal?';

  @override
  String get messagePinned => 'Mensaje fijado';

  @override
  String get messageUnpinned => 'Mensaje desfijado';

  @override
  String get searchChannels => 'Buscar Canal';

  @override
  String get searchMembers => 'Buscar Miembro';

  @override
  String get noMembers => 'No se encontraron miembros';

  @override
  String get gallery => 'Galería';

  @override
  String get copyText => 'Copiar Texto';

  @override
  String get readingListCreated => 'Lista de lectura creada';

  @override
  String get readingListDeleted => 'Lista de lectura eliminada';

  @override
  String get addToReadingList => 'Añadir a la Lista de Lectura';

  @override
  String get createReadingList => 'Crear Lista de Lectura';

  @override
  String get publicList => 'Pública';

  @override
  String get privateList => 'Lista Privada';

  @override
  String get emptyReadingList => 'Esta lista de lectura está vacía';

  @override
  String get join => 'Unirse';

  @override
  String get required => 'Obligatorio';

  @override
  String get closeSearch => 'Cerrar Búsqueda';

  @override
  String readingListShareMessage(String listName, int count) {
    return '¡Echa un vistazo a la lista de lectura \'$listName\' que preparé en Codex! Contiene $count historias geniales.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Mi Lista de Lectura de Codex: $listName';
  }

  @override
  String get noReadingListsCreated => 'Aún no has creado ninguna lista.';

  @override
  String get noPublicReadingLists => 'Este usuario no tiene listas públicas.';

  @override
  String get untitledCollection => 'Colección sin nombre';

  @override
  String get shareList => 'Compartir Lista';

  @override
  String get addMembers => 'Añadir Miembros';

  @override
  String get broadcastChannel => 'Anuncio (Solo Administradores)';

  @override
  String get broadcastRoom => 'Sala de Anuncios';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Solo los administradores pueden publicar en esta sala.';

  @override
  String get roomCapacity => 'Capacidad de la Sala';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String usersCount(int count) {
    return '$count Personas';
  }

  @override
  String get roomFull => 'Sala Llena';

  @override
  String get joinRoom => 'Unirse a la Sala';

  @override
  String chapterAge(String age) {
    return 'Capítulo $age';
  }

  @override
  String get synopsis => 'Contraportada';

  @override
  String get nextBook => 'Siguiente Libro';

  @override
  String get currentlyReading => 'Leyendo ahora';

  @override
  String get editorsChoiceAction => 'Selección del Editor';

  @override
  String matchScore(int score) {
    return '$score% Compatibilidad';
  }

  @override
  String get nearby => 'Cerca';

  @override
  String get editMatchProfile => 'Editar Perfil de Match';

  @override
  String get photosMax5 => 'Fotos (Máx 5)';

  @override
  String get booksReadCount => 'Libros Leídos';

  @override
  String get favoriteBook => 'Tu Libro Favorito';

  @override
  String get top10Books => 'Lista Top 10 Libros';

  @override
  String get bookLabel => 'Libro';

  @override
  String get favGenresMax5 => 'Géneros que te gustan (Máx 5)';

  @override
  String get max5GenresError => 'Puedes seleccionar hasta 5 géneros';

  @override
  String get matchBio => 'Biografía de Match';

  @override
  String get matchBioHint =>
      'Lo que escribas aquí aparecerá en tu tarjeta de match...';

  @override
  String get uploadAtLeastOnePhoto => 'Debes subir al menos 1 foto';

  @override
  String get profileSavedSuccess => 'Perfil guardado con éxito';

  @override
  String get favoriteBooks => 'Libros Favoritos';

  @override
  String get removeAdsDescription =>
      '¡Puedes eliminar los anuncios adquiriendo la versión Premium!';

  @override
  String get premiumCTA => 'Echar un Vistazo Ahora';

  @override
  String get reasonSameFavBook => '¡Tienen el mismo Libro Favorito! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'Libros comunes: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'Géneros comunes: $genres';
  }

  @override
  String get reasonReadingSameBook => 'Leyendo el mismo libro 📖';

  @override
  String get reasonNewDiscovery => 'Descubre a alguien nuevo 👋';

  @override
  String matchScoreCommon(String common) {
    return 'Comunes: $common';
  }

  @override
  String get initialMatchMessage => '¡Nuevo match! Di hola 👋';

  @override
  String get legalDisclosureTitle =>
      'Información legal y descargo de responsabilidad';

  @override
  String get legalHeaderWarning =>
      'Lea atentamente esta información legal antes de utilizar la plataforma Codex. Asegúrese de comprender todos sus derechos y responsabilidades antes de participar en actividades de monetización, obsequios, compras y suscripciones en la plataforma.';

  @override
  String get legalTableOfContents => 'Tabla de contenido';

  @override
  String get legalEarningMechTitle => 'Mecanismo de ganancias';

  @override
  String get legalEarningMechContent =>
      '1. MODELO DE GANANCIAS PARA LOS AUTORES\n\nComo autor en la plataforma Codex, puede obtener ingresos mediante los siguientes métodos:\n\n• Capítulos bloqueados: puedes marcar ciertos capítulos de tu historia como contenido premium. Los lectores pagan monedas para leer estos capítulos.\n\n• Propinas/Regalos: Los lectores pueden enviarle Monedas directamente si disfrutan de su historia.\n\n• Ingresos por suscripción: los autores suscriptores del Codex disfrutan de beneficios especiales y reciben una mayor proporción de los ingresos.\n\n2. AVISOS IMPORTANTES\n\n• Sus ganancias se calculan después de deducir la comisión de la plataforma.\n• Hay un monto mínimo de retiro (consulte la sección de configuración).\n• Las solicitudes de pago se procesan dentro de 7 a 14 días hábiles.\n• Es posible que se requiera la aprobación de la administración de la plataforma.\n\n3. RESPONSABILIDAD LEGAL\n\n• Usted es responsable de sus ingresos del trabajo.\n• Debes cumplir con tus obligaciones tributarias.\n• El Codex sirve únicamente como plataforma intermediaria.';

  @override
  String get legalGiftSystemTitle => 'Sistema de regalos y propinas';

  @override
  String get legalGiftSystemContent =>
      '1. CÓMO FUNCIONA EL SISTEMA DE REGALOS\n\nLos lectores pueden apoyar a sus autores favoritos enviando monedas:\n\n• Se puede enviar un mínimo de 1 moneda.\n• No hay límite máximo de regalos.\n• Los regalos enviados NO SON REEMBOLSABLES.\n\n2. PARA LOS AUTORES\n\n• Se deduce el 30 % de la comisión de la plataforma de los regalos que recibe.\n• El importe restante se acredita en su billetera.\n• Puede iniciar un retiro desde su billetera.\n\n3. PARA LECTORES\n\n• NO SE PUEDEN realizar reembolsos de monedas después de enviar un regalo.\n• Si envías un regalo a la persona equivocada, la plataforma no se hace responsable.\n• Las transacciones de regalos se procesan al instante.\n\n4. RESPONSABILIDAD DE LA PLATAFORMA\n\n• Codex actúa únicamente como intermediario en transacciones de regalos entre usuarios.\n• Comuníquese con el equipo de soporte si ocurre un error técnico después de enviar un regalo.\n• La plataforma no garantiza reembolsos de regalos bajo ninguna circunstancia.';

  @override
  String get legalLockedContentTitle =>
      'Contenido bloqueado y política de compra';

  @override
  String get legalLockedContentContent =>
      '1. ¿QUÉ ES EL CONTENIDO BLOQUEADO?\n\nLos autores pueden marcar ciertos capítulos de sus historias como \'Codex Original\'. Estos capítulos:\n\n• Requerir que los lectores paguen monedas para desbloquear.\n• Normalmente cuesta 5 monedas por capítulo (el autor puede ajustarlo).\n• Son accesibles permanentemente una vez desbloqueados.\n\n2. REGLAS DE COMPRA\n\n• Los capítulos bloqueados NO PUEDEN SER REEMBOLSADOS después de la compra.\n• Tienes acceso ilimitado al contenido.\n• Comuníquese con el equipo de soporte si tiene problemas técnicos.\n\n3. USO DE MONEDAS\n\n• La transacción de compra se deduce instantáneamente de su saldo de monedas.\n• La transacción no se completará si no hay saldo suficiente.\n• Puedes utilizar la sección Tienda para comprar Monedas.\n\n4. CALIDAD DEL CONTENIDO Y RESPONSABILIDAD\n\n• Codex NO ES RESPONSABLE de la calidad del contenido producido por los autores.\n• Puede informar quejas de contenido al equipo de soporte.\n• La plataforma se reserva el derecho de eliminar contenido inapropiado.';

  @override
  String get legalSubscriptionTitle => 'Sistema de suscripción y monedas';

  @override
  String get legalSubscriptionContent =>
      '1. SISTEMA DE MONEDAS DEL CODEX\n\nCoin es la moneda virtual de la plataforma Codex:\n\n• Comprado con dinero real.\n• Se utiliza para desbloquear contenido bloqueado.\n• Se utiliza para enviar sugerencias a los autores.\n• Las compras de monedas NO SON REEMBOLSABLES.\n\n2. COMPRAR MONEDAS\n\n• Comprado a través de Google Play Store o App Store.\n• Se puede utilizar pago móvil, tarjeta de crédito u otros métodos de pago.\n• Las monedas compradas se cargan instantáneamente en su cuenta.\n\n3. SISTEMA DE SUSCRIPCIÓN (PARA AUTORES)\n\nLos autores pueden solicitar convertirse en \'Autor suscriptor del Codex\':\n\n• Se requiere la aprobación de la administración de la plataforma.\n• Los autores suscriptores se benefician de tasas de comisión más bajas.\n• Ofrece distintivos especiales y ventajas de visibilidad.\n\n4. ADVERTENCIAS IMPORTANTES\n\n• Las monedas NO SE PUEDEN CONVERTIR en dinero real (sólo se pueden retirar las ganancias de los autores).\n• Si elimina su cuenta, las monedas no utilizadas NO SERÁN REEMBOLSADAS.\n• Tu saldo de Coins no tiene fecha de vencimiento.';

  @override
  String get legalCommissionTitle => 'Comisión de Plataforma';

  @override
  String get legalCommissionContent =>
      '1. TASAS DE COMISIÓN\n\nLa plataforma Codex cobra comisiones por las siguientes transacciones:\n\n• De ventas de capítulos bloqueados: 30%\n• De ingresos por propinas/obsequios: 30%\n• Estas tarifas pueden cambiar (los usuarios serán notificados con antelación).\n\n2. CÁLCULO DE LA COMISIÓN\n\nEjemplo:\n• Un lector envía 10 monedas como propina.\n• Comisión de plataforma: 3 monedas (30%)\n• Acreditado en la billetera del autor: 7 monedas\n\n3. ¿POR QUÉ SE COBRA COMISIÓN?\n\n• Costos del servidor\n• Desarrollo y mantenimiento de aplicaciones.\n• Tarifas de procesamiento de pagos\n• Atención al cliente y moderación\n• Seguridad y protección de datos\n\n4. BENEFICIOS DE LA SUSCRIPCIÓN\n\nLas tasas de comisión son más bajas para los autores suscriptores del Codex:\n\n• Comisión estándar: 30%\n• Comisión de autor del suscriptor: 20% (se puede determinar después de la solicitud)\n\n5. TRANSPARENCIA\n\n• Puede ver los detalles de las comisiones desde la pantalla de su billetera.\n• El monto de las ganancias netas se muestra para cada transacción.';

  @override
  String get legalDisclaimerTitle => 'Descargo de responsabilidad';

  @override
  String get legalDisclaimerContent =>
      '1. RESPONSABILIDAD DE LA PLATAFORMA\n\nLa plataforma del Códice:\n\n• Actúa únicamente como plataforma INTERMEDIARIA entre usuarios.\n• NO ES RESPONSABLE del contenido producido por los usuarios.\n• Sólo proporciona infraestructura técnica para transacciones financieras entre usuarios.\n\n2. RESPONSABILIDAD DEL CONTENIDO\n\n• Los autores declaran que poseen los derechos de autor del contenido que producen.\n• Codex NO ES RESPONSABLE del contenido que infrinja los derechos de autor.\n• El contenido reportado se revisa y elimina si es necesario.\n\n3. PAGO Y RESPONSABILIDAD FINANCIERA\n\n• La plataforma utiliza servicios de terceros para transacciones de pago (Google Play, App Store).\n• Se aplican los términos y condiciones de estos servicios.\n• Codex no es responsable de los errores técnicos durante las transacciones de pago (pero brinda soporte).\n\n4. INTERRUPCIONES DEL SERVICIO\n\n• La plataforma puede estar temporalmente fuera de servicio debido a mantenimiento o emergencias.\n• Los usuarios serán notificados con antelación cuando sea posible.\n• La plataforma no se hace responsable de pérdidas por interrupciones del servicio.\n\n5. RESPONSABILIDADES DEL USUARIO\n\n• USTED es responsable de la seguridad de su cuenta.\n• No comparta su contraseña con nadie.\n• Póngase en contacto con el equipo de soporte inmediatamente en caso de acceso no autorizado.\n\n6. ADVERTENCIAS LEGALES\n\n• El uso de la plataforma es enteramente bajo el propio riesgo del usuario.\n• Codex no ofrece garantías (garantía de servicio, garantía de ganancias, etc.).\n• La plataforma se reserva el derecho de realizar cambios según lo requiera la normativa legal.';

  @override
  String get legalTaxTitle => 'Responsabilidad Fiscal';

  @override
  String get legalTaxContent =>
      '1. RESPONSABILIDAD TRIBUTARIA DEL USUARIO\n\n⚠️ IMPORTANTE: La responsabilidad fiscal por TODOS LOS INGRESOS que obtengas a través de la plataforma Codex te pertenece a TI.\n\n• La plataforma NO presenta declaraciones de impuestos en su nombre.\n• DEBE declarar sus ganancias de acuerdo con la legislación fiscal local.\n• Codex NO brinda servicios de consultoría fiscal.\n\n2. DOCUMENTOS DE INGRESOS\n\n• Puede descargar su historial de transacciones desde la pantalla de su billetera.\n• Estos documentos se pueden utilizar para su declaración de impuestos.\n• Póngase en contacto con el equipo de soporte para solicitudes de documentos más detalladas.\n\n3. USUARIOS INTERNACIONALES\n\n• Estás obligado a cumplir con las leyes fiscales de tu país.\n• Codex NO ES RESPONSABLE de las normas tributarias internacionales.\n• Es posible que deba pagar impuestos de acuerdo con las leyes del país donde obtiene ingresos.\n\n4. RESPONSABILIDAD TRIBUTARIA\n\n• Es posible que deba convertirse en contribuyente cuando exceda un cierto umbral de ingresos.\n• Recomendamos consultar con su oficina de impuestos local o con un asesor financiero sobre este asunto.\n\n5. REGISTROS DE PLATAFORMA\n\n• Codex puede compartir información con las autoridades tributarias cuando sea legalmente requerido.\n• Todas sus transacciones quedan registradas.\n• Se recomiendan encarecidamente transacciones transparentes y legales.\n\n6. RECOMENDACIONES\n\n• Mantenga registros regulares de ingresos y gastos.\n• Realice un seguimiento de sus ganancias en una cuenta separada.\n• Obtenga apoyo profesional en asuntos tributarios.\n• Cumplir a tiempo con sus obligaciones legales.';

  @override
  String get legalRefundTitle => 'Política de reembolso';

  @override
  String get legalRefundContent =>
      '1. POLÍTICA GENERAL DE REEMBOLSO\n\n⚠️ MUY IMPORTANTE: LAS MONEDAS y el contenido digital adquiridos en la plataforma Codex NO SON REEMBOLSABLES.\n\nRazones:\n• Entrega instantánea de contenido digital\n• El contenido consumido no se puede devolver\n• Sostenibilidad operativa de la plataforma\n\n2. PRODUCTOS NO REEMBOLSABLES\n\n• Paquetes de monedas comprados\n• Capítulos de historia desbloqueados\n• Propinas/regalos enviados\n• Funciones premium utilizadas\n\n3. CASOS EXCEPCIONALES\n\nPodrás solicitar un reembolso únicamente en las siguientes situaciones:\n\n• Si se realizó doble pago por error técnico\n• Si la transacción de compra se completó pero el contenido no se entregó\n• Si se realiza una transacción no autorizada desde su cuenta debido a un acceso no autorizado\n\n4. PROCESO DE SOLICITUD DE REEMBOLSO\n\nSi tienes una situación excepcional:\n\n• Contactar al equipo de soporte\n• Proporcionar detalles de la transacción (fecha, monto, ID de la transacción)\n• Enviar capturas de pantalla y pruebas\n• Respuesta dentro de 7 a 14 días hábiles\n\n5. TIENDA DE APLICACIONES / REEMBOLSOS DE GOOGLE PLAY\n\n• Las solicitudes de reembolso por compras de Monedas deben realizarse en la tienda correspondiente (App Store o Google Play).\n• Codex está sujeto a las políticas de reembolso de estas tiendas.\n• Las políticas de la tienda pueden variar.\n\n6. NUESTRA ADVERTENCIA\n\nAntes de realizar una compra:\n• Verifique cuidadosamente lo que está comprando\n• Verificar la cantidad y el precio de la moneda\n• Recuerde que no se pueden realizar reembolsos\n• Comuníquese primero con el equipo de soporte si tiene preguntas.';

  @override
  String get legalUserRightsTitle =>
      'Derechos del usuario y privacidad de datos';

  @override
  String get legalUserRightsContent =>
      '1. KVKK Y PRIVACIDAD DE DATOS\n\nCodex protege los datos de los usuarios según la KVKK (Ley de Protección de Datos Personales) y el GDPR (Reglamento General Europeo de Protección de Datos).\n\n• Sus datos personales están encriptados\n• No compartido con terceros sin permiso\n• Almacenado en servidores seguros\n\n2. DERECHOS DEL USUARIO\n\nTus derechos como usuarios:\n\n• Derecho a acceder a sus datos\n• Derecho a solicitar la corrección de datos\n• Derecho a solicitar la supresión de datos (\"Derecho al Olvido\")\n• Derecho a la portabilidad de los datos\n• Derecho a oponerse a los procesos automatizados de toma de decisiones\n\n3. RECOPILACIÓN Y USO DE DATOS\n\nEl Codex recopila los siguientes datos:\n\n• Información de la cuenta (correo electrónico, nombre de usuario)\n• Información de perfil (biografía, foto)\n• Datos de uso (hábitos de lectura, gustos)\n• Historial de transacciones (compras, ganancias)\n\nEstos datos se utilizan para:\n• Prestación y mejora del servicio\n• Sistema de recomendación personalizado\n• Seguridad y prevención de fraude\n• Cumplir obligaciones legales\n\n4. GALLETAS\n\n• La plataforma utiliza cookies para mejorar la experiencia del usuario.\n• Cookies esenciales: necesarias para la funcionalidad de la aplicación\n• Cookies de análisis: utilizadas para estadísticas de uso.\n• Puede administrar las preferencias de cookies desde la configuración\n\n5. ELIMINACIÓN DE CUENTA\n\nPuedes eliminar tu cuenta en cualquier momento:\n\n• Utilice la opción Configuración > Eliminar cuenta.\n• Recuperación posible dentro de 30 días\n• TODOS sus datos se eliminan PERMANENTEMENTE después de 30 días\n• El saldo de monedas no utilizadas NO SE REEMBOLSA\n\n6. SEGURIDAD DE LOS DATOS\n\nCodex protege sus datos mediante:\n\n• Utilizar cifrado SSL/TLS\n• Realizar auditorías de seguridad periódicas\n• Monitorear y bloquear el acceso no autorizado\n• Aplicar periódicamente actualizaciones de seguridad\n\n7. CONTÁCTENOS PARA OBTENER AYUDA\n\nSi tiene preguntas sobre la privacidad de los datos o sus derechos de usuario:\n• Sistema de soporte en la aplicación\n• Correo electrónico: support@codexapp.com\n• Para Política de Privacidad: Configuración > Política de Privacidad\n\n8. CAMBIOS DE POLÍTICA\n\n• Codex se reserva el derecho de actualizar esta información legal.\n• Los usuarios serán notificados de cambios significativos.\n• Se recomienda revisar periódicamente esta página.';

  @override
  String get legalFooterText =>
      'Esta información legal explica sus derechos y responsabilidades y los de la plataforma al utilizar la plataforma Codex. Si tiene alguna pregunta o inquietud, comuníquese con nuestro equipo de soporte.';

  @override
  String get legalLastUpdated => 'Última actualización: febrero de 2026';

  @override
  String get legalAndDisclaimer => 'Legal y descargo de responsabilidad';

  @override
  String get noBioYet => 'Aún no se ha agregado ninguna biografía.';

  @override
  String get currentPassword => 'Contraseña actual';

  @override
  String get wrongPassword => 'La contraseña actual es incorrecta.';

  @override
  String get likedYourPost => 'Me gustó tu publicación';

  @override
  String get commentedOnYourPost => 'comentó en tu publicación';

  @override
  String get repliedToYourLine => 'respondió a tu línea';

  @override
  String get sentYouAGift => 'te envié un regalo';

  @override
  String get repostedYourPost => 'volvió a publicar tu publicación';

  @override
  String get repliedToYourPost => 'respondió a tu publicación';

  @override
  String get mentionedYou => 'te mencioné';

  @override
  String get publishedANewStory => 'publicó una nueva historia';

  @override
  String get publishedANewChapter => 'publicó un nuevo capítulo';

  @override
  String get codexChatTitle => 'Hablar con Codex';

  @override
  String get codexChatSubtitle => 'Chatea con personajes';

  @override
  String get codexChatBadge => 'IA';

  @override
  String get codexPreparing => 'Preparando Codex...';

  @override
  String get codexActivate => 'Activar Codex';

  @override
  String get codexLoadingInfo =>
      'Cargando el motor de Codex. Esto solo ocurre una vez.';

  @override
  String get codexFirstTimeInfo =>
      'Necesito descargar el motor Codex en tu teléfono (~2.5 GB) para chatear con los personajes. Se descarga una vez y funciona completamente sin conexión.';

  @override
  String get stopDownload => 'Detener descarga';

  @override
  String get codexOfflineSupport =>
      'No se requiere internet después de la descarga';

  @override
  String get poweredByCodex => 'Impulsado por Codex';

  @override
  String get aboutCodex => 'Sobre Codex';

  @override
  String get codexDescription =>
      'Codex es un motor de IA propio desarrollado específicamente para Codex Story. Todo el procesamiento ocurre directamente en tu dispositivo.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Privacidad';

  @override
  String get codexLabelInternet => '🌐Internet';

  @override
  String get codexLabelChat => '💬 Charla';

  @override
  String get codexStatusUnlimitedChat => 'Mensajería ilimitada';

  @override
  String get codexStatusPrivacyInfo => 'Los datos nunca salen del dispositivo';

  @override
  String get codexStatusNoInternet => 'No es necesario (Completamente offline)';

  @override
  String get codexStatusCheckingDevice => 'Verificando dispositivo...';

  @override
  String get codexStatusCheckingModel => 'Verificando archivo del modelo...';

  @override
  String get codexStatusLoadingContext =>
      'Cargando capítulos y contexto del personaje...';

  @override
  String get codexStatusStartingSession => 'Iniciando sesión del personaje...';

  @override
  String get codexToChatWith => 'para chatear con';

  @override
  String codexChatHint(String characterName) {
    return 'Habla con $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Archivo de modelo no encontrado. Por favor, descarga primero.';

  @override
  String get storyWorldTitle => 'Mundo de la historia';

  @override
  String get charactersTab => 'Personajes';

  @override
  String get glossaryTab => 'Glosario';

  @override
  String get timelineTab => 'Línea de tiempo';

  @override
  String get factionsTab => 'facciones';

  @override
  String get worldMapTab => 'Mapa mundial';

  @override
  String get relationMapTab => 'Mapa de relaciones';

  @override
  String get factionName => 'Nombre de facción';

  @override
  String get factionMotto => 'Lema';

  @override
  String get factionMottoHint => 'Ej: La unión hace la fuerza...';

  @override
  String get factionDescription => 'Descripción';

  @override
  String get factionColor => 'Color';

  @override
  String get factionMembers => 'Miembros';

  @override
  String get addFaction => 'Agregar facción';

  @override
  String get editFaction => 'Editar facción';

  @override
  String get noFactionsYet => 'Aún no se han agregado facciones.';

  @override
  String get selectMembers => 'Seleccionar miembros';

  @override
  String memberCount(int count) {
    return '$count Miembros';
  }

  @override
  String get addRelation => 'Agregar relación';

  @override
  String get editRelation => 'Editar relación';

  @override
  String get relationType => 'Tipo';

  @override
  String get relationRomantic => '❤️ Romántico';

  @override
  String get relationEnemy => '⚔️ enemigo';

  @override
  String get relationFamily => '👨‍👩‍👧 Familia';

  @override
  String get relationAlly => '🤝 Aliado';

  @override
  String get relationRival => '🔥Rival';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Traición';

  @override
  String get relationServant => '🛡️ Sirviente';

  @override
  String get relationPolitical => '🏛️ Político';

  @override
  String get relationMysterious => '❓ Misterioso';

  @override
  String get relationDescription => 'Descripción';

  @override
  String get relationStrength => 'Fuerza de relación';

  @override
  String get relationDirection => 'Dirección';

  @override
  String get oneWay => 'De una sola mano';

  @override
  String get twoWay => 'bidireccional';

  @override
  String get showAll => 'Todo';

  @override
  String get connections => 'conexiones';

  @override
  String get noRelationsYet =>
      'Aún no se han agregado relaciones de personajes.';

  @override
  String get selectCharacter => 'Seleccionar personaje';

  @override
  String get fromCharacter => 'De';

  @override
  String get toCharacter => 'A';

  @override
  String get characterStatus => 'Estado';

  @override
  String get statusAlive => 'Vivo';

  @override
  String get statusDead => 'Muerto';

  @override
  String get statusMissing => 'Desaparecido';

  @override
  String get statusUnknown => 'Desconocido';

  @override
  String get firstAppearance => 'Primera presentación';

  @override
  String get firstAppearanceHint => 'Ej: Capítulo 3';

  @override
  String get personalityTraits => 'Rasgos de personalidad';

  @override
  String get addTrait => 'Agregar rasgo';

  @override
  String get traitName => 'Nombre del rasgo';

  @override
  String get traitNameHint => 'Ej: coraje';

  @override
  String get traitValue => 'Valor (1-10)';

  @override
  String get characterGallery => 'Galería de personajes';

  @override
  String get addImage => 'Agregar imagen';

  @override
  String get characterProfile => 'Perfil del personaje';

  @override
  String get worldMap => 'Mapa mundial';

  @override
  String get uploadMap => 'Subir mapa';

  @override
  String get addPin => 'Agregar PIN';

  @override
  String get editPin => 'Editar PIN';

  @override
  String get pinTitle => 'Nombre de la ubicación';

  @override
  String get pinDescription => 'Descripción de la ubicación';

  @override
  String get noPinsYet => 'Aún no se han agregado pines.';

  @override
  String get noMapYet => 'Aún no se ha subido ningún mapa mundial.';

  @override
  String get tapToAddPin => 'Toca el mapa para agregar un pin';

  @override
  String get authorControls => 'Controles de autor';

  @override
  String get visibilitySettings => 'Configuración de visibilidad';

  @override
  String get hideItem => 'Esconder';

  @override
  String get showItem => 'Espectáculo';

  @override
  String get spoilerProtection => 'Protección de spoilers';

  @override
  String get visibleAfterChapter => 'Visible después del capítulo';

  @override
  String get worldStats => 'Estadísticas mundiales';

  @override
  String get hiddenItems => 'Artículos ocultos';

  @override
  String get visibleItems => 'Elementos visibles';

  @override
  String get exploreWorld => 'Explorar el mundo';

  @override
  String get worldBuilding => 'Construcción del mundo';

  @override
  String get noContentYet => 'Aún no se ha agregado contenido.';

  @override
  String get writeToCreateStory => 'Escribir para crear una historia.';

  @override
  String get recordToCreateStory => 'Grabar para crear una historia.';

  @override
  String get voiceNoteManagementDesc =>
      'Hay una nota de voz adjunta a tu historia. ¿Qué te gustaría hacer?';

  @override
  String get draftAutoLoaded => 'Borrador cargado automáticamente';

  @override
  String get draftFound => 'Borrador encontrado';

  @override
  String get draftRestoreQuestion =>
      'Tienes un borrador sin guardar. ¿Quieres cargarlo?';

  @override
  String get noDelete => 'No, eliminar';

  @override
  String get yesLoad => 'Si, cargar';

  @override
  String get selectHint => 'Seleccionar...';

  @override
  String get currentMembers => 'Miembros actuales';

  @override
  String get charactersCount => 'count Personajes';

  @override
  String get wordCountLabel => 'count Palabras';

  @override
  String get overview => 'Descripción general';

  @override
  String get analytics => 'Analítica';

  @override
  String get quickLook => 'Vista rápida';

  @override
  String get likesNoun => 'Gustos';

  @override
  String get commentsNoun => 'Comentarios';

  @override
  String get libraryNoun => 'Biblioteca';

  @override
  String get authorNoteTab => 'Nota del autor';

  @override
  String get storyTip => 'Consejo de historia';

  @override
  String get dashboardAuthorNoteDesc =>
      'Asegúrese de que su imagen de portada sea de alta calidad. Los lectores hacen clic en portadas atractivas un 40% más.';

  @override
  String get formatInteractive => 'Historia interactiva';

  @override
  String get formatStandard => 'Estándar';

  @override
  String get interactiveStoryDesc =>
      'Crea una ficción interactiva con caminos ramificados y diferentes finales según las elecciones del lector.';

  @override
  String get standardStoryDesc =>
      'Experiencia de lectura lineal tradicional escrita capítulo por capítulo.';

  @override
  String get nodes => 'Nodos';

  @override
  String get roadmap => 'Hoja de ruta';

  @override
  String get howToWriteInteractive =>
      '¿Cómo escribir una historia interactiva?';

  @override
  String get howToWriteStep1Title => 'Crear nodo de inicio';

  @override
  String get howToWriteStep1Desc =>
      'El primer nodo que agregue se convierte en el punto de entrada de la historia.';

  @override
  String get howToWriteStep2Title => 'Escribir texto de historia';

  @override
  String get howToWriteStep2Desc =>
      'Escribe los párrafos que el lector verá dentro del nodo.';

  @override
  String get howToWriteStep3Title => 'Agregar opciones de decisión';

  @override
  String get howToWriteStep3Desc =>
      'Agregue botones como \"Ir a la izquierda\", \"Ir a la derecha\" para el lector.';

  @override
  String get howToWriteStep4Title => 'Vincular nodos juntos';

  @override
  String get howToWriteStep4Desc =>
      'Seleccione a qué nodo conduce cada decisión.';

  @override
  String get howToWriteStep5Title => 'Establecer puntos finales';

  @override
  String get howToWriteStep5Desc =>
      'Marque los nodos donde termina la historia como \"Punto final\".';

  @override
  String get gotItClose => 'Entendido, cerca';

  @override
  String get totalNodes => 'Nodos totales';

  @override
  String get endPoints => 'Puntos finales';

  @override
  String get noChoiceNodes => 'Sin opciones';

  @override
  String get unlinkedOptions => 'Desvinculado';

  @override
  String get fullyLinked => 'Totalmente vinculado';

  @override
  String get missingLink => 'Eslabón perdido';

  @override
  String get noOptions => 'Sin opciones';

  @override
  String get endNode => 'Nodo final';

  @override
  String get unlinked => 'Desvinculado';

  @override
  String get notSet => 'No establecido';

  @override
  String nodeOptions(int count) {
    return 'Opciones: $count';
  }

  @override
  String get deleteNodeWarning =>
      '¿Está seguro de que desea eliminar este nodo y sus opciones vinculadas?';

  @override
  String get treeStartNode => 'Nodo de inicio';

  @override
  String get treeNormalNode => 'Nodo regular';

  @override
  String get treeEndNode => 'Nodo final';

  @override
  String get treeWarning => 'Falta/Error';

  @override
  String routeTo(String target) {
    return 'Objetivo: $target';
  }

  @override
  String get nodeEditor => 'Editor de nodos';

  @override
  String get addNode => 'Agregar nuevo nodo';

  @override
  String get editNode => 'Editar nodo';

  @override
  String get nodeTitle => 'Título del nodo';

  @override
  String get nodeContent => 'Contenido de la historia';

  @override
  String get nodeTitleHint => 'Ej: El bosque oscuro';

  @override
  String get nodeContentHint =>
      '¿Qué sucede en esta parte de la historia? Describe la escena...';

  @override
  String get nodeIsEnd => '¿Es este un punto FINAL?';

  @override
  String get nodeIsEndDesc =>
      'Si se selecciona, no se dan opciones y la historia termina aquí.';

  @override
  String get options => 'Opciones';

  @override
  String get addOption => 'Agregar opción';

  @override
  String get optionTextHint => 'Ej: Adéntrate más en el bosque.';

  @override
  String get targetNodeNotSet => 'Nodo de destino no establecido';

  @override
  String targetNodeSet(String target) {
    return 'Objetivo: $target';
  }

  @override
  String get selectTargetNode => 'Seleccionar nodo de destino';

  @override
  String get nodeStartStart => 'Empezar de nuevo';

  @override
  String nodeTransitions(int count) {
    return 'Paso $count';
  }

  @override
  String get decisionRequired => 'Decisión requerida:';

  @override
  String get noOptionForReader =>
      'No se agregaron opciones para el lector aquí.';

  @override
  String get optionNotLinked =>
      '¡Esta opción aún no está vinculada a ningún nodo!';

  @override
  String get storyEnd => 'EL FIN';

  @override
  String storyEndSteps(int count) {
    return '¡Llegaste a este final en $count pasos!';
  }

  @override
  String get storyEndChoices => 'Tus elecciones te llevaron a este final.';

  @override
  String get playAgainDiff => 'Juega de nuevo con diferentes opciones';

  @override
  String get badgeInteractive => 'INTERACTIVO';

  @override
  String get badgeDuet => 'DUETO';

  @override
  String get badgeAudioBook => 'AUDIOLIBRO';

  @override
  String get likeLoginRequired => 'Necesitas iniciar sesión para dar me gusta.';

  @override
  String get giftLoginRequired => 'Debes iniciar sesión para enviar un regalo.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount ¡Monedas enviadas al autor! Gracias 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'No se pudo enviar el regalo: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Ocurrió un error: $error';
  }

  @override
  String get targetNodeNotFound => 'Nodo de destino no encontrado.';

  @override
  String get noDataFound => 'No se encontraron datos.';

  @override
  String get goBack => 'Volver';

  @override
  String welcomeUser(String name) {
    return 'Bienvenido, $name';
  }

  @override
  String get writeJourneyReady =>
      '¿Qué puedes hacer hoy en tu viaje de autoría?';

  @override
  String get coAuthors => 'Coautores';

  @override
  String get addCoAuthor => 'Agregar';

  @override
  String get noCoAuthorsYet => 'Aún no hay coautores.';

  @override
  String get searchUserHint => 'Buscar con nombre de usuario...';

  @override
  String get coAuthorInviteTitle => 'Invitación del coautor';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName added you as a co-author to the story \'$storyTitle\'!';
  }

  @override
  String get unnamedStory => 'Historia sin nombre';

  @override
  String get anonymousWriter => 'un escritor';

  @override
  String currentlyEditing(String name) {
    return 'Actualmente editando: $name';
  }

  @override
  String get unnamedCoAuthor => 'Coautor';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Recomendamos dejar al menos 3 capítulos libres para Codex Originals. Si los lectores disfrutan de los primeros capítulos, querrán comprar el resto de la historia.';

  @override
  String get swipeUpForNextCody =>
      'Desliza hacia arriba para ver el próximo Cody\'s';

  @override
  String get featuresSection => 'CARACTERÍSTICAS';

  @override
  String get codexWrapped => 'Códice envuelto';

  @override
  String get codexWrappedDesc => 'Su resumen de lectura anual';

  @override
  String get readingChallenges => 'Desafíos de lectura';

  @override
  String get readingChallengesDesc => 'Establece tus objetivos de lectura';

  @override
  String get writingStreak => 'Racha de escritura';

  @override
  String get writingStreakDesc =>
      'Realice un seguimiento de su hábito de escritura diario';

  @override
  String get bookClubs => 'Clubes de lectura';

  @override
  String get bookClubsDesc => 'Leer y discutir juntos.';

  @override
  String get writingMarathon => 'Maratón de escritura';

  @override
  String get writingMarathonDesc => 'Eventos al estilo NaNoWriMo';

  @override
  String get wrappedLoading => 'Resumiendo tu año...';

  @override
  String get wrappedNoData => 'Aún no hay suficientes datos';

  @override
  String get wrappedNoDataDesc =>
      '¡Sigue leyendo y escribiendo para desbloquear tu Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Golpe fuerte';

  @override
  String wrappedYourYear(int year) {
    return '¡$year fue tu año!';
  }

  @override
  String get wrappedStoriesRead => 'cuentos leídos';

  @override
  String get wrappedTopGenre => 'Género superior';

  @override
  String get wrappedTopGenreDesc => 'El género que te robó el corazón.';

  @override
  String get wrappedReadingTime => 'Tiempo total de lectura';

  @override
  String get wrappedReadingTimeDesc =>
      'horas dedicadas a sumergirse en historias';

  @override
  String get wrappedWordsRead => 'Maratón de palabras';

  @override
  String get wrappedWordsReadDesc => 'palabras leídas';

  @override
  String get wrappedWriterSoul => 'Alma del escritor';

  @override
  String get wrappedWriterSoulDesc => 'palabras escritas';

  @override
  String wrappedPercentile(int percentile) {
    return '¡Estás en el $percentile% superior!';
  }

  @override
  String get wrappedPercentileDesc => 'Entre los lectores del Codex';

  @override
  String get wrappedLongestStreak => 'Racha más larga';

  @override
  String get wrappedLongestStreakDesc =>
      'días consecutivos de escritura: ¡increíble!';

  @override
  String get quizTitle => '¿Qué personaje eres?';

  @override
  String get quizDesc => '¡Haz el test de personalidad!';

  @override
  String get quizYouAre => 'Eres...';

  @override
  String quizShareText(String name) {
    return '¡Tengo $name! ¿Qué personaje eres? #Códice';
  }

  @override
  String get quizChatBtn => 'Charlar';

  @override
  String get quoteStudioTitle => 'Tarjeta de cotización';

  @override
  String get quoteStudioShareBtn => 'Compartir';

  @override
  String get quoteCardTitle => 'Tarjeta de cotización';

  @override
  String get quoteShare => 'Compartir';

  @override
  String get challengesTitle => 'Desafíos de lectura';

  @override
  String get challengesEmpty => 'Aún no se han fijado objetivos';

  @override
  String get challengesEmptyDesc =>
      '¡Establece objetivos de lectura para aumentar tu motivación!';

  @override
  String get challengesAddGoal => 'Agregar objetivo';

  @override
  String get challengesPickGoal => 'Elige un objetivo';

  @override
  String get challengesSetTarget => 'Establece tu objetivo';

  @override
  String challengesGoalSet(int target) {
    return 'Objetivo fijado: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Objetivo de lectura';
  }

  @override
  String get challengeGenreExplorer => 'Explorador de género';

  @override
  String get challengeNewAuthors => 'Descubrimiento de nuevos autores';

  @override
  String get challengeReadingMarathon => 'Maratón de lectura';

  @override
  String get challengeChapterHunter => 'Cazador de capítulos';

  @override
  String get streakTitle => 'Racha de escritura';

  @override
  String get streakDaysInRow => 'días seguidos';

  @override
  String streakLongest(int days) {
    return 'Más largo: $days días';
  }

  @override
  String get streakCalendar => 'Calendario de escritura';

  @override
  String get streakDailyGoal => 'Objetivo diario';

  @override
  String get streakRecordStreak => 'Racha récord';

  @override
  String get streakFreezing => '¡La racha está helada!';

  @override
  String get streakFreezingDesc =>
      'No has escrito hoy. ¡Rescata tu racha por 10 monedas!';

  @override
  String get streakRescue => 'Rescate';

  @override
  String get streakRescued => '¡Racha rescatada! 🔥';

  @override
  String get streakNotEnoughCoins => 'No hay suficientes monedas';

  @override
  String get streakLessLabel => 'Menos';

  @override
  String get streakMoreLabel => 'Más';

  @override
  String get streakWords => 'Palabras';

  @override
  String get bookClubTitle => 'Clubes de lectura';

  @override
  String get bookClubDiscover => 'Descubrir';

  @override
  String get bookClubMine => 'Mis clubes';

  @override
  String get bookClubCreate => 'Crear club';

  @override
  String get bookClubJoin => 'Unirse';

  @override
  String get bookClubJoined => '¡Únete al club! 🎉';

  @override
  String get bookClubCreated => '¡Club creado! 🎉';

  @override
  String get bookClubNoClubs => 'Aún no hay clubes. ¡Crea el primero!';

  @override
  String get bookClubNoJoined => 'Aún no te has unido a ningún club';

  @override
  String get bookClubName => 'Nombre del club';

  @override
  String get bookClubDescription => 'Descripción';

  @override
  String get bookClubStoryId => 'ID de historia (opcional)';

  @override
  String bookClubMembers(int count) {
    return '$count miembros';
  }

  @override
  String get liveReadingTitle => 'Lectura en vivo';

  @override
  String get liveLabel => 'VIVIR';

  @override
  String get liveListeners => 'oyentes';

  @override
  String get liveYouAreReading => 'estas leyendo';

  @override
  String get liveYouAreListening => 'Escuchando';

  @override
  String get liveReading => 'estas leyendo';

  @override
  String get liveListening => 'Escuchando';

  @override
  String get liveWriteMsg => 'Escribe un mensaje...';

  @override
  String get liveChatHint => 'Escribe un mensaje...';

  @override
  String get liveSessionEnded => 'Sesión finalizada';

  @override
  String get betaReaderTitle => 'Seleccionar lectores Beta';

  @override
  String get betaReaderInfo =>
      'Los lectores seleccionados pueden leer y comentar el capítulo antes de su publicación. Puedes seleccionar hasta 5 personas.';

  @override
  String betaReaderSend(int count) {
    return 'Enviar ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '¡Enviado a lectores beta de $count! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'No se encontraron seguidores';

  @override
  String get betaInviteTitle => '📝 Invitación a lectura beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'You\'ve been invited to read \"$storyTitle\" — $chapterTitle before it\'s published!';
  }

  @override
  String get marathonTitle => 'Maratón de escritura';

  @override
  String get marathonStyle => 'Estilo NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Eventos activos';

  @override
  String get marathonLeaderboard => '🏆 Tabla de clasificación';

  @override
  String get marathonNoEvents => 'No hay eventos activos en este momento';

  @override
  String get marathonComingSoon => '¡El gran maratón comienza en noviembre!';

  @override
  String get marathonJoin => 'Unirse';

  @override
  String marathonTargetWords(int target) {
    return 'Objetivo: $target palabras';
  }

  @override
  String get marathonJoined => '¡Te uniste al maratón! ✍️';

  @override
  String get marathonWords => 'palabras';

  @override
  String marathonTarget(int count) {
    return 'Objetivo: $count palabras';
  }

  @override
  String marathonWordCount(int count) {
    return '$count palabras';
  }

  @override
  String get giftChapterTitle => '🎁 ¡Regalo del episodio!';

  @override
  String get giftChapterPrice => 'Por 5 monedas';

  @override
  String get giftSearchUser => 'Buscar usuario...';

  @override
  String get giftSendBtn => 'Enviar 🎁';

  @override
  String get giftNotEnoughCoins => 'No hay suficientes monedas';

  @override
  String get giftAlreadyOwned => 'Este usuario ya posee este capítulo.';

  @override
  String get giftNotifTitle => '🎁 Capítulo ¡Regalo!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gifted you the chapter \"$chapter\"!';
  }

  @override
  String get audioComments => 'Comentarios de audio';

  @override
  String get audioCommentsRecord => 'Registro';

  @override
  String get audioCommentsStop => 'Detener';

  @override
  String get audioCommentsEmpty =>
      'Aún no hay comentarios de audio. ¡Sé el primero! 🎙️';

  @override
  String get audioCommentAdded => '¡Comentario de audio agregado!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Toca para revelar';

  @override
  String purchaseBuyAll(int price) {
    return 'Comprar todo (monedas $price)';
  }

  @override
  String get purchaseBuyAllDesc => 'Desbloquea todos los capítulos a la vez';

  @override
  String get purchaseBuyAllTitle => 'Comprar todos los capítulos';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '¿Desbloquear todos los capítulos para $price monedas? (¡20% de descuento!)';
  }

  @override
  String get purchaseBuyBtn => 'COMPRAR';

  @override
  String get purchaseSuccess => '¡Todos los capítulos desbloqueados! 🎉';

  @override
  String get pdfExportTitle => 'Descargar como PDF';

  @override
  String get pdfExportDesc => 'Leer la historia sin conexión';

  @override
  String get pdfGenerating => 'Generando PDF...';

  @override
  String get pdfGenerateError => 'No se pudo generar PDF';

  @override
  String get voiceMappingTitle => 'Mapeo de voz';

  @override
  String get voiceMappingSave => 'Ahorrar';

  @override
  String get voiceMappingInfo =>
      'Selecciona una voz diferente para cada personaje. Durante la lectura TTS, los diálogos se leerán con la voz asignada.';

  @override
  String get voiceMappingSaved => '¡Asignaciones de voz guardadas! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narrador';

  @override
  String get fanficLabel => 'Ficción de fans';

  @override
  String get fanficOriginalStory => 'Historia original';

  @override
  String get fanficBadge => 'FAN FICCIÓN';

  @override
  String get fanficCreateLabel => '¿Es esto una ficción de fans?';

  @override
  String get fanficSelectOriginal => 'Selecciona la historia original';

  @override
  String get storyViews => 'Vistas';

  @override
  String get storyLikes => 'Gustos';

  @override
  String get storyStatus => 'Estado';

  @override
  String get storyCompleted => 'Terminado';

  @override
  String get storyOngoing => 'En curso';

  @override
  String get storyCopyright => 'Derechos de autor';

  @override
  String get storyAllRightsReserved => 'Reservados todos los derechos';

  @override
  String get storyTargetAudience => 'Público objetivo';

  @override
  String get storyGeneral => 'General';

  @override
  String storyChapter(int num) {
    return 'Capítulo $num';
  }

  @override
  String get settingsLibrary => 'Biblioteca';

  @override
  String get editorPicksManagement => 'Gestión de selecciones del editor';

  @override
  String get editorPicksAddList => 'Agregar lista';

  @override
  String get editorPicksCreateNew => 'Crear nuevo';

  @override
  String get editorPicksShowOnHome => 'Mostrar en Inicio';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Cuando esta función está desactivada, las selecciones no aparecerán en la página de inicio.';

  @override
  String get editorPicksNoneYet => 'Aún no hay selecciones del editor';

  @override
  String get editorPicksGetStarted =>
      'Comience con \"Agregar lista\" o \"Crear nueva\"';

  @override
  String get editorPicksUntitled => 'Intitulado';

  @override
  String get editorPicksUnknown => 'Desconocido';

  @override
  String editorPicksStoryCount(int count) {
    return '$count historias';
  }

  @override
  String get editorPicksDeactivate => 'Desactivar';

  @override
  String get editorPicksActivate => 'Activar';

  @override
  String get editorPicksChangePriority => 'Cambiar prioridad';

  @override
  String get editorPicksEdit => 'Editar';

  @override
  String get editorPicksDeleteLabel => 'Borrar';

  @override
  String get editorPicksPriorityHint => 'Prioridad (más alta = superior)';

  @override
  String get editorPicksCancel => 'CANCELAR';

  @override
  String get editorPicksSave => 'AHORRAR';

  @override
  String get editorPicksDeleteTitle => 'Eliminar selección';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" será eliminado. ¿Está seguro?';
  }

  @override
  String get editorPicksDeleteButton => 'BORRAR';

  @override
  String get editorPicksImportPublicLists => 'Importar listas públicas';

  @override
  String get editorPicksNoPublicLists =>
      'No se encontraron listas de lectura públicas';

  @override
  String get editorPicksUnnamed => 'Sin nombre';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '¡\"$title\" agregado a las selecciones del editor!';
  }

  @override
  String get editorPicksDefaultCurator => 'Editores del códice';

  @override
  String get editorPicksNewPickTitle => 'Elección del nuevo editor';

  @override
  String get editorPicksTitleLabel => 'Título';

  @override
  String get editorPicksTitleHint => 'Para los días de lluvia...';

  @override
  String get editorPicksCuratorLabel => 'Nombre del editor';

  @override
  String get editorPicksCoverUrlLabel => 'URL de portada (opcional)';

  @override
  String get editorPicksTagsLabel => 'Etiquetas (separadas por comas)';

  @override
  String get editorPicksTagsHint => 'romántico, aventura';

  @override
  String get editorPicksCreateButton => 'CREAR';

  @override
  String get editorPicksCreatedSuccess => '¡Nueva elección creada!';

  @override
  String get editorPicksEditTitle => 'Editar selección';

  @override
  String get editorPicksCoverUrlShort => 'URL de portada';

  @override
  String get editorPicksTagsShortLabel => 'Etiquetas (coma)';

  @override
  String get editorPicksUpdateButton => 'ACTUALIZAR';

  @override
  String get editorPicksSectionTitle => 'Selecciones del editor';

  @override
  String get storyDnaTitle => 'El ADN de tu historia';

  @override
  String get storyDnaSubtitle => 'Tus hábitos de lectura';

  @override
  String get writerStories => 'Historias';

  @override
  String get writerReads => 'Lee';

  @override
  String get writerFollowers => 'Seguidores';

  @override
  String get searchInStories => 'Busca en historias...';

  @override
  String get collaboratorsTab => 'Colaboradores';

  @override
  String get quickActions => 'Acciones Rápidas';

  @override
  String get previewAction => 'Avance';

  @override
  String get finishAction => 'Finalizar';

  @override
  String get continueAction => 'Continuar';

  @override
  String get mapTab => 'Mapa';

  @override
  String get relationsTab => 'Relaciones';

  @override
  String get detailedAnalysis => 'Análisis detallado';

  @override
  String get analyticsSubtitle =>
      'Descubra el rendimiento y la audiencia de su historia.';

  @override
  String get editMetadata => 'Editar metadatos';

  @override
  String get markAsCompleted => 'Marcar como completado';

  @override
  String get markAsOngoing => 'Marcar como en curso';

  @override
  String get dangerZone => 'Zona de peligro';

  @override
  String get deleteStoryPermanently => 'Eliminar historia permanentemente';

  @override
  String get globalRanking => 'CLASIFICACIÓN MUNDIAL';

  @override
  String get newAudioChapterTitle => 'Nuevo capítulo de audio';

  @override
  String get untitledStory => 'Sin título';

  @override
  String get anAuthor => 'un autor';

  @override
  String get tapToContinue => 'Toca para continuar';

  @override
  String get deleteDraft => 'Eliminar borrador';

  @override
  String get deleteDraftConfirm =>
      '¿Está seguro de que desea eliminar permanentemente este borrador?';

  @override
  String get deleteAction => 'Borrar';

  @override
  String get analysisTab => 'Análisis';

  @override
  String get notEnoughChaptersForAnalysis =>
      'No hay suficientes capítulos para el análisis.';

  @override
  String get engagementScore => 'Puntuación de participación';

  @override
  String get readingConsistency => 'Consistencia de lectura';

  @override
  String get chapterTransitionRate => 'Tasa de transición de capítulos (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Administrar suscripción';

  @override
  String get mySubscribers => 'Mis suscriptores';

  @override
  String get mySubscribersDesc => 'Ver tus suscriptores';

  @override
  String get appearance => 'Apariencia';

  @override
  String get mySubscriptionsTitle => 'Mis suscripciones';

  @override
  String get webVersionBeta => 'VERSIÓN WEB (BETA)';

  @override
  String get webServer => 'Servidor web';

  @override
  String webServerRunning(String url) {
    return 'Corriendo: $url';
  }

  @override
  String get webServerDesc =>
      'Escribe tus historias desde tu navegador de escritorio';

  @override
  String get addressCopied => '¡Dirección copiada al portapapeles!';

  @override
  String get webVersionTitle => 'Versión web del códice';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'La versión web del Codex se encuentra actualmente en fase beta y en desarrollo activo. Esta función está disponible exclusivamente para los autores que utilizan la aplicación.';

  @override
  String get whyWebVersion => '¿Por qué la versión web?';

  @override
  String get webFeature1 =>
      'Escriba cómodamente en una pantalla grande: utilice la pantalla ancha y el teclado completo de su escritorio para escribir sus historias de manera mucho más eficiente.';

  @override
  String get webFeature2 =>
      'Sincronización instantánea: todo lo que escribes en tu teléfono o en la web aparece instantáneamente en la otra plataforma.';

  @override
  String get webFeature3 =>
      'Experiencia de escritura profesional: lleve su experiencia de autor al siguiente nivel con un editor más amplio, una barra de herramientas avanzada y una interfaz adaptada al escritorio.';

  @override
  String get connectionInfo => 'Información de conexión';

  @override
  String get connectionDesc =>
      'Abra la dirección anterior en el navegador de su computadora. Su teléfono y computadora deben estar en la misma red Wi-Fi.';

  @override
  String get betaWarning =>
      'Algunas funciones pueden estar limitadas durante la versión beta o pueden ocurrir errores inesperados. Admite 13 idiomas diferentes, pero es posible que falten traducciones. Sus comentarios son muy valiosos para nosotros.';

  @override
  String get okButton => 'DE ACUERDO';

  @override
  String get themeTitle => 'tema';

  @override
  String get themeLight => 'Luz';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get chooseTheme => 'Elige tema';

  @override
  String get followDeviceSetting => 'Seguir la configuración del dispositivo';

  @override
  String get brightTheme => 'Tema brillante';

  @override
  String get darkThemeDesc => 'tema oscuro';

  @override
  String get wrappedTotalReadTime => 'Tiempo total de lectura';

  @override
  String get wrappedReadHoursDesc => 'horas sumergidas en historias';

  @override
  String get wrappedWordMarathon => 'Maratón de palabras';

  @override
  String get wrappedAuthorSoul => 'Alma de autor';

  @override
  String get wrappedWordsWrittenDesc => 'palabras escritas';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Superior $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Entre los lectores del Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days días';
  }

  @override
  String get wrappedStreakDesc => 'escribió consecutivamente: ¡increíble!';

  @override
  String get wrappedKeepExploring => '¡Sigue explorando!';

  @override
  String get challengeYearlyBooksDesc => '¿Cuántas historias leerás este año?';

  @override
  String get challengeMonthlyGenres => 'Explorador de género';

  @override
  String get challengeMonthlyGenresDesc =>
      'Lee historias de diferentes géneros este mes.';

  @override
  String get challengeNewAuthorsDesc => 'Descubre nuevos autores este año';

  @override
  String get challengeReadingHours => 'Maratón de lectura';

  @override
  String get challengeReadingHoursDesc => '¿Cuántas horas leerás este año?';

  @override
  String get challengeChaptersRead => 'Cazador de capítulos';

  @override
  String get challengeChaptersReadDesc =>
      '¿Cuántos capítulos terminarás este año?';

  @override
  String get challengeTypeTitle1 => 'Meta de lectura anual';

  @override
  String get challengeTypeTitle2 => 'Explorador de género';

  @override
  String get challengeTypeTitle3 => 'Descubrimiento de nuevos autores';

  @override
  String get challengeTypeTitle4 => 'Maratón de lectura';

  @override
  String get challengeTypeTitle5 => 'Cazador de capítulos';

  @override
  String get challengeTypeDesc1 => 'leer historias';

  @override
  String get challengeTypeDesc2 => 'descubre diferentes géneros';

  @override
  String get challengeTypeDesc3 => 'descubrir nuevos autores';

  @override
  String get challengeTypeDesc4 => 'leer horas';

  @override
  String get challengeTypeDesc5 => 'terminar los capítulos';

  @override
  String get bookClubNotStarted => 'Aún no iniciado';

  @override
  String get bookClubDefaultName => 'Círculo de lectores';

  @override
  String get bookClubWeek1 => 'Semana 1';

  @override
  String get challengeDefault => 'Desafío';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Mecanografía...';

  @override
  String get startChatConversation =>
      'Envía el primer mensaje para iniciar la conversación.';

  @override
  String get chatBubblePost => 'Correo';

  @override
  String get chatBubblePostNotFound => 'Publicación no encontrada';

  @override
  String get chatBubbleAnonymous => 'Anónimo';

  @override
  String get chatBubbleStory => 'Historia';

  @override
  String get chatBubbleRead => 'Leer';

  @override
  String get errorLoadingContent => 'Error al cargar contenido.';

  @override
  String get newLikeTitle => '¡Nuevo Me Gusta!';

  @override
  String chapterWithNumber(int number) {
    return 'Capítulo $number';
  }

  @override
  String get nextChapter => 'PRÓXIMO CAPÍTULO';

  @override
  String get prevChapter => 'CAPÍTULO ANTERIOR';

  @override
  String get shareSelectedText => 'Compartir texto seleccionado';

  @override
  String get selectTextFirst => 'Seleccione el texto primero';

  @override
  String get shareAsDiscussionDescription =>
      'Compartir como publicación en discusiones';

  @override
  String get shareStoryToFriendDescription => 'Enviar la historia como mensaje';

  @override
  String get selectTextToShare => 'Selecciona texto para compartir';

  @override
  String get autoArrange => 'Organizar automáticamente';

  @override
  String get factionPowerInfluence => 'Valores de poder e influencia';

  @override
  String get factionPower => 'Fuerza';

  @override
  String get factionInfluence => 'Influencia';

  @override
  String get factionLeader => 'Líder de facción';

  @override
  String get factionLeaderRole => 'Líder';

  @override
  String get factionNoLeaderSelected => 'Ningún líder seleccionado';

  @override
  String get factionNoLeader => 'Sin líder';

  @override
  String get factionNoMembers => 'Aún no hay miembros en esta facción.';

  @override
  String factionPowerPercent(String value) {
    return 'Poder de facción: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Influencia: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Líder: $name';
  }

  @override
  String get factionPowerLabel => 'Fuerza';

  @override
  String get factionInfluenceLabel => 'Influencia';

  @override
  String get timelineDateLabel => 'Fecha / Hora';

  @override
  String get mapLoadError => 'No se pudo cargar el mapa (CORS/Red)';

  @override
  String get mapCartographyPanel => 'PANEL DE CARTOGRAFÍA';

  @override
  String get mapAllLocations => 'Todas las ubicaciones';

  @override
  String get mapNoLocationsFound => 'No se encontraron ubicaciones.';

  @override
  String get mapPinLocationType => 'Tipo de ubicación';

  @override
  String get mapPinDefault => 'Punto estándar';

  @override
  String get mapPinCastle => 'Castillo / Fortaleza';

  @override
  String get mapPinCity => 'Ciudad / Asentamiento';

  @override
  String get mapPinForest => 'Bosque / Región';

  @override
  String get mapPinDungeon => 'Mazmorra / Bodega';

  @override
  String get mapPinTemple => 'Templo / Área Sagrada';

  @override
  String get relationTreeView => 'Árbol genealógico';

  @override
  String get relationNetworkView => 'Red de relaciones';

  @override
  String generationLevel(int level) {
    return 'Generación $level';
  }

  @override
  String get spouse => 'Cónyuge';

  @override
  String get siblings => 'Hermanos';

  @override
  String get descendants => 'Descendientes';

  @override
  String get ancestors => 'Ancestros';

  @override
  String get familyTreeTab => 'Árbol genealógico';

  @override
  String get moreFamilyTrees => 'Más';

  @override
  String get createFamilyTree => 'Crear árbol genealógico';

  @override
  String get familyTreeName => 'Apellido';

  @override
  String get familyTreeNameHint => 'p.ej. Familia Crawley';

  @override
  String get addFamilyMember => 'Agregar miembro';

  @override
  String get editFamilyMember => 'Editar miembro';

  @override
  String get memberName => 'Nombre';

  @override
  String get memberNameHint => 'Introduzca el nombre de la persona';

  @override
  String get relatedTo => 'Relacionado A';

  @override
  String get relationLabelTitle => 'Relación';

  @override
  String get relationLabelHint => 'p.ej. Hijo, hija, cónyuge, nieto...';

  @override
  String get familyFounder => 'Fundador de la familia';

  @override
  String get noFamilyTreesYet => 'Aún no se han creado árboles genealógicos.';

  @override
  String get noMembersYet =>
      'Aún no hay miembros en este árbol.\nComience agregando al fundador.';

  @override
  String get deleteFamilyTree => 'Eliminar árbol genealógico';

  @override
  String get deleteMember => 'Eliminar miembro';

  @override
  String get familyTreeDeleteConfirm =>
      '¿Estás seguro de que deseas eliminar este árbol genealógico y todos sus miembros?';

  @override
  String get memberDeleteConfirm =>
      '¿Estás seguro de que deseas eliminar a este miembro?';

  @override
  String get familyTreeCreated => 'Árbol genealógico creado.';

  @override
  String get selectNone => 'Ninguno (Ancestro raíz)';

  @override
  String get founderLabel => 'Fundador';

  @override
  String get swipeUpDiscover => 'Desliza hacia arriba para descubrir';

  @override
  String get postSaved => 'Publicación guardada!';

  @override
  String get postUnsaved => 'Publicación eliminada de guardada.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Deslizamientos diarios a la izquierda: $count';
  }

  @override
  String get matchEveryone => 'Todos';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Shared Interest: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => 'Gusto de ficción compartida ✍️';

  @override
  String get authorCompatibility => 'Compatibilidad de autores ✨';

  @override
  String get itsAMatch => '¡ES UN PARTIDO! 🎉';

  @override
  String get icebreakerPrompt =>
      'Rompehielos: Pregúntales:\n\"¿Qué es lo que más te inspira a la hora de escribir?\" ✍️';

  @override
  String get addBook => 'Añadir libro';

  @override
  String get matchProfilePreviewReason => 'Vista previa del perfil ✨';

  @override
  String get profileDefaultName => 'Nombre';

  @override
  String get genrePsychology => 'Psicología';

  @override
  String get genrePersonalGrowth => 'Crecimiento personal';

  @override
  String get focusModeTitle => 'Modo Enfoque (Pomodoro)';

  @override
  String get focusModeTooltip => 'Modo Enfoque (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Establece tu tiempo de lectura y mantente concentrado. ¡Ganarás 25 XP cuando se acabe el tiempo!';

  @override
  String get focusModeComplete =>
      '¡Has completado el Modo Enfoque con éxito! Has ganado 25 XP.';

  @override
  String get focusModeCongrats => '¡Felicidades!';

  @override
  String get focusModeClose => 'Cerrar';

  @override
  String get focusModePause => 'Pausar';

  @override
  String get focusModeResume => 'Continuar';

  @override
  String get focusModeStop => 'Detener';

  @override
  String get focusModeTestLabel => '10 Seg (Modo Prueba)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes mín.';
  }

  @override
  String get messagesTab => 'Mensajes';

  @override
  String get newDiscussion => 'NUEVA DISCUSIÓN';

  @override
  String get filters => 'FILTROS';

  @override
  String get allPosts => 'Todas las publicaciones';

  @override
  String get popularTopics => 'Temas populares';

  @override
  String get myPosts => 'Mis publicaciones';

  @override
  String get communityFeed => 'Feed de la comunidad';

  @override
  String get searchDiscussionsHint => 'Buscar discusiones...';

  @override
  String get popupAnnouncements => 'Anuncios emergentes';

  @override
  String get popupAnnouncementsDesc =>
      'Administre las ventanas emergentes de anuncios personalizados que se muestran a los usuarios al iniciar la aplicación y la web.';

  @override
  String get newPopupAnnouncement => 'Nuevo anuncio emergente';

  @override
  String get editPopupAnnouncement => 'Editar anuncio';

  @override
  String get popupTitle => 'Título del anuncio';

  @override
  String get popupMessage => 'Mensaje de anuncio';

  @override
  String get popupImageUrl => 'URL de la imagen del banner (opcional)';

  @override
  String get popupButtonText => 'Texto del botón';

  @override
  String get popupActionUrl => 'Enlace de acción (URL - Opcional)';

  @override
  String get popupActiveDays => 'Duración de la visualización';

  @override
  String get popupPlatform => 'Plataforma de destino';

  @override
  String get popupAllPlatforms => 'Todas las plataformas';

  @override
  String get popupOnlyMobile => 'Sólo Móvil';

  @override
  String get popupOnlyWeb => 'Sólo Web';

  @override
  String get popupPublishNow => 'Publicar ahora';

  @override
  String get popupAutoTranslateAll => 'Traducir a todos los idiomas';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ ¡Traducido automáticamente con éxito a 13 idiomas! Consulte las pestañas para revisar.';

  @override
  String get popupPreview => 'Avance';

  @override
  String get popupPreviewMode =>
      'Modo de vista previa (prueba de administrador)';

  @override
  String get popupStatistics => 'Estadística';

  @override
  String get popupViews => 'Vistas';

  @override
  String get popupClicks => 'Clics';

  @override
  String get popupCtr => 'Tasa de clics (CTR)';

  @override
  String get popupRemainingDays => 'Duración restante';

  @override
  String get popupUnlimited => 'Ilimitado / Indefinido';

  @override
  String get popupResetStats => 'Restablecer estadísticas';

  @override
  String get popupDeleteConfirm =>
      '¿Estás seguro de que deseas eliminar este anuncio?';

  @override
  String get popupResetStatsConfirm =>
      '¿Está seguro de que desea restablecer los contadores estadísticos?';

  @override
  String get popupNoAnnouncements =>
      'Aún no se han agregado anuncios emergentes.';

  @override
  String get popupInspectNow => 'Inspeccionar ahora';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Para suscribirse al autor y acceder a contenido premium, utilice la aplicación móvil del Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'La solicitud de suscripción no está aprobada o activa.';

  @override
  String get directMessages => 'Mensajes directos';

  @override
  String get selectChatToStart =>
      'Seleccione una conversación de la lista para comenzar a chatear.';

  @override
  String get searchChats => 'Buscar chats o usuarios...';

  @override
  String get typeYourMessage => 'Escribe un mensaje...';

  @override
  String get onlineNow => 'En línea';

  @override
  String get adminPortal => 'Portal de administración del Codex';

  @override
  String get adminPortalSubtitle =>
      'Centro completo de gestión de sistemas, contenidos y usuarios.';

  @override
  String get creativeCommons => 'Creative Commons (Atribución)';

  @override
  String get hikayeyiSil => 'Eliminar historia';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Envía notificaciones de flores emoji según el idioma del dispositivo de los usuarios.';

  @override
  String get profilBasariylaTamamlandi => '¡Perfil completado exitosamente!';

  @override
  String get yetkisizErisim => '⛔ ACCESO NO AUTORIZADO';

  @override
  String get yeniHikayeBaslat => 'Empezar nueva historia';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Imagen grande que aparecerá en la parte superior de tu perfil. Recomendado: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ ¡Notificación enviada para contar usuario!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Esta historia contiene contenido para adultos.';

  @override
  String get gider => 'GASTOS';

  @override
  String get dugumKaydedildi => 'El nodo se guarda.';

  @override
  String get str1Bolum => '1 episodio';

  @override
  String get yeniBolumYaz => 'Escribe un nuevo capítulo';

  @override
  String get hikayeYayinlansinMi => '¿Publicar la historia?';

  @override
  String get kanalBulunamadi => 'Canal no encontrado.';

  @override
  String get str7Gun1Hafta => '7 días (1 semana)';

  @override
  String get hataNexterror => 'Error: siguiente.error';

  @override
  String get paraKazanmaSatinAlma =>
      'Ganar dinero, compras y responsabilidades.';

  @override
  String get istatistiklerSifirlandi => 'Las estadísticas se han reiniciado.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Aún no hay comentarios.\\n¡Sé el primero en comentar!';

  @override
  String get ellerSerbestAkilliKaydirma =>
      'Desplazamiento inteligente con manos libres';

  @override
  String get bolumBasligiYazin => 'Escribe un título de sección...';

  @override
  String get hikayeyiSil1 => 'BORRAR HISTORIA';

  @override
  String get bosBolumEkle => 'Agregar sección vacía';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      '¡No puedes enviar regalos a tu propia historia!';

  @override
  String get ortalamaOkumaSuresi => 'TIEMPO PROMEDIO DE LECTURA';

  @override
  String get kapakFotografiGuncellendi => '¡Foto de portada actualizada!';

  @override
  String get buHikayeIcinHediye =>
      'La función de envío de regalos no está activa para esta historia.';

  @override
  String get henuzTartismaBulunmuyor => 'Aún no hay discusiones.';

  @override
  String get girisYapmalisiniz => 'Debes iniciar sesión.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      '¡El mago ha preparado tu aventura!';

  @override
  String get magazaUrunIdSku => 'ID de producto de la tienda (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'ENVIAR NOTIFICACIÓN A TODOS LOS USUARIOS';

  @override
  String get bolumleriYonet => 'Administrar secciones';

  @override
  String get girisYapmanizGerekiyor => 'Necesitas iniciar sesión';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'A medida que agregue nodos, la hoja de ruta se creará automáticamente.';

  @override
  String get islemYapiliyor => 'Transacción en curso...';

  @override
  String get ulkeDagilimi => '🌍 DISTRIBUCIÓN POR PAÍS';

  @override
  String get tarihformatdatedata => 'FECHA: _formatoFecha(datos[';

  @override
  String get metinKopyalandi => 'Texto copiado';

  @override
  String get secenekI1Orn => 'Opción i + 1 (Ej: Mover a la izquierda)';

  @override
  String get profilFotografi => 'Foto de perfil';

  @override
  String get sonGuncellenen => 'Última actualización';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'El archivo de audio se ha cargado correctamente.';

  @override
  String get buyut => 'agrandar';

  @override
  String get hikayeBasariylaSilindi =>
      'La historia ha sido eliminada exitosamente.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Aún no hay datos sobre el idioma del usuario.';

  @override
  String get codexYoneticiKonsolu => 'Consola de administración del Codex';

  @override
  String get str30Gun1Ay => '30 días (1 mes)';

  @override
  String get sesEsleme => 'Coincidencia de voz';

  @override
  String get pleaseSelectAChannel => 'Por favor seleccione una imagen de canal';

  @override
  String get coinMiktari => 'CANTIDAD DE MONEDA';

  @override
  String get siralamayiGuncelle => 'Actualizar clasificación';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Códice. Reservados todos los derechos.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      '¡Tu voto ha sido registrado exitosamente! Se está determinando el destino de la historia.';

  @override
  String get gelir => 'INGRESO';

  @override
  String get birMesajYazinGondermek =>
      'Escribe un mensaje... (Intro para enviar, Mayús+Intro para una nueva línea)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Administre la seguridad de su cuenta y las preferencias de usuario.';

  @override
  String get profilFotografiGuncellendi => '¡Foto de perfil actualizada!';

  @override
  String get profiliGor => 'Ver perfil';

  @override
  String get gelismisOzellikler => 'CARACTERÍSTICAS AVANZADAS';

  @override
  String get sekmeBulunamadi => 'Pestaña no encontrada';

  @override
  String get appleGirisHatasiE => 'Error de inicio de sesión de Apple: e';

  @override
  String get profiliGoruntule => 'Ver perfil';

  @override
  String get detayIcinTikla => 'Haga clic para obtener más detalles';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Activa o desactiva las funciones de IA para todos los usuarios.';

  @override
  String get str1BuradanBasla => '1. COMIENCE AQUÍ';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      '¿Está seguro de que desea cerrar sesión en su cuenta?';

  @override
  String get ornekAlintiEkle => '🎲 Agregar cotización de muestra';

  @override
  String get str3Gun => '3 dias';

  @override
  String get hikayeDallanmaHaritasi => 'Mapa de ramificación de historias';

  @override
  String get enCokOkunan10 => 'Las 10 historias más leídas';

  @override
  String get yazarVeyaKullaniciAra => 'Buscar autor o usuario...';

  @override
  String get buyuMaceraOkulVe =>
      'Magia, aventura, colegio y universos inmersivos';

  @override
  String get ornCodex32Buyuk => 'Ej: ¡Actualización importante del Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Crear y montar una nueva partición';

  @override
  String get otomatikTaslakOlusturur => 'Crea borradores automáticamente';

  @override
  String get yorumunuzuYazin => 'Escribe tu comentario...';

  @override
  String get lutfenBirHikayeSecin => 'Por favor elige una historia.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Publicar como una historia paga';

  @override
  String get degistir => 'Cambiar';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ ¡Notificación enviada para contar al usuario en idiomas [idioma seleccionado]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'No se encontraron archivos para reproducir';

  @override
  String get yoneticiPaneliniAc => 'Abrir panel de administración';

  @override
  String get siralama => 'Acuerdo';

  @override
  String get henuzMesajinizYok => 'Aún no tienes mensajes';

  @override
  String get str10801620Onerilir => '1080×1620 recomendado';

  @override
  String get okumaHizi => 'Velocidad de lectura';

  @override
  String get lutfenEnAzBir =>
      'Complete el título y el texto del anuncio en al menos un idioma.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Enlace de referencia (URL: común para todos los idiomas)';

  @override
  String get str14Gun2Hafta => '14 días (2 semanas)';

  @override
  String get str10Bolum => '10 episodios';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Aún no hay datos de género.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Reglas de la plataforma, términos de uso y políticas de privacidad.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Avatar circular que aparecerá en tus historias y comentarios.';

  @override
  String get sehirDagilimi => '🏙️ DISTRIBUCIÓN CIUDAD';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Envía notificación a todos los usuarios.';

  @override
  String get tumHayaletVerileriSiler =>
      'Elimina todos los datos fantasma y sincroniza los contadores con datos reales.';

  @override
  String get altin => 'Oro';

  @override
  String get enCokBegenilen => 'Más gustado';

  @override
  String get magazaUrunId => 'ID DE PRODUCTO DE LA TIENDA';

  @override
  String get enFazla2Secenek => 'Máximo 2 opciones';

  @override
  String get kisaBirAltNot => 'Puede agregar una breve nota al pie o contexto.';

  @override
  String get kapakResmiSec => 'Seleccionar imagen de portada';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Texto del anuncio que se mostrará a los usuarios...';

  @override
  String get buBolumuSilmekIstediginize =>
      '¿Estás seguro de que deseas eliminar esta sección? Esta acción no se puede deshacer.';

  @override
  String get nasilYapilir => '¿Cómo?';

  @override
  String get dileOzelBildirim => 'AVISO ESPECÍFICO DE IDIOMA';

  @override
  String get fotografYuklenemediE => 'No se pudo cargar la foto: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Nueva sección creada y vinculada: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Aún no se han enviado mensajes al canal.';

  @override
  String get ozelBirArkaPlan =>
      'Sube una foto de fondo personalizada o personaliza los degradados de color.';

  @override
  String get yeniDuyuru => 'NUEVO ANUNCIO';

  @override
  String get str90Gun3Ay => '90 días (3 meses)';

  @override
  String get duyuruSilindi => 'El anuncio ha sido eliminado.';

  @override
  String get hataSnapshoterror => 'Error: instantánea.error';

  @override
  String get yorumGonderilemedi => 'No se pudo enviar el comentario.';

  @override
  String get duyuruyuSil => 'Eliminar anuncio';

  @override
  String get buHikayeyeIlkYorumu => '¡Sé el primero en comentar esta historia!';

  @override
  String get ilkBolumuYaz => 'Escribe el primer capítulo.';

  @override
  String get gelismisDuzenleyici => 'Editor avanzado';

  @override
  String get bildirimIcerigi => 'Contenido de notificación';

  @override
  String get bolumBasligi => 'Título de la sección...';

  @override
  String get buHikayeninTelifHaklari =>
      'Los derechos de autor de esta historia me pertenecen.';

  @override
  String get coinMiktari1 => 'cantidad de monedas';

  @override
  String get sesEslemeleriKaydedildi => '¡Coincidencias de voz grabadas!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Nota del autor/Descripción (opcional)';

  @override
  String get kirpBaslangic => 'Inicio de recorte';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Gana dinero con tus obras, aumenta tu estatus de autor y participa en eventos.';

  @override
  String get enCokOkunan => 'Más leído';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ ¡Anuncio emergente multilingüe publicado con éxito!';

  @override
  String get sesliOkumaTts => 'Leer en voz alta (TTS)';

  @override
  String get fiyatCurrencysym => 'PRECIO (currencySym)';

  @override
  String get onizleTest => 'Vista previa (prueba)';

  @override
  String get ceviriHatasiE => 'Error de traducción: e';

  @override
  String get hataE => 'Error: mi';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Error al seleccionar el archivo de audio: e';

  @override
  String get konumAlinamadiE => 'No se pudo obtener la ubicación: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Las reparaciones guardan datos de secuencia.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Entregado exitosamente a todos los usuarios.';

  @override
  String get anaSayfayaDon => 'Volver a la página de inicio';

  @override
  String get yeniSohbetBaslat => 'Iniciar nuevo chat';

  @override
  String get satis => 'VENTAS';

  @override
  String get vazgec => 'Cancelar';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Escribe una oración o cita contundente que capte la atención de los lectores.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Actualice para disfrutar de una experiencia sin publicidad, episodios exclusivos y más.';

  @override
  String get koleksiyonAdi => 'Nombre de la colección...';

  @override
  String get yeniYorum => 'Nuevo comentario';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Su historia será visible para los lectores. ¿Quieres continuar?';

  @override
  String get kucult => 'reducir';

  @override
  String get sistemOnarildiResult => '✅ Sistema reparado: resultado[';

  @override
  String get topluSistemMesaji => 'Mensaje masivo del sistema';

  @override
  String get str365Gun1Yil => '365 días (1 año)';

  @override
  String get burasiHenuzBaglanmadi => '¡Este lugar aún no está conectado!';

  @override
  String get dileOzelTopluBildirim =>
      'Notificación masiva en idiomas específicos';

  @override
  String get mesajIcerigi => 'Contenido del mensaje';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episodios que puedes escuchar de maestros actores de doblaje';

  @override
  String get ayarlarYakindaEklenecek => 'La configuración se agregará pronto';

  @override
  String get simdiYukselt => 'ACTUALIZAR AHORA';

  @override
  String get yorumBegenisi => 'Me gusta del comentario';

  @override
  String get oynatmaHatasiE => 'Error de reproducción: e';

  @override
  String get gorselAfisUrlIstege => 'URL de imagen/banner (opcional, común)';

  @override
  String get hemenBaslayalim => '¡Comencemos ahora!';

  @override
  String get gecersizGorselUrl => '⚠️ URL de imagen no válida';

  @override
  String get ileri => 'Adelante';

  @override
  String get gumus => 'Plata';

  @override
  String get yazarlar => 'Autores';

  @override
  String get siteyeDon => 'Regresar al sitio';

  @override
  String get destekYaniti => 'Respuesta de soporte';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Compartir citas en el feed de descubrimiento';

  @override
  String get str1HikayeBaglantisiIstege => '1. Enlace a la historia (opcional)';

  @override
  String get usernameStreakGunSeri =>
      '@nombredeusuario • 🔥 serie del día de la racha • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Renovado automáticamente mensualmente';

  @override
  String get ornIncele => 'Ej: revisión';

  @override
  String get yetiskinIcerik18 => 'Contenido para adultos (18+)';

  @override
  String get yorumunuzGonderildi => '¡Tu comentario ha sido enviado!';

  @override
  String get baskaBirHikayedenIlham => 'Inspirado en otra historia';

  @override
  String get baslikVeIcerikBos =>
      '¡El título y el contenido no pueden estar vacíos!';

  @override
  String get lutfenOnceBirDilde =>
      'Primero escriba el título y el mensaje en un idioma y luego traduzca automáticamente.';

  @override
  String get herkeseGonder => 'ENVIAR A TODOS';

  @override
  String get kapakFotografi => 'Foto de portada';

  @override
  String get cikar => 'INTERÉS';

  @override
  String get henuzYasVerisiBulunmuyor => 'Aún no hay datos de edad.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Título (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Por favor ingrese una cotización o un texto de avance.';

  @override
  String get mesajiniz => 'Tu mensaje...';

  @override
  String get hataOlustuE => 'Se produjo un error: e';

  @override
  String get bildirimlerGonderiliyor =>
      '🚀 Se están enviando notificaciones...';

  @override
  String get yalnizcaCodex => 'solo códice';

  @override
  String get toplulugunEnCokOkudugu =>
      'Las historias que más lee y habla la comunidad';

  @override
  String get ortakliktanCikar => 'Salir de la asociación';

  @override
  String get bolumKaydedildi => 'Episodio grabado';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Acceda a herramientas de administración, moderación, finanzas y exhibición del sistema.';

  @override
  String get alintilandi => 'citado';

  @override
  String get dahaFazlaGor => 'Ver más';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Empezar con Asistente (Introducción + 2 Finales)';

  @override
  String get str1Gun => '1 día';

  @override
  String get gorselGonder => 'Enviar imagen';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NO HAY SOLICITUDES DE SUSCRIPCIÓN PENDIENTES.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Historias y narrativas en audio';

  @override
  String get bolumSilindi => 'Sección eliminada';

  @override
  String get ornHarikaHaber => 'Ej: ¡Buenas noticias! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Detalla tu historia y compártela con el mundo.';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Descubre, escribe y comparte tus historias.';

  @override
  String get hikayeyiGoruntule => 'Ver historia';

  @override
  String get bildirimBasligi => 'Título de la notificación';

  @override
  String get ornYeniBolumYayinlandi =>
      'Ej: El nuevo episodio ha sido lanzado, ¡léelo ahora! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Nuevos escritores brillantes de la comunidad.';

  @override
  String get silinecek => 'será eliminado';

  @override
  String get buPaneleErismekIcin =>
      'Debes iniciar sesión para acceder a este panel.';

  @override
  String get str2AlintiTeaserMetni => '2. Cita y texto teaser';

  @override
  String get henuzAktifOkurVerisi => 'Aún no hay datos de lectores activos.';

  @override
  String get tirnakIcineAl => '❝ Inclúyalo entre comillas';

  @override
  String get ornBolum4 => 'Ej: Capítulo 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ ¡Anuncio multilingüe actualizado!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ cuenta usuario actualizado, perfil faltante reparado!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Perlas escondidas con puntuaciones altas esperando ser descubiertas';

  @override
  String get fiyat => 'PRECIO (\\)';

  @override
  String get kirpBitisSil => 'Recortar fin (eliminar)';

  @override
  String get kapsamliSistemOnarimi => 'Reparación Integral del Sistema';

  @override
  String get romanVeyaOykuKurgusu => 'Crear una novela o un cuento';

  @override
  String get str4GorselDegradeTasarimi => '4. Diseño visual y degradado';

  @override
  String get henuzBolumEklenmemis => 'Aún no se han agregado capítulos.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Por favor escriba una cotización o propaganda.';

  @override
  String get teaserPaylas => 'Compartir avance';

  @override
  String get monetizationAndResponsibilities =>
      'Ganar dinero, compras y responsabilidades.';

  @override
  String get voiceMappingsSaved => '¡Coincidencias de voz grabadas!';

  @override
  String get storyLinkOptional => '1. Enlace a la historia (opcional)';

  @override
  String get quoteTeaserTextTitle => '2. Cita y texto teaser';

  @override
  String get writeCatchySentenceOrQuote =>
      'Escribe una oración o cita contundente que capte la atención de los lectores.';

  @override
  String get authorNoteOptional => '3. Nota del autor/Descripción (opcional)';

  @override
  String get addShortNoteOrContext =>
      'Puede agregar una breve nota al pie o contexto.';

  @override
  String get imageAndGradientDesign => '4. Diseño visual y degradado';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Sube una foto de fondo personalizada o personaliza los degradados de color.';

  @override
  String get copyrightBelongsToMe =>
      'Los derechos de autor de esta historia me pertenecen.';

  @override
  String get matureContent18 => 'Contenido para adultos (18+)';

  @override
  String get storyContainsMatureContent =>
      'Esta historia contiene contenido para adultos.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Serie exclusiva que sólo puedes leer en Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Las historias que más lee y habla la comunidad';

  @override
  String get top10ReadStories => 'Las 10 historias más leídas';

  @override
  String get audioStoriesAndNarrations => '🎙️ Historias y narrativas en audio';

  @override
  String get episodesNarratedByMasters =>
      'Episodios que puedes escuchar de maestros actores de doblaje';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magia, aventura, colegio y universos inmersivos';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Nuevos escritores brillantes de la comunidad.';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Perlas escondidas con puntuaciones altas esperando ser descubiertas';

  @override
  String get manageAccountSecurityPreferences =>
      'Administre la seguridad de su cuenta y las preferencias de usuario.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Gana dinero con tus obras, aumenta tu estatus de autor y participa en eventos.';

  @override
  String get platformRulesTermsPrivacy =>
      'Reglas de la plataforma, términos de uso y políticas de privacidad.';

  @override
  String get accessAdminToolsAndFinance =>
      'Acceda a herramientas de administración, moderación, finanzas y exhibición del sistema.';

  @override
  String get startNewStory => 'Empezar nueva historia';

  @override
  String get createNovelOrStoryPlot => 'Crear una novela o un cuento';

  @override
  String get shareQuoteInExploreFeed =>
      'Compartir citas en el feed de descubrimiento';

  @override
  String get supportReply => 'Respuesta de soporte';

  @override
  String get invalidImageUrlWarning => '⚠️ URL de imagen no válida';

  @override
  String get incomeHeader => 'INGRESOS';

  @override
  String get expenseHeader => 'VA';

  @override
  String get salesHeader => 'VENTA';

  @override
  String get bulkSystemMessage => 'Mensaje masivo del sistema';

  @override
  String get sendsNotificationToAllUsers =>
      'Envía notificación a todos los usuarios.';

  @override
  String get languageSpecificBulkNotification =>
      'Notificación masiva en idiomas específicos';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Envía notificaciones de flores emoji según el idioma del dispositivo de los usuarios.';

  @override
  String get updateRankings => 'Actualizar clasificación';

  @override
  String get repairsRecordOrderData =>
      'Las reparaciones guardan datos de secuencia.';

  @override
  String get comprehensiveSystemRepair => 'Reparación Integral del Sistema';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Elimina todos los datos fantasma y sincroniza los contadores con datos reales.';

  @override
  String get coverPhotoLabel => 'Foto de portada';

  @override
  String get coverPhotoDesc =>
      'Imagen grande que aparecerá en la parte superior de tu perfil. Recomendado: 1500x500px';

  @override
  String get profilePhotoLabel => 'Foto de perfil';

  @override
  String get profilePhotoDesc =>
      'Avatar circular que aparecerá en tus historias y comentarios.';

  @override
  String get silverTier => 'plata';

  @override
  String get goldTier => 'oro';

  @override
  String get payAction => 'PAGAR';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Esta acción no se puede deshacer. Tu historia, sus capítulos y personajes quedan completamente eliminados.';

  @override
  String get sendAction => 'ENVIAR';

  @override
  String get quotedLabel => 'citado';

  @override
  String get likesLabel => 'me gusta';

  @override
  String get commentLikesLabel => 'Me gusta del comentario';

  @override
  String get newReplyLabel => 'Nueva respuesta';

  @override
  String get chaptersHeader => 'SECCIONES';

  @override
  String get appearanceHeader => 'VER';

  @override
  String get libraryNav => 'biblioteca';

  @override
  String get evetOkumaEkraninda => '¡Sí! En la pantalla de lectura';

  @override
  String get epikDunyalar => 'Mundos épicos';

  @override
  String get kaldiginYerdenDevamEt => 'Continúe donde lo dejó';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'El tiempo era una ilusión; Éramos dos almas perdidas en esa ilusión.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Para editar la configuración de precios, primero debe haber publicado un trabajo original pago desde el portal del autor.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Es posible que necesites obtenerlo desde o simplemente desde MainScreen';

  @override
  String get sifremiUnuttum => '¿Olvidé mi contraseña?';

  @override
  String get kalbimeDanisirim => 'consulto mi corazon';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World es una sección especial que te permite detallar el universo de una historia. Tiene tres pestañas:\\n\\n• Personajes: perfiles, características y relaciones de los personajes de la historia.\\n• Mundo y diccionario: términos, lugares y conceptos específicos de la historia.\\n• Línea de tiempo: orden cronológico de los eventos de la historia.\\n\\nEn la página de detalles de la historia.';

  @override
  String get tartismaCodex => 'Discusión - Códice';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount capítulo';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Error de insignia de autoría: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'Métricas de rendimiento';

  @override
  String get hikayeDiliniSecin => 'Elige el idioma de la historia';

  @override
  String get maceraVeKesif => 'Aventura y exploración';

  @override
  String get baglanmadi => '¡No conectado!';

  @override
  String get islemIptalEdildi => 'La transacción ha sido cancelada.';

  @override
  String get googlePlayStoreGuvenli => 'Pago seguro de Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Usuario registrado';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      '¡La hora de finalización debe ser anterior a la de inicio!';

  @override
  String get kuslar => 'pájaros';

  @override
  String get ispanya => 'España';

  @override
  String get ctrOrani => 'Tasa de CTR';

  @override
  String get premium => 'Prémium\\';

  @override
  String get hizliGecildi => 'FUE RÁPIDO';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Desbloquear con monedas $coinCost';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Añadido: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Error del controlador de mensajes en segundo plano: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Descuento por compra al por mayor (libro completo)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatía y compasión';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Fondos insuficientes o se ha producido un error.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Haz esta sección sólo para tus suscriptores.';

  @override
  String get codexCoinPackage => 'Paquete de monedas del Códice';

  @override
  String get muzikZatenCaliyor => 'La música ya está sonando.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Depuración de ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Informes de ventas';

  @override
  String get subscriptionpricecoins => 'suscripciónPriceCoins';

  @override
  String get goToProfileSettings =>
      'Vaya a Perfil > Configuración > Idioma para cambiar entre turco, inglés y otros idiomas admitidos.';

  @override
  String get hakkimizda => 'Sobre nosotros';

  @override
  String get kategori => 'categoría';

  @override
  String get guvendigimInsanlaraSorarim =>
      'le pregunto a la gente en la que confío';

  @override
  String get kalpCarpintisi => 'Palpitaciones del corazón';

  @override
  String get sistemTemaAyarlari => 'Configuración del sistema y del tema';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Velocidad';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$plataformaFee Monedas';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Puedes acceder a él con el botón.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Si no ve el correo electrónico en su bandeja de entrada, revise su carpeta **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return 'Hace $diff.inDaysg';
  }

  @override
  String get savastaHangiSilahiSecersin => '¿Qué arma elegirías en la batalla?';

  @override
  String get insanSesiniOnPlana => 'Pone la voz humana en primer plano';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Para crear tu primera historia';

  @override
  String get aylikAbonelik => 'suscripción mensual';

  @override
  String get gonderiniYenidenPaylasti => '] compartió tu publicación.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Error de transmisión popular: $e';
  }

  @override
  String get istatistiklerPerformans => 'Estadísticas y rendimiento';

  @override
  String get butonunuKullanin => 'Utilice el botón.';

  @override
  String get morRuya => 'sueño morado';

  @override
  String get ruyalarindaNeGorursun => '¿Qué ves en tus sueños?';

  @override
  String get liderBenYonetirim => 'Líder - yo dirijo';

  @override
  String get studyoYankisi => 'Eco de estudio';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Conviértase en el inversor ángel del autor';

  @override
  String get str45CodexCoinsCredited =>
      '45 monedas Codex acreditadas en su cuenta automáticamente cada mes.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Puedes acceder a tus notificaciones desde el ícono de campana en la barra superior. Recibirás notificaciones de eventos como nuevos seguidores, me gusta de episodios, comentarios y coincidencias.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Comience a escribir sus capítulos eligiendo uno de los formatos. Puede formatear su texto con el editor de texto enriquecido avanzado.';

  @override
  String get baskalariniKorumayaCalisirim => 'Intento proteger a los demás';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Aún no has escrito esta parte de la historia...';

  @override
  String get digerBelirtilmemis => 'Otro / No especificado';

  @override
  String get hikayeTamamlandiMi => '¿Está completa la historia?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Error al recuperar el perfil: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Puede eliminar permanentemente su cuenta desde Perfil > Configuración > Administración de cuenta. Se requiere verificación de contraseña para eliminar. Esta acción es irreversible y todas tus historias, comentarios y datos serán eliminados permanentemente.';

  @override
  String get abonelikBasarili => '¡Suscripción exitosa!';

  @override
  String get esi => 'esposa';

  @override
  String get sirlar => 'secretos';

  @override
  String get enKaliteliGorunumIcin =>
      'Para obtener la mejor calidad de visualización, recomendamos elegir una imagen con una proporción de 1:1 (Cuadrada) y un tamaño mínimo de 1080x1080px.';

  @override
  String get rusca => '🇷🇺 Ruso (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Breve descripción (sinopsis / propaganda)';

  @override
  String get kalkisaSonOnSaniye =>
      'Diez segundos hasta el despegue. No miré hacia atrás hasta que el mundo se convirtió en un pequeño punto azul debajo. Éramos las últimas personas con vida.';

  @override
  String get ogle => 'mediodía';

  @override
  String get eserUcretlendirmesi => 'Precios de trabajo';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays días';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NO CONECTADO A NINGÚN LUGAR (Toque para seleccionar)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Inversores ángeles de la historia (Boss Wall)';

  @override
  String get yonetimPaneli => 'Panel de administración';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'El correo electrónico de verificación ha sido enviado nuevamente. Por favor revisa tu bandeja de entrada.';

  @override
  String get yeniProfilCercevenAktif =>
      '¡Tu nuevo marco de perfil está activo!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Déjalo correr hacia el bosque oscuro.';

  @override
  String get yasSiniri => 'Límite de edad';

  @override
  String get kategori1 => 'CATEGORÍA *';

  @override
  String get seftali => '🍑 Melocotón';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$monedas';
  }

  @override
  String get basarili => 'exitoso';

  @override
  String get ispanyolcaEs => 'Español (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Se eliminan todos los anuncios, experiencia de lectura ininterrumpida.';

  @override
  String get ortalamaOkunmaHikaye => 'LECTURAS / HISTORIAS PROMEDIO';

  @override
  String get derinSulardaGecenBir =>
      'Una lucha por la supervivencia en aguas profundas.';

  @override
  String get cevrimici => ') • En línea';

  @override
  String get gecmistenSil => 'Eliminar del historial';

  @override
  String get sosyalMedyaBaglantilar => 'Redes sociales y enlaces';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '¡$chapterTitle está activo! Empieza a leer ahora.';
  }

  @override
  String get userProfileSynced => '👤 Perfil de usuario sincronizado';

  @override
  String get kapakResmi => 'IMAGEN DE PORTADA';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$nombre - Perfil - Codex';
  }

  @override
  String get yazili => 'escrito';

  @override
  String get tartismaKonusu => 'Tema de discusión';

  @override
  String get googlePlayUzerinden => 'a través de Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Escuche desde $widget.storyTitle - $widget.chapterTitle\\n$formatDuration(_position):\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$descuento Descuento por volumen';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'párrafos.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Título de la historia';

  @override
  String get hizSpeed => 'Velocidad';

  @override
  String get yeniMesajYaz => 'Escribir nuevo mensaje';

  @override
  String get yildizTozuGunlukleri => 'Crónicas de polvo de estrellas';

  @override
  String get affederimHerkesHataYapar =>
      'Lo siento, todo el mundo comete errores.';

  @override
  String get topluBildirimGonder => 'ENVIAR NOTIFICACIÓN MASIVA';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'perfil_pic_$ID de usuario';
  }

  @override
  String get gizemliAdaIlkAdim => 'Isla Misteriosa: Primer Paso';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => '¡Permiso de notificación concedido!';

  @override
  String get magarayaSaklan => 'esconderse en la cueva';

  @override
  String get arabic1 => 'árabe';

  @override
  String get kitapOkurArastirmaYaparim => 'Leo libros e investigo.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrecio Monedas / Capítulo';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(vistas) Vistas';
  }

  @override
  String get earnedcoins => 'monedas ganadas';

  @override
  String get birHikayeninDetaySayfasinda =>
      'En la página de detalles de una historia';

  @override
  String get arkadaslarimlaVakitGeciririm => 'paso tiempo con mis amigos';

  @override
  String get geriBildirimlerIletisim => 'Comentarios y contacto';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Tarifa de suscripción mensual (moneda Codex):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Error de eliminación masiva de notificaciones (es posible que algunas ya se hayan eliminado): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Puedes crear una nueva historia haciendo clic en el botón. Agregue título, imagen de portada, categoría, etiquetas e información de personajes a su historia. Entonces';

  @override
  String get satinAlmalarGeriYukleniyor => 'Restaurando compras...';

  @override
  String get bolumlerHalinde => 'en secciones';

  @override
  String get okumaEkranininAltKismindaki =>
      'Puedes comentar el episodio haciendo clic en el icono de comentario en la parte inferior de la pantalla de lectura. También puedes seleccionar un párrafo del texto y dejar un comentario en línea directamente en esa sección.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Error al sincronizar el perfil de usuario: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Error de estadísticas de sincronización silenciosa: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Tabla de clasificación semanal';

  @override
  String get toplamBegeni => 'Me gusta totales';

  @override
  String get okuyucuSeviyeGruplariRpg => 'GRUPOS DE NIVEL DE LECTOR (RPG)';

  @override
  String get ingilizceEn => 'Inglés (ES)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Con un invento que cambió el mundo';

  @override
  String get mutluDonus => 'Feliz regreso';

  @override
  String get terkSayisi => 'Número de abandonos';

  @override
  String get karanlikSular => 'aguas oscuras';

  @override
  String get studyoMikseri => 'Mezclador de estudio';

  @override
  String get golgeSehir => 'Ciudad de las Sombras';

  @override
  String get hikayeBasariylaYayinlandi => '¡Historia publicada con éxito!';

  @override
  String get zirveOdakClimax => 'ENFOQUE DE LA CUMBRE (CLÍMAX)';

  @override
  String get okumayaHazirMisin => '¿Estás listo para leer?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Agrega coautores con quienes puedas escribir o editar tu historia.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Los cambios de nombre de usuario están restringidos. Después de $days podrás elegir un nuevo nombre.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      '¡Me convertí ]! ¿Qué personaje eres? #códice';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Cuando estuve en el último borde del universo, no quedaba nada que mirar atrás.';

  @override
  String get kitaplar => 'LIBROS';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Perfil de usuario almacenado en caché: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin es una moneda virtual dentro de la aplicación. Puedes ganar de las siguientes maneras:\\n\\n• Inicio de sesión diario\\n• Leyendo historias\\n• Comentando\\n• Obteniendo insignias de logros\\n• Ocupando un lugar destacado en la tabla de clasificación\\n\\nTambién Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Puede enviar una propina de moneda al autor haciendo clic en el icono. Es una excelente manera de apoyar al autor.';

  @override
  String get tumVerileriToplarim => 'recopilo todos los datos';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match es una función social que te permite relacionarte con otros lectores con gustos de lectura similares. Puede darle me gusta o pasar a otros usuarios con la interfaz de deslizamiento similar a Tinder. Si hay un me gusta mutuo, se le emparejará y podrá iniciar un chat directamente. Puede especificar sus criterios de género e idioma preferidos con la configuración de filtro.';

  @override
  String get populer => 'POPULAR';

  @override
  String get dunya => 'mundo';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Aún no has agregado una decisión de lector.\\nPuedes agregar un máximo de 2 formas diferentes.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'No se pudo crear AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'La suscripción se gestiona a través de Google Play. Se renovará automáticamente a menos que se cancele al menos 24 horas antes de la fecha de vencimiento.';

  @override
  String get buyu => 'magia';

  @override
  String get yuksekOnemliBildirimler => 'Notificaciones muy importantes';

  @override
  String get isimsiz => 'Sin Título';

  @override
  String get belcika => 'Bélgica';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      '¡Precios actualizados exitosamente! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Tenemos un mejor enlace enviado por email. Bitte überprüfen Sie Ihren Posteingang (and Spam-Ordner) y haga clic en Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Elija el color del degradado';

  @override
  String get yazardanOzel => '📖 Especial del autor';

  @override
  String get ozelLinkUrlHttps => 'URL de enlace personalizado (https://...)';

  @override
  String get etiketler => 'ETIQUETAS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sistema reparado: $resultado[';
  }

  @override
  String get hemenHareketeGecerim => 'tomaré medidas inmediatamente';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Error de búsqueda de historias: $e';
  }

  @override
  String get bildirim => 'notificación';

  @override
  String get hayattaEnOnemliDegerin =>
      '¿Cuál es tu valor más importante en la vida?';

  @override
  String get buBolumSadeceYazarin =>
      'Esta sección es exclusiva únicamente para los suscriptores del autor. Debes suscribirte al autor para leerlo.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] respondió al comentario: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      'icono en la pantalla de lectura para enviar una propina de moneda al autor. Es\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'El correo electrónico aún no ha sido verificado. Por favor haga clic en el enlace en su bandeja de entrada.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Enumere y administre los usuarios que ha bloqueado.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'No podía quitarle los ojos de encima. Estábamos solo nosotros dos bajo la lluvia y era como si el tiempo se hubiera detenido.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio es una herramienta profesional que te permite grabar tu historia con audio. Puedes grabar audio, pausarlo, agregar marcadores, ajustar la velocidad y editar tu grabación. Se pueden agregar sonidos grabados a partes de su historia como narración de voz.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'No se pudo enviar el correo electrónico de restablecimiento:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Error: $registros\\n$failStackTrace';
  }

  @override
  String get tamamlandi => '¡Listo!';

  @override
  String get instagramKullaniciAdi => 'Nombre de usuario de Instagram';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar correo electrónico también verificación';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Mensaje recibido en segundo plano: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Error de creación de chat: no se encontraron datos de usuario';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- fecha de nacimiento=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Simplemente no se encontró el complemento de audio: $e';
  }

  @override
  String get profildekiKanalAdi => 'Nombre del canal en el perfil';

  @override
  String get yonet => 'Administrar';

  @override
  String get yazarAdiVeyaKullanici =>
      'Introduzca el nombre del autor o nombre de usuario';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'Configuración y metadatos de la historia';

  @override
  String get toplulukGundemi => 'Agenda comunitaria';

  @override
  String get userProfileSynced1 => '✅ Perfil de usuario sincronizado';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Error de búsqueda de argumento: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Si su historia está completa, active esta opción.';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => 'novato';

  @override
  String get baslangicSecildiIlerletip => 'Inicio seleccionado. avanzar';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Una vez que confirme, la cantidad especificada se deducirá de su billetera. ¡Tu apoyo llega directamente al autor!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Servicio de música no disponible: omitido.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Archivo de entrada no encontrado: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Ya tienes un canal. Sólo puedes crear un canal.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ USUARIOS MÁS ACTIVOS Y TIEMPO DE LECTURA';

  @override
  String get toplamBolum => 'SECCIÓN TOTAL';

  @override
  String get emailAdresineBirDogrulama =>
      'Hemos enviado un enlace de verificación a email. Por favor revise su bandeja de entrada (y spam) y haga clic en el enlace.';

  @override
  String get isiHaritasi => 'Mapa de calor';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'En las historias interactivas, los lectores determinan el curso de la historia con las decisiones que toman.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Los autores pueden convertir parte de los ingresos en monedas de sus secciones bloqueadas en dinero real. Puede ver sus ingresos brutos, deducciones de impuestos y ganancias netas en la pantalla de su billetera. Puede crear una solicitud de retiro cuando alcance el monto mínimo.';

  @override
  String get favoriRepligimOldu => 'Se convirtió en mi línea favorita.';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Texto del anuncio ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '\$ localMonedas de precio';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Lea miles de historias originales, escriba su propio mundo e interactúe con una gran comunidad de lectores.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return 'Hace $diff.inMinutesmin';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Perfil de usuario de error: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      '¿Cuál es tu primera reacción cuando te encuentras con un peligro?';

  @override
  String get maincharacters => 'personajes principales';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBUCIÓN POR CIUDAD Y PAÍS';

  @override
  String get deniseFrancais => 'Denise (francés)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Acceda a todas las herramientas administrativas, incluidas estadísticas, ventas, solicitudes de retiro, confirmaciones de autor, escaparate y configuración del sistema.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Palabras: la diplomacia es la mejor arma';

  @override
  String get barisGetirenBirLider => 'Como un líder que trae la paz';

  @override
  String get abonelikBasvurulari => 'Aplicaciones de suscripción';

  @override
  String get icerikBos => 'El contenido está vacío...';

  @override
  String get silver => 'PLATA';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'perfil_usuario_$ID_usuario';
  }

  @override
  String get finansalGelirPipeline => 'TUBO DE INGRESOS FINANCIEROS';

  @override
  String get emojiEkleHizliDokun => 'Agregar emoji (toque rápido):';

  @override
  String get ortalamaBegeniHikaye => 'ME GUSTA PROMEDIO / HISTORIAS';

  @override
  String get murdum => '🌙 Ciruela';

  @override
  String get epostamiDogruladim => 'Verifiqué mi correo electrónico';

  @override
  String get buEserUcretsizdirGelir =>
      'Este trabajo es gratuito. Para ver las estadísticas de ingresos, debe hacer que el producto sea premium/pago desde el panel de configuración.';

  @override
  String unlockAllChaptersFor(Object price) {
    return '¿Desbloquear todos los capítulos por monedas de precio \$? (¡20% de descuento!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'No se pudo recuperar el contador de usuarios en CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'EN REVISIÓN';

  @override
  String get premiumUyeliginizAktif => '¡Tu membresía premium está activa!';

  @override
  String get enPopuler => 'Más Popular';

  @override
  String get ispremium => 'esPremium';

  @override
  String get bizeUlasin => 'Contáctenos';

  @override
  String get sesiTakipEt => 'sigue la voz';

  @override
  String get startingCharacterSession => '🤖Iniciando sesión de personajes...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Error al cargar el perfil: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Puedes chatear individualmente con otros usuarios a través de mensajes dentro de la aplicación. También puedes participar en chats grupales uniéndote a los canales comunitarios. Los canales están organizados en torno a temas específicos.';

  @override
  String get yeniKesifler => '✨ Nuevos descubrimientos';

  @override
  String get okumaAlaniGenisligi => 'Ancho del área de lectura';

  @override
  String kesfetHatasiE(Object e) {
    return 'Error de descubrimiento: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'La tabla de clasificación clasifica a los autores según varias métricas:\\n\\n• Número de palabras\\n• Número de trabajos\\n• Número de lecturas\\n• Número de capítulos\\n• Puntuación de reseñas\\n• Número de comentarios\\n• Número de seguidores\\n\\nPuedes filtrar seleccionando diferentes métricas. Los 3 mejores usuarios aparecen especialmente en el podio.';

  @override
  String get bolumBasinaUcret => 'Precio por episodio';

  @override
  String diffindaysGunOnce(Object diff) {
    return 'Hace $diff.inDays días';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Conviértase en partidario de Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Comentarios de estilo del códice';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Advertencia: escribir historias ramificadas requiere mucha concentración y planificación. Es una especie muy difícil. Recomendado sólo para escritores experimentados.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Puede activar el modo Lectura en voz alta haciendo clic en el icono del altavoz en la barra de herramientas de la pantalla de lectura. La aplicación te lee la sección en voz alta. Puede ajustar la velocidad y el volumen de lectura. Tu progreso se guarda automáticamente.';

  @override
  String get kategoriOlustur => 'Crear categoría';

  @override
  String get premiumexpirydate => 'fecha de vencimiento premium';

  @override
  String get premiumSubscriptionProductNot =>
      'Producto de suscripción premium no encontrado';

  @override
  String get buOzellikSuAn =>
      'Esta característica está actualmente deshabilitada por el administrador.';

  @override
  String get premiumBenefits => 'Beneficios Premium';

  @override
  String get katiliSimdiAnladim => 'Entiendo al asesino ahora';

  @override
  String get gemiSeniFarkEtti =>
      '¡El barco se fijó en ti! Te reuniste con tu familia y tu hogar de manera segura.';

  @override
  String get onceki => 'Anterior';

  @override
  String get satirAraligi => 'Interlineado';

  @override
  String get str0Bolum => '] ?? 0 Sección';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Puede actualizar su nombre de usuario, biografía, perfil y foto de portada haciendo clic en el botón.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Error de inicialización: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'No se pudieron restaurar las compras: $e';
  }

  @override
  String get guncellendi => 'Actualizado';

  @override
  String get ozetBlurb => 'RESUMEN / SINOPSIS';

  @override
  String get henuzAktifVeyaKayitli =>
      'Aún no hay anuncios activos ni registrados';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI te permite tener un chat impulsado por IA con personajes de la historia. El modelo AI funciona directamente en tu dispositivo (Codex AI 2B), no requiere internet y tus datos no salen de tu dispositivo. Puedes acceder al chat de personajes desde la página de detalles de la historia.';

  @override
  String get gencKizEdebiyati => 'Literatura para chicas jóvenes';

  @override
  String get coinbalance => 'monedaSaldo';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Sección de audio: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'Ver todo >';

  @override
  String get bilgiler => 'INFORMACIÓN';

  @override
  String get aksam => 'tarde';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Ingrese su dirección de correo electrónico para recibir un enlace para restablecer su contraseña.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Capítulos ($count.length)';
  }

  @override
  String get bilinmiyor => 'DESCONOCIDO';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Examina tus lectores, tus interacciones y la tabla de crecimiento de tu historia.';

  @override
  String get kaydirarakHikayeKesfet => 'Descubre historias deslizando el dedo';

  @override
  String get dil => 'IDIOMA *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Error de configuración de audio: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Temas de lectura estéticos';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] comentó en su publicación: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'El mundo digital de la literatura y la imaginación';

  @override
  String get vitrinIcerik => 'MUESTRA Y CONTENIDO';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Episodio de audio: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENÚ DE GESTIÓN';

  @override
  String get ozelKoleksiyonlar => 'Colecciones especiales';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Escriba una etiqueta e ingrese';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Error al restablecer la insignia: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - ¡Nuevo capítulo!';
  }

  @override
  String get characterThoughts => 'PENSAMIENTOS DE CARÁCTER';

  @override
  String get userprofilepic => 'foto de perfil de usuario';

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
    return 'Discusión sobre $authorName - Codex';
  }

  @override
  String get fiyatUsd => 'Precio (\$ USD)';

  @override
  String get gunBatimi => 'puesta de sol';

  @override
  String get netKazanc => 'Ganancias netas';

  @override
  String get onceAnalizEderim => 'yo analizo primero';

  @override
  String get kapiCalma => 'Llamando a la puerta';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Cuando se cerraron todas las puertas, las estrellas empezaron a brillar a través de las ventanas.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Edad 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Realice un seguimiento de su saldo y administre sus solicitudes de pago.';

  @override
  String get kapagiDegistir => 'Reemplace la cubierta';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Error de inicio de sesión de Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Error al guardar el perfil completo: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTICO] ProfileCheckWrapper -> Devolviendo AuthScreen';

  @override
  String get abonelereOzelAvantajlar =>
      'Ventajas especiales para suscriptores:';

  @override
  String get cinsiyetDagilimi => 'DISTRIBUCIÓN DE GÉNERO';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Insignia de jefe especial que brilla en los comentarios y el perfil';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Error de eliminación del reproductor: $e';
  }

  @override
  String get youCanCreateReading =>
      'Puede crear listas de lectura desde su perfil o la sección Explorar. Cree colecciones temáticas para compartir con otros usuarios (p. ej.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Error de carga del editor: $e';
  }

  @override
  String get yazarStudyosu => 'Estudio de escritor';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Conozca cómo se procesan sus datos.';

  @override
  String get yoneticiPaneliCodex => 'Panel de administración - Códice';

  @override
  String get aliciBulunamadi => 'Comprador no encontrado';

  @override
  String get buHikayeyiVeDiger =>
      'Para leer esta historia y otros capítulos, inicie sesión en su cuenta del Codex.';

  @override
  String get hikayeSayfasindaki => '👑 En la página de la historia';

  @override
  String get epostaniziDogrulayin => 'Verifique su correo electrónico';

  @override
  String get yanitAlinamadi => 'No se recibió respuesta.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Error al compartir: $e';
  }

  @override
  String get abonelikAyarlariniYonet =>
      'Administrar la configuración de suscripción';

  @override
  String bolumI1(Object i) {
    return 'Sección $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'El motor de chat no pudo iniciarse. Inténtelo nuevamente cerrando y abriendo la aplicación.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Depuración de ProfileCheckWrapper: proveedorData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium ofrece los siguientes beneficios con una suscripción mensual:\\n\\n• Experiencia sin publicidad\\n• 45 monedas Codex cada mes\\n• Insignia premium especial en tu perfil y comentarios\\n\\nLa suscripción se administra a través de Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado correo electrónico. Verifique su caja de entrada.';

  @override
  String get francais => 'francés';

  @override
  String get yetersizCodexCoinBakiyesi =>
      'Saldo insuficiente de monedas del Codex.';

  @override
  String get bolumdekiDigerOkurlar => 'Otros lectores de la sección';

  @override
  String get kategorisiz => 'Sin categoría';

  @override
  String get yasGruplari => 'GRUPOS DE EDAD';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Tarifa de suscripción mensual (moneda Codex):';

  @override
  String get isaret => 'firmar';

  @override
  String get parazitFiltresi => 'Filtro de ruido';

  @override
  String paragrafIndex1(int index) {
    return 'Párrafo #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Si no se publica ningún correo electrónico, se producirá un error en **Spam/Ordenadores basura**.';

  @override
  String get dengeliAkis => '🟢 Flujo equilibrado';

  @override
  String get okumaEkranindaBirMetin =>
      'En la pantalla de lectura, seleccione un fragmento de texto manteniéndolo presionado y luego';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Puede guardar la historia en su dispositivo haciendo clic en el botón de descarga en la página de detalles de la historia. Las historias descargadas se pueden leer sin conexión a Internet. Puede acceder a todas las historias que ha descargado desde la pestaña Biblioteca > Descargas.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Error de seguimiento de transmisión: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analizo la situación y trato de entender por qué.';

  @override
  String get ilkYorumuSenYaz => '¡Sé el primero en comentar! ✨';

  @override
  String get erisimi => 'acceso';

  @override
  String get codexcoins => 'códiceMonedas';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Error de verificación del estado de autenticación: $e';
  }

  @override
  String get eBasin => 'Presione .';

  @override
  String get kaydetVeUygula => 'GUARDAR Y APLICAR';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$comentarioContar comentario';
  }

  @override
  String get biyografiHakkimda => 'Biografía / Acerca de mí';

  @override
  String get kararlilikVeGuc => 'Determinación y fuerza';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      '¡Apoya la historia desde el principio y obtén privilegios especiales!';

  @override
  String get characteranalysis => 'análisis de personajes';

  @override
  String get edebiEstetikYaziTipleri => 'Fuentes literarias y estéticas';

  @override
  String paragraphsidxviews(Object idx) {
    return 'párrafos.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minutos/Usuario';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Español (Español)';

  @override
  String get pasif => 'PASIVO';

  @override
  String get studyodanCik => '¿Dejar el estudio?';

  @override
  String get hedefKitleyiSecin => 'Elige el público objetivo';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Me enfrento, hablo directamente';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($stories.length Resultado)';
  }

  @override
  String get takipEdiliyor => 'SIENDO SEGUIDO';

  @override
  String get premiumAvantajlari => 'Beneficios Premium';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      '¡Puedes comenzar a escribir inmediatamente tocando los lugares que marcamos!';

  @override
  String get isminiSuAnGeri => 'Puedes recuperar tu nombre ahora mismo.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(me gusta) Me gusta';
  }

  @override
  String get henuzYeniBirAktivite => 'Aún no hay nuevas actividades.';

  @override
  String get str3544Yas => '35 - 44 años';

  @override
  String get francais1 => '🇫🇷Francés';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Publicar sus capítulos con regularidad y responder a los comentarios de sus lectores aumenta la tasa de descubrimiento de su historia en un 60%.';

  @override
  String get gecersizDugum => '¡Nodo no válido!';

  @override
  String get okuyucuSayfasi => 'Página del lector';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Error de borrado de caché: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Cambiar nombre de categoría';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Reenviar correo electrónico de verificación';

  @override
  String get authorispremium => 'autorIsPremium';

  @override
  String get llBeDirectedTo => 'Serás dirigido a la tienda de monedas.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'El panel de administración solo está disponible para administradores del sistema. No tienes permiso para acceder a esta página.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Error al obtener publicaciones de usuarios: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ Hace 365 años';
  }

  @override
  String get paragraphindex => 'párrafoÍndice';

  @override
  String get yeniPaketEkle => 'Agregar nuevo paquete';

  @override
  String get coin => 'moneda';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Mira y escucha las citas más llamativas y avances de audio de las historias en formato reels.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName publicó una nueva historia: $storyTitle';
  }

  @override
  String get buycoins => 'comprar monedas';

  @override
  String get henriFrancais => 'Henri (francés)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Estación de control y gestión del sistema';

  @override
  String get hikayeBulunamadi => 'No se encontró ninguna historia.';

  @override
  String get italyancaIt => 'Italiano (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Consejo sobre ingresos: ¡Su tasa de conversión es $conversionRate.toStringAsFixed(1)%! Considere ajustar el precio de los capítulos de 5 a 8 monedas para aumentar los ingresos netos en casi un 60 %.';
  }

  @override
  String get karakterAdiYazipEnter => 'Escriba el nombre del personaje y Enter';

  @override
  String get arapca => '🇸🇦 Árabe (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return '¿Quieres desbloquear todos los capítulos con monedas de $price? (¡20 % de descuento!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Estudio de escritura - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'No se pudo crear la contraseña: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrecio Moneda / Capítulo';
  }

  @override
  String get bildirimlerCodex => 'Notificaciones - Códice';

  @override
  String get okumaModuTercihi => 'PREFERENCIA DEL MODO DE LECTURA';

  @override
  String get ilkBolumeTiklaVe =>
      'Haz clic en el primer capítulo y comienza a contar tu historia.';

  @override
  String get istatistik => 'ESTADÍSTICAS';

  @override
  String get suresiDoldu => 'EXPIRADO';

  @override
  String get epostaGonder => 'Enviar correo electrónico';

  @override
  String get newProfileFrameUnlocked => '¡Nuevo marco de perfil desbloqueado!';

  @override
  String get coinMagazasiCodex => 'Tienda de monedas - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length agregado a la colección';
  }

  @override
  String get sistemDuyurusu => 'Anuncio del sistema';

  @override
  String get hikayeOzeti => 'RESUMEN DE LA HISTORIA';

  @override
  String get spirituel => 'espiritual';

  @override
  String get herAyHesabinizaOtomatik =>
      'Cada mes se agregan automáticamente 45 monedas Codex a su cuenta.';

  @override
  String get henuzCody => 'Cody todavía';

  @override
  String get sagUstMenudekiCekmece =>
      'Desde el menú del cajón en el menú superior derecho';

  @override
  String get oGeceSokakLambalari =>
      'Las luces de la calle nunca se apagaron esa noche. Pero la oscuridad era más aguda que nunca. No sabía lo que me esperaba...';

  @override
  String get ingilizceEnglish => '🇬🇧 Inglés';

  @override
  String get goToProfileSettings1 =>
      'Vaya a Perfil > Configuración > Administración de cuenta para eliminar permanentemente su cuenta. Se requiere verificación de contraseña. Esta acción no se puede deshacer y eliminará permanentemente todas sus historias, comentarios y datos.';

  @override
  String get birDildeYazinTek =>
      'Escribe en un idioma y se traducirá automáticamente a todos los idiomas con un solo clic.';

  @override
  String get yourPremiumMembershipIs => '¡Tu membresía premium está activa!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNÓSTICO] ProfileCheckWrapper.build: usuario=$usuario?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Error de selección de imagen de perfil: $e';
  }

  @override
  String get editorunSeckileri => 'Selecciones del editor';

  @override
  String get begeniOrani => 'Me gusta calificar';

  @override
  String get someChaptersInOriginal =>
      'Es posible que algunos capítulos de las historias de la serie original estén bloqueados. Puedes desbloquearlos gastando monedas. Cuando tocas un capítulo bloqueado, se muestra la cantidad de moneda requerida. Si no lo haces';

  @override
  String get kaderiniSec => 'ELIGE TU DESTINO';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Error al guardar la notificación: $e';
  }

  @override
  String get yazarBulunamadi => 'Autor no encontrado.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Encontraré una solución diplomáticamente.';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Error de sincronización del perfil de usuario: $e';
  }

  @override
  String get hizliEmojiEkle => 'Agregar emoji rápido:';

  @override
  String get latestversion => 'última versión';

  @override
  String get buKanalUygulamaIci =>
      'Este canal es para alertas dentro de la aplicación.';

  @override
  String get kilicDogrudanVeGuclu => 'Espada: directa y poderosa';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Error al cargar el perfil de usuario: $e';
  }

  @override
  String get suresiz => 'indefinidamente';

  @override
  String get duyurular => 'ANUNCIOS';

  @override
  String get bilinmeyenYazar => 'Autor desconocido';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Puede crear listas de lectura desde su página de perfil o la sección Explorar. Puedes preparar listas temáticas y compartirlas con otros usuarios (p. ej.';

  @override
  String get gizliSehir => 'ciudad secreta';

  @override
  String get toUpdateYourUsername =>
      'para actualizar su nombre de usuario, biografía, foto de perfil e imagen de portada.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$Precio calculado por capítulo con moneda de descuento';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Los sonidos extraños que provienen de los árboles te asustan. ¿Qué harás?';

  @override
  String get kesfetCodex => 'Descubrir - Códice';

  @override
  String get cevriliyor => 'Traduciendo...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '\$ rawCoinsMonedas ganadas';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Precio ($currencySym)';
  }

  @override
  String get grossCoins => 'monedas brutas';

  @override
  String get linkDeRedefinicoEnviado =>
      'Enlace de redefinición enviado para email. Verifique si no es spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Una vida tranquila con los seres queridos.';

  @override
  String get immersifKaydirma => 'Cambio inmersivo';

  @override
  String get platformPayi30 => 'Cuota de plataforma (30%)';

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
  String get issizSahil => 'Costa desierta';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'perfil_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papel';

  @override
  String get ozetHizliAksiyon => 'Resumen y acción rápida';

  @override
  String get profilEkraninizda => 'En la pantalla de tu perfil';

  @override
  String get enCokBegeniAlan => 'AUTORES MÁS GUSTOS';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'Mensaje masivo';

  @override
  String get ask => '#amor';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Administrar - Codex';
  }

  @override
  String get silindi => ']!) (Eliminado)';

  @override
  String get etkilesim => 'INTERACCIÓN';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Descubrir - Codex';
  }

  @override
  String get matchprofile => 'perfil de coincidencia';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'No tienes una historia publicada. Cody también de forma independiente';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Puedes invitar a cualquier autor que quieras usando el botón.';

  @override
  String get platformOzeti => 'RESUMEN DE LA PLATAFORMA';

  @override
  String get sessizOkumaOdasiSilent =>
      'Sala de lectura silenciosa (Salón silencioso)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hola, soy $characterName. Esta es mi voz.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Puede cambiar el idioma de la aplicación entre turco, inglés u otros idiomas admitidos en la sección Perfil > Configuración > Idioma.';

  @override
  String get kesifAkisi => 'Corriente de descubrimiento';

  @override
  String get str14GunlukOkumaGrafigi => 'Tabla de lectura de 14 días';

  @override
  String get marsGunlukleri => 'Crónicas de Marte';

  @override
  String get ruscaRu => 'Ruso (RU)';

  @override
  String get str2534Yas => '25 - 34 años';

  @override
  String get sikSorulanSorular => 'Preguntas frecuentes';

  @override
  String get sicakKumlarVeUcsuz =>
      'Arenas cálidas y mar infinito... Hay una silueta en el horizonte.';

  @override
  String get toplamOkunma => 'Lecturas totales';

  @override
  String genderprofiledata(Object profileData) {
    return '- género=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Para suscribirse al autor, suscríbase a través de la aplicación móvil del Codex.';

  @override
  String get tiktokKullaniciAdi => 'Nombre de usuario de TikTok';

  @override
  String get kapali => 'Cerrado';

  @override
  String get kapakResmiIcin169 =>
      'Para la imagen de portada, se recomienda elegir una imagen de alta resolución con una relación de 16:9 (pantalla ancha) (Ej: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Male)';

  @override
  String get esyazar => 'Coautor';

  @override
  String get profilepic => 'foto de perfil';

  @override
  String failedToUpdateUser(Object e) {
    return 'No se pudo actualizar el contador de usuarios en CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'En la pantalla de tu perfil, toca';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Recomendación de transmisión: %$completionTasa de lectores que leen el libro hasta el final. Puedes reforzar los índices de cliffhanger (elemento de curiosidad) en los primeros capítulos.';
  }

  @override
  String get yeniEklenenler => 'Recién agregado';

  @override
  String get insiraSeuEmailPara =>
      'Insira su correo electrónico para recibir un enlace de redefinición.';

  @override
  String get authorsCanConvertA =>
      'Los autores pueden convertir una parte de los ingresos en monedas de sus capítulos bloqueados en dinero real. En la pantalla de su Cartera, puede ver sus ingresos brutos, deducciones de impuestos y ganancias netas. Una vez que alcance el umbral mínimo, puede enviar una solicitud de retiro.';

  @override
  String get enCokYorumAlan => 'AUTORES CON MÁS COMENTARIOS';

  @override
  String get abonelik => 'SUSCRIPCIÓN';

  @override
  String get tekrarGonderSecondss => 'Reenviar (segundoss)';

  @override
  String get appleAppStoreGuvenli =>
      'Pago seguro de la App Store de Apple (StoreKit)';

  @override
  String get cince => '🇨🇳 Chino (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return '¡Felicitaciones! ¡Te has convertido en el inversor ángel oficial de $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Inicie sesión para leer';

  @override
  String get yayindanAl => 'recuperar';

  @override
  String get oglu => 'hijo';

  @override
  String get stratejikOyunlarOynarim => 'juego juegos estratégicos';

  @override
  String tokenHatasiE(Object e) {
    return 'Error de token: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$monedas';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Elige una voz diferente para cada personaje. Durante la lectura TTS, los diálogos se leerán automáticamente con la voz emparejada.';

  @override
  String get kizi => 'hija';

  @override
  String get hazirDegradeTemalari => 'Temas degradados listos';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length párrafo';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Error de operación de la biblioteca: $e';
  }

  @override
  String get ayarlarCodex => 'Configuración - Códice';

  @override
  String get eYukselterekNetGelirinizi =>
      'Incrementa tus ingresos netos en un 60% aumentando';

  @override
  String get telifSecin => 'Seleccionar derechos de autor';

  @override
  String get anaKategori => 'Categoría principal';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Ejemplo: acceso anticipado de 1 semana a nuevos episodios, derecho a poner nombre al personaje...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Error de retiro de tipo de cambio: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Error de plataforma (música): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: el tiempo de espera de inicialización se agotó después de 15 segundos';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Utilice la opción. Los usuarios que ha bloqueado se pueden administrar en Configuración > Usuarios bloqueados.';

  @override
  String get okunmaOrani => 'Tasa de lectura';

  @override
  String get brutKazanc => 'Ganancias brutas';

  @override
  String get amerikaBirlesikDevletleri => 'Estados Unidos';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Puedes cambiar tu nombre de usuario cada 2 semanas. Puede recuperar su antiguo nombre en 2 semanas.';

  @override
  String get cormorantGaramond => 'Cormorán Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Error del servicio de notificación: $e';
  }

  @override
  String get epostaBasariylaDogrulandi =>
      '¡Correo electrónico verificado exitosamente!';

  @override
  String get kufur2 => 'juramento2';

  @override
  String get telifHakki => 'DERECHOS DE AUTOR';

  @override
  String get konumSehir => 'Ubicación / Ciudad';

  @override
  String get gorselYuklenemedi => 'La imagen no se pudo cargar';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Aún no hay episodios publicados ni grabados.';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: los requisitos de verificación fallaron o se agotó el tiempo de espera: $e';
  }

  @override
  String get tartismalarCodex => 'Debates - Códice';

  @override
  String get yazarlikAraclari => 'HERRAMIENTAS DE ESCRITURA';

  @override
  String get kapi => 'puerta';

  @override
  String get birArkadasinSeniHayal => 'Un amigo te decepcionó. ¿Qué haces?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Escribe 2 finales diferentes según la elección del lector.';

  @override
  String get coinSales => 'Monedas y ventas';

  @override
  String get ucretsizEser => 'Trabajo Gratis';

  @override
  String hataOlustuE1(Object e) {
    return 'Se produjo un error: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => '¡Hasta luego! 👋';

  @override
  String get iletisim => 'Contacto';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Error al subir la foto: $e';
  }

  @override
  String get telifHakkiLisansi => 'Licencia de derechos de autor';

  @override
  String get muzikBittiVeDurdu => 'La música terminó y se detuvo.';

  @override
  String get altMenudeki => 'en el submenú';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$historia.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Usuario desconocido';

  @override
  String get seninleEtkilesimeGecti => 'interactuó contigo';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'FECHA: $formatDate(datos[';
  }

  @override
  String get str1317Yas => '13 - 17 años';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Puede agregar la historia a su biblioteca haciendo clic en el botón. Su biblioteca consta de dos partes: Lista de lectura (historias que ha guardado) y Descargas (historias que ha descargado para leerlas sin conexión).';

  @override
  String get paraCekmeTalepleri => 'Solicitudes de retiro';

  @override
  String get silver1 => 'Plata';

  @override
  String get basliksiz => 'SIN TÍTULO';

  @override
  String get enCokBegenilenler => 'MAS GUSTO';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Error de tienda: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promociones';

  @override
  String get ortakYazarAraEkle => 'Buscar y agregar coautores';

  @override
  String get yazarlikStudyosu => 'Estudio de escritura';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Intentaré resolver la situación diplomáticamente.';

  @override
  String get ozelLinkBasligi => 'Título de enlace personalizado';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REACCIONES DEL LECTOR (EMOCIÓN)';

  @override
  String profileInitErrorE(Object e) {
    return 'Error de inicio de perfil: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'El proceso de patrocinio no se pudo completar. Puede que no haya fondos suficientes.';

  @override
  String get hikayeyiYayinla => 'Publicar la historia';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Error de detención: $e';
  }

  @override
  String get yazarTavsiyesi => 'Recomendación del autor';

  @override
  String get henuzBirOrtakYazar => 'Aún no se han agregado coautores.';

  @override
  String get abonelikAppStoreUzerinden =>
      'La suscripción se gestiona a través de la App Store. Se renovará automáticamente a menos que se cancele al menos 24 horas antes de la fecha de vencimiento.';

  @override
  String get maraton => 'maratón';

  @override
  String get characterdescription => 'personajeDescripción';

  @override
  String get karakterEskiSatoyaGirmeli =>
      '¿Debería el personaje entrar en el antiguo castillo o escapar al bosque?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      '¡Inicia la conversación enviando el primer mensaje!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Historias inmersivas de misterio y suspenso antes de dormir.';

  @override
  String get yayinlananHikayeler => 'Historias publicadas';

  @override
  String get newprofileimage => 'nuevaImagen de perfil';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Paso $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Utilice la opción. Tu cita se creará como una imagen elegante con la portada de la historia y podrás compartirla en las redes sociales.';

  @override
  String get cokDilliDuyuruSistemi => 'Sistema de anuncios multilingüe';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Lleva tu experiencia de lectura al siguiente nivel';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Historia • $fmt(followers) Seguidores';
  }

  @override
  String get hizliAtlanan => '⚡ Salto rápido';

  @override
  String get profilCodex => 'Perfil - Códice';

  @override
  String get estetikOkumaTemalariPastel =>
      'Temas de lectura estéticos y modos pastel';

  @override
  String usernameprofiledata(Object profileData) {
    return '- nombre de usuario=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Configuración de precios de trabajo';

  @override
  String get askinBinbirTonu => 'Mil sombras de amor';

  @override
  String get fransizcaFr => 'Francés (FR)';

  @override
  String get kaldir => 'Quitar';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => 'proveedor premium';

  @override
  String get secenekA => 'Opción A';

  @override
  String get incele => 'Revisión';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos un enlace de verificación para email. Verifique su caja de entrada (y pasta de spam) y haga clic en ningún enlace.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Las discusiones son un área del foro donde los miembros de la comunidad pueden publicar sobre historias o temas generales. Puedes crear publicaciones, comentar, dar me gusta y unirte a las publicaciones de otros.';

  @override
  String get haftaninEnIyileri => 'LO MEJOR DE LA SEMANA';

  @override
  String get acikTema => 'Tema abierto';

  @override
  String get turkiye => 'Turquía';

  @override
  String get sesli => 'RUIDOSO';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Pensaste que estabas atrapado, pero te encontraste en una ciudad subterránea avanzada...';

  @override
  String get ispremiumonly => 'es solo premium';

  @override
  String get enAktifAksam => 'Más activo: tarde';

  @override
  String get gezinmekIcinYonTuslari =>
      'Teclas de flecha/barra espaciadora para navegar';

  @override
  String get narrationBasariylaYuklendi =>
      '¡La narración se cargó correctamente!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'perfiles_usuario/$currentUserId_$DateTime.now().millisegundosSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Error de selección de imagen: $e';
  }

  @override
  String get topluSistemMesaji1 => 'MENSAJE DEL SISTEMA A GRANEL';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'párrafos.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Viaje en el tiempo';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Error de escucha de configuración: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Marcador agregado: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNÓSTICO] ProfileCheckWrapper -> Devolución del andamio de carga';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUCIÓN DE IDIOMA DE USUARIO';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      '¿Qué sucede a continuación en la historia?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Puede unirse al sistema de suscripción de autores y enviar su solicitud para obtener el apoyo de sus lectores. Su solicitud será revisada por los administradores.';

  @override
  String get bagimsizCody => 'Cody independiente';

  @override
  String konumHatasiE(Object e) {
    return 'Error de ubicación: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Aún no hay ninguna sección publicada para el mapa de calor.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'El enlace para restablecer la contraseña se envió a email. Revisa tu bandeja de entrada y carpeta de spam.';

  @override
  String get yazmayaDevamEtmekIcin => 'Haz clic para seguir escribiendo';

  @override
  String get yorumunuBegendi => 'A  le gustó tu comentario.';

  @override
  String get studyoAraclari => 'Herramientas de estudio';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Se acerca la oscuridad, debes estar preparado.';

  @override
  String get turkce => '🇹🇷 turco';

  @override
  String get yeniKoleksiyonOlustur => 'Crear nueva colección';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      '¡Felicitaciones! Encontraste el tesoro perdido en lo profundo del bosque y te hiciste rico.';

  @override
  String get yazarAbonesi => 'SUSCRIPTOR AUTOR';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Vaya a la página de perfil del usuario que desea bloquear y desde el menú';

  @override
  String get ozelLinkUrl => 'URL de enlace personalizado';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Error de verificación de biblioteca: $e';
  }

  @override
  String get str1Bolum1 => 'Parte 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'No se pudo inicializar Firebase: se omitió la autenticación';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] citó su publicación: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Mediador: que todos sean felices';

  @override
  String get turkceAhmetemel => 'Turco (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Términos de uso del Codex y directrices comunitarias.';

  @override
  String get coinGelir => 'Monedas e ingresos';

  @override
  String get devamEtmekIcinRecord => 'Grabar\\para continuar.';

  @override
  String get hazirlaniyor => 'Preparándose...';

  @override
  String get moderasyonBasvuru => 'MODERACIÓN Y APLICACIÓN';

  @override
  String get codexAiLetsYou =>
      'Codex AI te permite chatear con personajes de la historia utilizando inteligencia artificial. El modelo AI (Codex AI 2B) se ejecuta completamente en su dispositivo, no requiere Internet y sus datos nunca salen de su teléfono. Accede al chat de personajes desde la página de detalles de la historia.';

  @override
  String get iniKesfet => 'Descubrir';

  @override
  String get platformIstatistikleri => 'Estadísticas de la plataforma';

  @override
  String get charactername => 'Nombre del personaje';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Elimina permanentemente tu cuenta. Esta acción no se puede deshacer.';

  @override
  String get sadeceAbonelerIcin => 'Sólo para suscriptores';

  @override
  String get buyuBilgiGuctur => 'Magia: el conocimiento es poder';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Es posible que algunos capítulos de las historias de la serie original estén bloqueados. Puedes abrir estas secciones gastando monedas. Cuando haces clic en una sección bloqueada, se muestra la cantidad requerida de monedas. Si no tiene fondos suficientes, visite Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Intereses y géneros';

  @override
  String get ozelAbonelikSistemiIle =>
      'Comienza a generar ingresos con un sistema de suscripción especial.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Creado con Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Total $sortedEntries.length Idioma diferente';
  }

  @override
  String get firstappearance => 'primera aparición';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspirando a las multitudes';

  @override
  String get toplamOkunma1 => 'LECTURAS TOTALES';

  @override
  String get secenekEklenmemisYolKesik =>
      'Sin Opciones Añadidas (Camino Cortado)';

  @override
  String get oGeceSokakLambalari1 =>
      'Las luces de la calle nunca se apagaron esa noche. Pero la oscuridad era más aguda que nunca.';

  @override
  String get ask1 => 'amor';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Dale a tu historia un nombre llamativo';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'MENSAJE ESPECIAL PARA $userName';
  }

  @override
  String get henuzBirBolumYok => 'Aún no hay capítulos';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.árabe';
  }

  @override
  String get mesajlarCodex => 'Mensajes - Códice';

  @override
  String get kullaniciAdiHandle => 'Nombre de usuario (@handle)';

  @override
  String get appStoreUzerinden => 'a través de la tienda de aplicaciones';

  @override
  String get anaKarakterler => 'PERSONAJES PRINCIPALES';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Moneda';
  }

  @override
  String get baslik => 'TÍTULO *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return '¡El autor escribirá el siguiente capítulo según la opción con más votos! ($poll.totalVotes votos emitidos)';
  }

  @override
  String get efektlerUygulaniyor => 'Se aplican efectos...';

  @override
  String get muzikManuelOlarakDurduruldu => 'La música se detuvo manualmente.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Escriba una breve descripción que atraiga a los lectores. Este es el texto de presentación de tu historia...';

  @override
  String get hikayeTaslagaAlindi => 'Historia redactada';

  @override
  String hataEmessage(Object e) {
    return 'Error: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(El motor no pudo arrancar)';

  @override
  String get icgudumeGuvenirim => 'confío en mi instinto';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Desbloquear con $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'DE LA MENTE DEL HÉROE';

  @override
  String get enCokOkunanlar => 'LO MÁS LEÍDO';

  @override
  String get birKullanici => 'un usuario';

  @override
  String get evetYazarOlarakBolumlerinize =>
      '¡Sí! Como autor, puedes agregar notas de voz a tus capítulos. Los lectores pueden escuchar la nota de voz del autor mientras leen el capítulo. Esta característica fortalece el vínculo lector-escritor.';

  @override
  String get fransizcaFrancais => '🇫🇷 Francés (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Error de carga de configuración: $e';
  }

  @override
  String get populerYazarlar => 'Autores populares';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Escribe nueva ficción, dirige capítulos y aumenta tu número de lectores.';

  @override
  String yorumHatasiE(Object e) {
    return 'Error de comentario: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Amores apasionados, encuentros inolvidables y emociones intensas';

  @override
  String get premiumOnly => 'Sólo premium';

  @override
  String get seniEnIyiTanimlayan => '¿Qué característica te define mejor?';

  @override
  String get uyeliginizAktif => 'Tu membresía está activa';

  @override
  String get cografiKonum => 'UBICACIÓN GEOGRÁFICA';

  @override
  String get kararNoktasi => 'PUNTO DE DECISIÓN';

  @override
  String get example1WeekEarly =>
      'Ejemplo: acceso anticipado de 1 semana a los capítulos, derechos de nombres de personajes...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Utilice el panel izquierdo para comenzar a enviar mensajes o abrir una nueva conversación.';

  @override
  String get editorunVitrini => 'MUESTRA DEL EDITOR';

  @override
  String get paylastiginBirSeyiBegendi => 'Me gustó algo que compartiste';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'No puedes interactuar con este usuario.';

  @override
  String get str0Coin => '] ?? 0 MONEDA';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$contar usuarios (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'pedir ayuda';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Reinos mágicos, dragones y viajes legendarios';

  @override
  String get bolumBitirmeOrani => 'Tasa de finalización del departamento';

  @override
  String get yetersiz => 'INSUFICIENTE';

  @override
  String get alintiBegeni => 'Citar / Me gusta';

  @override
  String get sonAktiviteler => 'ÚLTIMAS ACTIVIDADES';

  @override
  String get codexOrijinal => 'ORIGINAL DE CODEX';

  @override
  String get ingiltere => 'inglaterra';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Aumente su credibilidad obteniendo una insignia de autor verificado.';

  @override
  String get gunlukOkuma => 'Lectura diaria';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Envíe notificaciones atractivas con emojis para atraer usuarios a la aplicación.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Agregue una encuesta al final de la sección donde los lectores puedan votar.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Error de extracción de texto: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Error de salida: $e';
  }

  @override
  String get yasDagilimi => '🎂 DISTRIBUCIÓN DE EDAD';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Consejo sobre ingresos: ¡Su tasa de conversión es del $conversionRate.toStringAsFixed(1)%! Costo de monedas por episodio: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Error en la comprobación del estado de la prima: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 DISTRIBUCIÓN DE GÉNERO';

  @override
  String get birKullanici1 => 'un usuario';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Aún no hay historial de mensajes.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Error de escucha de FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Tarifa de sección normal';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'La descripción de la historia aún no se ha agregado.';

  @override
  String get sesNetlestirme => 'Aclaración de voz';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Error de selección de imagen de portada: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Agregar a la colección';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name ¡Enviado!';
  }

  @override
  String get seviyeAtladin => '¡Subiste de nivel! 🎉';

  @override
  String get birGruptaHangiRolu => '¿Qué papel juegas en un grupo?';

  @override
  String get finansMagaza => 'FINANZAS Y TIENDA';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Puede cambiar entre el modo nocturno y el modo diurno usando el interruptor de alternancia de tema en el menú del cajón en el menú superior derecho.';

  @override
  String get enCokTakipciliYazarlar => 'AUTORES MÁS SEGUIDOS';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => '¡Él regaló su parte!';

  @override
  String get firtinaHerSeyiYok =>
      'La tormenta destruyó todo. Ahora eres el nuevo gobernante de esta isla...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Lea esta gran historia interactiva en la aplicación Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Flujo y pérdida';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Error de recuperación de tendencia: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Aún no se ha agregado ninguna biografía.';

  @override
  String get coinprice => 'monedaPrecio';

  @override
  String get sonYildizGemisi => 'La última nave estelar';

  @override
  String get iyiBirBaslikVe =>
      'Un buen título y resumen atrae a tu lector un 60% más. Escribe breve y atractivo.';

  @override
  String get profileimg => 'perfilImg';

  @override
  String get ozgurluk => 'libertad';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Si te vas, tu registro será eliminado. ¿Está seguro?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Aparece una insignia premium especial en su perfil y comentarios.';

  @override
  String get isvicre => 'Suiza';

  @override
  String bolumDocid(Object doc) {
    return 'Sección $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'LO MÁS COMENTADO';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Los primeros pasos de la vida en el planeta rojo.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Error de creación del chat: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Aún no existe una crónica o descripción detallada sobre esta región.';

  @override
  String get yukle => 'Subir';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Con un héroe recordado como una leyenda.';

  @override
  String get hataOlustu1 => 'Se produjo un error:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Puede comenzar desde cero o configurar su historia en segundos usando nuestra plantilla ya preparada.';

  @override
  String get girisYapKayitOl => 'Iniciar sesión / Registrarse';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Mensaje recibido en primer plano: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Cambiar nombre de habitación';

  @override
  String get onemliBilgilendirme => '⚠️ INFORMACIÓN IMPORTANTE';

  @override
  String get isimsizDugum => 'Nodo sin Título';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ Hace 30 meses';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Actualice la contraseña de su cuenta de forma segura.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Aún no tienes ningún historial de lectura.\\n¡Empieza a leer una historia!';

  @override
  String bolumI11(Object i) {
    return 'Sección $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'PUNTO DE ABANDONO RIESGOSO';

  @override
  String get gizliGucSessizceHallederim =>
      'Poder oculto: lo manejo en silencio';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Cuando abriste los ojos, te encontraste en una isla desconocida. Hay dos caminos ante ti...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Bienvenido, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Error de inicio de sesión de Google: $e';
  }

  @override
  String get cikVeSil => 'Salir y eliminar';

  @override
  String get codexIkiAnaHikaye =>
      'Codex ofrece dos formatos de historias principales:\\n\\n• Historia normal: redacción de capítulos al estilo de un libro tradicional.\\n• Historia de chat: narración en formato de mensajería (diálogo estilo WhatsApp).\\n\\nPuedes agregar, editar y publicar capítulos en ambos formatos.';

  @override
  String get codexPremiumMonthlySubscription =>
      'La suscripción mensual de Codex Premium proporciona:\\n\\n• Experiencia sin publicidad\\n• 45 monedas Codex cada mes\\n• Insignia premium exclusiva en tu perfil y comentarios\\n\\nLa suscripción se administra a través de Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Nombre de usuario de Twitter/X';

  @override
  String get bolumSayisi => 'Número de episodios';

  @override
  String get kitaplikta => 'en la biblioteca';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Enumere 2 decisiones diferentes que el lector puede tomar.';

  @override
  String get yazarOnaylariMaviTik => 'Aprobación del autor (marca azul)';

  @override
  String get yayinlananHikaye => 'HISTORIA PUBLICADA';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Haga clic arriba para mostrar un anuncio especial a los usuarios que abran la aplicación.';

  @override
  String get yayinlaniyor => 'Publicando...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$precio moneda/mes';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Iniciar sesión/cerrar sesión con una cuenta diferente';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Este mensaje será enviado a todos los usuarios de la plataforma sin excepción. Úselo con cuidado.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'El tiempo se acaba. ¿Encontraremos la verdad?';

  @override
  String get yazarStudyosu1 => 'ESTUDIO DE ESCRITOR';

  @override
  String get secki => 'SELECCIÓN';

  @override
  String get danismanPlanYaparim => 'Consultor — Hago planes';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Cuando estuve en el último borde del universo, no quedaba nada que mirar atrás. Sólo un susurro y un recuerdo brillante.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Error al cargar la nota de voz: $e';
  }

  @override
  String get herTurluSoruVe => 'Para cualquier duda y sugerencia';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Lluvia ligera y ritmo lofi sincronizados con los lectores en una habitación tranquila';

  @override
  String get profilCodex1 => ' - Perfil - Códice';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Error de reproducción de música: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Toque el ícono de comentario en la parte inferior de la pantalla de lectura para escribir un comentario sobre el capítulo. También puedes seleccionar un párrafo para dejar un comentario en línea directamente en esa sección específica.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Ayer $DateFormat.Hm().format(fecha)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Reposaojos (filtro de luz azul)';

  @override
  String get podcastTarzi => 'estilo de podcast';

  @override
  String get tumHikayeler => 'Todas las historias';

  @override
  String get baslangic => 'Inicio';

  @override
  String get kararAnketiEkle => 'Agregar encuesta de decisión';

  @override
  String get buttonInTheBottom =>
      'en el menú inferior para crear una nueva historia. Agregue un título, imagen de portada, categoría, etiquetas e información del personaje. Entonces elige entre';

  @override
  String get dileGoreBildirimGonder => 'ENVIAR NOTIFICACIÓN POR IDIOMA';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Haga clic en una historia en la página de inicio o en la sección Explorar. En la página de detalles de la historia';

  @override
  String get oGeceSokakLambalari2 =>
      'Las luces de la calle nunca se apagaron esa noche. Pero la oscuridad era más aguda que nunca...';

  @override
  String get interaktif => 'interactivo';

  @override
  String get codexYazari => 'Autor del códice';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Error al leer deslizamientos (verificar reglas): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Al suscribirse a este autor, obtiene acceso a episodios exclusivos, contenido detrás de escena y privilegios de la comunidad de autores.';

  @override
  String diffinhourssOnce(Object diff) {
    return 'Hace $diff.inHourss';
  }

  @override
  String get comez => 'novato';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Notificación por idioma';

  @override
  String get topluAlimdaBolumUcreti =>
      'Tarifa de sección para compras al por mayor';

  @override
  String get fotograf => 'foto';

  @override
  String get donusumOrani => 'Tasa de conversión';

  @override
  String get kategoriSecin => 'Seleccionar categoría';

  @override
  String get netGelirYazaraKalan => 'Ingresos netos (resto al autor)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'En los capítulos con narración de audio, se abre un reproductor de audio premium. Ofrece funciones como seguimiento de texto estilo karaoke, ecualizador, marcadores, control de velocidad, temporizador de apagado y descargas.';

  @override
  String get geceOkumalari => 'Lecturas nocturnas';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Aparece una insignia exclusiva en tu perfil y comentarios.';

  @override
  String get profileimageurl => 'perfilImagenUrl';

  @override
  String get thisStoryIsFree =>
      'Esta historia es gratis. Cambie las opciones de precios en la configuración para comenzar a ganar monedas.';

  @override
  String get kullaniciDuzeltildi => '] usuario corregido.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Todo aquí es muy diferente de lo que parece...';

  @override
  String get genelBakis => 'RESUMEN';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return 'Error: $e';
  }

  @override
  String get secenekB => 'Opción B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:dijo|preguntó|gritó|susurró|dijo)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] MONEDA DEL CODEX';

  @override
  String get codexCoinsAreThe =>
      'Las monedas Codex son la moneda virtual dentro de la aplicación. Puedes ganarlas de la siguiente manera:\\n\\n• Iniciar sesión diariamente\\n• Leer historias\\n• Salir\\n• Obtener insignias de logros\\n• Ocupar una posición alta en la tabla de clasificación\\n\\nTambién puedes comprar monedas en Coin Store a través de Google Play.';

  @override
  String get yonetDuzenle => 'Administrar y editar';

  @override
  String get sonSoruSeninHikyen =>
      'Última pregunta: ¿Cómo debería terminar tu historia?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Puedes empezar a leer pulsando el botón. Puede cambiar el tamaño del texto, la fuente, el interlineado y el tema de lectura (Claro, Oscuro, Sepia, Papel) en la pantalla de lectura.';

  @override
  String get tamamlandi1 => 'completado';

  @override
  String get takipciler => 'seguidores';

  @override
  String get dugum => 'Nodo';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Únase a nosotros para escribir su propia historia, discutir con la comunidad y más.';

  @override
  String get premiumEserinizBulunmuyor => 'No tienes un trabajo premium';

  @override
  String get huzun => '#tristeza';

  @override
  String get buyukSavaslarVeZaferler => 'Grandes batallas y victorias.';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTICO] ProfileCheckWrapper -> Devolviendo CompleteProfileScreen';

  @override
  String get takipEt => 'SEGUIR';

  @override
  String get noPremiumStoriesYet => 'Aún no hay historias premium';

  @override
  String get turkceTr => 'Turco (TR)';

  @override
  String get islemler => 'Transacciones';

  @override
  String get dengeliOkuma => 'LECTURA EQUILIBRADA';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Las sombras del pasado nos siguen...';

  @override
  String get ortKalmaSuresi => 'Promedio Duración de la estancia';

  @override
  String get kufur1 => 'juramento1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Sección: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      '¡Ayuda a este autor a producir mejores historias y a crear nuevos mundos apoyándolo! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Vincula el tuyo a una historia tuya publicada.';

  @override
  String get aktifKullanicilarGorecek => 'Activo (los usuarios lo verán)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders lee en esta sección';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Descubrir - Codex';
  }

  @override
  String get butonunaTiklayin => 'Haga clic en el botón.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Tengo un gran secreto que contarte... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount personas están leyendo esta historia contigo actualmente';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Debates - Codex';
  }

  @override
  String get channelNameOnProfile => 'Nombre del canal en el perfil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Error de mensaje inicial: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'HORAS DE LECTURA ACTIVA DEL DÍA';

  @override
  String get profilimCodex => 'Mi perfil - Códice';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Al hacer clic en, podrás ver todas las historias que has leído, el último episodio que dejaste y tu tiempo de lectura.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNÓSTICO] ProfileCheckWrapper -> ¡Volviendo a la pantalla principal!';

  @override
  String get bunuOkuyanlarSunuDa =>
      'Las personas que leen esto también leen esto';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Administre aquí los anuncios que aparecen cuando los usuarios abren la aplicación o el sitio web, su duración y las tasas de visualización/clics.';

  @override
  String get banaGercektenGuveniyorMusun => '¿Realmente confías en mí?';

  @override
  String get yazaski => 'VeranoAmor';

  @override
  String get kagit1 => 'papel';

  @override
  String get chaptersWithAudioNarration =>
      'Los capítulos con narración de audio abren un reproductor de audio premium con seguimiento de texto estilo karaoke, ecualizador, marcadores, control de velocidad, temporizador de apagado y opciones de descarga.';

  @override
  String get isimsizEser => 'Trabajo sin título';

  @override
  String get henuzHikayeBulunamadi => 'Aún no se han encontrado historias';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Explorar - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'El sonido que escuchas cuando cierras los ojos es en realidad el grito silencioso del pasado.';

  @override
  String get kullaniciYok => '¡Sin usuarios!';

  @override
  String get str1824Yas => '18 - 24 años';

  @override
  String get yorumOrani => 'Tasa de comentarios';

  @override
  String get isimsizKitap => 'Libro sin título';

  @override
  String get muzikJustaudioIleBaslatildi => 'La música comenzó con just_audio.';

  @override
  String get terkNoktasi => '🔴 Punto de abandono';

  @override
  String get italya => 'Italia';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$Precio calculado por capítulo con monedas de descuento';
  }

  @override
  String get sistemYapilandirma => 'SISTEMA Y CONFIGURACIÓN';

  @override
  String diffinminutesDkOnce(Object diff) {
    return 'Hace $diff.inMinutes minutos';
  }

  @override
  String get bosZamanlarindaNeYaparsin => '¿Qué haces en tu tiempo libre?';

  @override
  String get ara => 'Buscar...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return 'Hace $diff.inHours horas';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '\$ netoMonedas ganadas';
  }

  @override
  String get acilisPopupDuyurulari => 'Abrir anuncios emergentes';

  @override
  String get zorBirKararVermek =>
      'Tienes que tomar una decisión difícil. ¿Qué haces?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] le gustó algo que compartiste.';

  @override
  String get profilepicurl => 'perfilPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Déjalo abrir la puerta secreta del castillo.';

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
      'Ej.: Un diálogo inolvidable del Capítulo 4...';

  @override
  String get profilFotografiSubtitle =>
      'Avatar circular que aparecerá en tus historias y comentarios.';

  @override
  String get kapakFotografiSubtitle =>
      'Imagen ancha que aparecerá en la parte superior de tu perfil. Recomendado: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '¡$senderName te regaló el capítulo \"$chapterTitle\"!';
  }

  @override
  String get birOkur => 'Un Lector';

  @override
  String get codysStudyo => 'ESTUDIO CODY\'S';

  @override
  String get yeniCodysTeaserOlustur => 'Crear Nuevo Teaser de Cody\'s';

  @override
  String get codysYayinla => 'Publicar Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publicar Teaser de Cody\'s en Explorar';

  @override
  String get hikayeBaglantisiIstegeBagli =>
      '1. Conexión de Historia (Opcional)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Vincula tu teaser de Cody\'s con una de tus historias publicadas.';

  @override
  String get alintiTeaserMetni => '2. Cita y Texto del Teaser';

  @override
  String get yazarNotuAciklama => '3. Nota del Autor / Descripción (Opcional)';

  @override
  String get gorselDegradeTasarimi => '4. Diseño Visual y Degradado';

  @override
  String get bagimsizCodys => 'Cody\'s Independiente';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'No tienes historias publicadas. También puedes publicar Cody\'s de forma independiente.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Debes iniciar sesión para compartir un Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => '¡Cody\'s publicado con éxito! 🎉';

  @override
  String get codysOlusturCodex => 'Crear Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return '¿Seguro que quieres eliminar el nodo \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" eliminado.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Lee esta increíble historia interactiva en la app Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Escribe una breve descripción para cautivar a los lectores. Este es el texto de portada de tu historia...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'No se pudo crear la contraseña: $error';
  }

  @override
  String get buradanBaslaUst => '1. EMPIEZA AQUÍ';

  @override
  String get hikayeSonuUst => 'FIN DE LA HISTORIA';

  @override
  String get kararNoktasiUst => 'PUNTO DE DECISIÓN';

  @override
  String get son => 'Fin';

  @override
  String get eksik => 'Incompleto';

  @override
  String get baslikZorunlu => 'TÍTULO *';

  @override
  String get kategoriZorunlu => 'CATEGORÍA *';

  @override
  String get dilZorunlu => 'IDIOMA *';

  @override
  String get hedefKitle => 'PÚBLICO OBJETIVO';

  @override
  String get kapakResmiUst => 'IMAGEN DE PORTADA';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Historia sin Título';

  @override
  String get azOnce => 'Hace un momento';

  @override
  String get begen => 'Me gusta';

  @override
  String get yorum => 'Comentario';

  @override
  String get hediye => 'Regalo';

  @override
  String get geri => 'Atrás';

  @override
  String get yetiskin => 'Adultos';

  @override
  String get karakterler => 'Personajes';

  @override
  String get evet => 'Sí';

  @override
  String get hayir => 'No';

  @override
  String get genel => 'General';

  @override
  String get detaylar => 'Detalles';

  @override
  String get ayarlar => 'Configuración';

  @override
  String get yeniHikayeOlustur => 'Crear nueva historia';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Define la información básica de tu historia';

  @override
  String get anonim => 'Anónimo';

  @override
  String get bolumlerUpper => 'CAPÍTULOS';

  @override
  String get yazarUpper => 'AUTOR';

  @override
  String get yorumlarUpper => 'COMENTARIOS';

  @override
  String get duetBadge => 'DÚO';

  @override
  String get interaktifUpper => 'INTERACTIVO';

  @override
  String get goruntulenmeStat => 'Vistas';

  @override
  String get begeniStat => 'Me gusta';

  @override
  String get yorumStat => 'Comentarios';

  @override
  String get kelimeStat => 'Palabras';

  @override
  String get okumaStat => 'Lectura';

  @override
  String get yayinTarihiLabel => 'Fecha de publicación';

  @override
  String get durumLabel => 'Estado';

  @override
  String get dilLabel => 'Idioma';

  @override
  String get telifLabel => 'Derechos de autor';

  @override
  String get hedefKitleLabel => 'Público objetivo';

  @override
  String get kelimeSuffix => 'palabras';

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
  String get readsCountSuffix => 'Lecturas';

  @override
  String get likesCountSuffix => 'Me gusta';

  @override
  String get collectionNightReadsTitle => 'Lecturas Nocturnas';

  @override
  String get collectionNightReadsSubtitle =>
      'Historias envolventes de misterio y suspense antes de dormir';

  @override
  String get collectionEpicWorldsTitle => 'Mundos Épicos';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Reinos mágicos, dragones y viajes legendarios';

  @override
  String get collectionHeartbeatTitle => 'Palpitaciones';

  @override
  String get collectionHeartbeatSubtitle =>
      'Amores apasionados, encuentros inolvidables y emociones intensas';

  @override
  String get tagTrailers => '🎬 Tráilers';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Nuevos Descubrimientos';

  @override
  String get startCodysFeed => 'Iniciar feed de Cody\'s';

  @override
  String get firstChapter => 'Capítulo 1';

  @override
  String get untitledBook => 'Libro sin título';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Más nuevo';

  @override
  String get sonuc => 'Resultados';

  @override
  String get aboutUs => 'Sobre nosotros';

  @override
  String get rules => 'Reglas de la comunidad';

  @override
  String get contact => 'Contacto y soporte';

  @override
  String get legalNotice => 'Aviso Legal';

  @override
  String get aboutUsTitle => 'Acerca del Códice';

  @override
  String get aboutUsContent =>
      'BIENVENIDO A CODEX: EL FUTURO DE LA NARRACIÓN DIGITAL\n\n1. QUIENES SOMOS\nCodex es una plataforma interactiva de lectura de historias y escritura creativa de próxima generación diseñada para lectores y autores de todo el mundo. Combinamos diseño visual inmersivo, mecánicas de elección narrativa basada en ramas, debates comunitarios y monetización de creadores en una experiencia multiplataforma perfecta disponible en Web, iOS y Android.\n\n2. EXPERIENCIA DE LECTURA INTERACTIVA\n- Elecciones del lector: da forma a la historia en puntos de unión clave y explora finales alternativos.\n- Citas breves de Cody: descubre momentos cautivadores de la historia, citas y avances elaborados con tarjetas de degradado personalizadas.\n- Audio y narración: escuche historias con una narración enriquecida y una reproducción de banda sonora envolvente.\n- Discusiones en vivo y comentarios en línea: conéctese con otros lectores directamente dentro de los párrafos del capítulo.\n\n3. PARA ESCRITORES Y CREADORES\n- Monetización de creadores: obtenga ingresos de sus historias mediante bloqueos de capítulos premium, propinas para lectores y suscripciones exclusivas de autores.\n- Creator Studio: redacta historias, administra hojas de personajes, establece nodos de sucursales, realiza un seguimiento de análisis y personaliza los precios de desbloqueo de capítulos.\n- Insignias de autor verificado: cree reputación, obtenga visibilidad en vallas publicitarias de moda y retire ganancias directamente a su cuenta bancaria.\n\n4. ACCESIBILIDAD MUNDIAL\nCodex está traducido a 60 idiomas globales con traducción instantánea y diseño web responsivo, lo que empodera a narradores y lectores en todos los continentes.\n\nMisión: empoderar a cada voz para que cuente su historia y brindar a los lectores mundos inmersivos ilimitados.';

  @override
  String get communityRulesTitle =>
      'Pautas de la comunidad y reglas de contenido';

  @override
  String get communityRulesContent =>
      'DIRECTRICES COMUNITARIAS Y POLÍTICAS DE CONTENIDO DEL CODEX\nÚltima actualización: 2026\n\n1. RESPETO Y SEGURIDAD\nCodex es una comunidad acogedora para la expresión creativa. Mantenemos tolerancia cero para:\n- Acoso, intimidación, amenazas o discursos de odio dirigidos a raza, etnia, religión, discapacidad, género u orientación sexual.\n- Hacer doxxing, compartir datos personales privados o hacerse pasar por otras personas o creadores.\n\n2. PROPIEDAD INTELECTUAL Y OBRA ORIGINAL\n- Conservas el 100% de tus derechos de propiedad intelectual sobre las historias originales publicadas en Codex.\n- Está estrictamente prohibido plagiar, copiar, traducir sin permiso explícito o cargar obras protegidas por derechos de autor.\n- La infracción repetida de derechos de autor da como resultado la suspensión permanente de la cuenta y la eliminación del contenido.\n\n3. CONTENIDO MADURO Y SENSIBLE\n- Las historias que contengan temas para adultos (violencia, romance explícito, thrillers psicológicos) deben etiquetarse correctamente con la etiqueta 18+ Mature al momento de su publicación.\n- El contenido explícito sin etiquetar o el contenido que implique daño a menores se eliminará de forma permanente e inmediata.\n\n4. USO JUSTO Y CONDUCTA COMUNITARIA\n- No envíe spam a secciones de comentarios, foros de discusión o listas de lectura con enlaces promocionales o contenido irrelevante.\n- Está estrictamente prohibida la manipulación de métricas de lectura, el aumento artificial de votos o el uso de bots en cuentas.';

  @override
  String get contactUsTitle => 'Centro de contacto y ayuda';

  @override
  String get contactUsContent =>
      '¿NECESITAS AYUDA O TIENE PREGUNTAS? ESTAMOS AQUÍ PARA TI\n\n1. CORREO ELECTRÓNICO DE SOPORTE OFICIAL\nPara asistencia técnica, consultas sobre cuentas, preguntas sobre pagos/monedero o comentarios generales:\n- Correo electrónico: hello@codexstories.com\n- Tiempo de respuesta típico: entre 24 y 48 horas hábiles.\n\n2. SOPORTE DE AUTOR Y VERIFICACIÓN\nSi es un escritor que solicita el estado de insignia verificada, asociación de ingresos por suscripción o consultas sobre contratos:\n- Prefijo de la línea de asunto: [Soporte del autor] o [Solicitud de verificación]\n- Enviar a: hello@codexstories.com\n\n3. AVISOS DE ELIMINACIÓN DE DERECHOS DE AUTOR Y DMCA\nSi cree que el contenido del Codex infringe sus derechos de autor, proporcione:\n- Identificación de la obra protegida por derechos de autor.\n- URL/Enlace del material infractor.\n- Comprobante de propiedad e información de contacto.\n- Enviar a: hello@codexstories.com con asunto [Aviso DMCA].\n\n4. SOCIAL Y COMUNITARIO\nSiga nuestros canales oficiales para obtener actualizaciones de la plataforma, concursos de escritura y desafíos de lectura.';

  @override
  String get legalDisclosureFullContent =>
      'INFORMACIÓN LEGAL, POLÍTICA DE MONETIZACIÓN Y DESCARGO DE RESPONSABILIDAD\nÚltima actualización: 2026\n\n1. ECONOMÍA DE MONEDAS DIGITALES\n- Las monedas compradas en Codex son bienes virtuales dentro de la aplicación que se utilizan exclusivamente para desbloquear capítulos premium, dar sugerencias a los autores y acceder a contenido exclusivo.\n- Las monedas virtuales no tienen equivalente en efectivo y no se pueden reembolsar ni transferir fuera de la plataforma.\n\n2. GANANCIAS Y RETIROS DEL ESCRITOR\n- Los escritores verificados que ganan monedas a través de capítulos bloqueados, pases de suscriptor y propinas pueden solicitar pagos fiduciarios a través de Writer Wallet.\n- Las solicitudes de pago están sujetas a umbrales mínimos de retiro, verificación de procesamiento estándar y regulaciones fiscales regionales.\n\n3. TARIFA DE PLATAFORMA Y COSTOS OPERATIVOS\n- Codex retiene una tarifa de plataforma estándar para cubrir la infraestructura del servidor, el almacenamiento de datos en la nube, las comisiones del procesador de pagos y el mantenimiento continuo de las funciones.\n\n4. RENUNCIA DE RESPONSABILIDAD\n- Todas las historias, comentarios y debates generados por los usuarios representan únicamente las opiniones de sus respectivos autores.\n- Codex no garantiza que el servicio será ininterrumpido o estará libre de errores, pero se esfuerza por lograr la máxima confiabilidad e integridad de los datos.';

  @override
  String get webGuestBannerText =>
      'Inicie sesión para leer historias y capítulos sobre el Codex.';

  @override
  String get storyPricingSettings => 'Configuración de precios de historias';

  @override
  String get manageStory => 'Administrar';

  @override
  String get notificationsSeoDesc =>
      'Centro de notificaciones y comentarios del Codex.';

  @override
  String get notificationsSubtitle =>
      'Actividad en sus historias, interacciones de lectura y anuncios de la comunidad.';

  @override
  String get markAllReadSuccess =>
      'Todas las notificaciones marcadas como leídas.';

  @override
  String get supportAndFeedback => 'Soporte y comentarios';

  @override
  String get noNotificationsYet => 'Aún no hay notificaciones.';

  @override
  String get contactCodexTeam => 'Póngase en contacto con el equipo del Códice';

  @override
  String get contactCodexTeamDesc =>
      'Comparta sus comentarios, ideas sobre funciones o problemas técnicos con nosotros.';

  @override
  String get feedbackSentSuccess =>
      'Tus comentarios se han enviado correctamente. ¡Gracias!';

  @override
  String get loginToViewNotifications =>
      'Inicia sesión para ver tus notificaciones';

  @override
  String get leaderboardSeoDesc =>
      'Tabla de clasificación del Codex: escritores mejor clasificados, trabajos de tendencia y lectores más activos.';

  @override
  String get leaderboardSubtitle =>
      'Los escritores más destacados, las obras más populares y los lectores más activos del Codex';

  @override
  String get metricReads => 'Lee';

  @override
  String get liste => 'Lista';

  @override
  String get alinti => 'Cotización';

  @override
  String get kategorilerVeKanallar => 'Categorías y canales';

  @override
  String get tartismaBaslatAciklama =>
      'Comparta sus pensamientos con la comunidad, haga preguntas o discuta teorías.';

  @override
  String get reklamKoduHtmlScript =>
      'Código de anuncio (HTML/Script/Google AdSense)';

  @override
  String get yayinlaKisaYol => 'publicar rápidamente';

  @override
  String get gundemdekiKonular => 'Temas de actualidad';

  @override
  String get ilkTartismayiSenBaslat =>
      'Aún no se han abierto temas aquí. ¡Sé el primero en iniciar una discusión!';

  @override
  String get etiketEkleHint =>
      'Agregue etiquetas (por ejemplo, #fantasía, #personajes)...';

  @override
  String get tartismaIcerigi => 'Contenido de la discusión';

  @override
  String get hikayeBagla => 'Adjuntar historia';

  @override
  String get reklamKoduHint =>
      'Pegue su código <script>...</script> o <ins class=\'adsbygoogle\'>...</ins> aquí';

  @override
  String get inceleDetay => 'Explorar';

  @override
  String get sohbetlerdeAra => 'Buscar en chats...';

  @override
  String get bannerBaslik => 'Título del banner';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Permite la colocación de anuncios nativos y script en todo el sitio web.';

  @override
  String get saatOnce => 'hace horas';

  @override
  String get lutfenBirBaslikGirin => 'Por favor introduce un título';

  @override
  String get sponsorlu => 'Patrocinado';

  @override
  String get sponsorluIcerik => 'Contenido patrocinado';

  @override
  String get gorsel => 'Imagen';

  @override
  String get kanallardaAra => 'Buscar en canales...';

  @override
  String get sen => 'tu';

  @override
  String get tartismaBasariylaOlusturuldu =>
      '¡Discusión publicada exitosamente!';

  @override
  String get oku => 'leer';

  @override
  String get tartismaIcerikHint =>
      '¿Cuáles son tus pensamientos? Escribe aquí los detalles...';

  @override
  String get hikayeSec => 'Seleccione una historia';

  @override
  String get tartismaBasligiHint =>
      'Escribe un título convincente que resuma el tema principal...';

  @override
  String get sponsorluIcerikAciklama =>
      'Recomendaciones seleccionadas y anuncios de editores para nuestra comunidad.';

  @override
  String get baglantiPanoyaKopyalandi => '¡Enlace copiado al portapapeles!';

  @override
  String get haftaninYazarlari => 'Escritores de la semana';

  @override
  String get egik => 'cursiva';

  @override
  String get birHataOlustu => 'Se produjo un error';

  @override
  String get teoriVeInceleme => 'Teoría y revisión';

  @override
  String get yenile => 'Actualizar';

  @override
  String get gorselEkle => 'Agregar imagen';

  @override
  String get ayarlarBasariylaKaydedildi =>
      '¡La configuración se guardó correctamente!';

  @override
  String get lutfenBirIcerikGirin =>
      'Por favor ingrese el contenido de la discusión';

  @override
  String get yazarlarYukleniyor => 'Cargando escritores...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Configuración personalizada del banner de promoción/patrocinador';

  @override
  String get sonucBulunamadi => 'No se encontraron resultados';

  @override
  String get ornekBannerAciklama =>
      'Por ejemplo: ¡Descubre nuestra nueva serie de fantasía ahora!';

  @override
  String get yeniBirTartismaBaslat => 'Iniciar una nueva discusión';

  @override
  String get iptal => 'Cancelar';

  @override
  String get dakikaOnce => 'hace minutos';

  @override
  String get mesajlar => 'Mensajes';

  @override
  String get toplulukKurallariKisa =>
      'Utilice un lenguaje respetuoso, advierta sobre spoilers y respete los derechos de autor.';

  @override
  String get ornekBannerBaslik => 'por ejemplo: Libro destacado de la semana';

  @override
  String get birKanalSecin => 'Seleccione un canal';

  @override
  String get reklamAyarlariniKaydet => 'Guardar configuración de anuncios';

  @override
  String get bannerHedefBaglanti => 'Enlace de destino del banner (URL)';

  @override
  String get kanallar => 'Canales';

  @override
  String get reklamlariEtkinlestir => 'Habilitar anuncios';

  @override
  String get tartismaBasligi => 'Título de la discusión';

  @override
  String get kalin => 'Negrita';

  @override
  String get hikayeAraHint => 'Buscar título o autor de la historia...';

  @override
  String get bagliHikaye => 'Historia adjunta';

  @override
  String get yeniBirSohbetBaslatin =>
      'Busque o use el botón de mensaje nuevo para comenzar a chatear con un lector o escritor.';

  @override
  String get tartismayiYayinla => 'Publicar discusión';

  @override
  String get profil => 'Perfil';

  @override
  String get yazarlikTavsiyesi => 'Consejos de escritura';

  @override
  String get kod => 'Código';

  @override
  String get reklamYonetimi => 'Gestión de anuncios';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Comparta sus pensamientos, teorías o preguntas con la comunidad...';

  @override
  String get reklamYonetimiAciklama =>
      'Configure espacios publicitarios y patrocinadores en todo el sitio web.';

  @override
  String get toplulukKurallari => 'Pautas de la comunidad';

  @override
  String get hikayeHakkinda => 'Acerca de la historia';

  @override
  String get bannerAciklama => 'Descripción del banner';

  @override
  String get bannerGorselUrl => 'URL de la imagen del banner';

  @override
  String get direktMesajlar => 'Mensajes directos';

  @override
  String get kesfet => 'Explorar';

  @override
  String get birSohbetSecin => 'Seleccione un chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Literatura en 60 idiomas';

  @override
  String get pulseAudioStoriesAndNarration =>
      'Historias de audio y narraciones';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interactivo y multiautor';

  @override
  String get pulseWriterAndReaderClubs => 'Clubes de escritores y lectores';

  @override
  String get appleSignInAdminTitle => 'Iniciar sesión con Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Mostrar u ocultar la opción de Iniciar sesión con Apple para usuarios web y móviles.';

  @override
  String get secureAuthNote =>
      'Inicio de sesión seguro y cifrado • Su privacidad está protegida';

  @override
  String get kitapKulubu => 'Club de lectura';

  @override
  String get yazarlikTavsiyeleri => 'Consejos de escritura';

  @override
  String get karakterAnalizi => 'Análisis de personajes';

  @override
  String get evrenTasarimi => 'Creación de mundos';

  @override
  String get sesliHikayeler => 'Historias de audio';

  @override
  String get codexUyesi => 'Miembro de Codex';

  @override
  String get tartisma => 'Discusión';

  @override
  String get tumAkis => 'Todo el feed';

  @override
  String get populerVeTrend => 'Popular y tendencias';

  @override
  String get benimBasliklarim => 'Mis temas';

  @override
  String get okur => 'Lector';

  @override
  String get anladim => 'ENTENDIDO';

  @override
  String get baglantiyiKopyala => 'Copiar enlace';

  @override
  String get tartisBaglantiKopyalandi =>
      '¡Enlace de discusión copiado al portapapeles!';

  @override
  String get buYorumuSilmekIstediginize =>
      '¿Estás seguro de que deseas eliminar este comentario?';

  @override
  String get yorumuSil => 'Eliminar comentario';

  @override
  String get userProfileNotFoundDesc =>
      'El perfil de usuario que buscas no existe o ha sido eliminado.';

  @override
  String get accountDeleted => 'Cuenta eliminada';

  @override
  String get accountDeletedDesc =>
      'Este usuario ha eliminado su cuenta o la cuenta ya no está activa.';

  @override
  String get yazaraAboneOl => 'Suscribirse al autor';

  @override
  String get jetonPaketleri => 'Paquetes de monedas';

  @override
  String get codyBaglantisiKopyalandi =>
      '¡Enlace de Cody\'s copiado al portapapeles!';

  @override
  String get seckinIcerik => 'Contenido prémium';

  @override
  String get yazarProfilineGit => 'IR AL PERFIL';

  @override
  String get kayitliKitaplar => 'Historias guardadas';

  @override
  String get kutuphanemdeAraHint => 'Buscar en biblioteca (título, autor)...';

  @override
  String get sonEklenenler => 'Añadidos recientemente';

  @override
  String get sonOkunanlar => 'Leídos recientemente';

  @override
  String get dilVeBolge => 'Idioma y región';

  @override
  String get gorselIipucu => 'Consejo de imagen';

  @override
  String get galeriyiAc => 'Abrir galería';

  @override
  String get versiyon => 'Versión';

  @override
  String get bugunKatildin => 'Te uniste hoy';

  @override
  String get bugunKatildi => 'Se unió hoy';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Aún no estás suscrito a ningún autor.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Puedes suscribirte a tus autores favoritos para apoyarlos.';

  @override
  String get toplamAbonelik => 'Suscripciones totales';

  @override
  String get sizeOzelAvantajlar => 'Tus beneficios exclusivos:';

  @override
  String get bolumOkundu => 'cap. leídos';

  @override
  String get kararSorusu => 'Pregunta de decisión';

  @override
  String get kararSorusuOrnek => 'ej. ¿Debería Sarah abrir la puerta?';

  @override
  String get henuzAbonenizBulunmuyor => 'Aún no tienes suscriptores.';

  @override
  String get satinAlAction => 'COMPRAR';

  @override
  String get tumunuSatinAl => 'Comprar todos los capítulos';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'Desbloquea todos los capítulos a la vez';

  @override
  String get tumBolumlerAcildi => '¡Todos los capítulos desbloqueados! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => '¡Precios actualizados con éxito! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Establecer precios de capítulos y desbloqueo masivo';

  @override
  String get yetersizBakiyeHata => 'Saldo insuficiente o se produjo un error.';

  @override
  String get readAction => 'Leer';

  @override
  String get inceleAction => 'Ver';

  @override
  String get yeniListeOlustur => 'Crear nueva lista';

  @override
  String get koleksiyonOlusturuldu => '¡Colección creada!';

  @override
  String get listeyiSil => 'Eliminar lista';

  @override
  String get listeSilindi => 'Lista eliminada.';

  @override
  String get inLibrary => 'En la biblioteca';

  @override
  String get addToLibrary => 'Añadir a la biblioteca';

  @override
  String get harikaExclamation => '¡Genial!';

  @override
  String get abonelereSunulanAvantajlar => 'Beneficios para suscriptores:';

  @override
  String get toplamAbone => 'Suscriptores totales';

  @override
  String get communityNewsHeadline => 'Pulso comunitario';

  @override
  String get communityLiveBadge => 'EN VIVO';

  @override
  String communityUserJoined(String name) {
    return '¡$name se unió a Codex! ¡Bienvenido/a! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name publicó su primer libro: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name compartió una nueva historia: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '¡«$title» es tendencia ahora! 🔥';
  }

  @override
  String get communityJustNow => 'Hace un momento';

  @override
  String get communityViewAction => 'Ver';

  @override
  String get differentExperiences => 'Experiencias Únicas';

  @override
  String get interactiveStoriesTitle => 'Historias Interactivas';

  @override
  String get interactiveStoriesSubtitle => 'Define el final con tus decisiones';

  @override
  String get interactiveStoriesBadge => 'Tu Elección';

  @override
  String get duetStoriesTitle => 'Historias a Dúo';

  @override
  String get duetStoriesSubtitle => 'Dos autores, una leyenda';

  @override
  String get duetStoriesBadge => 'Coautoría';

  @override
  String dailyReadingStreak(int count) {
    return 'Racha de lectura de $count días';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return 'Leídos $current/$target min hoy • ¡Vas genial!';
  }

  @override
  String get dailyQuoteTitle => 'FRASE DEL DÍA';

  @override
  String get quoteSampleText =>
      '“Las palabras son como estrellas en el cielo; solas brillan, pero juntas crean un universo.”';

  @override
  String get quoteAuthor => 'Club Literario Codex';

  @override
  String get quoteStory => 'El Susurro de las Estrellas';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'Echa un vistazo al perfil de $name (@$username) en Codex:\n$url';
  }

  @override
  String get channelTitle => 'Canal';

  @override
  String monthlySupportCoins(int price) {
    return 'Apoyo mensual: $price monedas Codex';
  }

  @override
  String get confirmUpper => 'CONFIRMAR';

  @override
  String get newReadingListTitle => 'Nueva lista de lectura';

  @override
  String get enterListNameHint => 'Ingresa el nombre de la lista...';

  @override
  String get addFirstBoardPhoto => 'Añade tu primera foto al tablero';

  @override
  String get codysTeasersTitle => 'TEASERS DE CODYS';

  @override
  String get followingStatus => 'Siguiendo';

  @override
  String get followAction => 'Seguir';

  @override
  String get ratingUpper => 'PUNTUACIÓN';

  @override
  String get savedUpper => 'GUARDADO';

  @override
  String get authorsNoteUpper => 'NOTA DEL AUTOR';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get readMore => 'Leer más';

  @override
  String charactersCountNoun(int count) {
    return '$count personajes';
  }

  @override
  String get vibeDarkAtmosphere => 'Atmósfera Oscura';

  @override
  String get vibeTimeTravel => 'Viaje en el Tiempo';

  @override
  String get vibeEmotionalDepth => 'Profundidad Emocional';

  @override
  String get vibeMysteryIntrigue => 'Misterio e Intriga';

  @override
  String get vibeFastPaced => 'Ritmo Rápido';

  @override
  String get vibeEpicMagic => 'Magia Épica';

  @override
  String get vibeImmersiveStory => 'Historia Inmersiva';

  @override
  String get vibeUniqueWorld => 'Mundo Único';

  @override
  String get storyVibesUpper => 'VIBRA DE LA HISTORIA';

  @override
  String get characterThoughtsUpper => 'PENSAMIENTOS DEL PERSONAJE';

  @override
  String get tableOfContentsUpper => 'ÍNDICE';

  @override
  String get searchChaptersTooltip => 'Buscar capítulos';

  @override
  String get sortNewestFirst => 'Más recientes primero';

  @override
  String get sortOldestFirst => 'Más antiguos primero';

  @override
  String get searchChapterHint => 'Buscar nombre o número de capítulo...';

  @override
  String get noMatchingChapters => 'No se encontraron capítulos coincidentes';

  @override
  String get audioUpper => 'AUDIO';

  @override
  String get nextUpper => 'SIGUIENTE';

  @override
  String readingTimeRemaining(int minutes) {
    return 'Quedan $minutes min de lectura';
  }

  @override
  String get bookCompletedMessage => '¡Libro completado! 🎉';

  @override
  String get readingProgressUpper => 'PROGRESO DE LECTURA';

  @override
  String reviewsCount(int count) {
    return '$count reseñas';
  }

  @override
  String get rateAndReview => 'Calificar y Reseñar';

  @override
  String get rateAndReviewUpper => 'VALORAR';

  @override
  String get rateAndReviewDesc =>
      'Comparte tus pensamientos sobre la historia con los lectores.';

  @override
  String get writeReviewHint => 'Escribe tu reseña aquí...';

  @override
  String get reviewSharedSuccess => '¡Reseña compartida con éxito!';

  @override
  String get submitReviewUpper => 'ENVIAR RESEÑA';

  @override
  String get reReadUpper => 'RELEER';

  @override
  String continueFromChapter(int chapter, int pct) {
    return 'CONTINUAR CAP. $chapter ($pct%)';
  }

  @override
  String get readersAlsoRead => 'Los lectores también leyeron';

  @override
  String angelInvestorSuccess(String title) {
    return '¡Felicidades! ¡Te has convertido en el Inversor Ángel oficial de $title!';
  }

  @override
  String get angelInvestorFailed =>
      'No se pudo completar el patrocinio. Es posible que el saldo sea insuficiente.';

  @override
  String get tierGold => 'Oro';

  @override
  String get perkPatronWall =>
      'Nombre permanente en el \'Muro de Patrocinadores\' de la historia';

  @override
  String get perkSecretEpilogue =>
      'Acceso al \'Epílogo Secreto / Detrás de Escenas\' exclusivo del autor';

  @override
  String get perkPatronBadge =>
      'Insignia exclusiva de Patrocinador que brilla en comentarios y perfil';

  @override
  String becomePatronWithCoins(int coins) {
    return 'Hazte Patrocinador con $coins monedas Codex';
  }

  @override
  String get exploreSubtitle => 'Descubre historias, universos y autores';

  @override
  String get popularGenres => 'Géneros Populares';

  @override
  String get genresCountSuffix => 'Géneros';

  @override
  String get curatedBadge => 'Curada';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TENDENCIA';

  @override
  String get storyCountUnit => 'obras';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Nuevos Lanzamientos';

  @override
  String get popularAuthors => 'Autores Populares';

  @override
  String get anonymousUser => 'Anónimo';

  @override
  String get newBadge => 'NUEVO';

  @override
  String get chapterDecisionPoll => 'ENCUESTA DE DECISIÓN DE FINAL DE CAPÍTULO';

  @override
  String get pollClosed => 'Finalizada';

  @override
  String pollSubtitleDesc(int count) {
    return 'El autor puede dar forma al siguiente capítulo según la opción más votada • $count votos';
  }

  @override
  String pollVoteCount(int count) {
    return '$count votos';
  }

  @override
  String get endOfChapterPollTitle =>
      'Encuesta de decisión de final de capítulo';

  @override
  String get addEndOfChapterPoll => 'Añadir encuesta de final de capítulo';

  @override
  String get endOfChapterPollDesc =>
      'Los lectores pueden votar sobre las decisiones de la historia al final del capítulo.';

  @override
  String get updateChapterAndPollDesc =>
      'Actualizar cambios y ajustes de la encuesta.';

  @override
  String get pollBadge => 'Encuesta';

  @override
  String get versionHistory => 'Historial de versiones';

  @override
  String get versionPreview => 'Vista previa de versión';

  @override
  String get restoreThisVersion => 'Restaurar esta versión';

  @override
  String get restoreVersionDialogTitle => '¿Restaurar esta versión?';

  @override
  String get restoreVersionDialogDesc =>
      'The editor text will be replaced with this version. It is not published; save when you are ready. The change is kept as a new version so it can be undone.';

  @override
  String get versionSourceInitial => 'Original';

  @override
  String get versionSourceRestore => 'Restaurado';

  @override
  String get versionSourceSave => 'Guardado';

  @override
  String get versionLatest => 'Más reciente';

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
  String get wordsUnit => 'palabras';

  @override
  String get vsCurrentText => 'vs. current text';

  @override
  String differingParagraphs(int count) {
    return '$count differing paragraphs';
  }

  @override
  String get whatHappenedPreviously => '¿Qué pasó en capítulos anteriores?';

  @override
  String get onDeviceAiSummary => '🤖 Resumen IA en dispositivo';

  @override
  String get smartRecapReminder => '📖 Recordatorio de resumen';

  @override
  String get recapUnderstood => 'Entendido, lo recuerdo';

  @override
  String get summarizingChapter => 'Resumiendo capítulo...';

  @override
  String get localAiAnalyzing => 'On-device AI model is analyzing...';

  @override
  String get chapterSummaryAiTitle => 'Resumen del capítulo (Codex AI)';

  @override
  String get chapterSummaryTitle => 'Resumen del capítulo';

  @override
  String get copySummary => 'Copiar resumen';

  @override
  String get summaryCopied => '¡Resumen copiado al portapapeles!';

  @override
  String get summarizeAction => 'Resumir';

  @override
  String get summaryFailed => 'Could not generate summary.';
}
