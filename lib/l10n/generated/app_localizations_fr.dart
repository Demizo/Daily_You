// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Daily You';

  @override
  String get dailyReminderTitle => 'Notez votre journée !';

  @override
  String get dailyReminderDescription =>
      'N\'oubliez pas d\'enregistrer votre journée…';

  @override
  String get actionTakePhoto => 'Prendre une photo';

  @override
  String get actionTakeVideo => 'Faire une vidéo';

  @override
  String get actionRecordAudio => 'Enregistrement un audio';

  @override
  String get actionAddImage => 'Ajouter une image';

  @override
  String get actionAddVideo => 'Ajouter une vidéo';

  @override
  String get actionAddAudio => 'Ajouter un audio';

  @override
  String get actionToday => 'Aujourd\'hui';

  @override
  String get actionOtherDay => 'Autre jour';

  @override
  String get pageHomeTitle => 'Accueil';

  @override
  String get jumpToMonthTitle => 'Aller au mois';

  @override
  String get jumpToLogTitle => 'Aller à l’entrée';

  @override
  String get flashbacksTitle => 'Souvenirs';

  @override
  String get settingsFlashbacksExcludeBadDays => 'Exclure les mauvais jours';

  @override
  String get flaskbacksEmpty => 'Pas encore de souvenirs…';

  @override
  String get flashbackGoodDay => 'Une bonne journée';

  @override
  String get flashbackRandomDay => 'Une journée ordinaire';

  @override
  String flashbackWeek(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines',
      one: '$count semaine',
    );
    return '$_temp0';
  }

  @override
  String flashbackMonth(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '$count mois',
    );
    return '$_temp0';
  }

  @override
  String flashbackYear(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ans',
      one: '$count an',
    );
    return '$_temp0';
  }

  @override
  String get flashbackOnThisDay => 'Il y a 1 an';

  @override
  String get pageGalleryTitle => 'Galerie';

  @override
  String get searchLogsHint => 'Rechercher des souvenirs…';

  @override
  String logCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enregistrements',
      one: '$count enregistrement',
    );
    return '$_temp0';
  }

  @override
  String dayCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String wordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots',
      one: '$count mot',
    );
    return '$_temp0';
  }

  @override
  String get noLogs => 'Aucun souvenir…';

  @override
  String get noResults => 'Aucun résultat…';

  @override
  String get sortDateTitle => 'Date';

  @override
  String get sortOrderAscendingTitle => 'Ascendant';

  @override
  String get sortOrderDescendingTitle => 'Descendant';

  @override
  String get pageStatisticsTitle => 'Statistiques';

  @override
  String get statisticsNotEnoughData => 'Pas assez de données…';

  @override
  String get statisticsRangeOneMonth => '1 mois';

  @override
  String get statisticsRangeSixMonths => '6 mois';

  @override
  String get statisticsRangeOneYear => '1 an';

  @override
  String get statisticsRangeAllTime => 'Historique complet';

  @override
  String chartSummaryTitle(Object tag) {
    return 'Résumé $tag';
  }

  @override
  String chartByDayTitle(Object tag) {
    return '$tag par jour';
  }

  @override
  String chartOverTimeTitle(Object tag) {
    return '$tag sur la durée';
  }

  @override
  String chartInfluencesTitle(Object tag) {
    return 'Influence $tag';
  }

  @override
  String get chartGroupingLabel => 'Grouper par';

  @override
  String get chartGroupingDay => 'Jour';

  @override
  String get chartGroupingWeek => 'Semaine';

  @override
  String get chartGroupingMonth => 'Mois';

  @override
  String get chartGroupingYear => 'Année';

  @override
  String get chartSmoothingLabel => 'Lissage';

  @override
  String streakCurrent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série actuelle $count',
    );
    return '$_temp0';
  }

  @override
  String streakLongest(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série la plus longue $count',
    );
    return '$_temp0';
  }

  @override
  String streakGreatDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bonnes journées $count',
    );
    return '$_temp0';
  }

  @override
  String streakSinceBadDay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours depuis une mauvaise journée $count',
    );
    return '$_temp0';
  }

  @override
  String streakDayLabel(num count) {
    return 'Suite de jours';
  }

  @override
  String statsLogsLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enregistrements',
      one: 'Enregistrement',
    );
    return '$_temp0';
  }

  @override
  String statsWordsLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mots',
      one: 'Mot',
    );
    return '$_temp0';
  }

  @override
  String statsDaysLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jours',
      one: 'Jour',
    );
    return '$_temp0';
  }

  @override
  String get statsLongestStreakTitle => 'Suite la plus longue';

  @override
  String get statsWritingTitle => 'Rédaction';

  @override
  String get statsWordsPerLogTitle => 'Mots par enregistrement';

  @override
  String get statsWordsPerDayTitle => 'Mots par jour';

  @override
  String get statsLongestLogTitle => 'Enregistrement le plus long';

  @override
  String statsMostActiveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jours les plus actifs',
      one: 'Jour le plus actif',
    );
    return '$_temp0';
  }

  @override
  String statsDaysOfRange(int written, int total) {
    final intl.NumberFormat writtenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String writtenString = writtenNumberFormat.format(written);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString jours',
      one: '$totalString jour',
    );
    return '$writtenString sur $_temp0';
  }

  @override
  String get statsAverageTitle => 'Moyenne';

  @override
  String get statsHighestTitle => 'Plus grand';

  @override
  String get statsLowestTitle => 'Plus bas';

  @override
  String get statsDaysLoggedTitle => 'Jours enregistrés';

  @override
  String get statsOfDaysLabel => 'des jours';

  @override
  String get statsCustomizeTitle => 'Personnaliser';

  @override
  String get errorExternalStorageAccessTitle =>
      'Impossible d\'accéder au stockage externe';

  @override
  String get errorExternalStorageAccessDescription =>
      'Si vous utilisez le stockage en réseau, assurez-vous que le service est en ligne et que vous avez accès au réseau.\n\nDans le cas contraire, l\'application peut avoir perdu les autorisations pour le dossier externe. Allez dans les paramètres et resélectionnez le dossier externe pour lui accorder l\'accès.\n\nAttention, les modifications ne seront pas synchronisées tant que vous n\'aurez pas rétabli l\'accès à l\'emplacement de stockage externe !';

  @override
  String get errorExternalStorageAccessContinue =>
      'Poursuivre avec la base de données locale';

  @override
  String get databaseMigrationErrorTitle =>
      'Déplacement des données impossible';

  @override
  String get databaseMigrationErrorDescription =>
      'Vos entrées sont en sécurité mais n\'ont pas pu être déplacées dans le stockage applicatif.\n\nEssayez de nouveau et signaler ce souci s’il continue de se produire.';

  @override
  String get databaseMigrationErrorRetry => 'Réessayer';

  @override
  String get databaseNewerErrorTitle => 'Mise à jour nécessaire';

  @override
  String get databaseNewerErrorDescription =>
      'Vos données ont été enregistrées avec une version plus récente de Daily You. Cette version ne peut pas les ouvrir en toute sécurité. Mettez l’application à jour pour continuer.';

  @override
  String get errorReport => 'Signaler un problème';

  @override
  String get lastModified => 'Modification';

  @override
  String get writeSomethingHint => 'Écrivez quelque chose…';

  @override
  String get titleHint => 'Titre…';

  @override
  String get deleteLogTitle => 'Supprimer le souvenir';

  @override
  String get deleteLogDescription => 'Voulez-vous supprimer ce souvenir ?';

  @override
  String get deletePhotoTitle => 'Supprimer la photo';

  @override
  String get deletePhotoDescription => 'Voulez-vous supprimer cette photo ?';

  @override
  String get deleteAttachmentTitle => 'Supprimer la pièce jointe';

  @override
  String get deleteAttachmentDescription =>
      'Voulez-vous suprimer cette pièce jointe ?';

  @override
  String get largeAttachmentWarningTitle => 'Pièce jointe lourde';

  @override
  String get largeAttachmentWarningDescription =>
      'Cette pièce jointe est lourde et augmentera la taille de votre sauvegarde.';

  @override
  String get dontShowAgain => 'Ne plus afficher';

  @override
  String get pageSettingsTitle => 'Paramètres';

  @override
  String get settingsAppearanceTitle => 'Apparence';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeAmoled => 'AMOLED';

  @override
  String get settingsPureBlack => 'Mode sombre noir pure';

  @override
  String get settingsFirstDayOfWeek => '1er jour de la semaine';

  @override
  String get settingsCalendarSystem => 'Système calendaire';

  @override
  String get calendarSystemGregorian => 'Grégorien';

  @override
  String get calendarSystemJalali => 'Jalali';

  @override
  String get settingsUseSystemAccentColor =>
      'Utiliser la couleur d\'appui du système';

  @override
  String get settingsCustomAccentColor => 'Couleur d\'appui personnalisée';

  @override
  String get settingsFont => 'Font';

  @override
  String get settingsAddFont => 'Add font';

  @override
  String get settingsFontInvalid => 'This file could not be used as a font.';

  @override
  String get settingsShowMarkdownToolbar =>
      'Afficher la barre d\'outils Markdown';

  @override
  String get settingsShowFlashbacks => 'Afficher les souvenirs';

  @override
  String get settingsChangeMoodIcons => 'Modifier les icônes d\'humeur';

  @override
  String get moodIconPrompt => 'Saisir une icône';

  @override
  String get moodVeryUnpleasant => 'Très désagréable';

  @override
  String get moodUnpleasant => 'Désagréable';

  @override
  String get moodNeutral => 'Neutre';

  @override
  String get moodPleasant => 'Agréable';

  @override
  String get moodVeryPleasant => 'Très agréable';

  @override
  String get settingsFlashbacksViewLayout =>
      'Disposition de la vue des flashbacks';

  @override
  String get settingsGalleryViewLayout => 'Disposition de la galerie';

  @override
  String get settingsHideImagesInGallery => 'Cacher les images dans la galerie';

  @override
  String get settingsHideImages => 'Masquer les images';

  @override
  String get pageCalendarTitle => 'Agenda';

  @override
  String get viewLayoutList => 'Liste';

  @override
  String get viewLayoutGrid => 'Grille';

  @override
  String get settingsNotificationsTitle => 'Notifications';

  @override
  String get settingsDailyReminderOnboarding =>
      'Activer le rappel quotidien pour être consistant !';

  @override
  String get settingsNotificationsPermissionsPrompt =>
      'On demandera l\'autorisation « alarme planifiée » pour envoyer un rappel à un moment au hasard ou au moment que vous souhaitez.';

  @override
  String get settingsDailyReminderTitle => 'Rappel quotidien';

  @override
  String get settingsOnThisDayDescription => 'Revisiter des mémoires d\'avant';

  @override
  String get settingsDailyReminderDescription =>
      'Un simple rappel tous les jours';

  @override
  String get settingsReminderTime => 'Heure du rappel';

  @override
  String get settingsFixedReminderTimeTitle => 'Heure fixe du rappel';

  @override
  String get settingsFixedReminderTimeDescription =>
      'Choisir une heure fixe pour le rappel';

  @override
  String get settingsExactAlarmsTitle => 'Permettre les alarmes exactes ?';

  @override
  String get settingsExactAlarmsDescription =>
      'Les rappels peuvent être décalés de plusieurs minutes à moins que vous autorisiez les alarmes exactes.';

  @override
  String get settingsAlwaysSendReminderTitle => 'Toujours envoyer un rappel';

  @override
  String get settingsAlwaysSendReminderDescription =>
      'Envoyer un rappel même si une entrée est déjà commencée';

  @override
  String get settingsCustomizeNotificationTitle =>
      'Personnaliser les notifications';

  @override
  String get settingsTemplatesTitle => 'Modèles';

  @override
  String get settingsDefaultTemplate => 'Modèle par défaut';

  @override
  String get manageTemplates => 'Gérer les modèles';

  @override
  String get addTemplate => 'Ajouter un modèle';

  @override
  String get newTemplate => 'Nouveau modèle';

  @override
  String get noTemplateTitle => 'Aucun';

  @override
  String get noTemplatesDescription => 'Aucun modèle créé pour l\'instant…';

  @override
  String get templateVariableTime => 'Heure';

  @override
  String get templateDefaultTimestampTitle => 'Horodatage';

  @override
  String templateDefaultTimestampBody(Object date, Object time) {
    return '$date – $time :';
  }

  @override
  String get templateDefaultSummaryTitle => 'Résumé du jour';

  @override
  String get templateDefaultSummaryBody => '### Résumé\n- \n\n### Avis\n> ';

  @override
  String get templateDefaultReflectionTitle => 'Remarque';

  @override
  String get templateDefaultReflectionBody =>
      '### Qu\'est-ce qui vous a plu aujourd\'hui ?\n- \n\n### Pour quoi avez-vous de la reconnaissance ?\n- \n\n### Qu\'est-ce qu\'il vous tarde ?\n- ';

  @override
  String get settingsTagsTitle => 'Étiquettes';

  @override
  String get manageTags => 'Gestion des étiquettes';

  @override
  String get tagTypeLabelTitle => 'Label';

  @override
  String get tagTypeTrackerTitle => 'Compteur';

  @override
  String get nameHint => 'Nom';

  @override
  String get tagColorLabel => 'Couleur';

  @override
  String get iconPickerTitle => 'Choisir une icône';

  @override
  String get iconPickerIconsTab => 'Icône';

  @override
  String get iconPickerCustomTab => 'Personnalisée';

  @override
  String get iconPickerSearchHint => 'Chercher des icônes…';

  @override
  String get colorPickerTitle => 'Choisir une couleur';

  @override
  String get colorPickerPaletteTab => 'Couleurs';

  @override
  String get iconGroupMoodPeople => 'Humeur et gens';

  @override
  String get iconGroupHealth => 'Santé';

  @override
  String get iconGroupWorkFinance => 'Travail et finance';

  @override
  String get iconGroupHabitsGoals => 'Habitudes et objectifs';

  @override
  String get iconGroupNature => 'Nature';

  @override
  String get iconGroupFoodDrink => 'Boire et manger';

  @override
  String get iconGroupHome => 'Maison';

  @override
  String get iconGroupTravel => 'Voyage';

  @override
  String get iconGroupSymbols => 'Symboles';

  @override
  String get tagCategoryLabel => 'Catégorie';

  @override
  String get tagLabel => 'Étiquette';

  @override
  String get tagCategoryUncategorized => 'Sans catégorie';

  @override
  String get newCategoryTitle => 'Nouvelle catégorie';

  @override
  String get shareButtonLabel => 'Partager';

  @override
  String get importErrorDescription => 'Échec de l\'import du fichier !';

  @override
  String get exportErrorDescription => 'Échec de l\'export du fichier !';

  @override
  String get deleteTitle => 'Supprimer';

  @override
  String deleteTagMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' Il est utilisé dans $count enregistrements.',
      one: ' Il est utilisé dans 1 enregistrement.',
      zero: '',
    );
    return 'Supprimer « $name » ?$_temp0';
  }

  @override
  String deleteCategoryMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' Les $count étiquettes seront aussi supprimées.',
      one: ' Son étiquette sera aussi supprimée.',
      zero: '',
    );
    return 'Supprimer « $name » ?$_temp0';
  }

  @override
  String deleteTemplateMessage(Object name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get filterTagsTitle => 'Filtrer';

  @override
  String get tagFilterModeAny => 'N’importe quelle étiquette';

  @override
  String get tagFilterModeAll => 'Toutes les étiquettes';

  @override
  String get clearAllFilters => 'Tout effacer';

  @override
  String get noTagsFilterLabel => 'Aucune étiquette';

  @override
  String get clearFilter => 'Effacer';

  @override
  String showLogsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher $count enregistraments',
      one: 'Afficher $count enregistrament',
    );
    return '$_temp0';
  }

  @override
  String get filterPillAttachments => 'Pièces-jointes';

  @override
  String get filterPillKeywords => 'Mots-clés';

  @override
  String get noMoodFilterLabel => 'Aucune humeur';

  @override
  String get noAttachmentsFilterLabel => 'Aucune pièce-jointe';

  @override
  String get noTextFilterLabel => 'Aucun texte';

  @override
  String partialMatchCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partial matches',
      one: '$count partial match',
    );
    return '$_temp0';
  }

  @override
  String tagCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étiquettes',
      one: '$count étiquette',
    );
    return '$_temp0';
  }

  @override
  String dateFilterLastMonths(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois derniers',
      one: 'Mois dernier',
    );
    return '$_temp0';
  }

  @override
  String get dateFilterCustomRange => 'Personnaliser l\'interval';

  @override
  String get keywordFilterHint => 'Ajouter un mot-clef…';

  @override
  String get keywordFilterMatchAll => 'Tous les mots-clefs';

  @override
  String get keywordFilterMatchAny => 'Tout mot-clef';

  @override
  String get keywordFilterMatchCase => 'Respecter la case';

  @override
  String keywordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots-clefs',
      one: '$count mot-clef',
    );
    return '$_temp0';
  }

  @override
  String dateFilterRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get addTagsTitle => 'Ajouter des étiquettes';

  @override
  String get addTagsSearchHint => 'Chercher des étiquettes…';

  @override
  String get tagPickerSortManualLabel => 'Ordre manuel';

  @override
  String get tagPickerSortUsageLabel => 'Trier par utilisation';

  @override
  String get tagFavoriteName => 'Favoris';

  @override
  String get tagEnergyName => 'Énergie';

  @override
  String get tagCategoryPeopleName => 'Personne';

  @override
  String get tagCategoryActivitiesName => 'Activités';

  @override
  String get tagExerciseName => 'Exercice';

  @override
  String get tagSocializingName => 'Vie sociale';

  @override
  String get tagHobbyName => 'Loisir';

  @override
  String get tagEntertainmentName => 'Divertissement';

  @override
  String get tagDiningName => 'Dîner';

  @override
  String get tagChoresName => 'Tâches ménagères';

  @override
  String get tagCategoryEmotionsName => 'Émotions';

  @override
  String get tagExcitedName => 'Impatience';

  @override
  String get tagGratefulName => 'Reconnaissance';

  @override
  String get tagCalmName => 'Calme';

  @override
  String get tagTiredName => 'Fatigue';

  @override
  String get tagAnxiousName => 'Anxiété';

  @override
  String get tagAnnoyedName => 'Ennui';

  @override
  String get welcomeLogBodyText =>
      '## Bienvenue dans Daily You\n\n> Chaque jour mérite qu\'on s\'en souvienne, immortalisez-le !\n\n**Daily You** est gratuit, [open source](https://github.com/Demizo/Daily_You) et soutenu par la communauté. Conçu avec la conviction que votre journal doit vous appartenir, et non être un produit :\n\n- Aucune publicité\n- Aucune fonctionnalité verrouillée\n- Aucun suivi ni collecte de données\n\nQue vous teniez un journal, que vous fassiez de l\'introspection ou que vous notiez simplement ce qui vous a fait sourire, **Daily You** vous offre un espace privé qui est _vraiment le vôtre_.';

  @override
  String get settingsStorageTitle => 'Stockage et synchronisation';

  @override
  String get settingsImageQuality => 'Qualité d\'image';

  @override
  String get settingsMediaQualityTitle => 'Qualité des médias';

  @override
  String get imageQualityHigh => 'Élevée';

  @override
  String get imageQualityMedium => 'Moyenne';

  @override
  String get imageQualityLow => 'Basse';

  @override
  String get imageQualityNoCompression => 'Sans compression';

  @override
  String get settingsStorageUsage => 'Occupation du stockage';

  @override
  String get settingsLogFolder => 'Dossier d\'enregistrement';

  @override
  String get settingsImageFolder => 'Dossier d\'images';

  @override
  String get settingsExternalSyncTitle =>
      'Synchroniser avec un emplacement externe';

  @override
  String get chooseFolderHint => 'Choisir un dossier';

  @override
  String get warningTitle => 'Attention';

  @override
  String get logFolderWarningDescription =>
      'Le dossier sélectionné contient déjà un fichier \'daily_you.db\', celui-ci sera utilisé pour écraser vos enregistrements existants !';

  @override
  String get errorTitle => 'Erreur';

  @override
  String get logFolderErrorDescription =>
      'Échec de la modification du dossier d\'enregistrement !';

  @override
  String get imageFolderErrorDescription =>
      'Échec de la modification du dossier de l\'image !';

  @override
  String get syncErrorDescription =>
      'Échec de la synchronisation avec l\'emplacement externe !';

  @override
  String get backupErrorDescription =>
      'Échec de la création de la sauvegarde !';

  @override
  String get restoreErrorDescription =>
      'Échec de la restauration de la sauvegarde !';

  @override
  String get settingsBackupRestoreTitle => 'Sauvegarde et restauration';

  @override
  String get settingsBackup => 'Sauvegarde';

  @override
  String get settingsRestore => 'Restauration';

  @override
  String get settingsRestorePromptDescription =>
      'La restauration d’une sauvegarde remplacera vos données existantes !';

  @override
  String get settingsBackupPasswordProtect =>
      'Sauvegardes protégées par mot de passe';

  @override
  String get backupEncryptedTitle => 'Sauvegarde chiffrée';

  @override
  String get backupEncryptedContent =>
      'Cette sauvegarde est protégée par mot de passe.';

  @override
  String get settingsAutoBackup => 'Sauvegardes automatiques';

  @override
  String get settingsAutoBackupLocation => 'Emplacement de sauvegarde';

  @override
  String get settingsAutoBackupInterval => 'Intervalle de sauvegarde';

  @override
  String get settingsAutoBackupIntervalDaily => 'Quotidienne';

  @override
  String get settingsAutoBackupIntervalWeekly => 'Hebdomadaire';

  @override
  String get settingsAutoBackupIntervalMonthly => 'Mensuelle';

  @override
  String get settingsAutoBackupMaxCount => 'Sauvegardes à conserver';

  @override
  String get settingsAutoBackupRequireCharging => 'Seulement en charge';

  @override
  String settingsBackupLast(Object time) {
    return 'Dernière sauvegarde $time';
  }

  @override
  String get settingsBackupNever => 'Jamais sauvegardé';

  @override
  String settingsAutoBackupNext(Object time) {
    return 'Prochaine sauvegarde $time';
  }

  @override
  String get settingsAutoBackupKeepAll => 'Toutes';

  @override
  String get autoBackupFailedTitle => 'Échec de la sauvegarde';

  @override
  String tranferStatus(Object percent) {
    return 'Transfert… $percent%';
  }

  @override
  String creatingBackupStatus(Object percent) {
    return 'Création de la sauvegarde… $percent%';
  }

  @override
  String restoringBackupStatus(Object percent) {
    return 'Restauration de ka sauvegarde… $percent%';
  }

  @override
  String encryptingBackupStatus(Object percent) {
    return 'Chiffrement de la sauvegarde… $percent%';
  }

  @override
  String decryptingBackupStatus(Object percent) {
    return 'Déchiffrement de la sauvegarde… $percent%';
  }

  @override
  String get cleanUpStatus => 'Nettoyage…';

  @override
  String migratingImagesStatus(Object current, Object total) {
    return 'Migration des photos… $current/$total';
  }

  @override
  String get settingsExport => 'Exporter';

  @override
  String get settingsExportToAnotherFormat => 'Exporter dans un autre format';

  @override
  String get settingsExportFormatDescription =>
      'Ne doit pas être utilisé comme sauvegarde !';

  @override
  String get exportLogs => 'Exporter les enregistrements';

  @override
  String get exportImages => 'Exporter les images';

  @override
  String get exportIncludeTitle => 'Inclure';

  @override
  String get settingsImport => 'Importer';

  @override
  String get settingsImportFromAnotherApp => 'Import d’une autre application';

  @override
  String get settingsTranslateCallToAction =>
      'Tout le monde devrait avoir accès à un journal !';

  @override
  String get settingsHelpTranslate => 'Aider à traduire';

  @override
  String get importLogs => 'Importer les enregistrements';

  @override
  String get importImages => 'Importer les images';

  @override
  String get logFormatTitle => 'Choisissez le format';

  @override
  String get logFormatDescription =>
      'Le format d’un autre application peut ne pas prendre en charge toutes les fonctionnalités. Merci de signaler tout problème étant donné que les formats tiers peuvent changer avec le temps. Cela n’affectera pas les journaux existants !';

  @override
  String get formatDailyYouJson => 'Daily You (JSON)';

  @override
  String get formatDaybook => 'Daybook';

  @override
  String get formatDaylio => 'Daylio';

  @override
  String get formatDayOne => 'Day One';

  @override
  String get formatDiarium => 'Diarium';

  @override
  String get formatDiaro => 'Diaro';

  @override
  String get formatMyBrain => 'My Brain';

  @override
  String get formatOneShot => 'OneShot';

  @override
  String get formatPixels => 'Pixels';

  @override
  String get formatMarkdown => 'Markdown';

  @override
  String get formatCsv => 'CSV';

  @override
  String get formatJson => 'JSON';

  @override
  String get settingsDeleteAllLogsTitle => 'Supprimer tous les enregistrements';

  @override
  String get settingsDeleteAllLogsDescription =>
      'Voulez-vous supprimer tous vos enregistrements ?';

  @override
  String settingsDeleteAllLogsPrompt(Object prompt) {
    return 'Écrivez \'$prompt\' pour confirmer. Cette action est irréversible !';
  }

  @override
  String get settingsLanguageTitle => 'Langue';

  @override
  String get settingsAppLanguageTitle => 'Ajouter une langue';

  @override
  String get settingsOverrideAppLanguageTitle =>
      'Surcharger la langue de l\'application';

  @override
  String get settingsSecurityTitle => 'Sécurité';

  @override
  String get settingsSecurityRequirePassword => 'Exiger un mot de passe';

  @override
  String get settingsSecurityEnterPassword => 'Entrer le mot de passe';

  @override
  String get settingsSecuritySetPassword => 'Définir le mot de passe';

  @override
  String get settingsSecurityChangePassword => 'Modifier le mot de passe';

  @override
  String get settingsSecurityPassword => 'Mot de passe';

  @override
  String get settingsSecurityConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get settingsSecurityOldPassword => 'Ancien mot de passe';

  @override
  String get settingsSecurityIncorrectPassword => 'Mot de passe incorrect';

  @override
  String get settingsSecurityPasswordsDoNotMatch =>
      'Les mots de passe sont différents';

  @override
  String get settingsSecurityPasswordWarning =>
      'Si vous l’oubliez, vous ne pourrez pas ouvrir Daily You.';

  @override
  String get requiredPrompt => 'Requis';

  @override
  String get settingsSecurityBiometricUnlock => 'Déverrouillage biométrique';

  @override
  String get unlockAppPrompt => 'Déverrouiller l\'application';

  @override
  String get settingsAboutTitle => 'À propos';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsLicense => 'Licence';

  @override
  String get licenseGPLv3 => 'GPL-3.0';

  @override
  String get settingsSourceCode => 'Code source';

  @override
  String get settingsOpenSourceLicenses => 'Licences Open Source';

  @override
  String get settingsMadeWithLove => 'Fait avec ❤️';

  @override
  String get settingsConsiderSupporting => 'pensez à soutenir';

  @override
  String get supportBannerOpenSourceTitle => 'Daily You est open-source';

  @override
  String get supportBannerFeedbackPrompt => 'Partagez vos retours';

  @override
  String get imagesTitle => 'Images';

  @override
  String get audioTitle => 'Audio';

  @override
  String get videoTitle => 'Vidéo';

  @override
  String get tagMoodTitle => 'Humeur';

  @override
  String get calendarTagDisplayLabel => 'Étiquette';

  @override
  String get selectTagTitle => 'Sélectionner une étiquette';

  @override
  String get labelPresentLabel => 'Présent';

  @override
  String get labelAbsentLabel => 'Absent';

  @override
  String get labelCoverageLabel => 'Couverture';

  @override
  String chartDistributionTitle(Object tag) {
    return 'Distribution de $tag';
  }

  @override
  String get shareAddToLogPickerTitle => 'Choisir un enregistrement';

  @override
  String get attachmentAddErrorDescription =>
      'Échec de l\'ajout de la pièce jointe !';

  @override
  String get attachmentLoadFailed =>
      'Ouverture impossible de cette pièce jointe';

  @override
  String get attachmentNoAppToOpen =>
      'Aucune app ne peut ouvrir cette pièce jointe';

  @override
  String get recorderDiscardTitle => 'Annuler l\'enregistrement ?';

  @override
  String get recorderDiscardDescription => 'Cet enregistrement sera supprimé.';

  @override
  String get recorderDiscardAction => 'Ignorer';

  @override
  String get recorderPermissionDenied =>
      'L\'autorisation du microphone est nécessaire pour enregistrer un audio';

  @override
  String get recorderErrorDescription =>
      'Échec de l\'enregistrement de l\'audio !';

  @override
  String get gallerySelectAll => 'Tout sélectionner';

  @override
  String get gallerySelectAction => 'Sélectionner';

  @override
  String get galleryOpenAction => 'Ouvrir';

  @override
  String deleteLogsMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count logs? Their attachments are removed with them.',
      one: 'Delete $count log? Its attachments are removed with it.',
    );
    return '$_temp0';
  }

  @override
  String get newLogAction => 'Nouvel enregistrement';

  @override
  String get removeTagsTitle => 'Supprimer les étiquettes';

  @override
  String get discardChangesTitle => 'Ignorer les modificacions ?';

  @override
  String get discardChangesDescription => 'Vos modifications seront perdues.';

  @override
  String get applyButtonLabel => 'Appliquer';

  @override
  String addTagsConfirmMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add the chosen tags to $count logs?',
      one: 'Add the chosen tags to $count log?',
    );
    return '$_temp0';
  }

  @override
  String removeTagsConfirmMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remove the chosen tags from $count logs?',
      one: 'Remove the chosen tags from $count log?',
    );
    return '$_temp0';
  }

  @override
  String selectPartialMatchesMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Also select $count partial matches?',
      one: 'Also select $count partial match?',
    );
    return '$_temp0';
  }

  @override
  String get selectExactMatchesOnly => 'Exact only';

  @override
  String get selectIncludingPartialMatches => 'Inclure';

  @override
  String get onboardingSkip => 'Ignorer';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get onboardingFinish => 'Commencer à consigner';

  @override
  String get onboardingImportTitle => 'Vous venez d’une autre app ?';

  @override
  String get onboardingImportDescription =>
      'Bring your existing logs, or start fresh.';

  @override
  String get onboardingStorageNote =>
      'Vous pouvez changer ceci dans les paramètres.';

  @override
  String get onboardingWelcomeTitle => 'Bienvenue dans Daily You';

  @override
  String get onboardingWelcomeDescription => 'Every day is worth remembering.';

  @override
  String get onboardingRemindersTitle => 'Prenez l’habitude';

  @override
  String get onboardingStorageTitle => 'Gardez vos enregistrement en sécurité';

  @override
  String get onboardingRestore => 'Restaurer d’une sauvegarde';

  @override
  String get onboardingMoodsCustomize => 'Personnaliser les humeurs';

  @override
  String get onboardingRemindersDescription =>
      'Set random or scheduled reminders to capture your day.';

  @override
  String get permissionDeniedTitle => 'Autorisation nécessaires';

  @override
  String get settingsAutoBackupNotificationsRequired =>
      'Automatic backups need the notification permission so they can run in the background.';

  @override
  String get settingsRemindersNotificationsRequired =>
      'Reminders need the notification permission.';

  @override
  String get storagePermissionDenied =>
      'Choosing a folder needs the storage permission.';

  @override
  String get statsYearInPixelsTitle => 'Année en pixels';

  @override
  String get settingsPluginsTitle => 'Plugins';

  @override
  String get pluginsDescription =>
      'Plugins add more formats to import from and export to. They can\'t connect to the internet.';

  @override
  String get pluginInstall => 'Install Plugin';

  @override
  String get pluginInstallErrorDescription => 'Failed to install plugin!';

  @override
  String get pluginInstallWarning =>
      'Only install plugins you trust. An import plugin can read the file you choose, and an export plugin can read the logs you export.';

  @override
  String get pluginInstallConfirm => 'Install';

  @override
  String pluginRemoveDescription(String name) {
    return 'Do you want to remove $name?';
  }
}
