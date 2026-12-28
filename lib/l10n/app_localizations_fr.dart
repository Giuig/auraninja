// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get sounds => 'Sons';

  @override
  String get mixes => 'Mix';

  @override
  String get noMixes => 'Aucun mix enregistré';

  @override
  String get noMixesHint =>
      'Jouez des sons, puis touchez \'Enregistrer le Mix\' dans le lecteur';

  @override
  String get saveMix => 'Enregistrer le Mix';

  @override
  String get mixSaved => 'Mix enregistré';

  @override
  String get activeSounds => 'Sons Actifs';

  @override
  String get weather => 'Météo';

  @override
  String get nature => 'Nature';

  @override
  String get rain => 'Pluie';

  @override
  String get wind => 'Vent';

  @override
  String get waves => 'Vagues';

  @override
  String get fire => 'Feu';

  @override
  String get binaural => 'Binaural';

  @override
  String get creativeFlow => 'Flux Créatif';

  @override
  String get deepCalm => 'Calme Profond';

  @override
  String get deepSleep => 'Sommeil Profond';

  @override
  String get laserFocus => 'Concentration';

  @override
  String get theDeepestSleep => 'Sommeil le Plus Profond';

  @override
  String get zenCalm => 'Calme Zen';

  @override
  String get credits => 'Crédits';

  @override
  String get birds => 'Oiseaux';

  @override
  String get cat => 'Chat';

  @override
  String get thunder => 'Tonnerre';

  @override
  String get cancelSleepTimer => 'Annuler la minuterie de veille';

  @override
  String get resumeAll => 'Reprendre tout';

  @override
  String get pauseAll => 'Tout mettre en pause';

  @override
  String get stopAll => 'Tout arrêter';

  @override
  String sleepInMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Veille dans $minutes minutes',
      one: 'Veille dans $minutes minute',
    );
    return '$_temp0';
  }

  @override
  String sleepRemainingTime(int minutes, String seconds) {
    return 'Veille dans $minutes:$seconds';
  }

  @override
  String get setSleepTimer => 'Régler la minuterie de veille';

  @override
  String get visualizer => 'Visualiseur';

  @override
  String get internetRadio => 'Radio Internet';

  @override
  String get copyToClipboard => 'Copier dans le presse-papiers';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers !';

  @override
  String get noise => 'Bruit';

  @override
  String get brown => 'Marron';

  @override
  String get green => 'Vert';

  @override
  String get pink => 'Rose';

  @override
  String get white => 'Blanc';

  @override
  String get vizLiquidRibbons => 'Rubans Liquides';

  @override
  String get vizBreathingOrb => 'Orbe Respirant';

  @override
  String get vizRadialRings => 'Anneaux Radiaux';

  @override
  String get vizParticleDrift => 'Dérive de Particules';

  @override
  String get vizRotatingMandala => 'Mandala Rotatif';

  @override
  String get vizConstellation => 'Constellation';

  @override
  String get vizMorphingPolygon => 'Polygone Morphant';

  @override
  String get vizAurora => 'Aurore';

  @override
  String get vizInkDiffusion => 'Diffusion d\'Encre';

  @override
  String get vizFireflySwarm => 'Essaim de Lucioles';

  @override
  String get playingSounds => 'Lecture de sons';

  @override
  String get paused => 'En pause';

  @override
  String get searchStationsHint => 'Rechercher des stations par nom…';

  @override
  String get noStationsFound => 'Aucune station trouvée';

  @override
  String get addRadioStation => 'Ajouter une station de radio';

  @override
  String get search => 'Rechercher';

  @override
  String get url => 'URL';

  @override
  String get streamUrl => 'URL du flux';

  @override
  String get streamUrlHint => 'https://…';

  @override
  String get stationNameOptional => 'Nom de la station (optionnel)';

  @override
  String get addStation => 'Ajouter la station';

  @override
  String get favorites => 'Favoris';

  @override
  String get river => 'Rivière';

  @override
  String get waterfall => 'Cascade';

  @override
  String get walkInSnow => 'Marcher dans la neige';

  @override
  String get walkOnLeaves => 'Marcher sur les feuilles';

  @override
  String get walkOnGravel => 'Marcher sur le gravier';

  @override
  String get droplets => 'Gouttes';

  @override
  String get jungle => 'Jungle';

  @override
  String get howlingWind => 'Vent hurlant';

  @override
  String get windInTrees => 'Vent dans les arbres';

  @override
  String get things => 'Choses';

  @override
  String get keyboard => 'Clavier';

  @override
  String get typewriter => 'Machine à écrire';

  @override
  String get clock => 'Horloge';

  @override
  String get windChimes => 'Carillons éoliens';

  @override
  String get singingBowl => 'Bol chantant';

  @override
  String get ceilingFan => 'Ventilateur de plafond';

  @override
  String get boilingWater => 'Eau bouillante';

  @override
  String get bubbles => 'Bulles';

  @override
  String get rain2 => 'Pluie';

  @override
  String get lightRain => 'Pluie légère';

  @override
  String get heavyRain => 'Pluie forte';

  @override
  String get rainOnWindow => 'Pluie sur fenêtre';

  @override
  String get rainOnCarRoof => 'Pluie sur toit de voiture';

  @override
  String get rainOnUmbrella => 'Pluie sur parapluie';

  @override
  String get otherSounds => 'Autres sons';

  @override
  String get additionalSoundsSourcedFrom => 'Sons supplémentaires de';

  @override
  String get crickets => 'Grillons';

  @override
  String get frog => 'Grenouille';

  @override
  String get owl => 'Hibou';

  @override
  String get whale => 'Baleine';

  @override
  String get objects => 'Objets';

  @override
  String get places => 'Lieux';

  @override
  String get cafe => 'Café';

  @override
  String get library2 => 'Bibliothèque';

  @override
  String get office => 'Bureau';

  @override
  String get train => 'Train';

  @override
  String get airplane => 'Avion';

  @override
  String get underwater => 'Sous l\'eau';

  @override
  String get searchSounds => 'Rechercher des sons...';

  @override
  String get nameMix => 'Nommer le mix';

  @override
  String get editMix => 'Modifier le mix';

  @override
  String mixSoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sons',
      one: '1 son',
    );
    return '$_temp0';
  }

  @override
  String get mixNameLabel => 'Nom du mix';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get renameMix => 'Renommer le mix';

  @override
  String get deleteMixTitle => 'Supprimer le mix ?';

  @override
  String get deleteMixContent => 'Ce mix sera définitivement supprimé.';

  @override
  String get duplicateMixName => 'Nom déjà utilisé';

  @override
  String get updateMixSounds => 'Mettre à jour les sons';

  @override
  String get mixUpdated => 'Mix mis à jour';

  @override
  String mixSoundsUnavailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sons de ce mix n\'ont pas pu être chargés',
      one: '1 son de ce mix n\'a pas pu être chargé',
    );
    return '$_temp0';
  }

  @override
  String get shareMix => 'Partager';

  @override
  String get stopMix => 'Arrêter';

  @override
  String get importMix => 'Importer un mix';

  @override
  String get importMixPrompt => 'Collez le code du mix reçu';

  @override
  String get importAction => 'Importer';

  @override
  String get invalidMixCode => 'Ce n\'est pas un code de mix valide';

  @override
  String get newMix => 'Nouveau mix';

  @override
  String get copyFailed => 'Impossible de copier dans le presse-papiers';

  @override
  String get copyManually =>
      'La copie automatique a échoué. Sélectionnez le texte ci-dessous et copiez-le manuellement.';

  @override
  String get close => 'Fermer';

  @override
  String get shareMixPrompt =>
      'Copiez ce code et envoyez-le à qui vous voulez.';

  @override
  String get nowPlaying => 'En cours de lecture';

  @override
  String mixImported(String name) {
    return '\"$name\" importé';
  }

  @override
  String get stationAddedTooltip => 'Ajoutée';

  @override
  String stationAdded(String name) {
    return '\"$name\" ajoutée';
  }

  @override
  String get done => 'Terminé';

  @override
  String get reorder => 'Réorganiser';

  @override
  String get dragToReorder => 'Faire glisser pour réorganiser';

  @override
  String reorderSection(String section) {
    return 'Réorganiser $section';
  }

  @override
  String get addToFavorites => 'Ajouter aux favoris';

  @override
  String get removeFromFavorites => 'Retirer des favoris';

  @override
  String get removeStation => 'Supprimer la station';

  @override
  String get resetVolume => 'Réinitialiser le volume';

  @override
  String get clearSearch => 'Effacer la recherche';
}
