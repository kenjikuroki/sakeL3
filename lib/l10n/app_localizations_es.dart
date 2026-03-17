// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Examen Sake N3';

  @override
  String get homeTitle => 'Examen Sake N3: Certificación Pro';

  @override
  String get homeSubtitle =>
      'Domina el arte del sake. Certificación Profesional.';

  @override
  String get part1Title => 'Ingredientes y Materias Primas';

  @override
  String get part2Title => 'Fermentación y Microbiología';

  @override
  String get part3Title => 'Proceso de Producción y Maduración';

  @override
  String get part4Title => 'Regulaciones, Servicio y Maridaje';

  @override
  String get part5Title => 'Ciencia Avanzada e Historia';

  @override
  String get reviewWeakness => 'Repasar Debilidades';

  @override
  String get correct => '¡Correcto!';

  @override
  String get incorrect => 'Incorrecto...';

  @override
  String get questionLabel => 'Pregunta';

  @override
  String get resultTitle => 'Resultado';

  @override
  String get backToHome => 'Volver al Inicio';

  @override
  String get loading => 'Cargando...';

  @override
  String get noData => 'No hay datos disponibles';

  @override
  String get perfectMessage => '¡PERFECTO! 🎉';

  @override
  String get passMessage => '¡Buen trabajo! ¡Aprobado!';

  @override
  String get failMessage => 'Casi. Repasemos un poco más.';

  @override
  String get imageQuestion => 'Pregunta con Imagen';

  @override
  String get reviewMistakes => 'Revisar Errores';

  @override
  String get retry => 'Reintentar';

  @override
  String get scoreLabel => 'Puntuación';

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get restorePurchases => 'Restaurar Compras';

  @override
  String get privacyPolicy => 'Política de Privacidad';

  @override
  String get contactUs => 'Contáctanos';

  @override
  String get appVersion => 'Versión';

  @override
  String get premiumUnlock => 'Eliminar anuncios';

  @override
  String get premiumDesc => 'Elimina toda la publicidad de la aplicación';

  @override
  String get purchaseSuccess => '¡Compra exitosa!';

  @override
  String get restoreSuccess => '¡Compras restauradas!';

  @override
  String get restoreFail => 'Nada que restaurar.';

  @override
  String get locked => 'Bloqueado';

  @override
  String get buy => 'Comprar';

  @override
  String get otherApps => 'Otras aplicaciones';

  @override
  String get sisterAppPromoTitle => 'Recomendado';

  @override
  String get sisterAppPromoDesc =>
      '¡Domina el nivel 1 de Sake con nuestra aplicación dedicada de estudio y cuestionarios!';

  @override
  String get gotoStore => 'Ir a la tienda';

  @override
  String get cancel => 'Cancelar';

  @override
  String get shuffle => 'Aleatorio';

  @override
  String get sequential => 'Secuencial';

  @override
  String get premiumUpgrade => 'Mejora Premium';

  @override
  String get benefit1Title => 'Desbloquear modo \'Secuencial\'';

  @override
  String get benefit1Desc =>
      'Resuelve todas las preguntas en orden desde la primera.';

  @override
  String get benefit2Title => 'Eliminar todos los anuncios';

  @override
  String get benefit2Desc =>
      'Oculta completamente todos los banners y anuncios de video.';

  @override
  String get benefit3Title => 'Revisión por categoría';

  @override
  String get benefit3Desc => 'Revisa eficientemente filtrando por parte.';

  @override
  String get upgradeNow => 'Actualizar ahora';

  @override
  String get selectCategory => 'Seleccionar categoría';

  @override
  String questionsLabelPlural(int count) {
    return '$count preguntas';
  }

  @override
  String get allCategories => 'Todas las categorías';
}
