// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get sounds => 'Sonidos';

  @override
  String get mixes => 'Mezclas';

  @override
  String get noMixes => 'Sin mezclas guardadas';

  @override
  String get noMixesHint =>
      'Reproduce sonidos y toca \'Guardar Mezcla\' en el reproductor';

  @override
  String get saveMix => 'Guardar Mezcla';

  @override
  String get mixSaved => 'Mezcla guardada';

  @override
  String get activeSounds => 'Sonidos Activos';

  @override
  String get weather => 'Clima';

  @override
  String get nature => 'Naturaleza';

  @override
  String get rain => 'Lluvia';

  @override
  String get wind => 'Viento';

  @override
  String get waves => 'Olas';

  @override
  String get fire => 'Fuego';

  @override
  String get binaural => 'Binaural';

  @override
  String get creativeFlow => 'Flujo Creativo';

  @override
  String get deepCalm => 'Calma Profunda';

  @override
  String get deepSleep => 'Sueño Profundo';

  @override
  String get laserFocus => 'Concentración';

  @override
  String get theDeepestSleep => 'El Sueño Más Profundo';

  @override
  String get zenCalm => 'Calma Zen';

  @override
  String get credits => 'Créditos';

  @override
  String get birds => 'Aves';

  @override
  String get cat => 'Gato';

  @override
  String get thunder => 'Trueno';

  @override
  String get cancelSleepTimer => 'Cancelar temporizador de apagado';

  @override
  String get resumeAll => 'Reanudar todo';

  @override
  String get pauseAll => 'Pausar todo';

  @override
  String get stopAll => 'Detener todo';

  @override
  String sleepInMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Dormir en $minutes minutos',
      one: 'Dormir en $minutes minuto',
    );
    return '$_temp0';
  }

  @override
  String sleepRemainingTime(int minutes, String seconds) {
    return 'Dormir en $minutes:$seconds';
  }

  @override
  String get setSleepTimer => 'Establecer temporizador de apagado';

  @override
  String get visualizer => 'Visualizador';

  @override
  String get internetRadio => 'Radio por Internet';

  @override
  String get copyToClipboard => 'Copiar al portapapeles';

  @override
  String get copiedToClipboard => '¡Copiado al portapapeles!';

  @override
  String get noise => 'Ruido';

  @override
  String get brown => 'Marrón';

  @override
  String get green => 'Verde';

  @override
  String get pink => 'Rosa';

  @override
  String get white => 'Blanco';

  @override
  String get vizLiquidRibbons => 'Cintas Líquidas';

  @override
  String get vizBreathingOrb => 'Orbe Respirante';

  @override
  String get vizRadialRings => 'Anillos Radiales';

  @override
  String get vizParticleDrift => 'Deriva de Partículas';

  @override
  String get vizRotatingMandala => 'Mandala Giratorio';

  @override
  String get vizConstellation => 'Constelación';

  @override
  String get vizMorphingPolygon => 'Polígono Morfante';

  @override
  String get vizAurora => 'Aurora';

  @override
  String get vizInkDiffusion => 'Difusión de Tinta';

  @override
  String get vizFireflySwarm => 'Enjambre de Luciérnagas';

  @override
  String get playingSounds => 'Reproduciendo sonidos';

  @override
  String get paused => 'Pausado';

  @override
  String get searchStationsHint => 'Buscar estaciones por nombre…';

  @override
  String get noStationsFound => 'No se encontraron estaciones';

  @override
  String get addRadioStation => 'Añadir emisora de radio';

  @override
  String get search => 'Buscar';

  @override
  String get url => 'URL';

  @override
  String get streamUrl => 'URL de transmisión';

  @override
  String get streamUrlHint => 'https://…';

  @override
  String get stationNameOptional => 'Nombre de la emisora (opcional)';

  @override
  String get addStation => 'Añadir emisora';

  @override
  String get favorites => 'Favoritos';

  @override
  String get river => 'Río';

  @override
  String get waterfall => 'Cascada';

  @override
  String get walkInSnow => 'Caminar en nieve';

  @override
  String get walkOnLeaves => 'Caminar en hojas';

  @override
  String get walkOnGravel => 'Caminar sobre grava';

  @override
  String get droplets => 'Gotas';

  @override
  String get jungle => 'Selva';

  @override
  String get howlingWind => 'Viento aullante';

  @override
  String get windInTrees => 'Viento en árboles';

  @override
  String get things => 'Cosas';

  @override
  String get keyboard => 'Teclado';

  @override
  String get typewriter => 'Máquina de escribir';

  @override
  String get clock => 'Reloj';

  @override
  String get windChimes => 'Campanillas de viento';

  @override
  String get singingBowl => 'Cuenco tibetano';

  @override
  String get ceilingFan => 'Ventilador de techo';

  @override
  String get boilingWater => 'Agua hirviendo';

  @override
  String get bubbles => 'Burbujas';

  @override
  String get rain2 => 'Lluvia';

  @override
  String get lightRain => 'Lluvia ligera';

  @override
  String get heavyRain => 'Lluvia fuerte';

  @override
  String get rainOnWindow => 'Lluvia en ventana';

  @override
  String get rainOnCarRoof => 'Lluvia en techo de coche';

  @override
  String get rainOnUmbrella => 'Lluvia en paraguas';

  @override
  String get otherSounds => 'Otros sonidos';

  @override
  String get additionalSoundsSourcedFrom => 'Sonidos adicionales de';

  @override
  String get crickets => 'Grillos';

  @override
  String get frog => 'Rana';

  @override
  String get owl => 'Búho';

  @override
  String get whale => 'Ballena';

  @override
  String get objects => 'Objetos';

  @override
  String get places => 'Lugares';

  @override
  String get cafe => 'Cafetería';

  @override
  String get library2 => 'Biblioteca';

  @override
  String get office => 'Oficina';

  @override
  String get train => 'Tren';

  @override
  String get airplane => 'Avión';

  @override
  String get underwater => 'Bajo el agua';

  @override
  String get searchSounds => 'Buscar sonidos...';

  @override
  String get nameMix => 'Nombrar mezcla';

  @override
  String get editMix => 'Editar mezcla';

  @override
  String mixSoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonidos',
      one: '1 sonido',
    );
    return '$_temp0';
  }

  @override
  String get mixNameLabel => 'Nombre de la mezcla';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get renameMix => 'Renombrar mezcla';

  @override
  String get deleteMixTitle => '¿Eliminar mezcla?';

  @override
  String get deleteMixContent => 'Esta mezcla se eliminará permanentemente.';

  @override
  String get duplicateMixName => 'Nombre ya en uso';

  @override
  String get updateMixSounds => 'Actualizar sonidos';

  @override
  String get mixUpdated => 'Mezcla actualizada';

  @override
  String mixSoundsUnavailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonidos de esta mezcla no pudieron cargarse',
      one: '1 sonido de esta mezcla no pudo cargarse',
    );
    return '$_temp0';
  }

  @override
  String get shareMix => 'Compartir';

  @override
  String get stopMix => 'Detener';

  @override
  String get importMix => 'Importar mezcla';

  @override
  String get importMixPrompt => 'Pega el código de mezcla que recibiste';

  @override
  String get importAction => 'Importar';

  @override
  String get invalidMixCode => 'Ese no es un código de mezcla válido';

  @override
  String get newMix => 'Nueva mezcla';

  @override
  String get copyFailed => 'No se pudo copiar al portapapeles';

  @override
  String get copyManually =>
      'No se pudo copiar automáticamente. Selecciona el texto de abajo y cópialo a mano.';

  @override
  String get close => 'Cerrar';

  @override
  String get shareMixPrompt => 'Copia este código y envíaselo a quien quieras.';

  @override
  String get nowPlaying => 'Reproduciendo ahora';

  @override
  String mixImported(String name) {
    return 'Se importó \"$name\"';
  }

  @override
  String get stationAddedTooltip => 'Añadida';

  @override
  String stationAdded(String name) {
    return 'Se añadió \"$name\"';
  }

  @override
  String get done => 'Listo';

  @override
  String get reorder => 'Reordenar';

  @override
  String get dragToReorder => 'Arrastra para reordenar';

  @override
  String reorderSection(String section) {
    return 'Reordenar $section';
  }

  @override
  String get addToFavorites => 'Añadir a favoritos';

  @override
  String get removeFromFavorites => 'Quitar de favoritos';

  @override
  String get removeStation => 'Eliminar emisora';

  @override
  String get resetVolume => 'Restablecer volumen';

  @override
  String get clearSearch => 'Borrar búsqueda';
}
