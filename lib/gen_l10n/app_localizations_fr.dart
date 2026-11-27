// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Manuscrit';

  @override
  String get codyTitle => 'Celui de Cody';

  @override
  String get codySubtitle => 'Trouvez de nouvelles histoires en glissant';

  @override
  String get publish => 'Publier';

  @override
  String get selectStoryOptional => '1. Sélectionnez une histoire (facultatif)';

  @override
  String get noStoryNeeded =>
      'Vous n\'êtes pas obligé de lier votre message à une histoire.';

  @override
  String get independentPost => 'Poste indépendant';

  @override
  String get selectColor => 'Sélectionnez la couleur';

  @override
  String get sendMessage => 'Envoyer comme message';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nJ\'ai découvert ce super Cody sur l\'application Codex ! ✨\nTéléchargez maintenant : play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Créer Cody';

  @override
  String get livePreview => 'APERÇU EN DIRECT';

  @override
  String get quoteHint => 'Écrivez ici une citation frappante...';

  @override
  String get gradientPresets => 'Préréglages de dégradé';

  @override
  String get codySuccess => 'Cody a été ajouté avec succès ! 🎉';

  @override
  String get codyEmpty => 'Pas encore de Cody.';

  @override
  String get saved => 'Enregistré';

  @override
  String get savedTeasersSubtitle => 'Vos messages enregistrés';

  @override
  String get noSavedTeasers => 'Vous n\'avez encore enregistré aucun message.';

  @override
  String get readingList => 'MA LISTE DE LECTURE';

  @override
  String get premiumMembership => 'Abonnement Premium';

  @override
  String get premiumBenefit => 'Lecture et écriture illimitées';

  @override
  String get readingHistory => 'Lire l\'histoire';

  @override
  String get coinStore => 'Magasin de pièces de monnaie';

  @override
  String get dayMode => 'Mode Jour';

  @override
  String get nightMode => 'Mode nuit';

  @override
  String get helpSupport => 'Aide et assistance';

  @override
  String get shareApp => 'Partager l\'application';

  @override
  String get viewProfile => 'Voir profil';

  @override
  String get shareAppText =>
      'Codex - Plateforme de lecture et d\'écriture d\'histoires\n\nDécouvrez des milliers d\'histoires, écrivez la vôtre !\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Découvrir';

  @override
  String get noDiscoverContent => 'Aucun contenu à découvrir pour l\'instant.';

  @override
  String sharedTeaser(String title) {
    return 'A partagé un Cody : $title';
  }

  @override
  String sentTo(String name) {
    return 'Envoyé à $name';
  }

  @override
  String get sendToFriend => 'Envoyer à un ami';

  @override
  String get searchFriend => 'Rechercher des amis...';

  @override
  String get ok => 'D\'ACCORD';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String error(String errorMessage) {
    return 'Erreur : $errorMessage';
  }

  @override
  String get loading => 'Chargement...';

  @override
  String get trendingStories => 'Histoires Tendances 🔥';

  @override
  String get bestOfWeek => 'Le meilleur de la semaine';

  @override
  String get bestOfWeekDesc => 'Les plus lus de la semaine';

  @override
  String get hiddenGems => 'Pépites cachées';

  @override
  String get hiddenGemsDesc =>
      'Des chefs-d\'œuvre qui attendent d\'être découverts';

  @override
  String get shortAndSweet => 'Court et efficace';

  @override
  String get shortAndSweetDesc => 'Des histoires à finir d\'une traite';

  @override
  String get featuredCollections => 'Collections en vedette';

  @override
  String get freshAuthors => 'NOUVEAUX AUTEURS 🌟';

  @override
  String get waitingToBeDiscovered => 'À DÉCOUVRIR 💎';

  @override
  String get whatsYourMood => 'Quelle est votre humeur ?';

  @override
  String get moodSad => 'Triste';

  @override
  String get moodExciting => 'Excitant';

  @override
  String get moodRomantic => 'Romantique';

  @override
  String get moodScary => 'Effrayant';

  @override
  String get moodRelaxing => 'Relaxant';

  @override
  String get moodMysterious => 'Mystérieux';

  @override
  String get moodFunny => 'Drôle';

  @override
  String get processing => 'Traitement...';

  @override
  String get save => 'Enregistrer';

  @override
  String get update => 'Mettre à jour';

  @override
  String get add => 'Ajouter';

  @override
  String get close => 'Fermer';

  @override
  String get send => 'Envoyer';

  @override
  String get share => 'Partager';

  @override
  String get message => 'Message';

  @override
  String get linkCopied => 'Lien copié dans le presse-papier';

  @override
  String get edit => 'Modifier';

  @override
  String get remove => 'Retirer';

  @override
  String get unknown => 'Inconnu';

  @override
  String get status => 'Statut';

  @override
  String get reject => 'Rejeter';

  @override
  String get pay => 'Payer';

  @override
  String get price => 'Prix';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get all => 'Tout';

  @override
  String loginFailed(String error) {
    return 'Échec de la connexion : $error';
  }

  @override
  String generalError(String message) {
    return 'Erreur générale : $message';
  }

  @override
  String get googleUser => 'Utilisateur Google';

  @override
  String get defaultBioReader => 'Bonjour, je suis un nouveau lecteur !';

  @override
  String get defaultBioWriter => 'Bonjour, je suis un nouvel auteur !';

  @override
  String get fillAllFields => 'Veuillez remplir tous les champs.';

  @override
  String get ageRestrictionError =>
      'Vous devez avoir au moins 13 ans pour utiliser l\'application.';

  @override
  String get unknownError => 'Une erreur est survenue, veuillez réessayer.';

  @override
  String get login => 'Se connecter';

  @override
  String get signup => 'S\'inscrire';

  @override
  String get email => 'E-mail';

  @override
  String get invalidEmail => 'Vous avez entré une adresse e-mail invalide.';

  @override
  String get username => 'Nom d\'utilisateur';

  @override
  String get usernameHint => 'Ex : ratdebibliotheque';

  @override
  String get usernameLengthError => 'Au moins 4 caractères.';

  @override
  String get usernameSpaceError => 'Ne peut pas contenir d\'espaces.';

  @override
  String get password => 'Mot de passe';

  @override
  String get passwordLengthError => 'Au moins 6 caractères.';

  @override
  String get gender => 'Genre';

  @override
  String get female => 'Femme';

  @override
  String get male => 'Homme';

  @override
  String get preferNotToSay => 'Préfère ne pas dire';

  @override
  String get birthDate => 'Date de naissance';

  @override
  String get select => 'Sélectionner';

  @override
  String get or => 'ou';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Pas de compte ? S\'inscrire';

  @override
  String get haveAccountLogin => 'Déjà un compte ? Se connecter';

  @override
  String get oneLastStep => 'Dernière étape ! 🎉';

  @override
  String get completeInfoToContinue =>
      'Complétez vos informations pour continuer.';

  @override
  String get chooseUsername => 'Choisissez un nom d\'utilisateur';

  @override
  String get completeRegistration => 'Terminer l\'inscription';

  @override
  String get loginNeededTitle => 'Connexion requise';

  @override
  String get loginNeededSubtitle =>
      'Vous devez vous connecter pour effectuer cette action.';

  @override
  String get signInWithGoogle => 'Connectez-vous avec Google';

  @override
  String get signInWithApple => 'Connectez-vous avec Apple';

  @override
  String get otherLoginOptions => 'Autres options de connexion';

  @override
  String get writerPortal => 'Portail Auteur';

  @override
  String get continuingStories => 'EN COURS';

  @override
  String get completedStories => 'TERMINÉES';

  @override
  String get saving => 'ENREGISTREMENT...';

  @override
  String get storyPublished => 'HISTOIRE PUBLIÉE !';

  @override
  String get draftCreated => 'BROUILLON CRÉÉ !';

  @override
  String get writeNewStory => 'ÉCRIRE UNE NOUVELLE HISTOIRE';

  @override
  String get noCompletedStories => 'Aucune histoire terminée trouvée.';

  @override
  String get noStoriesYet => 'Pas encore d\'histoires.';

  @override
  String get untitled => 'Sans titre';

  @override
  String get draft => 'Brouillon';

  @override
  String get createNewStory => 'Créer une nouvelle histoire';

  @override
  String get create => 'Créer';

  @override
  String get selectCover => 'CHOISIR COUVERTURE';

  @override
  String get storyTitleLabel => 'TITRE DE L\'HISTOIRE (SUJET)';

  @override
  String get categoriesLabel => 'CATÉGORIES (1 SEULE SÉLECTION)';

  @override
  String get selectCategory => 'VEUILLEZ CHOISIR UNE CATÉGORIE';

  @override
  String get selectCategorySingle => 'CHOISIR CATÉGORIE (1 SEULE)';

  @override
  String get heroes => 'HÉROS';

  @override
  String get addCharacterName => 'AJOUTER NOM DU PERSONNAGE';

  @override
  String get targetAudience => 'PUBLIC CIBLE';

  @override
  String get adultLabel => 'ADULTE (+18)';

  @override
  String get descriptionIntro => 'DESCRIPTION / INTRODUCTION';

  @override
  String get writeIntroWithAI => 'Rédiger l\'intro avec l\'IA';

  @override
  String get summaryHint => 'Écrivez une intro ou un résumé captivant...';

  @override
  String get addTagHint => 'Ajouter un tag (avec Enter)';

  @override
  String get copyrights => 'DROITS D\'AUTEUR';

  @override
  String get copyrightType => 'TYPE DE COPYRIGHT';

  @override
  String get allRightsReserved => 'Tous droits réservés';

  @override
  String get allRightsReservedDesc =>
      'L\'auteur possède tous les droits sur cette œuvre. Aucune partie de celui-ci ne peut être reproduite sans autorisation.';

  @override
  String get publicDomain => 'Domaine public';

  @override
  String get publicDomainDesc =>
      'Cette œuvre est libre de restrictions de droits d\'auteur. N’importe qui peut l’utiliser, le modifier et le distribuer.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (paternité)';

  @override
  String get creativeCommonsAttributionDesc =>
      'D\'autres peuvent partager et adapter ce travail à condition d\'accorder un crédit approprié à l\'auteur.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (non commercial)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'D\'autres peuvent partager et adapter ce travail à des fins non commerciales uniquement, avec crédit.';

  @override
  String get copyrightAccept =>
      'J\'ai lu les règles de copyright et j\'accepte que mon histoire est originale.';

  @override
  String get aiRequirementWarning =>
      'Pour l\'IA, saisissez Titre, Catégorie et au moins un Personnage.';

  @override
  String get aiGenerating => 'L\'IA rédige l\'introduction... 🤖';

  @override
  String get introCreated => 'Introduction créée ! ✨';

  @override
  String get aiNoResponse => 'L\'IA n\'a pas pu répondre.';

  @override
  String get draftManagement => 'GESTION DES BROUILLONS';

  @override
  String get published => 'PUBLIÉ';

  @override
  String get completed => 'TERMINÉ';

  @override
  String get storyCompletedMsg =>
      'L\'histoire sera marquée comme TERMINÉE.\nCela signifie que l\'histoire est finie et qu\'il n\'y aura plus de nouveaux chapitres.\n\nL\'histoire sera déplacée dans l\'onglet \'Terminées\'.';

  @override
  String get storyContinuingMsg =>
      'L\'histoire sera marquée comme EN COURS et renvoyée dans l\'onglet \'En cours\'.';

  @override
  String get completeStoryQuestion => 'Terminer l\'histoire ?';

  @override
  String get continueStoryQuestion => 'Continuer ?';

  @override
  String get storyCompletedSuccess => 'Histoire terminée ! 🎉';

  @override
  String get storyReactivated => 'L\'histoire a été réactivée.';

  @override
  String get editStoryDetails => 'MODIFIER DÉTAILS DE L\'HISTOIRE';

  @override
  String get isStoryPaidQuestion => 'Cette histoire sera-t-elle payante ?';

  @override
  String get publishing => 'Publication...';

  @override
  String get storyPublishedSuccess => 'Histoire publiée !';

  @override
  String get chapterUpdated => 'Chapitre mis à jour !';

  @override
  String get chapterAdded => 'Chapitre ajouté';

  @override
  String get wordCountBonus => '🌟 1000+ mots ! Points gagnés.';

  @override
  String get chapterDeleted => 'Chapitre supprimé.';

  @override
  String get deleteStoryQuestion => 'SUPPRIMER L\'HISTOIRE ?';

  @override
  String get deleteStoryWarning =>
      'Cette action est irréversible.\n\n- L\'histoire sera supprimée de la base de données.\n- Tous les chapitres seront supprimés.\n- Elle sera retirée de la bibliothèque des lecteurs.\n\nÊtes-vous sûr ?';

  @override
  String get yesDelete => 'OUI, SUPPRIMER';

  @override
  String get generalStats => 'STATISTIQUES GÉNÉRALES';

  @override
  String get totalWords => 'TOTAL MOTS';

  @override
  String get totalComments => 'TOTAL COMMENTAIRES';

  @override
  String get totalLikes => 'TOTAL J\'AIME';

  @override
  String get readDuration => 'TEMPS DE LECTURE';

  @override
  String get chapterInteractionAnalysis =>
      'ANALYSE D\'INTERACTION PAR CHAPITRE';

  @override
  String get mostRatedChapter => 'CHAPITRE LE MIEUX NOTÉ';

  @override
  String get mostCommentedChapter => 'CHAPITRE LE PLUS COMMENTÉ';

  @override
  String get scopeAnalysis => 'ANALYSE DE PORTÉE';

  @override
  String get longestChapter => 'CHAPITRE LE PLUS LONG';

  @override
  String get shortestChapter => 'CHAPITRE LE PLUS COURT';

  @override
  String get noData => 'Pas de données';

  @override
  String get noChaptersAdded => 'AUCUN CHAPITRE AJOUTÉ POUR LE MOMENT.';

  @override
  String get scheduled => 'PROGRAMMÉ';

  @override
  String get publishToAddChapters =>
      'PUBLIEZ D\'ABORD L\'HISTOIRE POUR AJOUTER DES CHAPITRES.';

  @override
  String get writeNewChapter => 'ÉCRIRE NOUVEAU CHAPITRE';

  @override
  String get untitledChapter => 'Chapitre sans titre';

  @override
  String get editorLoadError => 'Erreur de chargement de l\'éditeur';

  @override
  String get chapterUpper => 'CHAPITRE';

  @override
  String get aiWriterAssistant => '✨ Assistant d\'écriture IA';

  @override
  String get continueStory => 'Continuer l\'histoire';

  @override
  String get aiContinueDesc => 'Écrit en analysant les chapitres précédents.';

  @override
  String get createDraftScene => 'Créer Brouillon / Scène';

  @override
  String get aiDraftDesc =>
      'Faire écrire une scène en donnant le sujet et les personnages.';

  @override
  String get fixGrammar => 'Corriger grammaire et style';

  @override
  String get aiFixDesc => 'Modifie le texte existant.';

  @override
  String get sceneCreator => 'Créateur de scène';

  @override
  String get sceneTopic => 'Sujet de la scène / Événement';

  @override
  String get sceneTopicHint => 'Ex : Ahmed trouve un vieux coffre...';

  @override
  String get sceneCharacters => 'Personnages dans la scène';

  @override
  String get sceneCharactersHint => 'Ex : Ahmed, Ayşe...';

  @override
  String get aiReadingHistory =>
      'Lecture des chapitres précédents et suite en cours... 📖';

  @override
  String get storyContinued => 'Histoire continuée ! ✨';

  @override
  String get turkish => 'Turc';

  @override
  String get english => 'Anglais';

  @override
  String get russian => 'Russe';

  @override
  String get german => 'Allemand';

  @override
  String get french => 'Français';

  @override
  String get spanish => 'Espagnol';

  @override
  String get italian => 'Italien';

  @override
  String get aiThinking => 'L\'IA réfléchit... 🤖';

  @override
  String get added => 'Ajouté';

  @override
  String get aiResults => 'Résultats IA';

  @override
  String get publishingOptions => 'Options de publication';

  @override
  String get publishNow => 'Publier maintenant';

  @override
  String get publishNowDesc =>
      'Le chapitre est visible immédiatement pour les lecteurs.';

  @override
  String get schedulePublish => 'Programmer la publication';

  @override
  String get schedulePublishDesc =>
      'Choisissez la date et l\'heure en faisant défiler.';

  @override
  String get selectDate => 'Choisir date';

  @override
  String get deleteChapter => 'Supprimer chapitre';

  @override
  String get deleteChapterConfirm =>
      'Ce chapitre sera définitivement supprimé. Êtes-vous sûr ?';

  @override
  String get draftSaved => 'Brouillon enregistré.';

  @override
  String get editChapter => 'Modifier chapitre';

  @override
  String get newChapter => 'Nouveau chapitre';

  @override
  String get chapterTitleLabel => 'Titre du chapitre';

  @override
  String wordCount(int count) {
    return 'Nombre de mots : $count';
  }

  @override
  String get attention => 'ATTENTION !';

  @override
  String get seederWarning =>
      'Cette opération va ajouter 50 utilisateurs et des centaines d\'histoires à la base de données. Continuer ?';

  @override
  String get seederSuccess => 'Données de test créées avec succès !';

  @override
  String get fixingData => 'Réparation des données... Veuillez patienter.';

  @override
  String get dataFixed =>
      'Données réparées avec succès ! Vous pouvez maintenant faire des recherches.';

  @override
  String get logoUpdated => 'LOGO MIS À JOUR !';

  @override
  String get logoReset => 'LOGO PAR DÉFAUT RÉTABLI.';

  @override
  String get paymentSuccess => 'PAIEMENT EFFECTUÉ AVEC SUCCÈS.';

  @override
  String get requestRejected => 'DEMANDE REJETÉE';

  @override
  String get userVerified => 'UTILISATEUR VÉRIFIÉ ! BADGE BLEU ACCORDÉ.';

  @override
  String get featuredLimitError =>
      'VOUS POUVEZ METTRE AU MAXIMUM 5 LIVRES EN VITRINE.';

  @override
  String get addedToFeatured => 'LIVRE AJOUTÉ À LA VITRINE !';

  @override
  String get removedFromFeatured => 'LIVRE RETIRÉ DE LA VITRINE !';

  @override
  String get addNewPackage => 'AJOUTER NOUVEAU PACK';

  @override
  String get editPackage => 'MODIFIER LE PACK';

  @override
  String get coinAmountHint => 'QUANTITÉ DE PIÈCES (EX : 100)';

  @override
  String get priceHint => 'PRIX (TL) (EX : 39.99)';

  @override
  String get deleteConfirmation => 'Confirmation de suppression';

  @override
  String get packageDeleteWarning => 'CE PACK SERA RETIRÉ DE LA BOUTIQUE.';

  @override
  String get adminPanel => 'PANNEAU ADMIN';

  @override
  String get dashboard => 'RÉSUMÉ';

  @override
  String get sales => 'VENTES';

  @override
  String get payments => 'PAIEMENTS';

  @override
  String get approvals => 'APPROBATIONS';

  @override
  String get store => 'BOUTIQUE';

  @override
  String get showcase => 'VITRINE';

  @override
  String get settings => 'PARAMÈTRES';

  @override
  String get generalStatus => 'ÉTAT GÉNÉRAL';

  @override
  String get totalRevenue => 'REVENU TOTAL';

  @override
  String get totalExpense => 'DÉPENSE TOTALE';

  @override
  String get netProfit => 'BÉNÉFICE NET (CAISSE)';

  @override
  String get totalSales => 'TOTAL VENTES';

  @override
  String get paidRequests => 'DEMANDES PAYÉES';

  @override
  String get databaseTools => 'OUTILS BASE DE DONNÉES';

  @override
  String get createTestData => 'CRÉER DONNÉES TEST (50 USERS)';

  @override
  String get fixData => 'RÉPARER DONNÉES ACTUELLES (Ajout Keywords)';

  @override
  String get searchNameOrEmail => 'RECHERCHER NOM OU E-MAIL';

  @override
  String get noRecordFound => 'AUCUN ENREGISTREMENT TROUVÉ.';

  @override
  String get noRequests => 'PAS DE DEMANDE.';

  @override
  String get noPendingRequests => 'PAS DE DEMANDE EN ATTENTE.';

  @override
  String get noEmail => 'PAS D\'E-MAIL';

  @override
  String get noPackagesAdd => 'PAS DE PACK. AJOUTER (+)';

  @override
  String get codexCoin => 'PIÈCE DU CODEX';

  @override
  String get searchBookTitle => 'RECHERCHER TITRE...';

  @override
  String get bookNotFound => 'LIVRE NON TROUVÉ.';

  @override
  String showcaseNumber(int number) {
    return 'Numéro de vitrine : $number';
  }

  @override
  String get addToShowcase => 'METTRE EN VITRINE';

  @override
  String get full5of5 => 'REMPLI (5/5)';

  @override
  String get appearanceLogo => 'APPARENCE & LOGO';

  @override
  String get currentLogo => 'LOGO ACTUEL';

  @override
  String get uploadLogo => 'CHARGER LOGO';

  @override
  String get resetToDefault => 'RÉINITIALISER';

  @override
  String logoSize(int size) {
    return 'TAILLE DU LOGO : ${size}px';
  }

  @override
  String get themeColors => 'COULEURS DU THÈME';

  @override
  String get primaryColor => 'COULEUR PRIMAIRE';

  @override
  String get backgroundColor => 'COULEUR DE FOND';

  @override
  String get pickColor => 'CHOISIR COULEUR';

  @override
  String get editorsChoice => 'CHOIX DE L\'ÉDITEUR';

  @override
  String get readNow => 'LIRE MAINTENANT';

  @override
  String get storiesOfTheDay => 'HISTOIRES DU JOUR 📅';

  @override
  String get completedStoriesSection => 'HISTOIRES TERMINÉES ✅';

  @override
  String get codexPicks => 'SÉLECTION CODEX ✨';

  @override
  String get immersiveStories => 'VOUS NE POURREZ PLUS VOUS ARRÊTER 😲';

  @override
  String get codexOriginals => 'ORIGINAUX DU CODEX';

  @override
  String get popularTrend => 'POPULAIRE & TENDANCE';

  @override
  String get browseCategories => 'PARCOURIR CATÉGORIES';

  @override
  String get homeTab => 'ACCUEIL';

  @override
  String get exploreTab => 'DÉCOUVRIR';

  @override
  String get writeTab => 'ÉCRIRE';

  @override
  String get libraryTab => 'BIBLIOTHÈQUE';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI ACTIVÉ';

  @override
  String get aiRequirementTitle => '💡 Configuration Requise';

  @override
  String get aiRequirementBody =>
      'Codex AI est une intelligence haute performance qui permet une interaction en temps réel avec les personnages de l\'histoire. Pour une expérience optimale, nous recommandons les spécifications suivantes :';

  @override
  String get aiWarningRisk =>
      '⚠️ Avertissement : Les appareils inférieurs à la configuration requise peuvent subir des ralentissements ou des plantages inattendus.';

  @override
  String get aiMinRam => '• Minimum 4 Go de RAM (6 Go+ recommandés)';

  @override
  String get aiGpuRequired => '• GPU avec support OpenCL';

  @override
  String get startAiChat => 'Démarrer le Chat AI';

  @override
  String get writersOfWeek => 'AUTEURS DE LA SEMAINE';

  @override
  String get mostActive => 'LES PLUS ACTIFS';

  @override
  String get continueReading => 'CONTINUER LA LECTURE';

  @override
  String get whereYouLeftOff => 'Là où vous vous étiez arrêté';

  @override
  String get noStories => 'Pas encore d\'histoires.';

  @override
  String get writersFlow => 'Flux des auteurs de la semaine';

  @override
  String get storyDownloading => 'Téléchargement de l\'histoire...';

  @override
  String get downloadComplete => 'Téléchargement terminé !';

  @override
  String get deleteConfirmationTitle => 'Supprimer ?';

  @override
  String get deleteConfirmationBody =>
      'Cette histoire sera supprimée de votre appareil et ne pourra pas être lue hors ligne.';

  @override
  String get downloadsDeleted => 'Téléchargements supprimés.';

  @override
  String get addedToLibrary => 'Ajouté à la bibliothèque !';

  @override
  String get removedFromLibrary => 'Retiré de la bibliothèque.';

  @override
  String get offlineWarning =>
      'Pas d\'Internet et l\'histoire n\'est pas téléchargée.';

  @override
  String get offlineSelectChapter =>
      'Mode hors ligne : veuillez choisir un chapitre dans la liste.';

  @override
  String get noChapters => 'Pas encore de chapitres.';

  @override
  String get chapter => 'Chapitre';

  @override
  String get chapters => 'Chapitres';

  @override
  String get chapterNotDownloaded => 'Ce chapitre n\'est pas téléchargé !';

  @override
  String get lockedChapter => 'Chapitre verrouillé';

  @override
  String get lockedContentWarning =>
      'Ce chapitre est un contenu Codex Original. Vous devez le déverrouiller pour le lire.';

  @override
  String get unlock => 'Déverrouiller';

  @override
  String get unlockCost => 'Prix : 5 Coins';

  @override
  String get chapterUnlockedEnjoy => 'Déverrouillé ! Bonne lecture.';

  @override
  String get insufficientCoins => 'Pièces insuffisantes';

  @override
  String get insufficientCoinsBody =>
      'Solde insuffisant dans votre portefeuille. Voulez-vous aller à la boutique ?';

  @override
  String get goToStore => 'Aller à la boutique';

  @override
  String get tipSent => 'Pourboire envoyé !';

  @override
  String get supportAuthor => 'Soutenir l\'auteur';

  @override
  String get supportAuthorBody =>
      'Si vous avez aimé cette histoire, vous pouvez remercier l\'auteur en lui envoyant des Coins.';

  @override
  String get likes => 'J\'aime';

  @override
  String get comments => 'Commentaires';

  @override
  String get views => 'Vues';

  @override
  String get readingTime => 'Temps de lecture';

  @override
  String get offlineMode => 'Mode hors ligne';

  @override
  String get storyDownloadedOfflineMsg =>
      'Cette histoire est téléchargée. Vous pouvez commencer la lecture.';

  @override
  String get deleteOfflineData => 'Supprimer l\'histoire (Données hors ligne)';

  @override
  String get noInternetOrStoryNotFound =>
      'Pas d\'Internet ou histoire introuvable.';

  @override
  String get author => 'Auteur';

  @override
  String get noSummary => 'Pas de résumé.';

  @override
  String get summary => 'Description';

  @override
  String get characters => 'Héros';

  @override
  String get adultWarning => 'ADULTE (+18)';

  @override
  String get general => 'Général';

  @override
  String get copyrightUnknown => 'Droit d\'auteur non spécifié';

  @override
  String get startReading => 'Commencer la lecture';

  @override
  String get youMayAlsoLike => 'Vous aimerez aussi';

  @override
  String get cost5Coins => 'Prix : 5 Coins';

  @override
  String get chapterUnlockedMsg => 'Déverrouillé ! Bonne lecture.';

  @override
  String get tipSentMsg => 'Pourboire envoyé !';

  @override
  String get downloadCompleteMsg => 'Téléchargement terminé !';

  @override
  String get insufficientBalance => 'SOLDE INSUFFISANT';

  @override
  String get tipSentSuccess => 'POURBOIRE ENVOYÉ ! 🎉';

  @override
  String get chapterLockedTitle => 'Ce chapitre est verrouillé';

  @override
  String get chapterLockedDesc =>
      'Vous devez déverrouiller ce chapitre de la série Codex Original pour le lire.';

  @override
  String get unlockWith5Coins => 'Déverrouiller avec 5 Coins';

  @override
  String get addInlineComment => 'Ajouter commentaire à la ligne';

  @override
  String get commentedText => 'Texte commenté :';

  @override
  String get yourComment => 'Votre commentaire :';

  @override
  String get writeYourOpinion => 'Écrivez votre avis...';

  @override
  String get saveComment => 'Enregistrer le commentaire';

  @override
  String get inlineCommentSaved =>
      'Votre commentaire en ligne a été enregistré !';

  @override
  String get chapterComments => 'Commentaires du chapitre';

  @override
  String get inlineComments => 'Commentaires en ligne';

  @override
  String get beFirstToComment => 'Soyez le premier à commenter !';

  @override
  String get noInlineComments =>
      'Pas encore de commentaires en ligne. Sélectionnez du texte et appuyez sur le bouton de commentaire pour en ajouter !';

  @override
  String get writeChapterComment => 'Écrivez votre commentaire de chapitre...';

  @override
  String get commentSent => 'Commentaire envoyé !';

  @override
  String get appearanceSettings => 'Paramètres d\'apparence';

  @override
  String get theme => 'Thème';

  @override
  String get dayTheme => 'Jour';

  @override
  String get sepiaTheme => 'Sépia';

  @override
  String get nightTheme => 'Nuit';

  @override
  String get fontSize => 'Taille de police';

  @override
  String get fontType => 'Police';

  @override
  String get defaultFont => 'Par défaut';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'SOUTENIR L\'ÉCRIVAIN 🎁';

  @override
  String get supportWriterDesc =>
      'Vous pouvez remercier l\'auteur en lui envoyant des pièces.';

  @override
  String get editProfile => 'MODIFIER LE PROFIL';

  @override
  String get setProfilePic => 'Définir la photo de profil';

  @override
  String get setCoverPic => 'Définir la photo de couverture';

  @override
  String get usernameError =>
      'Le nom d\'utilisateur doit contenir au moins 4 caractères et pas d\'espace.';

  @override
  String get basicInfo => 'Informations de base';

  @override
  String get displayName => 'Nom d\'affichage';

  @override
  String get usernameLabel => 'Nom d\'utilisateur';

  @override
  String get bioLabel => 'Biographie';

  @override
  String get details => 'Détails';

  @override
  String get location => 'Localisation';

  @override
  String get birthDateLabel => 'Date de naissance';

  @override
  String get writingStyle => 'Style d\'écriture';

  @override
  String get website => 'Site Internet';

  @override
  String get favGenre => 'Genres favoris';

  @override
  String get updateFullStory => 'METTRE À JOUR TOUTE L\'HISTOIRE';

  @override
  String get updated => 'Mis à jour !';

  @override
  String get writerWallet => 'Portefeuille Auteur 💰';

  @override
  String get pleaseLogin => 'Veuillez vous connecter.';

  @override
  String get walletNotFound => 'Données du portefeuille introuvables.';

  @override
  String get activateWallet => 'Activer le portefeuille';

  @override
  String get totalEarnings => 'Gains totaux';

  @override
  String get earned => 'Gagné';

  @override
  String get commission => 'Commission';

  @override
  String get net => 'Filet';

  @override
  String get withdrawMoney => 'Retirer de l\'argent';

  @override
  String get lastTransactions => 'Dernières transactions';

  @override
  String get noTransactions => 'Pas encore de transactions.';

  @override
  String get boughtChapter => 'a acheté un chapitre';

  @override
  String get withdrawalRequest => 'Demande de retrait';

  @override
  String withdrawableAmount(double amount) {
    return 'Montant retirable : $amount ₺';
  }

  @override
  String get fullName => 'Nom et Prénom';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Montant (TL)';

  @override
  String get submitRequest => 'Envoyer la demande';

  @override
  String get requestReceived => 'Votre demande de retrait a été reçue !';

  @override
  String get newFollower => 'Nouveau abonné 🎉';

  @override
  String get startedFollowingYou => 'a commencé à vous suivre !';

  @override
  String get unfollow => 'NE PLUS SUIVRE';

  @override
  String get follow => 'SUIVRE';

  @override
  String get weeklyRank => 'CLASSEMENT HEBDOMADAIRE';

  @override
  String youAreRanked(int rank) {
    return 'VOUS ÊTES CLASSÉ #$rank';
  }

  @override
  String get readingStats => 'STATISTIQUES DE LECTURE';

  @override
  String get words => 'MOTS';

  @override
  String get books => 'LIVRES';

  @override
  String get points => 'POINTS';

  @override
  String get streak => 'SÉRIE';

  @override
  String get badgeCollection => 'COLLECTION DE BADGES';

  @override
  String get favGenres => 'GENRES AIMÉS';

  @override
  String get viewTable => 'VOIR TABLEAU';

  @override
  String get stories => 'HISTOIRES';

  @override
  String get boards => 'TABLEAUX';

  @override
  String get achievements => 'SUCCÈS';

  @override
  String get about => 'À PROPOS';

  @override
  String get addNewPhoto => 'AJOUTER NOUVELLE PHOTO';

  @override
  String get uploading => 'Chargement...';

  @override
  String get boardEmpty => 'TABLEAU VIDE';

  @override
  String get sharePhoto => 'PARTAGER PHOTO';

  @override
  String get writeDescription => 'Écrire une description...';

  @override
  String get fastUploadStarted => 'Téléchargement rapide démarré...';

  @override
  String get success => 'RÉUSSI !';

  @override
  String get deletePhotoWarning =>
      'Cette photo sera définitivement supprimée de votre tableau.';

  @override
  String get photoDeleted => 'Photo supprimée.';

  @override
  String get wordHunter => 'CHASSEUR DE MOTS';

  @override
  String get chapterBeast => 'BÊTE DES CHAPITRES';

  @override
  String get masterWriter => 'MAÎTRE ÉCRIVAIN';

  @override
  String get wordWizard => 'MAGICIEN DES MOTS';

  @override
  String get commentator => 'COMMENTATEUR';

  @override
  String get critic => 'CRITIQUE';

  @override
  String get phenomenon => 'PHÉNOMÈNE';

  @override
  String get explorer => 'EXPLORATEUR';

  @override
  String get streakCatcher => 'CHASSEUR DE SÉRIES';

  @override
  String get librarian => 'BIBLIOTHÉCAIRE';

  @override
  String noStoriesInCat(String category) {
    return 'Pas d\'histoires dans la catégorie \'$category\'.';
  }

  @override
  String get messages => 'Messages';

  @override
  String get noMessagesYet => 'Vous n\'avez pas encore de messages.';

  @override
  String get searchUser => 'Rechercher utilisateur...';

  @override
  String get userNotFound => 'Utilisateur introuvable';

  @override
  String get noChatHistory => 'Pas encore de messages. Dites bonjour ! 👋';

  @override
  String get photoMessage => '📷Photos';

  @override
  String get writeMessage => 'Écrire message...';

  @override
  String get rooms => 'Salons';

  @override
  String get pinnedMessages => 'Messages épinglés';

  @override
  String slowModeHint(int count) {
    return 'Mode lent (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Envoyer un message au salon # $roomName';
  }

  @override
  String get searchMessagesHint => 'Rechercher dans les messages...';

  @override
  String get channelType => 'Type de canal';

  @override
  String get generalChannel => 'général';

  @override
  String get announcementChannel => 'Annonce (Seuls les admins peuvent poster)';

  @override
  String get onlyAdminsCanPost =>
      'Dans ce canal, seuls les administrateurs peuvent poster.';

  @override
  String get channelName => 'Nom du canal';

  @override
  String get readingBuddy => 'Compagnon de lecture';

  @override
  String get matchModeClosed => 'Mode Match fermé';

  @override
  String get matchModeDesc =>
      'En activant le système de match, vous pouvez rencontrer des personnes qui lisent les mêmes livres que vous.\n\nVos photos et contenus intéressants apparaîtront sur votre carte.';

  @override
  String get startMatching => 'Commencer les matchs';

  @override
  String get whoAreYouLookingFor => 'Qui cherchez-vous ?';

  @override
  String get everyone => 'Tout le monde';

  @override
  String get matchFound => '🔥 MATCH !';

  @override
  String matchedWith(String name) {
    return 'Vous avez matché avec $name !';
  }

  @override
  String get startChattingDesc =>
      'Vous pouvez commencer à discuter sur l\'écran des chats.';

  @override
  String get keepSwiping => 'Continuer à swiper';

  @override
  String get writeMessageBtn => 'Écrire message';

  @override
  String get noOneLeft =>
      'Il ne reste plus personne avec qui matcher pour le moment.';

  @override
  String noOneInCat(String category) {
    return 'Personne trouvé dans la catégorie $category.';
  }

  @override
  String get resetHistoryRetry => 'Réinitialiser l\'historique et réessayer';

  @override
  String get sameBookReason => 'Lit le même livre 📖';

  @override
  String get commonInterestsReason => 'Intérêts communs 🎭';

  @override
  String get discoverNewReason => 'Découvrir quelqu\'un de nouveau 👋';

  @override
  String get myLibrary => 'MA BIBLIOTHÈQUE';

  @override
  String get downloads => 'TÉLÉCHARGEMENTS';

  @override
  String get libraryEmpty =>
      'Votre bibliothèque est vide.\nAjoutez de nouvelles histoires depuis Découvrir !';

  @override
  String get downloadsEmpty =>
      'Pas d\'histoire téléchargée.\nVous pouvez en télécharger dans les détails de l\'histoire.';

  @override
  String get deletingAllNotifications =>
      'Suppression de toutes vos notifications...';

  @override
  String get noNotificationsToDelete =>
      'Il n\'y a pas de notification à supprimer.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count notifications supprimées avec succès.';
  }

  @override
  String deleteError(String error) {
    return 'Erreur lors de la suppression : $error';
  }

  @override
  String get notifications => 'Notifications';

  @override
  String get deleteAllConfirm => 'Tout supprimer';

  @override
  String get deleteAllWarning =>
      'Êtes-vous sûr de vouloir supprimer toutes les notifications ?';

  @override
  String get profileInfoMissing =>
      'Information de profil manquante. Erreur d\'enregistrement de notification.';

  @override
  String get noNotifications => 'Pas encore de notifications.';

  @override
  String get newChapterPrefix => 'Nouveau chapitre : ';

  @override
  String get newInlineCommentTitle => 'Nouveau commentaire en ligne 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name a commenté votre sélection.';
  }

  @override
  String get deleteAccountWarning =>
      'Vous pouvez récupérer votre compte si vous vous reconnectez sous 30 jours.\nAu bout de 30 jours, toutes vos données seront DÉFINITIVEMENT SUPPRIMÉES.';

  @override
  String get continueBtn => 'CONTINUER';

  @override
  String get securityCheck => 'CONTRÔLE DE SÉCURITÉ';

  @override
  String get enterPasswordConfirm =>
      'Veuillez entrer votre mot de passe pour confirmer l\'opération.';

  @override
  String get verificationRequest => 'DEMANDE DE VÉRIFICATION';

  @override
  String get verificationRequestDesc =>
      'Confirmez-vous que votre compte est original et notable ?\n\nLorsque vous envoyez la demande, un ticket sera créé dans le panneau d\'administration.';

  @override
  String get submitApplication => 'ENVOYER LA DEMANDE';

  @override
  String get applicationSent => 'Votre demande a été envoyée avec succès !';

  @override
  String get verifiedAccount => 'COMPTE VÉRIFIÉ';

  @override
  String get applicationUnderReview => 'DEMANDE EN COURS D\'EXAMEN';

  @override
  String get requestVerification => 'DEMANDER VÉRIFICATION';

  @override
  String get account => 'COMPTE';

  @override
  String get logout => 'DÉCONNEXION';

  @override
  String get codexStore => 'Boutique Codex 💎';

  @override
  String get webPaymentNotSupported =>
      'Le paiement n\'est pas supporté sur la version Web';

  @override
  String get useMobileForCoins =>
      'Pour acheter des pièces ou regarder des publicités, veuillez\nutiliser notre application mobile.';

  @override
  String get paymentFailed => 'Le paiement a échoué.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Succès ! $amount pièces chargées.';
  }

  @override
  String get freeCoin => 'Pièce gratuite';

  @override
  String get watchAdEarnCoin => 'Regardez une pub, gagnez 1 pièce !';

  @override
  String get watch => 'REGARDER';

  @override
  String get googlePlayPackages => 'Packs Google Play';

  @override
  String get appStorePackages => 'Packs App Store';

  @override
  String get productNotFound => 'Produit introuvable.';

  @override
  String get storeConnectionFailed => 'La connexion à la boutique a échoué.';

  @override
  String get leaderboard => 'Classement 🏆';

  @override
  String get metricWord => 'Mots';

  @override
  String get metricRating => 'Évaluation';

  @override
  String get metricFollower => 'Abonnés';

  @override
  String shareImageText(String url) {
    return 'Découvrez ce visuel sur l\'application Codex : $url';
  }

  @override
  String get ended => 'FINI';

  @override
  String get continueReadingBtn => 'Continuer la lecture';

  @override
  String get newMatchGreeting => 'Un nouveau match ! Dites bonjour 👋';

  @override
  String get ongoing => 'En cours';

  @override
  String get newStory => 'Nouvelle histoire';

  @override
  String get categorySelectLabel => 'Choix de catégorie';

  @override
  String get youngAdult => 'Jeune Adulte';

  @override
  String get newAdult => 'Nouvel Adulte';

  @override
  String get adult => 'Adulte';

  @override
  String get createStoryTitle => 'Créer histoire';

  @override
  String get createButton => 'Créer';

  @override
  String get coverSelect => 'Choisir couverture';

  @override
  String get pickCategory => 'Choisir catégorie';

  @override
  String get addCharacterLabel => 'Ajouter personnage';

  @override
  String get targetAudienceLabel => 'Public cible';

  @override
  String get descriptionIntroLabel => 'Texte de présentation';

  @override
  String get aiIntroButton => 'Rédiger présentation avec l\'IA';

  @override
  String get introHint => 'Présentez brièvement votre histoire aux lecteurs...';

  @override
  String get addTagLabel => 'Ajouter tag';

  @override
  String get copyrightsLabel => 'Droits d\'auteur';

  @override
  String get copyrightTypeLabel => 'Type de droit d\'auteur';

  @override
  String get copyrightAcceptLabel =>
      'J\'accepte les droits d\'auteur et les règles.';

  @override
  String get searchHint => 'Rechercher livre, sujet ou tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Rechercher dans la catégorie $categoryName...';
  }

  @override
  String get works => 'Travaux';

  @override
  String get woman => 'Femme';

  @override
  String get man => 'Homme';

  @override
  String get startChatting => 'Commencer discussion';

  @override
  String get matchScreenTitle => 'Écran de match';

  @override
  String get filter => 'Filtrer';

  @override
  String get noMatchesLeft => 'Plus aucun match restant';

  @override
  String noMatchesFilter(String gender) {
    return 'Aucun match dans la catégorie $gender';
  }

  @override
  String get resetHistory => 'Réinitialiser historique';

  @override
  String get notSpecified => 'Non spécifié';

  @override
  String get catAction => 'Action';

  @override
  String get catSciFi => 'Science-Fiction';

  @override
  String get catDystopia => 'Dystopie';

  @override
  String get catFantasy => 'Fantaisie';

  @override
  String get catTeen => 'Fiction ado';

  @override
  String get catChickLit => 'Littérature féminine';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Mystère';

  @override
  String get catHorror => 'Horreur';

  @override
  String get catWerewolf => 'Loup-garou';

  @override
  String get catNonFiction => 'Non-fiction';

  @override
  String get catHumor => 'Humour';

  @override
  String get catParanormal => 'paranormal';

  @override
  String get catRomance => 'Romance';

  @override
  String get catSpiritual => 'Spirituel';

  @override
  String get catPoetry => 'Poésie';

  @override
  String get catHistorical => 'Fiction historique';

  @override
  String get catVampire => 'Vampire';

  @override
  String get catLiterary => 'Fiction littéraire';

  @override
  String get catFanfic => 'Fanfiction';

  @override
  String get catDrama => 'Drame';

  @override
  String get catFuturistic => 'Futuriste';

  @override
  String get catClassics => 'Classiques mondiaux';

  @override
  String get catBiography => 'Biographie / Autobiographie';

  @override
  String get catPhilosophy => 'Philosophie';

  @override
  String get catNovella => 'Nouvelle';

  @override
  String get cantStopReading => 'Vous ne pourrez plus vous arrêter de lire';

  @override
  String get home => 'Accueil';

  @override
  String get explore => 'Découvrir';

  @override
  String get write => 'Écrire';

  @override
  String get library => 'Bibliothèque';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Auteurs de la semaine';

  @override
  String get downloaded => 'Téléchargés';

  @override
  String get emptyLibrary =>
      'Votre bibliothèque est vide. Vous pouvez ajouter de nouvelles histoires depuis l\'onglet Découvrir.';

  @override
  String get emptyDownloads => 'Pas encore d\'histoire téléchargée.';

  @override
  String get sendTip => 'Envoyer un pourboire';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'abonnés';

  @override
  String get following => 'Abonnements';

  @override
  String get readingLists => 'COLLECTIONS';

  @override
  String get aboutMe => 'À propos';

  @override
  String get joined => 'Date d\'adhésion';

  @override
  String get logOut => 'DÉCONNEXION';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get noWorksYet => 'Aucun travail partagé pour le moment.';

  @override
  String get noReadingLists => 'Aucune liste de lecture créée pour le moment.';

  @override
  String get editProfileTitle => 'Modifier le profil';

  @override
  String get changeProfilePhoto => 'Changer photo de profil';

  @override
  String get changeCoverPhoto => 'Changer photo de couverture';

  @override
  String get enterUsername => 'Entrez un nom d\'utilisateur';

  @override
  String get bioHint => 'Parlez un peu de vous...';

  @override
  String get websiteHint => 'Site web ou lien social';

  @override
  String get locationHint => 'Ville, Pays';

  @override
  String get saveChanges => 'Enregistrer modifications';

  @override
  String get profileUpdated => 'Profil mis à jour avec succès !';

  @override
  String get uploadingImage => 'Téléchargement de la photo...';

  @override
  String get imageUploadError =>
      'Une erreur est survenue lors du téléchargement de la photo.';

  @override
  String get enterValidUrl => 'Veuillez entrer une adresse Internet valide.';

  @override
  String get createdBoards => 'Tableaux créés';

  @override
  String get earnedBadges => 'Badges gagnés';

  @override
  String get totalPoints => 'Total points';

  @override
  String get userBio => 'Biographie utilisateur';

  @override
  String get noBadgesYet => 'Aucun badge gagné pour le moment.';

  @override
  String get supportButton => 'Soutenir';

  @override
  String get sendGift => 'Envoyer cadeau';

  @override
  String get gift => 'Cadeau';

  @override
  String get supportConfirmTitle => 'Soutenir l\'auteur';

  @override
  String get supportConfirmMsg =>
      'Voulez-vous envoyer des Coins pour soutenir cette histoire ?';

  @override
  String get giftSentThanks => 'Merci pour votre soutien ! 🎁';

  @override
  String get onlineStatus => 'En ligne';

  @override
  String get offlineStatus => 'Hors ligne';

  @override
  String get typingStatus => 'Écrit...';

  @override
  String lastSeen(String time) {
    return 'Vu pour la dernière fois : $time';
  }

  @override
  String get typeSomething => 'Écrire quelque chose...';

  @override
  String get deleteChatTitle => 'Supprimer discussion';

  @override
  String get deleteChatConfirm =>
      'Cette discussion sera définitivement supprimée. Êtes-vous sûr ?';

  @override
  String get blockUserTitle => 'Bloquer l\'utilisateur';

  @override
  String get blockUserConfirm =>
      'Êtes-vous sûr de vouloir bloquer cet utilisateur ?';

  @override
  String get muteNotifications => 'Sourdine notifications';

  @override
  String get unmuteNotifications => 'Activer notifications';

  @override
  String get yesterday => 'Hier';

  @override
  String get audioMessage => 'Message vocal';

  @override
  String get videoMessage => 'Vidéo';

  @override
  String get fileMessage => 'Fichier';

  @override
  String get markAllRead => 'Tout marquer comme lu';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get notificationSettings => 'Paramètres de notification';

  @override
  String newFollowerNotif(String name) {
    return '$name a commencé à vous suivre.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name a aimé votre histoire : $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name a commenté votre histoire.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Un nouveau chapitre est paru dans \"$storyTitle\" !';
  }

  @override
  String get systemMessage => 'Message système';

  @override
  String get earlier => 'Précédents';

  @override
  String get newNotif => 'Nouveau';

  @override
  String get monthlyRank => 'Classement mensuel';

  @override
  String get allTimeRank => 'Tout temps';

  @override
  String get topWriters => 'Meilleurs auteurs';

  @override
  String get topReaders => 'Plus grands lecteurs';

  @override
  String get rankColumn => 'Rang';

  @override
  String get scoreColumn => 'Point';

  @override
  String get userColumn => 'Utilisateur';

  @override
  String get retention => 'Fidélité';

  @override
  String get audience => 'Public';

  @override
  String get avgReadingTime => 'Temps de lecture moy.';

  @override
  String get readerRetention => 'Fidélité lecteur';

  @override
  String get ageGroups => 'Tranches d\'âge';

  @override
  String get dailyReadsTitle => 'Lecture quotidienne (14 derniers jours)';

  @override
  String get noDailyData => 'Aucune donnée quotidienne pour le moment.';

  @override
  String get dailyDataDesc =>
      'Vous verrez ici un graphique par date dès que les lectures commenceront.';

  @override
  String get noReadingData => 'Aucune donnée de lecture pour le moment.';

  @override
  String get readingDataDesc =>
      'Un graphique sera généré au fur et à mesure que les lecteurs liront les chapitres.';

  @override
  String get realReadingStats => 'Nombres réels de lecture par chapitre';

  @override
  String get noAudienceData => 'Pas assez de données sur le public.';

  @override
  String get audienceDataDesc =>
      'Ces données se formeront au fur et à mesure que votre public s\'agrandira.';

  @override
  String get writerSubscription => 'Abonnement auteur';

  @override
  String get subscribe => 'S\'ABONNER';

  @override
  String get subscribed => 'Abonné';

  @override
  String subscriptionInfo(int amount) {
    return 'Abonnement : $amount Coin / Mois';
  }

  @override
  String get subscribeConfirm => 'Voulez-vous vous abonner ?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Soutenez l\'auteur $name en vous abonnant mensuellement.\n\nCoût : $amount Coin';
  }

  @override
  String get insufficientCoinsSub =>
      'Solde insuffisant. Voulez-vous aller à la boutique ?';

  @override
  String get subscriptionSuccess => 'Abonnement réussi !';

  @override
  String get subscriptionRevenue => 'Revenu d\'abonnement';

  @override
  String get shareQuote => 'Partager la citation';

  @override
  String get shareAsImage => 'Partager comme image';

  @override
  String get shareOnInstagram => 'Partager';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Une citation de l\'histoire $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'DEMANDER ABONNEMENT';

  @override
  String get subscriptionActive => 'ABONNEMENT ACTIF';

  @override
  String get subscriptionPending => 'ABONNEMENT EN EXAMEN';

  @override
  String get subscriptionDialogTitle => 'DEMANDE D\'ABONNEMENT';

  @override
  String get subscriptionRequirementMsg =>
      'Pour obtenir des revenus et ouvrir l\'abonnement, vous devez remplir ces conditions :';

  @override
  String get subscriptionRequirement1 => 'Publier au moins 1 livre';

  @override
  String get subscriptionRequirement2 => '10 000 lectures totales';

  @override
  String get verificationRequirement3 => '1 000 abonnés';

  @override
  String get verificationRequirementMsg =>
      'Pour le badge de vérification (Badge bleu), vous devez remplir ces conditions :';

  @override
  String get verificationApply => 'DEMANDER VÉRIFICATION';

  @override
  String get verificationPending => 'VÉRIFICATION EN COURS D\'EXAMEN';

  @override
  String get verificationActive => 'COMPTE VÉRIFIÉ';

  @override
  String get sendApplication => 'ENVOYER LA DEMANDE';

  @override
  String get cleanupFeatured => 'NETTOYER ENREGISTREMENTS INVALIDES';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count enregistrements invalides ont été nettoyés de la vitrine.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Abonnez-vous à $name !';
  }

  @override
  String get subscribeBenefit =>
      'Accédez à du contenu exclusif et soutenez votre auteur.';

  @override
  String get startSubscription => 'DÉMARRER ABONNEMENT';

  @override
  String get searchPlaceholder => 'Rechercher livre ou auteur...';

  @override
  String get noResultsFound => 'Aucun résultat trouvé.';

  @override
  String get offlineSyncError =>
      'Les données hors ligne n\'ont pas pu être synchronisées.';

  @override
  String get minWithdrawLimit => 'Limite de retrait minimum';

  @override
  String get minWithdrawLimitShort => 'Retrait min.';

  @override
  String get insufficientLimit => 'Limite insuffisante';

  @override
  String get giftAndSales => 'Cadeaux & Ventes de chapitres';

  @override
  String get subscriptionEarnings => 'Revenus d\'abonnements';

  @override
  String get grossEarnings => 'Gain brut :';

  @override
  String get deductionRate => 'Taux de déduction :';

  @override
  String get netEarnings => 'Gain net :';

  @override
  String get subscriptionIncome => 'Revenu d\'abonnement';

  @override
  String get chapterSaleIncome => 'Revenu vente chapitre';

  @override
  String get unknownReader => 'Lecteur inconnu';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / ID de portefeuille';

  @override
  String get sponsoredAd => 'Publicité sponsorisée';

  @override
  String get adDescription =>
      'Supprimez les pubs en prenant la version Premium !';

  @override
  String get lookNow => 'Regarder maintenant';

  @override
  String crossedPathMsg(String roadName) {
    return 'Vos chemins se sont croisés sur l\'avenue $roadName';
  }

  @override
  String get reportUser => 'Signaler l\'utilisateur';

  @override
  String get reportReasonDesc => 'Veuillez indiquer le motif du signalement :';

  @override
  String get reason => 'Raison...';

  @override
  String get userUnblocked => 'Blocage utilisateur levé';

  @override
  String get youBlockedThisUser => 'Vous avez bloqué cet utilisateur';

  @override
  String get editMessage => 'Modifier';

  @override
  String get deleteMessage => 'Supprimer message';

  @override
  String get replyMessage => 'Répondre';

  @override
  String get messageDeleted => 'Ce message a été supprimé';

  @override
  String get messageEdited => '(modifié)';

  @override
  String get you => 'Vous';

  @override
  String get privacyPolicyTitle => 'POLITIQUE DE CONFIDENTIALITÉ';

  @override
  String get termsOfUseTitle => 'CONDITIONS D\'UTILISATION';

  @override
  String get privacyPolicyContent =>
      'POLITIQUE DE CONFIDENTIALITÉ\nDernière mise à jour : 27.12.2025\n\n1. INTRODUCTION\nCodex (\"Application\", \"Nous\"), s\'engage à protéger la vie privée de nos utilisateurs (\"Utilisateur\", \"Vous\"). Cette politique de confidentialité explique en détail comment vos données personnelles sont collectées, traitées, stockées et partagées lorsque vous utilisez notre application mobile.\n\n2. DONNÉES COLLECTÉES\nPour offrir et améliorer nos services, nous collectons les types de données suivants :\n\nA. Informations que vous fournissez :\n• Informations de compte : Adresse e-mail, nom d\'utilisateur, mot de passe (crypté) et photo de profil fournis lors de l\'inscription.\n• Contenu utilisateur (UGC) : Histoires que vous écrivez, livres, contenus de chapitres, commentaires, commentaires en ligne et listes de lecture créées.\n• Communication : Correspondances avec notre équipe de support.\n\nB. Informations collectées automatiquement :\n• Informations sur l\'appareil : Modèle d\'appareil, version du système d\'exploitation, identifiants uniques (Device ID), adresse IP.\n• Données d\'utilisation : Temps de lecture, pages consultées, clics, interactions et mouvements dans l\'application.\n• Données de localisation : Des données de localisation générales (pays/ville) peuvent être utilisées à des fins analytiques (pas de suivi GPS précis).\n\n3. FINALITÉ DE L\'UTILISATION DES DONNÉES\nNous utilisons les données collectées pour les buts suivants :\n• Prestation de service : Fournir les fonctions de base (lecture/écriture).\n• Personnalisation : Suggérer des livres adaptés à vos goûts et afficher des publicités.\n• Sécurité : Prévenir la fraude, bloquer les spams et sécuriser les comptes.\n• Analyse : Mesurer la performance et corriger les erreurs.\n• Obligations légales : Répondre aux demandes de la loi.\n\n4. SERVICES TIERS ET PARTAGE\nVos données peuvent être partagées avec les fournisseurs tiers de confiance suivants pour le fonctionnement :\n\n• Google Firebase :\n  - Authentication : Pour la sécurité de l\'authentification.\n  - Firestore & Storage : Pour stocker vos données et images dans le cloud.\n  - Analytics : Pour analyser anonymement les statistiques.\n  - Crashlytics : Pour examiner les rapports de plantage.\n\n• Google AdMob :\n  - Utilise les identifiants publicitaires (Advertising ID) pour proposer des pubs personnalisées.\n\n5. SÉCURITÉ DES DONNÉES\nVos données sont protégées par des protocoles standard (cryptage SSL/TLS) et stockées sur les serveurs sécurisés de Firebase. Cependant, aucune transmission sur Internet n\'est garantie à 100%.\n\n6. CONFIDENTIALITÉ DES ENFANTS\nNotre application ne s\'adresse pas aux moins de 13 ans. Si nous apprenons avoir collecté des données de moins de 13 ans, nous les supprimerons immédiatement.\n\n7. SUPPRESSION DES DONNÉES (SUPPRESSION DE COMPTE)\nLes utilisateurs peuvent supprimer définitivement leur compte via les Paramètres. Ce processus est irréversible et supprime ou anonymise tous les contenus.\n\n8. CONTACT\nE-mail : hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'CONDITIONS D\'UTILISATION (EULA)\nDernière mise à jour : 27.12.2025\n\n1. PARTIES ET ACCEPTATION\nCes conditions sont un contrat liant tout utilisateur de l\'application Codex (\"Société\"). En utilisant l\'application, vous acceptez ces termes.\n\n2. SÉCURITÉ DU COMPTE\n• L\'utilisateur est responsable de la sécurité de son compte.\n• Le partage de mot de passe est interdit.\n• On ne peut pas créer de compte au nom d\'un tiers ou imiter un compte.\n\n3. POLITIQUE DE CONTENU ET COMPORTEMENT (UGC)\nCodex permet la création de contenu. Les actions suivantes sont STRICTEMENT INTERDITES et mènent au bannissement :\n\nA. Contenus interdits :\n• Discours de haine : Discrimination ou insulte raciale, religieuse, de genre ou d\'orientation sexuelle.\n• Violence et harcèlement : Menaces, harcèlement, incitation au suicide ou violence extrême.\n• Pornographie : Contenu sexuel ou abus sur mineur.\n• Activités illégales : Drogues, armes ou incitation au crime.\n\nB. Spam et manipulation :\n• Commentaires répétitifs ou faux nombres de lectures.\n\n4. PROPRIÉTÉ INTELLECTUELLE\n• Droits d\'auteur : Les droits des histoires et livres écrits sur Codex VOUS APPARTIENNENT À 100%. Codex ne revendique aucune propriété.\n• Licence : En téléchargeant votre contenu, vous donnez à Codex une licence mondiale gratuite pour afficher, publier et stocker ce contenu dans l\'app.\n• Plagiat : Copier l\'œuvre d\'un tiers est interdit. Le contenu sera supprimé et le compte pourra être fermé.\n\n5. ABONNEMENT ET PRODUITS VIRTUELS (COIN)\n• Système de Coins : Les Coins sont des produits virtuels, pas une monnaie réelle.\n• Remboursement : Pas de remboursement possible pour les produits numériques.\n• Revenus : Les auteurs peuvent demander le retrait de leurs gains selon les seuils fixés.\n\n6. EXONÉRATION\nL\'application est fournie \"EN L\'ÉTAT\". Codex ne garantit pas l\'absence d\'erreurs ou de pertes de données.\n\n7. MODIFICATIONS\nCodex peut mettre à jour ces termes à tout moment.';

  @override
  String get genreTraveler => 'Voyageur de genres';

  @override
  String get marathonRunner => 'Marathonien';

  @override
  String get speedReader => 'Consommateur rapide';

  @override
  String get libraryWorm => 'Rat de bibliothèque';

  @override
  String get loyalReader => 'Lecteur fidèle';

  @override
  String get consistencyKing => 'Modèle de constance';

  @override
  String get bestSeller => 'Best-seller';

  @override
  String get lordOfWords => 'Seigneur des mots';

  @override
  String get firstStep => 'Premier pas';

  @override
  String get sharer => 'Partageur';

  @override
  String get patron => 'Mécène';

  @override
  String get founder => 'Membre fondateur';

  @override
  String get level => 'Niveau';

  @override
  String get locked => 'VERROUILLÉ';

  @override
  String get writersOfTheDay => 'Auteurs du jour';

  @override
  String get noCommentsYet => 'Pas encore de commentaires.';

  @override
  String get storyWorld => 'Monde de l\'histoire';

  @override
  String get exploreStoryWorld => 'Explorer le monde de l\'histoire';

  @override
  String get worldAndGlossary => 'Monde & Glossaire';

  @override
  String get timeline => 'Chronologie';

  @override
  String get addCharacter => 'Ajouter personnage';

  @override
  String get editCharacter => 'Modifier personnage';

  @override
  String get charNameLabel => 'Nom';

  @override
  String get charRoleLabel => 'Rôle (Ex : Personnage principal)';

  @override
  String get charDescLabel => 'Caractéristiques/Personnalité';

  @override
  String get noCharactersYet => 'Pas encore de personnages ajoutés.';

  @override
  String get unnamed => 'Sans nom';

  @override
  String get newEntry => 'Nouvelle entrée';

  @override
  String get termNameLabel => 'Terme/Nom';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get typeLocation => 'Lieu';

  @override
  String get typeTerm => 'Terme';

  @override
  String get typeLocationLabel => 'Lieu';

  @override
  String get typeTermLabel => 'Terme';

  @override
  String get typeItem => 'Objet';

  @override
  String get typeMagic => 'Magie/Pouvoir';

  @override
  String get noDescription => 'Aucune description trouvée.';

  @override
  String get addEvent => 'Ajouter événement';

  @override
  String get eventHint => 'Quel est l\'événement ?';

  @override
  String get addToPlaylist => 'Ajouter à la liste';

  @override
  String get createPlaylist => 'Créer nouvelle liste';

  @override
  String get playlistNameHint =>
      'Nom de la liste (Ex : Meilleures histoires d\'horreur)';

  @override
  String get noPlaylists => 'Vous n\'avez pas encore de liste.';

  @override
  String get noPublicPlaylists => 'Cet utilisateur n\'a pas de liste publique.';

  @override
  String get addedToPlaylist => 'Ajouté à la liste';

  @override
  String get removedFromPlaylist => 'Retiré de la liste';

  @override
  String get deletePlaylistQuestion =>
      'Êtes-vous sûr de vouloir supprimer cette liste de lecture ?';

  @override
  String get discussionTitle => 'Discussion';

  @override
  String get discussionPlaceholder => 'Partagez vos idées...';

  @override
  String get globalFeed => 'Découvrir';

  @override
  String get followingFeed => 'Vos abonnements';

  @override
  String get repost => 'Repartager';

  @override
  String get reply => 'Répondre';

  @override
  String get loadMore => 'Voir plus';

  @override
  String characterLimit(int count) {
    return 'Restant : $count';
  }

  @override
  String get reposted => 'Repartagé';

  @override
  String get discussionDetailTitle => 'Détail de la discussion';

  @override
  String get discussionDeleted => 'Cette discussion a été supprimée.';

  @override
  String get commentsTitle => 'Commentaires';

  @override
  String get noComments => 'Pas encore de commentaires.';

  @override
  String get writeComment => 'Écrire un commentaire...';

  @override
  String replyingTo(String userName) {
    return 'Répondre à $userName';
  }

  @override
  String get hintReply => 'Votre réponse...';

  @override
  String get hintComment => 'Commentez...';

  @override
  String get selectStory => 'Choisir histoire';

  @override
  String get searchBook => 'Chercher livre...';

  @override
  String get noResults => 'Aucun résultat trouvé.';

  @override
  String get anonymous => 'Anonyme';

  @override
  String get emptyFollowing => 'Le flux d\'abonnements est vide.';

  @override
  String get quoteShared => 'Citation partagée !';

  @override
  String get quote => 'Citer';

  @override
  String get quoteSubtitle => 'Partager avec un commentaire';

  @override
  String get reportReason => 'Raison du signalement...';

  @override
  String get writeSomething => 'Écrire quelque chose...';

  @override
  String get authorLabel => 'Auteur';

  @override
  String get readButton => 'LIRE';

  @override
  String shareText(String content) {
    return '$content \n\nPartagé sur l\'application Codex.';
  }

  @override
  String get timeJustNow => 'À l\'instant';

  @override
  String timeMinutes(int count) {
    return 'il y a $count minutes';
  }

  @override
  String timeHours(int count) {
    return 'il y a $count heures';
  }

  @override
  String timeDays(int count) {
    return 'il y a $count jours';
  }

  @override
  String get popularSearches => 'Recherches populaires';

  @override
  String get discussionsTab => 'Discussions';

  @override
  String get booksTab => 'Livres';

  @override
  String get noDiscussionFound => 'Aucune discussion correspondante trouvée.';

  @override
  String get incomeSection => 'Gains et demandes';

  @override
  String get blockUser => 'Utilisateurs bloqués';

  @override
  String get noBlockedUsers => 'Personne de bloqué.';

  @override
  String get unblockSuccess => 'Le blocage de l\'utilisateur a été levé.';

  @override
  String get userBlocked => 'Utilisateur bloqué';

  @override
  String get reportSent => 'Votre signalement a été transmis.';

  @override
  String get userBlockedDescription =>
      'Vous ne pouvez pas voir le contenu de ce profil car vous avez bloqué cet utilisateur.';

  @override
  String get unblockUserCapital => 'DÉBLOQUER';

  @override
  String get addToList => 'Ajouter à la liste';

  @override
  String get createNewList => 'Créer nouvelle liste';

  @override
  String get listNameHint => 'Nom de la liste (Ex : Histoires tristes)';

  @override
  String get noListsYet => 'Vous n\'avez pas encore de liste.';

  @override
  String get untitledList => 'Liste sans titre';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get noTrendingTags => 'Pas encore de tendance';

  @override
  String get quickSearch => 'Recherche rapide';

  @override
  String get trendingTitle => 'Tendances pour vous';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get usernameAlreadyExists =>
      'Ce nom d\'utilisateur est déjà pris, veuillez en essayer un autre.';

  @override
  String get googleAccountRestored =>
      'Votre ancien compte a été restauré avec succès.';

  @override
  String get ageRequiredForGoogle =>
      'Veuillez choisir votre date de naissance pour continuer.';

  @override
  String get emailAlreadyInUse =>
      'Cette adresse e-mail est déjà utilisée par un autre compte.';

  @override
  String get weakPassword =>
      'Mot de passe trop faible. Veuillez choisir un mot de passe plus fort.';

  @override
  String get passwordWrong => 'Le mot de passe saisi est incorrect.';

  @override
  String get logoutConfirmation =>
      'Êtes-vous sûr de vouloir vous déconnecter ?';

  @override
  String get pioneerBadge => 'Pionnier';

  @override
  String get pioneerBadgeDesc => 'Membre de la première période de Codex';

  @override
  String registrationRank(int rank) {
    return 'Rang d\'inscription : $rank';
  }

  @override
  String get verifiedBadge => 'Vérifié';

  @override
  String get verifiedBadgeDesc => 'Auteur vérifié';

  @override
  String get wordHunterDesc => 'A trouvé 10 000 mots';

  @override
  String get chapterBeastDesc => 'A lu 50 chapitres';

  @override
  String get genreTravelerDesc => 'A lu dans 5 genres différents';

  @override
  String get marathonRunnerDesc => 'A lu pendant 3 heures sans interruption';

  @override
  String get speedReaderDesc => 'A fini un livre en un jour';

  @override
  String get libraryWormDesc => 'A ajouté 20 livres à sa bibliothèque';

  @override
  String get loyalReaderDesc => 'S\'est connecté 7 jours de suite';

  @override
  String get consistencyKingDesc => 'A écrit chaque jour pendant un mois';

  @override
  String get bestSellerDesc => 'A atteint 1 000 lecteurs';

  @override
  String get lordOfWordsDesc => 'A écrit plus de 100 000 mots';

  @override
  String get firstStepDesc => 'A publié sa première histoire';

  @override
  String get sharerDesc => 'A partagé 10 histoires avec des amis';

  @override
  String get patronDesc => 'A soutenu un auteur avec des jetons';

  @override
  String get founderDesc => 'L\'un des 100 premiers membres';

  @override
  String get like => 'Aimer';

  @override
  String get nope => 'Passer';

  @override
  String get superLike => 'Super J\'aime';

  @override
  String get swipeLimitReached => 'Limite quotidienne atteinte !';

  @override
  String get hour => 'heure';

  @override
  String get minute => 'min';

  @override
  String get second => 'seconde';

  @override
  String get charImageLabel => 'Image du personnage';

  @override
  String get editEntry => 'Modifier l\'entrée';

  @override
  String get type => 'Genre';

  @override
  String get noEntriesYet => 'Pas encore d\'entrée.';

  @override
  String get editEvent => 'Modifier l\'événement';

  @override
  String get noEventsYet => 'Pas encore d\'événement.';

  @override
  String get search => 'Chercher';

  @override
  String get matureContentInfo =>
      'Cette histoire contient-elle du contenu adulte (violence, argot ou sexualité) ?';

  @override
  String get freeChaptersCount => 'Nombre de chapitres gratuits';

  @override
  String get storyTitleHint => 'Donnez un titre à votre histoire...';

  @override
  String get freeChaptersCountLabel => 'Nombre de chapitres gratuits';

  @override
  String get storySummaryHint =>
      'Écrivez un court résumé pour attirer les lecteurs.';

  @override
  String get trending => 'Tendances';

  @override
  String get newLabel => 'NOUVEAU';

  @override
  String get mostPopularWork => 'Son œuvre la plus populaire';

  @override
  String get joinedAt => 'Date d\'adhésion';

  @override
  String get socialMedia => 'Réseaux sociaux';

  @override
  String get months => 'mois';

  @override
  String get paymentMethodInfo => 'Information sur le mode de paiement';

  @override
  String get paymentMethodHint => 'Choisir ou ajouter un mode de paiement';

  @override
  String get systemDeduction => 'Déduction système';

  @override
  String get popularFeed => 'Flux populaire';

  @override
  String get discussionSearchHint => 'Chercher livre, sujet ou tag...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voir $count réponses',
      one: 'Voir 1 réponse',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Histoires',
      one: '1 Histoire',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Découvrez la liste \'$name\' ! Elle contient $count histoires.';
  }

  @override
  String get sharePost => 'Partager';

  @override
  String get noDiscussions => 'Pas encore de bruit. Rompez le silence !';

  @override
  String get social => 'Sociale';

  @override
  String get system => 'Système';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get unblockUser => 'Débloquer';

  @override
  String get charactersLabel => 'Personnages';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get startDiscussion => 'Démarrer discussion';

  @override
  String get reportPost => 'Signaler';

  @override
  String get legalSection => 'Légal';

  @override
  String get noTrending => 'Aucune tendance pour le moment';

  @override
  String get amount => 'Montant';

  @override
  String get invalidFeaturedCleared =>
      'Les enregistrements invalides de la vitrine ont été nettoyés.';

  @override
  String get blockConfirmation =>
      'Êtes-vous sûr de vouloir bloquer cet utilisateur ?';

  @override
  String get recommendationsForYou => 'Suggestions pour vous';

  @override
  String get noRecommendations => 'Aucune suggestion pour le moment.';

  @override
  String get noStoriesFound => 'Aucune histoire trouvée.';

  @override
  String get users => 'Utilisateurs';

  @override
  String get searchForUsers => 'Écrivez pour chercher des utilisateurs...';

  @override
  String get noUsersFound => 'Utilisateur introuvable.';

  @override
  String get requests => 'Demandes';

  @override
  String get matches => 'Matchs';

  @override
  String get noMatchesYet => 'Aucun match pour le moment.';

  @override
  String get selected => 'Sélectionné';

  @override
  String get mostLikedChapter => 'Chapitre le plus aimé';

  @override
  String get cantMessage => 'Vous ne pouvez pas envoyer de message';

  @override
  String get copy => 'Copier';

  @override
  String get addSection => 'Ajouter section';

  @override
  String get popularTags => 'Tags populaires';

  @override
  String get writerStats => 'Statistiques auteur';

  @override
  String get mustLogin => 'Vous devez vous connecter';

  @override
  String get readyToExploreWorld => 'Prêt à explorer de nouveaux mondes ?';

  @override
  String get viewWorld => 'Voir le monde';

  @override
  String get resume => 'Reprendre';

  @override
  String get finish => 'Terminer';

  @override
  String get tags => 'Balises';

  @override
  String get adultContentWarning => 'Avertissement contenu adulte (+18)';

  @override
  String get freeChapters => 'Chapitres gratuits';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Utilisateur';

  @override
  String get photoSent => '📸 a envoyé une photo';

  @override
  String get photoMessage2 => '📸Photo';

  @override
  String get contentLoadError => 'Le contenu n\'a pas pu être chargé.';

  @override
  String get paymentError => 'Erreur de paiement : error';

  @override
  String get errorGeneric => 'Erreur';

  @override
  String get storyLanguage => 'Langue de l\'histoire';

  @override
  String get contentLanguagePref => 'Préférence de langue du contenu';

  @override
  String get contentLangDesc =>
      'Dans quelle langue souhaitez-vous voir les histoires ?';

  @override
  String get contentSection => 'CONTENU';

  @override
  String get chinese => 'Chinois';

  @override
  String get hindi => 'hindi';

  @override
  String get portuguese => 'Portugais';

  @override
  String get japanese => 'Japonais';

  @override
  String get arabic => 'Arabe';

  @override
  String get korean => 'Coréen';

  @override
  String get sendFeedback => 'Envoyer feedback';

  @override
  String get feedbackPlaceholder => 'Écrivez votre feedback ici...';

  @override
  String get feedbackSent => 'Feedback envoyé !';

  @override
  String get noFeedback => 'Pas encore de feedback.';

  @override
  String get writeReply => 'Écrivez votre réponse...';

  @override
  String get replySent => 'Réponse envoyée !';

  @override
  String get systemAndFeedback => 'Système & Feedback';

  @override
  String get signature => 'Signature';

  @override
  String get codexTeam => 'L\'équipe CODEX';

  @override
  String get feedbackTitle => 'Retour';

  @override
  String get feedbackSubtitle => 'Nous aimerions avoir votre avis !';

  @override
  String get feedbackHint => 'Écrivez votre feedback ici...';

  @override
  String get feedbackError =>
      'Le feedback n\'a pas pu être envoyé. Veuillez réessayer plus tard.';

  @override
  String get feedbackTypeLabel => 'Type de feedback';

  @override
  String get bugReport => 'Rapport de bug';

  @override
  String get featureRequest => 'Demande de fonctionnalité';

  @override
  String get generalFeedback => 'Feedback général';

  @override
  String get selectFeedbackType => 'Choisir le type de feedback';

  @override
  String get feedbackTypeRequired => 'Le type de feedback est requis.';

  @override
  String get yourMessage => 'Votre message';

  @override
  String get adminReply => 'Réponse Admin';

  @override
  String get waitingForReply => 'En attente de réponse...';

  @override
  String get updateAvailableTitle => 'Nouvelle mise à jour disponible !';

  @override
  String get updateAvailableDesc =>
      'Téléchargez la mise à jour contenant de nouvelles fonctionnalités et améliorations pour une meilleure expérience.';

  @override
  String get updateRequiredDesc =>
      'Vous devez installer cette mise à jour pour continuer à utiliser l\'application.';

  @override
  String get updateNowButton => 'Mettre à jour maintenant';

  @override
  String get updateLaterButton => 'Plus tard';

  @override
  String get updateRequiredWarning => 'Cette mise à jour est obligatoire';

  @override
  String get tutorialHomeWalletTitle => 'Portefeuille & Marché';

  @override
  String get tutorialHomeWalletDesc =>
      'Ici, vous pouvez voir votre solde de Codex Coins et en acheter de nouveaux.';

  @override
  String get tutorialHomeNotificationsTitle => 'Notifications';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Soyez informé instantanément des nouveautés sur vos histoires et des nouveaux abonnés.';

  @override
  String get tutorialHomeChatTitle => 'Messages';

  @override
  String get tutorialHomeChatDesc =>
      'Vous pouvez échanger ici avec d\'autres auteurs et lecteurs.';

  @override
  String get tutorialHomeForumTitle => 'Forum et discussion';

  @override
  String get tutorialHomeForumDesc =>
      'Utilisez cet espace pour interagir avec la communauté et discuter de divers sujets.';

  @override
  String get tutorialHomeWriteTitle => 'Écrire une histoire';

  @override
  String get tutorialHomeWriteDesc =>
      'Cliquez sur ce bouton pour créer votre propre histoire et l\'annoncer au monde.';

  @override
  String get tutorialHomeProfileTitle => 'Mon profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Allez ici pour gérer vos histoires et configurer votre profil.';

  @override
  String get tutorialHomeMatchTitle => 'Match d\'auteurs';

  @override
  String get tutorialHomeMatchDesc =>
      'Utilisez ce bouton pour découvrir et matcher avec de nouveaux auteurs ! Essayons.';

  @override
  String get tutorialChatNewMsgTitle => 'Nouveau message';

  @override
  String get tutorialChatNewMsgDesc => 'Commencez une nouvelle discussion ici.';

  @override
  String get tutorialChatSearchTitle => 'Rechercher';

  @override
  String get tutorialChatSearchDesc =>
      'Recherchez dans vos discussions existantes.';

  @override
  String get tutorialProfileEditTitle => 'Modifier profil';

  @override
  String get tutorialProfileEditDesc =>
      'Vous pouvez mettre à jour votre bio, pseudo et photos de profil ici.';

  @override
  String get tutorialProfileSettingsTitle => 'Paramètres';

  @override
  String get tutorialProfileSettingsDesc =>
      'Configurez vos préférences, vie privée et thème ici.';

  @override
  String get tutorialSearchTitle => 'Recherche globale';

  @override
  String get tutorialSearchDesc => 'Cherchez par titre, auteur ou mots-clés.';

  @override
  String get tutorialSearchCategoriesTitle => 'Catégories';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtrez les histoires en choisissant vos genres préférés.';

  @override
  String get tutorialDiscussionTitle => 'Titres de discussion';

  @override
  String get tutorialDiscussionDesc =>
      'Consultez ici les discussions actuelles pour échanger avec la communauté.';

  @override
  String get tutorialDiscussionAddTitle => 'Ouvrir un nouveau sujet';

  @override
  String get tutorialDiscussionAddDesc =>
      'Utilisez ce bouton pour lancer votre propre sujet de discussion.';

  @override
  String get tutorialCoinPackagesTitle => 'Packs de Codex Coins';

  @override
  String get tutorialCoinPackagesDesc =>
      'Achetez des pièces pour accéder aux histoires originales et soutenir les auteurs.';

  @override
  String get tutorialCoinFreeTitle => 'Pièces gratuites';

  @override
  String get tutorialCoinFreeDesc =>
      'Gagnez des pièces gratuites en regardant des pubs ou via les bonus quotidiens.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filtres de classement';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Consultez les meilleurs de la semaine, du mois ou de tous les temps.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Découvrez les auteurs et histoires les plus populaires de l\'app.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Couverture';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Chargez une couverture percutante pour attirer les lecteurs.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Détails de l\'histoire';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Définissez votre histoire en choisissant titre, résumé et genre.';

  @override
  String get tutorialWriteStatsTitle => 'Stats auteur';

  @override
  String get tutorialWriteStatsDesc =>
      'Suivez ici le nombre total de lectures, j\'aime et abonnés de vos histoires.';

  @override
  String get tutorialWriteCreateTitle => 'Créer nouvelle histoire';

  @override
  String get tutorialWriteCreateDesc =>
      'Libérez votre imagination ! Utilisez ce bouton pour commencer une nouvelle histoire.';

  @override
  String get tutorialReadingSettingsTitle => 'Paramètres de lecture';

  @override
  String get tutorialReadingSettingsDesc =>
      'Ajustez taille, police et couleur de fond selon vos préférences.';

  @override
  String get tutorialReadingTtsTitle => 'Lecture audio';

  @override
  String get tutorialReadingTtsDesc =>
      'Envie d\'écouter au lieu de lire ? Lancez la synthèse vocale avec ce bouton.';

  @override
  String get tutorialReadingLikeTitle => 'Aimer et commenter';

  @override
  String get tutorialReadingLikeDesc =>
      'Aimez pour soutenir l\'auteur et partagez votre avis en commentaire.';

  @override
  String get tutorialMatchCardTitle => 'Cartes d\'auteurs';

  @override
  String get tutorialMatchCardDesc =>
      'Consultez ici les profils et les histoires populaires des auteurs.';

  @override
  String get tutorialMatchLikeTitle => 'Aimer';

  @override
  String get tutorialMatchLikeDesc =>
      'Swippez à droite ou appuyez sur ce bouton pour aimer l\'auteur.';

  @override
  String get tutorialMatchDislikeTitle => 'Passer';

  @override
  String get tutorialMatchDislikeDesc =>
      'Si ça ne vous intéresse pas, swippez à gauche ou appuyez sur ce bouton.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super J\'aime';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Si vous aimez beaucoup, attirez l\'attention avec un Super Like !';

  @override
  String get tutorialSkip => 'PASSER';

  @override
  String get tutorialContinueReadingTitle => 'Continuer la lecture';

  @override
  String get tutorialContinueReadingDesc =>
      'Reprenez vos histoires là où vous vous étiez arrêté.';

  @override
  String get tutorialStoryCardsTitle => 'Cartes d\'histoire';

  @override
  String get tutorialStoryCardsDesc =>
      'Appuyez pour commencer à lire ou voir les détails.';

  @override
  String get tutorialLibraryTitle => 'Votre bibliothèque';

  @override
  String get tutorialLibraryDesc =>
      'Accédez ici à vos histoires enregistrées, téléchargements et listes.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu et Paramètres';

  @override
  String get tutorialMenuSettingsDesc =>
      'Paramètres, thèmes, classement et plus encore se trouvent dans ce menu.';

  @override
  String get tutorialWelcomeTitle => 'Bienvenue sur Codex !';

  @override
  String get tutorialWelcomeDesc =>
      'Laissez-nous vous présenter l\'app. Appuyez n\'importe où pour continuer ou passez la visite.';

  @override
  String get totalLabel => 'total';

  @override
  String get reactionsLabel => 'Réactions';

  @override
  String get voiceNotesLabel => 'Notes vocales';

  @override
  String get recordLabel => 'Enregistrer';

  @override
  String get noVoiceNotes => 'Pas encore de note vocale';

  @override
  String get firstVoiceNotePrompt =>
      'Soyez le premier à laisser une note vocale !';

  @override
  String get microphonePermissionRequired => 'Permission micro requise';

  @override
  String get saveVoiceNote => 'Enregistrer note vocale';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Enregistrement pour le paragraphe $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max : 30:00';
  }

  @override
  String get startRecordingPrompt => 'Appuyez pour démarrer l\'enregistrement';

  @override
  String get voiceNoteUploadError => 'Échec de l\'envoi de la note vocale';

  @override
  String get report => 'Signaler';

  @override
  String get podcastStudio => 'Studio Podcast';

  @override
  String get soundEffects => 'Effets sonores';

  @override
  String get startNarrationPrompt =>
      'Appuyez pour commencer la lecture à voix haute du chapitre';

  @override
  String get narrationUploading => 'Chargement de la narration...';

  @override
  String get narrationUploadSuccess => 'Chargé avec succès !';

  @override
  String get narrationUploadError => 'Le chargement a échoué';

  @override
  String get selectNarration => 'Choisir narration';

  @override
  String narratorLabel(String name) {
    return 'Narrateur : $name';
  }

  @override
  String get noNarrations => 'Pas encore de narration';

  @override
  String get firstNarrationPrompt =>
      'Enregistrez vous-même le premier livre audio !';

  @override
  String get pendingNarrationsEmpty => 'Aucune narration en attente';

  @override
  String get approve => 'Approuver';

  @override
  String get nowPlaying => 'EN LECTURE';

  @override
  String get sleepTimer => 'Minuteur de sommeil';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get endOfChapter => 'À la fin du chapitre';

  @override
  String stopAfterMinutes(int minutes) {
    return 'S\'arrêtera après $minutes min.';
  }

  @override
  String get newAudioChapter => 'Nouveau chapitre audio';

  @override
  String get editAudioChapter => 'Modifier chapitre';

  @override
  String get recordingStatusLabel => 'Enregistrement...';

  @override
  String get recordingCompleteLabel => 'Enregistrement terminé';

  @override
  String get rerecordLabel => 'Réenregistrer';

  @override
  String get readyToRecordLabel => 'Prêt à enregistrer';

  @override
  String get startRecordingActionLabel => 'Appuyez pour enregistrer';

  @override
  String get storyFormat => 'Format de l\'histoire';

  @override
  String get writtenStory => 'Histoire écrite';

  @override
  String get writeText => 'Écrire chapitres en texte';

  @override
  String get audioStory => 'Histoire audio';

  @override
  String get recordAudio => 'Enregistrer narration vocale';

  @override
  String get audioStoryInfo =>
      'En mode Audio, vous pouvez enregistrer votre propre voix pour chaque chapitre.';

  @override
  String get effectRain => 'Pluie';

  @override
  String get effectThunder => 'Tonnerre';

  @override
  String get effectWind => 'Vent';

  @override
  String get effectFire => 'Feu';

  @override
  String get effectOcean => 'Vagues';

  @override
  String get effectBirds => 'Oiseaux';

  @override
  String get effectFootsteps => 'Pas';

  @override
  String get effectDoor => 'Porte qui s\'ouvre';

  @override
  String get effectKnock => 'Frappe à la porte';

  @override
  String get effectGlass => 'Verre brisé';

  @override
  String get effectSuspense => 'Attente';

  @override
  String get effectRomantic => 'Romantique';

  @override
  String get effectHappy => 'Joyeux';

  @override
  String get effectSad => 'Triste';

  @override
  String get effectHorror => 'Horreur';

  @override
  String get effectCrowd => 'Foule';

  @override
  String get effectCity => 'Ville';

  @override
  String get effectForest => 'Forêt';

  @override
  String get anonymousLabel => 'Anonyme';

  @override
  String get categoryNature => 'Nature';

  @override
  String get categoryAction => 'Action';

  @override
  String get categoryMusic => 'Musique';

  @override
  String get categoryAmbience => 'Ambiance';

  @override
  String get pleaseEnterChapterTitle => 'Veuillez entrer un titre de chapitre';

  @override
  String get pleaseRecordAudio => 'Veuillez effectuer un enregistrement';

  @override
  String get paragraph => 'Paragraphe';

  @override
  String get noPendingNarrations => 'Aucune narration en attente';

  @override
  String effectsCount(int count) {
    return '$count effets';
  }

  @override
  String get studioGain => 'Gagner';

  @override
  String get studioReverb => 'Réverbération';

  @override
  String get studioNoiseReduction => 'Réduction de bruit';

  @override
  String get micSettings => 'Paramètres micro';

  @override
  String get waveform => 'Onde sonore';

  @override
  String get fromYourVoice => 'De votre propre voix';

  @override
  String get listenNow => 'Écouter maintenant';

  @override
  String get minutes => 'Minute';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Vitesse';

  @override
  String get likeVerb => 'Aimer';

  @override
  String get studioRecording => 'Enregistrement en cours';

  @override
  String get studioPaused => 'En pause';

  @override
  String get studioResume => 'Continuer';

  @override
  String get studioStop => 'Arrêter';

  @override
  String get studioTrimStart => 'Début rognage';

  @override
  String get studioTrimEnd => 'Fin rognage';

  @override
  String get studioDeleteSegment => 'Supprimer segment';

  @override
  String get studioNoiseRemoval => 'Nettoyage bruit';

  @override
  String get studioAudioCleaning => 'Nettoyage audio';

  @override
  String get studioEffectsLibrary => 'Bibliothèque d\'effets';

  @override
  String get authorNote => 'Note de l\'auteur';

  @override
  String get listenAuthorNote => 'Écouter la note vocale de l\'auteur';

  @override
  String get addToCollection => 'Ajouter à la collection';

  @override
  String get createCollection => 'Créer collection';

  @override
  String get collectionName => 'Nom de la collection';

  @override
  String get myCollections => 'Mes collections';

  @override
  String get readyToRecord => 'Prêt à enregistrer';

  @override
  String get script => 'Scénario';

  @override
  String get autoScroll => 'Auto-défilement';

  @override
  String get discardRecordingTitle => 'Supprimer ?';

  @override
  String get discardRecordingDesc => 'Cet enregistrement sera effacé...';

  @override
  String get uploadSuccess => 'Narration publiée !';

  @override
  String uploadFailed(String error) {
    return 'Échec : $error';
  }

  @override
  String get narrationPublishedTitle => 'Narration publiée !';

  @override
  String get narrationPublishedDesc =>
      'Votre narration est en ligne pour les lecteurs.';

  @override
  String get micPermissionRequired => 'Permission micro requise';

  @override
  String get giftLabel => 'Cadeau';

  @override
  String get bookmark => 'Marque-page';

  @override
  String get bookmarkAdded => 'Favori ajouté';

  @override
  String get bookmarkRemoved => 'Favori retiré';

  @override
  String get selectGift => 'Choisir cadeau';

  @override
  String giftSent(String name) {
    return 'Cadeau envoyé !';
  }

  @override
  String get premiumListening => 'Écoute Premium';

  @override
  String get noCollectionsYet => 'Pas encore de collection';

  @override
  String get createFirstCollection => 'Créez votre première collection !';

  @override
  String storiesCount(int count) {
    return '$count histoires';
  }

  @override
  String get addedToCollection => 'Ajouté à la collection';

  @override
  String get removedFromCollection => 'Retiré de la collection';

  @override
  String get reviewRecording => 'Réviser l\'enregistrement';

  @override
  String get rerecord => 'Réenregistrer';

  @override
  String get exitRecordingTitle => 'Enregistrement en cours';

  @override
  String get exitRecordingMessage =>
      'Si vous sortez, l\'enregistrement sera perdu. Quitter ?';

  @override
  String get effectAdded => 'Effet ajouté';

  @override
  String get cutRegions => 'Sections coupées';

  @override
  String get recording => 'Enregistrement';

  @override
  String get ready => 'Prêt';

  @override
  String get voiceNote => 'Note vocale';

  @override
  String get ecoCancellation => 'Annulation d\'écho';

  @override
  String get audioCompression => 'Compression audio';

  @override
  String get scriptReading => 'Lecture';

  @override
  String get scriptWriting => 'Écriture';

  @override
  String get scriptWritingHint =>
      'Texte à suivre. Laissez une ligne vide entre les paragraphes.';

  @override
  String get enterScriptHint => 'Écrivez le texte ici...';

  @override
  String get audioEditor => 'Édition audio';

  @override
  String get trimAudio => 'Rognage';

  @override
  String get audioEffects => 'Effets audio';

  @override
  String get fadeEffects => 'Effets de fondu';

  @override
  String get backgroundMusic => 'Ambiance sonore';

  @override
  String get noiseReduction => 'Réduction de bruit';

  @override
  String get bassBoost => 'Boost basses';

  @override
  String get reverb => 'Réverbération';

  @override
  String get duration => 'Durée';

  @override
  String get applyChanges => 'Appliquer';

  @override
  String get bgMusicRain => 'Pluie';

  @override
  String get bgMusicForest => 'Forêt';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Océan';

  @override
  String get bgMusicCafe => 'Café';

  @override
  String get equalizer => 'Égaliseur';

  @override
  String get bass => 'Basses';

  @override
  String get treble => 'Aigus';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get addBookmark => 'Ajouter favori';

  @override
  String get bookmarks => 'Favoris';

  @override
  String get noBookmarks => 'Pas encore de favori';

  @override
  String get downloadForOffline => 'Télécharger pour hors ligne';

  @override
  String get downloading => 'Téléchargement...';

  @override
  String get deleteDownload => 'Supprimer téléchargement';

  @override
  String get deleteDownloadConfirm => 'Supprimer le fichier hors ligne ?';

  @override
  String get shareAtTime => 'Partager à cet instant';

  @override
  String get searchWord => 'Chercher ce mot au dictionnaire';

  @override
  String get chapterTitle => 'Titre du chapitre';

  @override
  String get apply => 'Appliquer';

  @override
  String get maxDistance => 'Distance maximale';

  @override
  String get defaultUserName => 'Utilisateur';

  @override
  String get insufficientCoinsForSuperLike =>
      'Pas assez de pièces pour le Choix de l\'Éditeur !';

  @override
  String get km => 'kilomètres';

  @override
  String get storyNotFound => 'Histoire introuvable';

  @override
  String get continueListening => 'Continuer l\'écoute';

  @override
  String get continueReadingPrefix => 'Là où vous en étiez : ';

  @override
  String get startListening => 'COMMENCER L\'ÉCOUTE';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Note audio';

  @override
  String get commentAction => 'Commenter';

  @override
  String get commentNotificationTitle => 'Nouveau commentaire ! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username a commenté une citation : \"$comment\"';
  }

  @override
  String get tokenError => 'Impossible de récupérer le jeton.';

  @override
  String get socialLikeNotifTitle => 'Nouveau J\'aime';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name a aimé votre partage : \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nouvelle réponse';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name a répondu à votre partage : \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Cité';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name a cité votre post : \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'Repartagé';

  @override
  String socialRepostNotifBody(String name) {
    return '$name a repartagé votre post.';
  }

  @override
  String get codexCoinRateTR => '1 pièce du Codex = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 pièce du Codex = 0,20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount CODEX COINS';
  }

  @override
  String get adminPanelSubtitle => 'Gestion système et statistiques';

  @override
  String get loginRequired => 'Veuillez vous connecter';

  @override
  String get noDrafts => 'Aucun brouillon trouvé.';

  @override
  String get defaultShareText => 'Une citation des histoires Codex...';

  @override
  String get requiredField => 'Ce champ est obligatoire';

  @override
  String get passwordMismatch => 'Les mots de passe ne correspondent pas';

  @override
  String get other => 'Autre';

  @override
  String get postUpdated => 'Partage mis à jour !';

  @override
  String get commentDeleted => 'Commentaire supprimé !';

  @override
  String get editComment => 'Modifier commentaire';

  @override
  String get commentUpdated => 'Commentaire mis à jour !';

  @override
  String get userBlockedYou => 'Cet utilisateur vous a bloqué';

  @override
  String get unblock => 'Débloquer';

  @override
  String get premiumSubscription => 'Prime du Codex';

  @override
  String get premiumActive => 'ACTIF';

  @override
  String get premiumFeatureNoAds => 'Expérience sans pub';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins chaque mois';

  @override
  String get premiumFeatureBadge => 'Badge premium exclusif';

  @override
  String premiumExpiryDate(String date) {
    return 'Fin : $date';
  }

  @override
  String get purchaseButton => 'Acheter';

  @override
  String get restorePurchases => 'Restaurer achats';

  @override
  String get coinPackageSubtitle => 'Pack de Codex Coins';

  @override
  String get premiumActivated => 'Abonnement Premium activé ! 🎉';

  @override
  String get giftReceivedTitle => 'Cadeau reçu ! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName vous a envoyé $amount pièces pour \'$storyTitle\' !';
  }

  @override
  String get giftSentTitle => 'Cadeau envoyé ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Vous avez offert $amount pièces à l\'auteur $authorName.';
  }

  @override
  String get premiumActiveTitle => 'Premium actif ! 🌟';

  @override
  String get premiumActiveBody =>
      'Votre abonnement Codex Premium a commencé. Merci !';

  @override
  String get coinsLoadedTitle => 'Coins chargés 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Coins ajoutés à votre compte. Bonne lecture !';
  }

  @override
  String get editorsChoiceDesc => 'Ce qu\'il ne faut absolument pas rater';

  @override
  String get channels => 'Canaux';

  @override
  String get createChannel => 'Créer canal';

  @override
  String get channelDesc => 'Description';

  @override
  String get channelNameHint => 'Ex : Club de lecture';

  @override
  String get joinChannel => 'Rejoindre le canal';

  @override
  String get channelMembers => 'Membres';

  @override
  String get noChannels => 'Aucun canal trouvé';

  @override
  String get createChannelTitle => 'Créer canal';

  @override
  String get noPinnedMessages => 'Aucun message épinglé';

  @override
  String pinnedBy(String senderName) {
    return 'Épinglé par $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Mode lent actif. Attendez ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Chargement média...';

  @override
  String get shareImage => 'Partager image';

  @override
  String get shareVideo => 'Partager vidéo';

  @override
  String get camera => 'Caméra';

  @override
  String get moderationSettings => 'Paramètres de modération';

  @override
  String get slowMode => 'Mode lent';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'Attente de ${seconds}s entre les messages';
  }

  @override
  String get selectDuration => 'Choisir durée';

  @override
  String userMutedFor(String duration) {
    return 'Utilisateur réduit au silence pour $duration';
  }

  @override
  String get myProfile => 'Mon profil';

  @override
  String get promoteToAdmin => 'Nommer administrateur';

  @override
  String get demoteAdmin => 'Retirer administration';

  @override
  String get muteUser => 'Sourdine';

  @override
  String get kick => 'Expulser';

  @override
  String get ban => 'Bannir';

  @override
  String get unpinMessage => 'Désépingler';

  @override
  String get pinMessage => 'Épingler message';

  @override
  String welcomeToRoom(String roomName) {
    return 'Bienvenue dans le salon # $roomName !';
  }

  @override
  String get startConversation => 'Démarrez la discussion.';

  @override
  String get typeToSearch => 'Écrivez pour chercher';

  @override
  String noResultsFor(String query) {
    return 'Aucun résultat pour \"$query\"';
  }

  @override
  String get changePassword => 'Changer mot de passe';

  @override
  String get oldPassword => 'Ancien mot de passe';

  @override
  String get newPassword => 'Nouveau mot de passe';

  @override
  String get passwordRequired => 'Mot de passe requis';

  @override
  String get incorrectPassword => 'Mot de passe incorrect';

  @override
  String get passwordUpdated => 'Mot de passe mis à jour';

  @override
  String enterRoomPassword(String roomName) {
    return 'Entrez mot de passe pour #$roomName';
  }

  @override
  String get textChannels => 'CANAUX TEXTE';

  @override
  String get createTextChannel => 'Créer canal texte';

  @override
  String get textChannel => 'Canal texte';

  @override
  String get lockedChannel => 'Canal verrouillé (Mot de passe)';

  @override
  String get editChannel => 'Modifier canal';

  @override
  String get channelDescription => 'Description du canal';

  @override
  String get members => 'MEMBRES';

  @override
  String get online => 'EN LIGNE';

  @override
  String get offline => 'HORS LIGNE';

  @override
  String get owner => 'Fondateur';

  @override
  String get admin => 'Administrateur';

  @override
  String slowModeDesc(int seconds) {
    return 'Les membres peuvent envoyer un message toutes les $seconds secondes.';
  }

  @override
  String get channelCreated => 'Canal créé avec succès';

  @override
  String get channelDeleted => 'Canal supprimé';

  @override
  String get deleteChannelConfirm =>
      'Supprimer ce canal ? Cette action est définitive.';

  @override
  String get leaveChannelConfirm => 'Quitter ce canal ?';

  @override
  String get messagePinned => 'Message épinglé';

  @override
  String get messageUnpinned => 'Message désépinglé';

  @override
  String get searchChannels => 'Chercher canal';

  @override
  String get searchMembers => 'Chercher membre';

  @override
  String get noMembers => 'Aucun membre trouvé';

  @override
  String get gallery => 'Galerie';

  @override
  String get copyText => 'Copier texte';

  @override
  String get readingListCreated => 'Liste de lecture créée';

  @override
  String get readingListDeleted => 'Liste de lecture supprimée';

  @override
  String get addToReadingList => 'Ajouter à la liste de lecture';

  @override
  String get createReadingList => 'Créer liste de lecture';

  @override
  String get publicList => 'Publique';

  @override
  String get privateList => 'Privé';

  @override
  String get emptyReadingList => 'Cette liste de lecture est vide';

  @override
  String get join => 'Rejoindre';

  @override
  String get required => 'Requis';

  @override
  String get closeSearch => 'Fermer recherche';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Découvrez ma liste \'$listName\' sur Codex ! Elle contient $count superbes histoires.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Ma liste Codex : $listName';
  }

  @override
  String get noReadingListsCreated => 'Vous n\'avez pas encore créé de liste.';

  @override
  String get noPublicReadingLists =>
      'Pas de liste publique pour cet utilisateur.';

  @override
  String get untitledCollection => 'Collection sans titre';

  @override
  String get shareList => 'Partager liste';

  @override
  String get addMembers => 'Ajouter membres';

  @override
  String get broadcastChannel => 'Annonce (Admins uniquement)';

  @override
  String get broadcastRoom => 'Salon d\'annonces';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Seuls les administrateurs peuvent poster ici.';

  @override
  String get roomCapacity => 'Capacité du salon';

  @override
  String get unlimited => 'Illimité';

  @override
  String usersCount(int count) {
    return '$count Personnes';
  }

  @override
  String get roomFull => 'Salon plein';

  @override
  String get joinRoom => 'Rejoindre salon';

  @override
  String chapterAge(String age) {
    return 'Chapitre $age';
  }

  @override
  String get synopsis => 'Quatrième de couverture';

  @override
  String get nextBook => 'Livre suivant';

  @override
  String get currentlyReading => 'Lecture en cours';

  @override
  String get editorsChoiceAction => 'Choix de l\'éditeur';

  @override
  String matchScore(int score) {
    return '%$score d\'affinité';
  }

  @override
  String get nearby => 'À proximité';

  @override
  String get editMatchProfile => 'Modifier profil de match';

  @override
  String get photosMax5 => 'Photos (Max 5)';

  @override
  String get booksReadCount => 'Nombre de livres lus';

  @override
  String get favoriteBook => 'Votre livre préféré';

  @override
  String get top10Books => 'Top 10 livres';

  @override
  String get bookLabel => 'Livre';

  @override
  String get favGenresMax5 => 'Genres aimés (Max 5)';

  @override
  String get max5GenresError => 'Maximum 5 genres.';

  @override
  String get matchBio => 'Bio de match';

  @override
  String get matchBioHint => 'Ce texte apparaîtra sur votre carte de match...';

  @override
  String get uploadAtLeastOnePhoto => 'Chargez au moins 1 photo';

  @override
  String get profileSavedSuccess => 'Profil enregistré !';

  @override
  String get favoriteBooks => 'Livres favoris';

  @override
  String get removeAdsDescription =>
      'Passez en Premium pour enlever les pubs !';

  @override
  String get premiumCTA => 'Voir maintenant';

  @override
  String get reasonSameFavBook => 'Même livre préféré ! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'Livres communs : $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'Genres communs : $genres';
  }

  @override
  String get reasonReadingSameBook => 'Lit le même livre 📖';

  @override
  String get reasonNewDiscovery => 'Découvrir quelqu\'un 👋';

  @override
  String matchScoreCommon(String common) {
    return 'Commun : $common';
  }

  @override
  String get initialMatchMessage => 'Nouveau match ! Dites bonjour 👋';

  @override
  String get legalDisclosureTitle =>
      'Informations légales et clause de non-responsabilité';

  @override
  String get legalHeaderWarning =>
      'Veuillez lire attentivement ces informations légales avant d\'utiliser la plateforme Codex. Assurez-vous de bien comprendre tous vos droits et responsabilités avant de vous engager dans des activités de monétisation, de cadeaux, d\'achat et d\'abonnement sur la plateforme.';

  @override
  String get legalTableOfContents => 'Table des matières';

  @override
  String get legalEarningMechTitle => 'Mécanisme de gain';

  @override
  String get legalEarningMechContent =>
      '1. MODÈLE DE GAIN POUR LES AUTEURS\n\nEn tant qu\'auteur sur la plateforme Codex, vous pouvez gagner des revenus grâce aux méthodes suivantes :\n\n• Chapitres verrouillés : vous pouvez marquer certains chapitres de votre histoire comme contenu premium. Les lecteurs paient des pièces pour lire ces chapitres.\n\n• Conseils/Cadeaux : les lecteurs peuvent vous envoyer des pièces directement s\'ils apprécient votre histoire.\n\n• Revenus d\'abonnement : les auteurs abonnés au Codex bénéficient d\'avantages spéciaux et reçoivent une part plus élevée des revenus.\n\n2. AVIS IMPORTANTS\n\n• Vos gains sont calculés après déduction de la commission de la plateforme.\n• Il y a un montant minimum de retrait (vérifiez la section paramètres).\n• Les demandes de paiement sont traitées dans un délai de 7 à 14 jours ouvrables.\n• L\'approbation de la gestion de la plateforme peut être requise.\n\n3. RESPONSABILITÉ JURIDIQUE\n\n• Vous êtes responsable de votre revenu gagné.\n• Vous devez remplir vos obligations fiscales.\n• Le Codex sert uniquement de plateforme intermédiaire.';

  @override
  String get legalGiftSystemTitle => 'Système de cadeaux et de pourboires';

  @override
  String get legalGiftSystemContent =>
      '1. COMMENT FONCTIONNE LE SYSTÈME DE CADEAUX\n\nLes lecteurs peuvent soutenir leurs auteurs préférés en envoyant des Coins :\n\n• Au moins 1 pièce peut être envoyée.\n• Il n\'y a pas de limite maximale de dons.\n• Les cadeaux envoyés ne sont PAS REMBOURSABLES.\n\n2. POUR LES AUTEURS\n\n• Une commission de plateforme de 30 % est déduite des cadeaux que vous recevez.\n• Le montant restant est crédité sur votre portefeuille.\n• Vous pouvez initier un retrait depuis votre portefeuille.\n\n3. POUR LES LECTEURS\n\n• Les remboursements de pièces NE PEUVENT PAS être effectués après l\'envoi d\'un cadeau.\n• Si vous envoyez un cadeau à la mauvaise personne, la plateforme n\'est pas responsable.\n• Les transactions de cadeaux sont traitées instantanément.\n\n4. RESPONSABILITÉ DE LA PLATEFORME\n\n• Codex agit uniquement comme intermédiaire dans les transactions de cadeaux entre utilisateurs.\n• Contactez l\'équipe d\'assistance si une erreur technique survient après l\'envoi d\'un cadeau.\n• La plateforme ne garantit en aucun cas le remboursement des cadeaux.';

  @override
  String get legalLockedContentTitle =>
      'Contenu verrouillé et politique d\'achat';

  @override
  String get legalLockedContentContent =>
      '1. QU\'EST-CE QUE LE CONTENU VERROUILLÉ ?\n\nLes auteurs peuvent marquer certains chapitres de leurs histoires comme « Codex Original ». Ces chapitres :\n\n• Exiger que les lecteurs paient des pièces pour débloquer.\n• Coûte généralement 5 pièces par chapitre (l\'auteur peut ajuster).\n• Sont accessibles en permanence une fois déverrouillés.\n\n2. RÈGLES D\'ACHAT\n\n• Les chapitres verrouillés NE PEUVENT PAS ÊTRE REMBOURSÉS après l\'achat.\n• Vous avez un accès illimité au contenu.\n• Contactez l\'équipe d\'assistance si vous rencontrez des problèmes techniques.\n\n3. UTILISATION DES PIÈCES\n\n• La transaction d\'achat est instantanément déduite de votre solde de pièces.\n• La transaction ne sera pas complétée si le solde est insuffisant.\n• Vous pouvez utiliser la section Boutique pour acheter des pièces.\n\n4. QUALITÉ DU CONTENU ET RESPONSABILITÉ\n\n• Le Codex N\'EST PAS RESPONSABLE de la qualité du contenu produit par les auteurs.\n• Vous pouvez signaler des plaintes relatives au contenu à l\'équipe d\'assistance.\n• La plateforme se réserve le droit de supprimer les contenus inappropriés.';

  @override
  String get legalSubscriptionTitle =>
      'Système d\'abonnement et de pièces de monnaie';

  @override
  String get legalSubscriptionContent =>
      '1. SYSTÈME DE MONNAIES CODEX\n\nCoin est la monnaie virtuelle de la plateforme Codex :\n\n• Acheté avec de l\'argent réel.\n• Utilisé pour déverrouiller le contenu verrouillé.\n• Utilisé pour envoyer des conseils aux auteurs.\n• Les achats de pièces ne sont PAS REMBOURSABLES.\n\n2. ACHAT DE PIÈCES\n\n• Acheté via Google Play Store ou App Store.\n• Le paiement mobile, la carte de crédit ou d\'autres méthodes de paiement peuvent être utilisés.\n• Les pièces achetées sont instantanément chargées sur votre compte.\n\n3. SYSTEME D\'ABONNEMENT (POUR LES AUTEURS)\n\nLes auteurs peuvent postuler pour devenir « auteur abonné au Codex » :\n\n• L\'approbation de la gestion de la plateforme est requise.\n• Les auteurs abonnés bénéficient de taux de commission inférieurs.\n• Offre des badges spéciaux et des avantages de visibilité.\n\n4. AVERTISSEMENTS IMPORTANTS\n\n• Les pièces NE PEUVENT PAS ÊTRE CONVERTIES en argent réel (seuls les gains des auteurs peuvent être retirés).\n• Si vous supprimez votre compte, les pièces inutilisées ne SERONT PAS REMBOURSÉES.\n• Votre solde de Coins n\'a pas de date d\'expiration.';

  @override
  String get legalCommissionTitle => 'Commission Plateforme';

  @override
  String get legalCommissionContent =>
      '1. TAUX DE COMMISSION\n\nLa plateforme Codex prélève une commission sur les transactions suivantes :\n\n• Sur les ventes de chapitres verrouillés : 30 %\n• Sur les revenus des pourboires/cadeaux : 30 %\n• Ces tarifs sont susceptibles de changer (les utilisateurs seront prévenus à l\'avance).\n\n2. CALCUL DES COMMISSIONS\n\nExemple :\n• Un lecteur envoie 10 pièces en guise de pourboire.\n• Commission de la plateforme : 3 pièces (30 %)\n• Crédité sur le portefeuille de l\'auteur : 7 pièces\n\n3. POURQUOI LA COMMISSION EST-ELLE Facturée ?\n\n• Coûts du serveur\n• Développement et maintenance d\'applications\n• Frais de traitement des paiements\n• Support client et modération\n• Sécurité et protection des données\n\n4. AVANTAGES DE L\'ABONNEMENT\n\nLes taux de commission sont inférieurs pour les auteurs abonnés au Codex :\n\n• Commission standard : 30 %\n• Commission auteur abonné : 20 % (à déterminer après inscription)\n\n5. TRANSPARENCE\n\n• Vous pouvez afficher les détails de la commission depuis l\'écran de votre portefeuille.\n• Le montant du bénéfice net est indiqué pour chaque transaction.';

  @override
  String get legalDisclaimerTitle => 'Clause de non-responsabilité';

  @override
  String get legalDisclaimerContent =>
      '1. RESPONSABILITÉ DE LA PLATEFORME\n\nLa plateforme Codex :\n\n• Agit uniquement comme une plateforme INTERMÉDIAIRE entre les utilisateurs.\n• N\'est PAS RESPONSABLE du contenu produit par les utilisateurs.\n• Fournit uniquement une infrastructure technique pour les transactions financières entre utilisateurs.\n\n2. RESPONSABILITÉ DU CONTENU\n\n• Les auteurs déclarent qu\'ils détiennent les droits d\'auteur sur le contenu qu\'ils produisent.\n• Le Codex N\'EST PAS RESPONSABLE du contenu portant atteinte aux droits d\'auteur.\n• Le contenu signalé est examiné et supprimé si nécessaire.\n\n3. PAIEMENT ET RESPONSABILITÉ FINANCIÈRE\n\n• La plateforme utilise des services tiers pour les transactions de paiement (Google Play, App Store).\n• Les termes et conditions de ces services s\'appliquent.\n• Codex n\'est pas responsable des erreurs techniques lors des transactions de paiement (mais fournit une assistance).\n\n4. INTERRUPTIONS DE SERVICE\n\n• La plateforme peut être temporairement hors service en raison de maintenance ou d\'urgences.\n• Les utilisateurs seront informés à l\'avance lorsque cela est possible.\n• La plateforme n\'est pas responsable des pertes dues aux interruptions de service.\n\n5. RESPONSABILITÉS DE L\'UTILISATEUR\n\n• VOUS êtes responsable de la sécurité de votre compte.\n• Ne partagez votre mot de passe avec personne.\n• Contactez immédiatement l\'équipe d\'assistance en cas d\'accès non autorisé.\n\n6. AVERTISSEMENTS JURIDIQUES\n\n• L\'utilisation de la plateforme est entièrement aux risques et périls de l\'utilisateur.\n• Codex ne donne aucune garantie (garantie de service, garantie de gain, etc.).\n• La plateforme se réserve le droit d\'apporter des modifications si les dispositions légales l\'exigent.';

  @override
  String get legalTaxTitle => 'Responsabilité fiscale';

  @override
  String get legalTaxContent =>
      '1. RESPONSABILITÉ FISCALE DES UTILISATEURS\n\n⚠️ IMPORTANT : La responsabilité fiscale de TOUS LES REVENUS que vous gagnez via la plateforme Codex VOUS appartient.\n\n• La plateforme ne produit PAS de déclarations de revenus en votre nom.\n• Vous DEVEZ déclarer vos revenus conformément à votre législation fiscale locale.\n• Codex ne fournit PAS de services de conseil fiscal.\n\n2. DOCUMENTS DE RÉSULTATS\n\n• Vous pouvez télécharger l\'historique de vos transactions depuis l\'écran de votre portefeuille.\n• Ces documents peuvent être utilisés pour votre déclaration fiscale.\n• Contactez l\'équipe d\'assistance pour des demandes de documents plus détaillées.\n\n3. UTILISATEURS INTERNATIONAUX\n\n• Vous êtes tenu de respecter les lois fiscales de votre pays.\n• Le Codex N\'EST PAS RESPONSABLE des réglementations fiscales internationales.\n• Vous devrez peut-être payer des impôts selon les lois du pays où vous gagnez un revenu.\n\n4. RESPONSABILITÉ FISCALE\n\n• Vous devrez peut-être devenir contribuable lorsque vous dépassez un certain seuil de revenu.\n• Nous vous recommandons de consulter votre bureau des impôts local ou un conseiller financier à ce sujet.\n\n5. ENREGISTREMENTS DE LA PLATEFORME\n\n• Le Codex peut partager des informations avec les autorités fiscales lorsque la loi l\'exige.\n• Toutes vos transactions sont enregistrées.\n• Des transactions transparentes et légales sont fortement recommandées.\n\n6. RECOMMANDATIONS\n\n• Tenez régulièrement des registres de vos revenus et dépenses.\n• Suivez vos revenus dans un compte séparé.\n• Bénéficiez d\'un soutien professionnel en matière fiscale.\n• Remplissez vos obligations légales à temps.';

  @override
  String get legalRefundTitle => 'Politique de remboursement';

  @override
  String get legalRefundContent =>
      '1. POLITIQUE GÉNÉRALE DE REMBOURSEMENT\n\n⚠️ TRÈS IMPORTANT : LES PIÈCES et contenus numériques achetés sur la plateforme Codex sont NON REMBOURSABLES.\n\nRaisons :\n• Livraison instantanée de contenu numérique\n• Le contenu consommé ne peut pas être renvoyé\n• Durabilité opérationnelle de la plateforme\n\n2. PRODUITS NON REMBOURSABLES\n\n• Packages de pièces achetés\n• Chapitres d\'histoire débloqués\n• Pourboires/cadeaux envoyés\n• Fonctionnalités premium utilisées\n\n3. CAS EXCEPTIONNELS\n\nVous pouvez demander un remboursement uniquement dans les situations suivantes :\n\n• Si un double paiement a été effectué en raison d\'une erreur technique\n• Si la transaction d\'achat est terminée mais que le contenu n\'est pas livré\n• Si une transaction non autorisée est effectuée à partir de votre compte en raison d\'un accès non autorisé\n\n4. PROCESSUS DE DEMANDE DE REMBOURSEMENT\n\nSi vous avez une situation exceptionnelle :\n\n• Contacter l\'équipe d\'assistance\n• Fournissez les détails de la transaction (date, montant, identifiant de la transaction)\n• Envoyez des captures d\'écran et des preuves\n• Réponse sous 7 à 14 jours ouvrés\n\n5. REMBOURSEMENT APP STORE / GOOGLE PLAY\n\n• Les demandes de remboursement pour les achats de Coins doivent être effectuées auprès du magasin concerné (App Store ou Google Play).\n• Codex est soumis aux politiques de remboursement de ces magasins.\n• Les politiques du magasin peuvent varier.\n\n6. NOTRE AVERTISSEMENT\n\nAvant de faire un achat :\n• Vérifiez soigneusement ce que vous achetez\n• Vérifiez le montant et le prix de la pièce\n• N\'oubliez pas que les remboursements ne peuvent pas être effectués\n• Contactez d\'abord l\'équipe d\'assistance si vous avez des questions.';

  @override
  String get legalUserRightsTitle =>
      'Droits des utilisateurs et confidentialité des données';

  @override
  String get legalUserRightsContent =>
      '1. KVKK ET CONFIDENTIALITÉ DES DONNÉES\n\nLe Codex protège les données des utilisateurs conformément au KVKK (loi sur la protection des données personnelles) et au RGPD (Règlement général européen sur la protection des données).\n\n• Vos données personnelles sont cryptées\n• Non partagé avec des tiers sans autorisation\n• Stocké sur des serveurs sécurisés\n\n2. DROITS DE L\'UTILISATEUR\n\nVos droits en tant qu\'utilisateurs :\n\n• Droit d\'accès à vos données\n• Droit de demander la rectification des données\n• Droit de demander la suppression des données (« Droit à l\'oubli »)\n• Droit à la portabilité des données\n• Droit de s\'opposer aux processus décisionnels automatisés\n\n3. COLLECTE ET UTILISATION DES DONNÉES\n\nCodex collecte les données suivantes :\n\n• Informations sur le compte (e-mail, nom d\'utilisateur)\n• Informations de profil (biographie, photo)\n• Données d\'utilisation (habitudes de lecture, likes)\n• Historique des transactions (achats, gains)\n\nCes données sont utilisées pour :\n• Prestation et amélioration des services\n• Système de recommandation personnalisé\n• Sécurité et prévention de la fraude\n• Remplir les obligations légales\n\n4. COOKIES\n\n• La plateforme utilise des cookies pour améliorer l\'expérience utilisateur\n• Cookies essentiels : requis pour la fonctionnalité de l\'application\n• Cookies d\'analyse : utilisés pour les statistiques d\'utilisation\n• Vous pouvez gérer les préférences en matière de cookies à partir des paramètres\n\n5. SUPPRESSION DE COMPTE\n\nVous pouvez supprimer votre compte à tout moment :\n\n• Utilisez l\'option Paramètres > Supprimer le compte.\n• Récupération possible dans les 30 jours\n• TOUTES vos données sont définitivement supprimées après 30 jours\n• Le solde de pièces inutilisé n\'est PAS REMBOURSÉ\n\n6. SÉCURITÉ DES DONNÉES\n\nCodex protège vos données en :\n\n• Utilisation du cryptage SSL/TLS\n• Réalisation d\'audits de sécurité réguliers\n• Surveillance et blocage des accès non autorisés\n• Application régulière de mises à jour de sécurité\n\n7. CONTACTEZ-NOUS POUR DE L\'ASSISTANCE\n\nPour des questions sur la confidentialité des données ou sur vos droits d\'utilisateur :\n• Système d\'assistance intégré à l\'application\n• E-mail : support@codexapp.com\n• Pour la politique de confidentialité : Paramètres > Politique de confidentialité\n\n8. CHANGEMENTS DE POLITIQUE\n\n• Codex se réserve le droit de mettre à jour ces informations légales\n• Les utilisateurs seront informés des changements importants\n• Un examen régulier de cette page est recommandé';

  @override
  String get legalFooterText =>
      'Ces informations juridiques expliquent vos droits et responsabilités ainsi que ceux de la plateforme lors de l\'utilisation de la plateforme Codex. Si vous avez des questions ou des préoccupations, veuillez contacter notre équipe d\'assistance.';

  @override
  String get legalLastUpdated => 'Dernière mise à jour : février 2026';

  @override
  String get legalAndDisclaimer =>
      'Mentions légales et clause de non-responsabilité';

  @override
  String get noBioYet => 'Aucune biographie ajoutée pour l\'instant.';

  @override
  String get currentPassword => 'Mot de passe actuel';

  @override
  String get wrongPassword => 'Le mot de passe actuel est erroné.';

  @override
  String get likedYourPost => 'j\'ai aimé ton message';

  @override
  String get commentedOnYourPost => 'j\'ai commenté ton message';

  @override
  String get repliedToYourLine => 'répondu à votre ligne';

  @override
  String get sentYouAGift => 'je t\'ai envoyé un cadeau';

  @override
  String get repostedYourPost => 'republié ton message';

  @override
  String get repliedToYourPost => 'j\'ai répondu à ton message';

  @override
  String get mentionedYou => 'je t\'ai mentionné';

  @override
  String get publishedANewStory => 'a publié une nouvelle histoire';

  @override
  String get publishedANewChapter => 'a publié un nouveau chapitre';

  @override
  String get codexChatTitle => 'Parler avec Codex';

  @override
  String get codexChatSubtitle => 'Discutez avec les personnages';

  @override
  String get codexChatBadge => 'IA';

  @override
  String get codexPreparing => 'Préparation de Codex...';

  @override
  String get codexActivate => 'Activer Codex';

  @override
  String get codexLoadingInfo =>
      'Chargement du moteur Codex. Cela n\'arrive qu\'une fois.';

  @override
  String get codexFirstTimeInfo =>
      'Je dois télécharger le moteur Codex sur votre téléphone (~2,5 Go) pour discuter avec les personnages. Il se télécharge une fois et fonctionne totalement hors-ligne.';

  @override
  String get stopDownload => 'Arrêter le téléchargement';

  @override
  String get codexOfflineSupport =>
      'Pas d\'internet requis après le téléchargement';

  @override
  String get poweredByCodex => 'Propulsé par Codex';

  @override
  String get aboutCodex => 'À propos de Codex';

  @override
  String get codexDescription =>
      'Codex est un moteur d\'IA propriétaire développé spécifiquement pour Codex Story. Tout le traitement se fait directement sur votre appareil.';

  @override
  String get codexLabelEngine => '🚀 Moteur';

  @override
  String get codexLabelPrivacy => '🔒 Confidentialité';

  @override
  String get codexLabelInternet => '🌐Internet';

  @override
  String get codexLabelChat => '💬 Discutez';

  @override
  String get codexStatusUnlimitedChat => 'Messagerie illimitée';

  @override
  String get codexStatusPrivacyInfo =>
      'Les données ne quittent jamais l\'appareil';

  @override
  String get codexStatusNoInternet => 'Non requis (Entièrement hors-ligne)';

  @override
  String get codexStatusCheckingDevice => 'Vérification de l\'appareil...';

  @override
  String get codexStatusCheckingModel => 'Vérification du fichier modèle...';

  @override
  String get codexStatusLoadingContext =>
      'Chargement des chapitres et du contexte du personnage...';

  @override
  String get codexStatusStartingSession =>
      'Démarrage de la session du personnage...';

  @override
  String get codexToChatWith => 'pour discuter avec';

  @override
  String codexChatHint(String characterName) {
    return 'Parlez avec $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Fichier modèle introuvable. Veuillez d\'abord télécharger.';

  @override
  String get storyWorldTitle => 'Monde de l\'histoire';

  @override
  String get charactersTab => 'Personnages';

  @override
  String get glossaryTab => 'Glossaire';

  @override
  String get timelineTab => 'Chronologie';

  @override
  String get factionsTab => 'Factions';

  @override
  String get worldMapTab => 'Carte du monde';

  @override
  String get relationMapTab => 'Carte des relations';

  @override
  String get factionName => 'Nom de la faction';

  @override
  String get factionMotto => 'Devise';

  @override
  String get factionMottoHint => 'Ex : L\'union fait la force...';

  @override
  String get factionDescription => 'Description';

  @override
  String get factionColor => 'Couleur';

  @override
  String get factionMembers => 'Membres';

  @override
  String get addFaction => 'Ajouter une faction';

  @override
  String get editFaction => 'Modifier la faction';

  @override
  String get noFactionsYet => 'Aucune faction ajoutée pour l\'instant.';

  @override
  String get selectMembers => 'Sélectionnez les membres';

  @override
  String memberCount(int count) {
    return 'Membres $count';
  }

  @override
  String get addRelation => 'Ajouter une relation';

  @override
  String get editRelation => 'Modifier la relation';

  @override
  String get relationType => 'Taper';

  @override
  String get relationRomantic => '❤️ Romantique';

  @override
  String get relationEnemy => '⚔️ Ennemi';

  @override
  String get relationFamily => '👨‍👩‍👧 Famille';

  @override
  String get relationAlly => '🤝 Allié';

  @override
  String get relationRival => '🔥Rival';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Trahison';

  @override
  String get relationServant => '🛡️ Serviteur';

  @override
  String get relationPolitical => '🏛️ Politique';

  @override
  String get relationMysterious => '❓ Mystérieux';

  @override
  String get relationDescription => 'Description';

  @override
  String get relationStrength => 'Force de la relation';

  @override
  String get relationDirection => 'Direction';

  @override
  String get oneWay => 'Sens Unique';

  @override
  String get twoWay => 'Bidirectionnel';

  @override
  String get showAll => 'Tous';

  @override
  String get connections => 'relations';

  @override
  String get noRelationsYet =>
      'Aucune relation de personnage ajoutée pour l\'instant.';

  @override
  String get selectCharacter => 'Sélectionnez un personnage';

  @override
  String get fromCharacter => 'Depuis';

  @override
  String get toCharacter => 'À';

  @override
  String get characterStatus => 'Statut';

  @override
  String get statusAlive => 'Vivant';

  @override
  String get statusDead => 'Mort';

  @override
  String get statusMissing => 'Manquant';

  @override
  String get statusUnknown => 'Inconnu';

  @override
  String get firstAppearance => 'Première apparition';

  @override
  String get firstAppearanceHint => 'Ex : chapitre 3';

  @override
  String get personalityTraits => 'Traits de personnalité';

  @override
  String get addTrait => 'Ajouter une caractéristique';

  @override
  String get traitName => 'Nom de la caractéristique';

  @override
  String get traitNameHint => 'Ex : Courage';

  @override
  String get traitValue => 'Valeur (1-10)';

  @override
  String get characterGallery => 'Galerie de personnages';

  @override
  String get addImage => 'Ajouter une image';

  @override
  String get characterProfile => 'Profil de personnage';

  @override
  String get worldMap => 'Carte du monde';

  @override
  String get uploadMap => 'Télécharger la carte';

  @override
  String get addPin => 'Ajouter une épingle';

  @override
  String get editPin => 'Modifier l\'épingle';

  @override
  String get pinTitle => 'Nom du lieu';

  @override
  String get pinDescription => 'Description de l\'emplacement';

  @override
  String get noPinsYet => 'Aucune épingle ajoutée pour l\'instant.';

  @override
  String get noMapYet => 'Aucune carte du monde téléchargée pour l\'instant.';

  @override
  String get tapToAddPin => 'Appuyez sur la carte pour ajouter une épingle';

  @override
  String get authorControls => 'Contrôles d\'auteur';

  @override
  String get visibilitySettings => 'Paramètres de visibilité';

  @override
  String get hideItem => 'Cacher';

  @override
  String get showItem => 'Montrer';

  @override
  String get spoilerProtection => 'Protection contre les spoilers';

  @override
  String get visibleAfterChapter => 'Visible après le chapitre';

  @override
  String get worldStats => 'Statistiques mondiales';

  @override
  String get hiddenItems => 'Objets cachés';

  @override
  String get visibleItems => 'Éléments visibles';

  @override
  String get exploreWorld => 'Explorez le monde';

  @override
  String get worldBuilding => 'Bâtiment du monde';

  @override
  String get noContentYet => 'Aucun contenu ajouté pour l\'instant.';

  @override
  String get writeToCreateStory => 'Écrire pour créer une histoire';

  @override
  String get recordToCreateStory => 'Enregistrer pour créer une histoire';

  @override
  String get voiceNoteManagementDesc =>
      'Une note vocale est jointe à votre histoire. Qu\'aimeriez-vous faire ?';

  @override
  String get draftAutoLoaded => 'Brouillon chargé automatiquement';

  @override
  String get draftFound => 'Brouillon trouvé';

  @override
  String get draftRestoreQuestion =>
      'Vous avez un brouillon non enregistré. Souhaitez-vous le charger ?';

  @override
  String get noDelete => 'Non, supprimer';

  @override
  String get yesLoad => 'Oui, charger';

  @override
  String get selectHint => 'Sélectionner...';

  @override
  String get currentMembers => 'Membres actuels';

  @override
  String get charactersCount => 'count Caractères';

  @override
  String get wordCountLabel => 'count Mots';

  @override
  String get overview => 'Aperçu';

  @override
  String get analytics => 'Analytique';

  @override
  String get quickLook => 'Aperçu rapide';

  @override
  String get likesNoun => 'Goûts';

  @override
  String get commentsNoun => 'Commentaires';

  @override
  String get libraryNoun => 'Bibliothèque';

  @override
  String get authorNoteTab => 'Note de l\'auteur';

  @override
  String get storyTip => 'Astuce d\'histoire';

  @override
  String get dashboardAuthorNoteDesc =>
      'Assurez-vous que votre image de couverture est de haute qualité. Les lecteurs cliquent sur des couvertures attractives 40 % de plus.';

  @override
  String get formatInteractive => 'Histoire interactive';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Créez une fiction interactive avec des chemins de branchement et des fins différentes en fonction des choix du lecteur.';

  @override
  String get standardStoryDesc =>
      'Expérience de lecture linéaire traditionnelle écrite chapitre par chapitre.';

  @override
  String get nodes => 'Nœuds';

  @override
  String get roadmap => 'Feuille de route';

  @override
  String get howToWriteInteractive =>
      'Comment écrire une histoire interactive ?';

  @override
  String get howToWriteStep1Title => 'Créer un nœud de démarrage';

  @override
  String get howToWriteStep1Desc =>
      'Le premier nœud que vous ajoutez devient le point d\'entrée de l\'histoire.';

  @override
  String get howToWriteStep2Title => 'Écrire le texte de l\'histoire';

  @override
  String get howToWriteStep2Desc =>
      'Écrivez les paragraphes que le lecteur verra à l\'intérieur du nœud.';

  @override
  String get howToWriteStep3Title => 'Ajouter des options de décision';

  @override
  String get howToWriteStep3Desc =>
      'Ajoutez des boutons comme « Aller à gauche », « Aller à droite » pour le lecteur.';

  @override
  String get howToWriteStep4Title => 'Lier les nœuds ensemble';

  @override
  String get howToWriteStep4Desc =>
      'Sélectionnez le nœud auquel mène chaque décision.';

  @override
  String get howToWriteStep5Title => 'Définir les points finaux';

  @override
  String get howToWriteStep5Desc =>
      'Marquez les nœuds où l\'histoire se termine comme « Point final ».';

  @override
  String get gotItClose => 'Compris, ferme';

  @override
  String get totalNodes => 'Nombre total de nœuds';

  @override
  String get endPoints => 'Points finaux';

  @override
  String get noChoiceNodes => 'Aucun choix';

  @override
  String get unlinkedOptions => 'Sans lien';

  @override
  String get fullyLinked => 'Entièrement lié';

  @override
  String get missingLink => 'Lien manquant';

  @override
  String get noOptions => 'Aucune option';

  @override
  String get endNode => 'Nœud final';

  @override
  String get unlinked => 'Sans lien';

  @override
  String get notSet => 'Non défini';

  @override
  String nodeOptions(int count) {
    return 'Options : $count';
  }

  @override
  String get deleteNodeWarning =>
      'Êtes-vous sûr de vouloir supprimer ce nœud et ses options liées ?';

  @override
  String get treeStartNode => 'Nœud de démarrage';

  @override
  String get treeNormalNode => 'Nœud régulier';

  @override
  String get treeEndNode => 'Nœud final';

  @override
  String get treeWarning => 'Manquant/Erreur';

  @override
  String routeTo(String target) {
    return 'Cible : $target';
  }

  @override
  String get nodeEditor => 'Éditeur de nœuds';

  @override
  String get addNode => 'Ajouter un nouveau nœud';

  @override
  String get editNode => 'Modifier le nœud';

  @override
  String get nodeTitle => 'Titre du nœud';

  @override
  String get nodeContent => 'Contenu de l\'histoire';

  @override
  String get nodeTitleHint => 'Ex : La Forêt Sombre';

  @override
  String get nodeContentHint =>
      'Que se passe-t-il dans cette partie de l\'histoire ? Décrivez la scène...';

  @override
  String get nodeIsEnd => 'Est-ce un point FIN ?';

  @override
  String get nodeIsEndDesc =>
      'Si cette option est sélectionnée, aucune option n\'est proposée et l\'histoire se termine ici.';

  @override
  String get options => 'Possibilités';

  @override
  String get addOption => 'Ajouter une option';

  @override
  String get optionTextHint =>
      'Ex : S\'enfoncer plus profondément dans la forêt';

  @override
  String get targetNodeNotSet => 'Nœud cible non défini';

  @override
  String targetNodeSet(String target) {
    return 'Cible : $target';
  }

  @override
  String get selectTargetNode => 'Sélectionnez le nœud cible';

  @override
  String get nodeStartStart => 'Recommencer';

  @override
  String nodeTransitions(int count) {
    return 'Étape $count';
  }

  @override
  String get decisionRequired => 'Décision requise :';

  @override
  String get noOptionForReader => 'Aucune option ajoutée pour le lecteur ici.';

  @override
  String get optionNotLinked => 'Cette option n’est encore liée à aucun nœud !';

  @override
  String get storyEnd => 'LA FIN';

  @override
  String storyEndSteps(int count) {
    return 'Vous avez atteint cette fin en étapes $count !';
  }

  @override
  String get storyEndChoices => 'Vos choix vous ont conduit à cette fin.';

  @override
  String get playAgainDiff => 'Rejouez avec différents choix';

  @override
  String get badgeInteractive => 'INTERACTIF';

  @override
  String get badgeDuet => 'DUO';

  @override
  String get badgeAudioBook => 'LIVRE AUDIO';

  @override
  String get likeLoginRequired => 'Vous devez vous connecter pour aimer.';

  @override
  String get giftLoginRequired =>
      'Vous devez vous connecter pour envoyer un cadeau.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Pièces envoyées à l\'auteur ! Merci 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Échec de l\'envoi du cadeau : $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Une erreur est survenue : $error';
  }

  @override
  String get targetNodeNotFound => 'Nœud cible introuvable.';

  @override
  String get noDataFound => 'Aucune donnée trouvée.';

  @override
  String get goBack => 'Retourner';

  @override
  String welcomeUser(String name) {
    return 'Bienvenue, $name';
  }

  @override
  String get writeJourneyReady =>
      'Que pouvez-vous faire aujourd’hui dans votre parcours d’auteur ?';

  @override
  String get coAuthors => 'Co-auteurs';

  @override
  String get addCoAuthor => 'Ajouter';

  @override
  String get noCoAuthorsYet => 'Pas encore de co-auteurs.';

  @override
  String get searchUserHint => 'Rechercher avec le nom d\'utilisateur...';

  @override
  String get coAuthorInviteTitle => 'Invitation co-auteur';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName vous a ajouté en tant que co-auteur de l\'histoire « $storyTitle » !';
  }

  @override
  String get unnamedStory => 'Histoire sans nom';

  @override
  String get anonymousWriter => 'Un écrivain';

  @override
  String currentlyEditing(String name) {
    return 'En cours d\'édition : $name';
  }

  @override
  String get unnamedCoAuthor => 'Coauteur';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Nous vous recommandons de laisser au moins 3 chapitres libres pour Codex Originals. Si les lecteurs apprécient les premiers chapitres, ils voudront acheter le reste de l’histoire.';

  @override
  String get swipeUpForNextCody => 'Balayez vers le haut pour le prochain Cody';

  @override
  String get featuresSection => 'CARACTÉRISTIQUES';

  @override
  String get codexWrapped => 'Codex enveloppé';

  @override
  String get codexWrappedDesc => 'Votre résumé de lecture annuel';

  @override
  String get readingChallenges => 'Défis de lecture';

  @override
  String get readingChallengesDesc => 'Fixez vos objectifs de lecture';

  @override
  String get writingStreak => 'Série d\'écriture';

  @override
  String get writingStreakDesc =>
      'Suivez vos habitudes d\'écriture quotidiennes';

  @override
  String get bookClubs => 'Clubs de lecture';

  @override
  String get bookClubsDesc => 'Lire et discuter ensemble';

  @override
  String get writingMarathon => 'Marathon d’écriture';

  @override
  String get writingMarathonDesc => 'Événements de style NaNoWriMo';

  @override
  String get wrappedLoading => 'Résumer votre année...';

  @override
  String get wrappedNoData => 'Pas encore assez de données';

  @override
  String get wrappedNoDataDesc =>
      'Continuez à lire et à écrire pour débloquer votre Codex Wrapped !';

  @override
  String get wrappedSwipe => 'Glisser';

  @override
  String wrappedYourYear(int year) {
    return '$year était votre année !';
  }

  @override
  String get wrappedStoriesRead => 'histoires lues';

  @override
  String get wrappedTopGenre => 'Meilleurs genres';

  @override
  String get wrappedTopGenreDesc => 'Le genre qui a volé ton cœur';

  @override
  String get wrappedReadingTime => 'Temps de lecture total';

  @override
  String get wrappedReadingTimeDesc =>
      'des heures passées à plonger dans des histoires';

  @override
  String get wrappedWordsRead => 'Marathon des mots';

  @override
  String get wrappedWordsReadDesc => 'mots lus';

  @override
  String get wrappedWriterSoul => 'L\'âme de l\'écrivain';

  @override
  String get wrappedWriterSoulDesc => 'mots écrits';

  @override
  String wrappedPercentile(int percentile) {
    return 'Vous êtes dans le top $percentile% !';
  }

  @override
  String get wrappedPercentileDesc => 'Parmi les lecteurs du Codex';

  @override
  String get wrappedLongestStreak => 'La plus longue séquence';

  @override
  String get wrappedLongestStreakDesc =>
      'jours d\'écriture consécutifs — génial !';

  @override
  String get quizTitle => 'Quel personnage es-tu ?';

  @override
  String get quizDesc => 'Répondez au quiz de personnalité !';

  @override
  String get quizYouAre => 'Tu es...';

  @override
  String quizShareText(String name) {
    return 'J\'ai $name ! Quel personnage es-tu ? #Manuscrit';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Carte de devis';

  @override
  String get quoteStudioShareBtn => 'Partager';

  @override
  String get quoteCardTitle => 'Carte de devis';

  @override
  String get quoteShare => 'Partager';

  @override
  String get challengesTitle => 'Défis de lecture';

  @override
  String get challengesEmpty => 'Aucun objectif fixé pour l\'instant';

  @override
  String get challengesEmptyDesc =>
      'Fixez-vous des objectifs de lecture pour booster votre motivation !';

  @override
  String get challengesAddGoal => 'Ajouter un objectif';

  @override
  String get challengesPickGoal => 'Choisissez un objectif';

  @override
  String get challengesSetTarget => 'Définissez votre objectif';

  @override
  String challengesGoalSet(int target) {
    return 'Objectif fixé : $target !';
  }

  @override
  String challengeYearlyBooks(int year) {
    return 'Objectif de lecture $year';
  }

  @override
  String get challengeGenreExplorer => 'Explorateur de genres';

  @override
  String get challengeNewAuthors => 'Découverte d\'un nouvel auteur';

  @override
  String get challengeReadingMarathon => 'Marathon de lecture';

  @override
  String get challengeChapterHunter => 'Chasseur de chapitre';

  @override
  String get streakTitle => 'Série d\'écriture';

  @override
  String get streakDaysInRow => 'jours d\'affilée';

  @override
  String streakLongest(int days) {
    return 'Le plus long : $days jours';
  }

  @override
  String get streakCalendar => 'Calendrier d\'écriture';

  @override
  String get streakDailyGoal => 'Objectif quotidien';

  @override
  String get streakRecordStreak => 'Série record';

  @override
  String get streakFreezing => 'La séquence est glaciale !';

  @override
  String get streakFreezingDesc =>
      'Vous n\'avez pas écrit aujourd\'hui. Sauvez votre séquence pour 10 pièces !';

  @override
  String get streakRescue => 'Sauvetage';

  @override
  String get streakRescued => 'Série sauvée ! 🔥';

  @override
  String get streakNotEnoughCoins => 'Pas assez de pièces';

  @override
  String get streakLessLabel => 'Moins';

  @override
  String get streakMoreLabel => 'Plus';

  @override
  String get streakWords => 'Mots';

  @override
  String get bookClubTitle => 'Clubs de lecture';

  @override
  String get bookClubDiscover => 'Découvrir';

  @override
  String get bookClubMine => 'Mes clubs';

  @override
  String get bookClubCreate => 'Créer un club';

  @override
  String get bookClubJoin => 'Rejoindre';

  @override
  String get bookClubJoined => 'J\'ai rejoint le club ! 🎉';

  @override
  String get bookClubCreated => 'Club créé ! 🎉';

  @override
  String get bookClubNoClubs => 'Pas encore de clubs. Créez le premier !';

  @override
  String get bookClubNoJoined => 'Vous n\'avez encore rejoint aucun club';

  @override
  String get bookClubName => 'Nom du club';

  @override
  String get bookClubDescription => 'Description';

  @override
  String get bookClubStoryId => 'ID d\'histoire (facultatif)';

  @override
  String bookClubMembers(int count) {
    return 'Membres de $count';
  }

  @override
  String get liveReadingTitle => 'Lecture en direct';

  @override
  String get liveLabel => 'EN DIRECT';

  @override
  String get liveListeners => 'auditeurs';

  @override
  String get liveYouAreReading => 'Vous lisez';

  @override
  String get liveYouAreListening => 'Écoute';

  @override
  String get liveReading => 'Vous lisez';

  @override
  String get liveListening => 'Écoute';

  @override
  String get liveWriteMsg => 'Écrire un message...';

  @override
  String get liveChatHint => 'Tapez un message...';

  @override
  String get liveSessionEnded => 'Séance terminée';

  @override
  String get betaReaderTitle => 'Sélectionnez les lecteurs bêta';

  @override
  String get betaReaderInfo =>
      'Les lecteurs sélectionnés peuvent lire et commenter le chapitre avant sa publication. Vous pouvez sélectionner jusqu\'à 5 personnes.';

  @override
  String betaReaderSend(int count) {
    return 'Envoyer ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Envoyé aux lecteurs bêta de $count ! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Aucun abonné trouvé';

  @override
  String get betaInviteTitle => '📝 Invitation à la lecture bêta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Vous avez été invité à lire « $storyTitle » — $chapterTitle avant sa publication !';
  }

  @override
  String get marathonTitle => 'Marathon d’écriture';

  @override
  String get marathonStyle => 'Style NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Événements actifs';

  @override
  String get marathonLeaderboard => '🏆 Classement';

  @override
  String get marathonNoEvents => 'Aucun événement actif pour le moment';

  @override
  String get marathonComingSoon => 'Le grand marathon commence en novembre !';

  @override
  String get marathonJoin => 'Rejoindre';

  @override
  String marathonTargetWords(int target) {
    return 'Cible : mots $target';
  }

  @override
  String get marathonJoined => 'Vous avez rejoint le marathon ! ✍️';

  @override
  String get marathonWords => 'mots';

  @override
  String marathonTarget(int count) {
    return 'Cible : mots $count';
  }

  @override
  String marathonWordCount(int count) {
    return '$count mots';
  }

  @override
  String get giftChapterTitle => '🎁 Cadeau épisode !';

  @override
  String get giftChapterPrice => 'Pour 5 pièces';

  @override
  String get giftSearchUser => 'Rechercher un utilisateur...';

  @override
  String get giftSendBtn => 'Envoyer 🎁';

  @override
  String get giftNotEnoughCoins => 'Pas assez de pièces';

  @override
  String get giftAlreadyOwned => 'Cet utilisateur possède déjà ce chapitre';

  @override
  String get giftNotifTitle => '🎁 Cadeau de chapitre !';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender vous a offert le chapitre \"$chapter\" !';
  }

  @override
  String get audioComments => 'Commentaires audio';

  @override
  String get audioCommentsRecord => 'Enregistrer';

  @override
  String get audioCommentsStop => 'Arrêt';

  @override
  String get audioCommentsEmpty =>
      'Aucun commentaire audio pour l\'instant. Soyez le premier ! 🎙️';

  @override
  String get audioCommentAdded => 'Commentaire audio ajouté !';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Appuyez pour révéler';

  @override
  String purchaseBuyAll(int price) {
    return 'Acheter tout (pièces $price)';
  }

  @override
  String get purchaseBuyAllDesc => 'Débloquez tous les chapitres en même temps';

  @override
  String get purchaseBuyAllTitle => 'Acheter tous les chapitres';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Débloquer tous les chapitres pour les pièces $price ? (20% de réduction !)';
  }

  @override
  String get purchaseBuyBtn => 'ACHETER';

  @override
  String get purchaseSuccess => 'Tous les chapitres débloqués ! 🎉';

  @override
  String get pdfExportTitle => 'Télécharger au format PDF';

  @override
  String get pdfExportDesc => 'Lire l\'histoire hors ligne';

  @override
  String get pdfGenerating => 'Génération de PDF...';

  @override
  String get pdfGenerateError => 'Impossible de générer le PDF';

  @override
  String get voiceMappingTitle => 'Cartographie vocale';

  @override
  String get voiceMappingSave => 'Sauvegarder';

  @override
  String get voiceMappingInfo =>
      'Sélectionnez une voix différente pour chaque personnage. Pendant la lecture TTS, les dialogues seront lus avec la voix mappée.';

  @override
  String get voiceMappingSaved => 'Mappages vocaux enregistrés ! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narrateur';

  @override
  String get fanficLabel => 'Fanfictions';

  @override
  String get fanficOriginalStory => 'Histoire originale';

  @override
  String get fanficBadge => 'FAN-FICTIONS';

  @override
  String get fanficCreateLabel => 'Est-ce une fan fiction ?';

  @override
  String get fanficSelectOriginal => 'Sélectionnez l\'histoire originale';

  @override
  String get storyViews => 'Vues';

  @override
  String get storyLikes => 'Goûts';

  @override
  String get storyStatus => 'Statut';

  @override
  String get storyCompleted => 'Complété';

  @override
  String get storyOngoing => 'En cours';

  @override
  String get storyCopyright => 'Droit d\'auteur';

  @override
  String get storyAllRightsReserved => 'Tous droits réservés';

  @override
  String get storyTargetAudience => 'Public cible';

  @override
  String get storyGeneral => 'Général';

  @override
  String storyChapter(int num) {
    return 'Chapitre $num';
  }

  @override
  String get settingsLibrary => 'Bibliothèque';

  @override
  String get editorPicksManagement => 'Gestion des choix de l\'éditeur';

  @override
  String get editorPicksAddList => 'Ajouter une liste';

  @override
  String get editorPicksCreateNew => 'Créer nouveau';

  @override
  String get editorPicksShowOnHome => 'Afficher sur la page d\'accueil';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Lorsque cette fonctionnalité est désactivée, les choix n\'apparaîtront pas sur la page d\'accueil.';

  @override
  String get editorPicksNoneYet => 'Pas encore de choix de l\'éditeur';

  @override
  String get editorPicksGetStarted =>
      'Commencez avec « Ajouter une liste » ou « Créer un nouveau »';

  @override
  String get editorPicksUntitled => 'Sans titre';

  @override
  String get editorPicksUnknown => 'Inconnu';

  @override
  String editorPicksStoryCount(int count) {
    return '$count histoires';
  }

  @override
  String get editorPicksDeactivate => 'Désactiver';

  @override
  String get editorPicksActivate => 'Activer';

  @override
  String get editorPicksChangePriority => 'Changer la priorité';

  @override
  String get editorPicksEdit => 'Modifier';

  @override
  String get editorPicksDeleteLabel => 'Supprimer';

  @override
  String get editorPicksPriorityHint => 'Priorité (supérieure = supérieure)';

  @override
  String get editorPicksCancel => 'ANNULER';

  @override
  String get editorPicksSave => 'SAUVEGARDER';

  @override
  String get editorPicksDeleteTitle => 'Supprimer le choix';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" sera supprimé. Es-tu sûr?';
  }

  @override
  String get editorPicksDeleteButton => 'SUPPRIMER';

  @override
  String get editorPicksImportPublicLists => 'Importer des listes publiques';

  @override
  String get editorPicksNoPublicLists =>
      'Aucune liste de lecture publique trouvée';

  @override
  String get editorPicksUnnamed => 'Anonyme';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • Histoires $count';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" ajouté aux choix de l\'éditeur !';
  }

  @override
  String get editorPicksDefaultCurator => 'Éditeurs du Codex';

  @override
  String get editorPicksNewPickTitle => 'Choix du nouveau rédacteur';

  @override
  String get editorPicksTitleLabel => 'Titre';

  @override
  String get editorPicksTitleHint => 'Pour les jours de pluie...';

  @override
  String get editorPicksCuratorLabel => 'Nom de l\'éditeur';

  @override
  String get editorPicksCoverUrlLabel => 'URL de couverture (facultatif)';

  @override
  String get editorPicksTagsLabel => 'Balises (séparées par des virgules)';

  @override
  String get editorPicksTagsHint => 'romantique, aventure';

  @override
  String get editorPicksCreateButton => 'CRÉER';

  @override
  String get editorPicksCreatedSuccess => 'Nouvelle sélection créée !';

  @override
  String get editorPicksEditTitle => 'Modifier le choix';

  @override
  String get editorPicksCoverUrlShort => 'URL de couverture';

  @override
  String get editorPicksTagsShortLabel => 'Balises (virgule)';

  @override
  String get editorPicksUpdateButton => 'MISE À JOUR';

  @override
  String get editorPicksSectionTitle => 'Choix de l\'éditeur';

  @override
  String get storyDnaTitle => 'L\'ADN de votre histoire';

  @override
  String get storyDnaSubtitle => 'Vos habitudes de lecture';

  @override
  String get writerStories => 'Histoires';

  @override
  String get writerReads => 'Lit';

  @override
  String get writerFollowers => 'Abonnés';

  @override
  String get searchInStories => 'Rechercher dans les histoires...';

  @override
  String get collaboratorsTab => 'Collaborateurs';

  @override
  String get quickActions => 'Actions rapides';

  @override
  String get previewAction => 'Aperçu';

  @override
  String get finishAction => 'Finition';

  @override
  String get continueAction => 'Continuer';

  @override
  String get mapTab => 'Carte';

  @override
  String get relationsTab => 'Rapports';

  @override
  String get detailedAnalysis => 'Analyse détaillée';

  @override
  String get analyticsSubtitle =>
      'Découvrez la performance de votre histoire et votre public.';

  @override
  String get editMetadata => 'Modifier les métadonnées';

  @override
  String get markAsCompleted => 'Marquer comme terminé';

  @override
  String get markAsOngoing => 'Marquer comme en cours';

  @override
  String get dangerZone => 'Zone dangereuse';

  @override
  String get deleteStoryPermanently => 'Supprimer l\'histoire définitivement';

  @override
  String get globalRanking => 'CLASSEMENT MONDIAL';

  @override
  String get newAudioChapterTitle => 'Nouveau chapitre audio';

  @override
  String get untitledStory => 'Sans titre';

  @override
  String get anAuthor => 'Un auteur';

  @override
  String get tapToContinue => 'Appuyez pour continuer';

  @override
  String get deleteDraft => 'Supprimer le brouillon';

  @override
  String get deleteDraftConfirm =>
      'Êtes-vous sûr de vouloir supprimer définitivement ce brouillon ?';

  @override
  String get deleteAction => 'Supprimer';

  @override
  String get analysisTab => 'Analyse';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Pas assez de chapitres pour l\'analyse.';

  @override
  String get engagementScore => 'Score d\'engagement';

  @override
  String get readingConsistency => 'Cohérence de lecture';

  @override
  String get chapterTransitionRate => 'Taux de transition des chapitres (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Gérer l\'abonnement';

  @override
  String get mySubscribers => 'Mes abonnés';

  @override
  String get mySubscribersDesc => 'Afficher vos abonnés';

  @override
  String get appearance => 'Apparence';

  @override
  String get mySubscriptionsTitle => 'Mes abonnements';

  @override
  String get webVersionBeta => 'VERSION WEB (BÊTA)';

  @override
  String get webServer => 'Serveur Web';

  @override
  String webServerRunning(String url) {
    return 'En cours d\'exécution : $url';
  }

  @override
  String get webServerDesc =>
      'Écrivez vos histoires depuis votre navigateur de bureau';

  @override
  String get addressCopied => 'Adresse copiée dans le presse-papier !';

  @override
  String get webVersionTitle => 'Version Web du Codex';

  @override
  String get betaLabel => 'BÊTA';

  @override
  String get webVersionDesc =>
      'La version Web du Codex est actuellement en version bêta et en développement actif. Cette fonctionnalité est exclusivement disponible pour les auteurs utilisant l\'application.';

  @override
  String get whyWebVersion => 'Pourquoi la version Web ?';

  @override
  String get webFeature1 =>
      'Écrivez confortablement sur un grand écran : utilisez le grand écran et le clavier complet de votre bureau pour rédiger vos histoires beaucoup plus efficacement.';

  @override
  String get webFeature2 =>
      'Synchronisation instantanée : tout ce que vous écrivez sur votre téléphone ou sur votre Web apparaît instantanément sur l\'autre plateforme.';

  @override
  String get webFeature3 =>
      'Expérience d\'écriture professionnelle : faites passer votre expérience d\'auteur au niveau supérieur avec un éditeur plus large, une barre d\'outils avancée et une interface adaptée au bureau.';

  @override
  String get connectionInfo => 'Informations de connexion';

  @override
  String get connectionDesc =>
      'Ouvrez l\'adresse ci-dessus dans le navigateur de votre ordinateur. Votre téléphone et votre ordinateur doivent être sur le même réseau Wi-Fi.';

  @override
  String get betaWarning =>
      'Certaines fonctionnalités peuvent être limitées pendant la version bêta ou des erreurs inattendues peuvent survenir. Il prend en charge 13 langues différentes mais il peut manquer des traductions. Vos commentaires nous sont très précieux.';

  @override
  String get okButton => 'D\'ACCORD';

  @override
  String get themeTitle => 'Thème';

  @override
  String get themeLight => 'Lumière';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSystem => 'Système';

  @override
  String get chooseTheme => 'Choisir un thème';

  @override
  String get followDeviceSetting => 'Suivre les paramètres de l\'appareil';

  @override
  String get brightTheme => 'Thème lumineux';

  @override
  String get darkThemeDesc => 'Thème sombre';

  @override
  String get wrappedTotalReadTime => 'Temps de lecture total';

  @override
  String get wrappedReadHoursDesc => 'des heures plongées dans des histoires';

  @override
  String get wrappedWordMarathon => 'Marathon des mots';

  @override
  String get wrappedAuthorSoul => 'Auteur Âme';

  @override
  String get wrappedWordsWrittenDesc => 'mots écrits';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Haut $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Parmi les lecteurs du Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days jours';
  }

  @override
  String get wrappedStreakDesc => 'a écrit consécutivement — incroyable !';

  @override
  String get wrappedKeepExploring => 'Continuez à explorer !';

  @override
  String get challengeYearlyBooksDesc =>
      'Combien d’histoires allez-vous lire cette année ?';

  @override
  String get challengeMonthlyGenres => 'Explorateur de genres';

  @override
  String get challengeMonthlyGenresDesc =>
      'Lisez des histoires dans différents genres ce mois-ci';

  @override
  String get challengeNewAuthorsDesc =>
      'Découvrez de nouveaux auteurs cette année';

  @override
  String get challengeReadingHours => 'Marathon de lecture';

  @override
  String get challengeReadingHoursDesc =>
      'Combien d’heures lirez-vous cette année ?';

  @override
  String get challengeChaptersRead => 'Chasseur de chapitre';

  @override
  String get challengeChaptersReadDesc =>
      'Combien de chapitres terminerez-vous cette année ?';

  @override
  String get challengeTypeTitle1 => 'Objectif de lecture annuel';

  @override
  String get challengeTypeTitle2 => 'Explorateur de genres';

  @override
  String get challengeTypeTitle3 => 'Découverte d\'un nouvel auteur';

  @override
  String get challengeTypeTitle4 => 'Marathon de lecture';

  @override
  String get challengeTypeTitle5 => 'Chasseur de chapitre';

  @override
  String get challengeTypeDesc1 => 'lire des histoires';

  @override
  String get challengeTypeDesc2 => 'découvrir différents genres';

  @override
  String get challengeTypeDesc3 => 'découvrir de nouveaux auteurs';

  @override
  String get challengeTypeDesc4 => 'lire les heures';

  @override
  String get challengeTypeDesc5 => 'terminer les chapitres';

  @override
  String get bookClubNotStarted => 'Pas encore commencé';

  @override
  String get bookClubDefaultName => 'Club de lecture';

  @override
  String get bookClubWeek1 => 'Semaine 1';

  @override
  String get challengeDefault => 'Défi';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Dactylographie...';

  @override
  String get startChatConversation =>
      'Envoyez le premier message pour démarrer la conversation.';

  @override
  String get chatBubblePost => 'Poste';

  @override
  String get chatBubblePostNotFound => 'Message introuvable';

  @override
  String get chatBubbleAnonymous => 'Anonyme';

  @override
  String get chatBubbleStory => 'Histoire';

  @override
  String get chatBubbleRead => 'Lire';

  @override
  String get errorLoadingContent => 'Erreur de chargement du contenu.';

  @override
  String get newLikeTitle => 'Nouveau J\'aime !';

  @override
  String chapterWithNumber(int number) {
    return 'Chapitre $number';
  }

  @override
  String get nextChapter => 'CHAPITRE SUIVANT';

  @override
  String get prevChapter => 'CHAPITRE PRÉCÉDENT';

  @override
  String get shareSelectedText => 'Partager le texte sélectionné';

  @override
  String get selectTextFirst => 'Sélectionnez d\'abord le texte';

  @override
  String get shareAsDiscussionDescription =>
      'Partager sous forme de message dans les discussions';

  @override
  String get shareStoryToFriendDescription =>
      'Envoyer l\'histoire sous forme de message';

  @override
  String get selectTextToShare => 'Sélectionnez le texte à partager';

  @override
  String get autoArrange => 'Organiser automatiquement';

  @override
  String get factionPowerInfluence => 'Valeurs de pouvoir et d’influence';

  @override
  String get factionPower => 'Pouvoir';

  @override
  String get factionInfluence => 'Influence';

  @override
  String get factionLeader => 'Chef de faction';

  @override
  String get factionLeaderRole => 'Chef';

  @override
  String get factionNoLeaderSelected => 'Aucun leader sélectionné';

  @override
  String get factionNoLeader => 'Pas de chef';

  @override
  String get factionNoMembers =>
      'Il n\'y a pas encore de membres dans cette faction.';

  @override
  String factionPowerPercent(String value) {
    return 'Pouvoir de faction : $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Influence : $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Leader : $name';
  }

  @override
  String get factionPowerLabel => 'Pouvoir';

  @override
  String get factionInfluenceLabel => 'Influence';

  @override
  String get timelineDateLabel => 'Date/Heure';

  @override
  String get mapLoadError =>
      'La carte n\'a pas pu être chargée (CORS / Réseau)';

  @override
  String get mapCartographyPanel => 'PANNEAU DE CARTOGRAPHIE';

  @override
  String get mapAllLocations => 'Tous les emplacements';

  @override
  String get mapNoLocationsFound => 'Aucun emplacement trouvé.';

  @override
  String get mapPinLocationType => 'Type d\'emplacement';

  @override
  String get mapPinDefault => 'Point standard';

  @override
  String get mapPinCastle => 'Château / Forteresse';

  @override
  String get mapPinCity => 'Ville / Village';

  @override
  String get mapPinForest => 'Forêt / Région';

  @override
  String get mapPinDungeon => 'Donjon / Cave';

  @override
  String get mapPinTemple => 'Temple/Zone sacrée';

  @override
  String get relationTreeView => 'Arbre généalogique';

  @override
  String get relationNetworkView => 'Réseau de relations';

  @override
  String generationLevel(int level) {
    return 'Génération $level';
  }

  @override
  String get spouse => 'Conjoint';

  @override
  String get siblings => 'Frères et sœurs';

  @override
  String get descendants => 'Descendance';

  @override
  String get ancestors => 'Ancêtres';

  @override
  String get familyTreeTab => 'Arbre généalogique';

  @override
  String get moreFamilyTrees => 'Plus';

  @override
  String get createFamilyTree => 'Créer un arbre généalogique';

  @override
  String get familyTreeName => 'Nom de famille';

  @override
  String get familyTreeNameHint => 'par ex. Famille Crawley';

  @override
  String get addFamilyMember => 'Ajouter un membre';

  @override
  String get editFamilyMember => 'Modifier un membre';

  @override
  String get memberName => 'Nom';

  @override
  String get memberNameHint => 'Entrez le nom de la personne';

  @override
  String get relatedTo => 'En rapport avec';

  @override
  String get relationLabelTitle => 'Relation';

  @override
  String get relationLabelHint =>
      'par ex. Fils, fille, conjoint, petit-enfant...';

  @override
  String get familyFounder => 'Fondateur de la famille';

  @override
  String get noFamilyTreesYet =>
      'Aucun arbre généalogique créé pour l\'instant.';

  @override
  String get noMembersYet =>
      'Aucun membre dans cet arbre pour le moment.\nCommencez par ajouter le fondateur.';

  @override
  String get deleteFamilyTree => 'Supprimer l\'arbre généalogique';

  @override
  String get deleteMember => 'Supprimer un membre';

  @override
  String get familyTreeDeleteConfirm =>
      'Êtes-vous sûr de vouloir supprimer cet arbre généalogique et tous ses membres ?';

  @override
  String get memberDeleteConfirm =>
      'Êtes-vous sûr de vouloir supprimer ce membre ?';

  @override
  String get familyTreeCreated => 'Arbre généalogique créé.';

  @override
  String get selectNone => 'Aucun (ancêtre racine)';

  @override
  String get founderLabel => 'Fondateur';

  @override
  String get swipeUpDiscover => 'Glissez vers le haut pour découvrir';

  @override
  String get postSaved => 'Message enregistré !';

  @override
  String get postUnsaved => 'Message supprimé de l\'enregistrement.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Balayages quotidiens vers la gauche : $count';
  }

  @override
  String get matchEveryone => 'Tout le monde';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Intérêt partagé : $genre $emoji';
  }

  @override
  String get sharedFictionTaste => 'Goût de fiction partagée ✍️';

  @override
  String get authorCompatibility => 'Compatibilité des auteurs ✨';

  @override
  String get itsAMatch => 'C\'EST UN MATCH ! 🎉';

  @override
  String get icebreakerPrompt =>
      'Brise-glace : demandez-leur :\n\"Qu\'est-ce qui vous inspire le plus lorsque vous écrivez ?\" ✍️';

  @override
  String get addBook => 'Ajouter un livre';

  @override
  String get matchProfilePreviewReason => 'Aperçu du profil ✨';

  @override
  String get profileDefaultName => 'Nom';

  @override
  String get genrePsychology => 'Psychologie';

  @override
  String get genrePersonalGrowth => 'Croissance personnelle';

  @override
  String get focusModeTitle => 'Mode Concentration (Pomodoro)';

  @override
  String get focusModeTooltip => 'Mode Concentration (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Définissez votre temps de lecture et restez concentré. Vous gagnerez 25 XP à la fin !';

  @override
  String get focusModeComplete =>
      'Vous avez terminé le Mode Concentration avec succès ! Vous avez gagné 25 XP.';

  @override
  String get focusModeCongrats => 'Félicitations !';

  @override
  String get focusModeClose => 'Fermer';

  @override
  String get focusModePause => 'Pause';

  @override
  String get focusModeResume => 'Reprendre';

  @override
  String get focusModeStop => 'Arrêter';

  @override
  String get focusModeTestLabel => '10 Sec (Mode Test)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Messages';

  @override
  String get newDiscussion => 'NOUVELLE DISCUSSION';

  @override
  String get filters => 'FILTRES';

  @override
  String get allPosts => 'Tous les messages';

  @override
  String get popularTopics => 'Sujets populaires';

  @override
  String get myPosts => 'Mes messages';

  @override
  String get communityFeed => 'Flux communautaire';

  @override
  String get searchDiscussionsHint => 'Rechercher des discussions...';

  @override
  String get popupAnnouncements => 'Annonces contextuelles';

  @override
  String get popupAnnouncementsDesc =>
      'Gérez les fenêtres contextuelles d\'annonce personnalisées affichées aux utilisateurs lors du lancement de l\'application et du Web.';

  @override
  String get newPopupAnnouncement => 'Nouvelle annonce contextuelle';

  @override
  String get editPopupAnnouncement => 'Modifier l\'annonce';

  @override
  String get popupTitle => 'Titre de l\'annonce';

  @override
  String get popupMessage => 'Message d\'annonce';

  @override
  String get popupImageUrl => 'URL de l\'image de la bannière (facultatif)';

  @override
  String get popupButtonText => 'Texte du bouton';

  @override
  String get popupActionUrl => 'Lien d\'action (URL - Facultatif)';

  @override
  String get popupActiveDays => 'Durée d\'affichage';

  @override
  String get popupPlatform => 'Plateforme cible';

  @override
  String get popupAllPlatforms => 'Toutes les plateformes';

  @override
  String get popupOnlyMobile => 'Uniquement mobile';

  @override
  String get popupOnlyWeb => 'Uniquement le Web';

  @override
  String get popupPublishNow => 'Publier maintenant';

  @override
  String get popupAutoTranslateAll => 'Traduire dans toutes les langues';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Traduit automatiquement avec succès en 13 langues ! Vérifiez les onglets pour les examiner.';

  @override
  String get popupPreview => 'Aperçu';

  @override
  String get popupPreviewMode => 'Mode aperçu (test administrateur)';

  @override
  String get popupStatistics => 'Statistiques';

  @override
  String get popupViews => 'Vues';

  @override
  String get popupClicks => 'Clics';

  @override
  String get popupCtr => 'Taux de clics (CTR)';

  @override
  String get popupRemainingDays => 'Durée restante';

  @override
  String get popupUnlimited => 'Illimité / Indéfini';

  @override
  String get popupResetStats => 'Réinitialiser les statistiques';

  @override
  String get popupDeleteConfirm =>
      'Êtes-vous sûr de vouloir supprimer cette annonce ?';

  @override
  String get popupResetStatsConfirm =>
      'Êtes-vous sûr de vouloir réinitialiser les compteurs statistiques ?';

  @override
  String get popupNoAnnouncements =>
      'Aucune annonce contextuelle ajoutée pour l\'instant.';

  @override
  String get popupInspectNow => 'Inspecter maintenant';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Pour vous abonner à l\'auteur et accéder au contenu premium, veuillez utiliser l\'application mobile Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'La demande d\'abonnement n\'est ni approuvée ni active.';

  @override
  String get directMessages => 'Messages directs';

  @override
  String get selectChatToStart =>
      'Sélectionnez une conversation dans la liste pour commencer à discuter.';

  @override
  String get searchChats => 'Rechercher des chats ou des utilisateurs...';

  @override
  String get typeYourMessage => 'Tapez un message...';

  @override
  String get onlineNow => 'En ligne';

  @override
  String get adminPortal => 'Portail d\'administration du Codex';

  @override
  String get adminPortalSubtitle =>
      'Centre complet de gestion du système, du contenu et des utilisateurs';

  @override
  String get creativeCommons => 'Creative Commons (Attribution)';

  @override
  String get hikayeyiSil => 'Supprimer l\'histoire';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Il envoie des notifications de fleurs emoji en fonction de la langue de l\'appareil des utilisateurs.';

  @override
  String get profilBasariylaTamamlandi => 'Profil complété avec succès !';

  @override
  String get yetkisizErisim => '⛔ ACCÈS NON AUTORISÉ';

  @override
  String get yeniHikayeBaslat => 'Commencer une nouvelle histoire';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Grande image qui apparaîtra en haut de votre profil. Recommandé : 1 500 x 500 px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Notification envoyée pour compter l\'utilisateur !';

  @override
  String get buHikayeYetiskinIcerik =>
      'Cette histoire contient du contenu pour adultes.';

  @override
  String get gider => 'FRAIS';

  @override
  String get dugumKaydedildi => 'Le nœud est enregistré.';

  @override
  String get str1Bolum => '1 épisode';

  @override
  String get yeniBolumYaz => 'Écrire un nouveau chapitre';

  @override
  String get hikayeYayinlansinMi => 'Publier l\'histoire ?';

  @override
  String get kanalBulunamadi => 'Chaîne introuvable.';

  @override
  String get str7Gun1Hafta => '7 jours (1 semaine)';

  @override
  String get hataNexterror => 'Erreur : suivante.erreur';

  @override
  String get paraKazanmaSatinAlma =>
      'Gagner de l\'argent, acheter et responsabilités';

  @override
  String get istatistiklerSifirlandi =>
      'Les statistiques ont été réinitialisées.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Pas encore de commentaires.\\nSoyez le premier à commenter !';

  @override
  String get ellerSerbestAkilliKaydirma =>
      'Défilement intelligent mains libres';

  @override
  String get bolumBasligiYazin => 'Écrivez un titre de section...';

  @override
  String get hikayeyiSil1 => 'SUPPRIMER L\'HISTOIRE';

  @override
  String get bosBolumEkle => 'Ajouter une section vide';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Vous ne pouvez pas envoyer de cadeaux à votre propre histoire !';

  @override
  String get ortalamaOkumaSuresi => 'TEMPS DE LECTURE MOYEN';

  @override
  String get kapakFotografiGuncellendi => 'Photo de couverture mise à jour !';

  @override
  String get buHikayeIcinHediye =>
      'La fonctionnalité d\'envoi de cadeaux n\'est pas active pour cette histoire.';

  @override
  String get henuzTartismaBulunmuyor => 'Il n\'y a pas encore de discussions.';

  @override
  String get girisYapmalisiniz => 'Vous devez vous connecter.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Le sorcier a préparé votre aventure !';

  @override
  String get magazaUrunIdSku => 'ID de produit du magasin (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'ENVOYER UNE NOTIFICATION À TOUS LES UTILISATEURS';

  @override
  String get bolumleriYonet => 'Gérer les rubriques';

  @override
  String get girisYapmanizGerekiyor => 'Vous devez vous connecter';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Au fur et à mesure que vous ajoutez des nœuds, la feuille de route sera créée automatiquement.';

  @override
  String get islemYapiliyor => 'Transaction en cours...';

  @override
  String get ulkeDagilimi => '🌍 RÉPARTITION PAR PAYS';

  @override
  String get tarihformatdatedata => 'DATE : _formatDate(données[';

  @override
  String get metinKopyalandi => 'Texte copié';

  @override
  String get secenekI1Orn => 'Option i + 1 (Ex : Déplacer vers la gauche)';

  @override
  String get profilFotografi => 'Photo de profil';

  @override
  String get sonGuncellenen => 'Dernière mise à jour';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Le fichier audio a été téléchargé avec succès.';

  @override
  String get buyut => 'agrandir';

  @override
  String get hikayeBasariylaSilindi =>
      'L\'histoire a été supprimée avec succès.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Il n\'y a pas encore de données sur la langue de l\'utilisateur.';

  @override
  String get codexYoneticiKonsolu => 'Console d\'administration du Codex';

  @override
  String get str30Gun1Ay => '30 jours (1 mois)';

  @override
  String get sesEsleme => 'Correspondance vocale';

  @override
  String get pleaseSelectAChannel =>
      'Veuillez sélectionner une image de chaîne';

  @override
  String get coinMiktari => 'MONTANT DE LA PIÈCE';

  @override
  String get siralamayiGuncelle => 'Mettre à jour le classement';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Tous droits réservés.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Votre vote a été enregistré avec succès ! Le sort de l’histoire est en train d’être déterminé.';

  @override
  String get gelir => 'REVENU';

  @override
  String get birMesajYazinGondermek =>
      'Tapez un message... (Entrée pour envoyer, Maj+Entrée pour une nouvelle ligne)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Gérez la sécurité de votre compte et les préférences utilisateur.';

  @override
  String get profilFotografiGuncellendi => 'Photo de profil mise à jour !';

  @override
  String get profiliGor => 'Voir le profil';

  @override
  String get gelismisOzellikler => 'FONCTIONNALITÉS AVANCÉES';

  @override
  String get sekmeBulunamadi => 'Onglet introuvable';

  @override
  String get appleGirisHatasiE => 'Erreur de connexion Apple : e';

  @override
  String get profiliGoruntule => 'Voir le profil';

  @override
  String get detayIcinTikla => 'Cliquez pour plus de détails';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Activez/désactivez les fonctionnalités d\'IA pour tous les utilisateurs.';

  @override
  String get str1BuradanBasla => '1. COMMENCEZ ICI';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Êtes-vous sûr de vouloir vous déconnecter de votre compte ?';

  @override
  String get ornekAlintiEkle => '🎲 Ajouter un exemple de devis';

  @override
  String get str3Gun => '3 jours';

  @override
  String get hikayeDallanmaHaritasi => 'Carte de branchement d\'histoire';

  @override
  String get enCokOkunan10 => 'Top 10 des histoires les plus lues';

  @override
  String get yazarVeyaKullaniciAra =>
      'Rechercher un auteur ou un utilisateur...';

  @override
  String get buyuMaceraOkulVe => 'Magie, aventure, école et univers immersifs';

  @override
  String get ornCodex32Buyuk => 'Ex : Mise à jour majeure du Codex 3.2 !';

  @override
  String get yeniBolumOlusturVe => 'Créer et monter une nouvelle partition';

  @override
  String get otomatikTaslakOlusturur => 'Crée automatiquement des brouillons';

  @override
  String get yorumunuzuYazin => 'Écrivez votre commentaire...';

  @override
  String get lutfenBirHikayeSecin => 'Veuillez choisir une histoire.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Publier en tant qu\'histoire payante';

  @override
  String get degistir => 'Changement';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Notification envoyée pour compter les utilisateurs dans les langues [selectedLanguage] !';

  @override
  String get oynatilacakDosyaBulunamadi => 'Aucun fichier trouvé à lire';

  @override
  String get yoneticiPaneliniAc => 'Ouvrir le panneau d\'administration';

  @override
  String get siralama => 'Arrangement';

  @override
  String get henuzMesajinizYok => 'Vous n\'avez pas encore de messages';

  @override
  String get str10801620Onerilir => '1080×1620 recommandé';

  @override
  String get okumaHizi => 'Vitesse de lecture';

  @override
  String get lutfenEnAzBir =>
      'Veuillez remplir le titre et le texte de l\'annonce dans au moins une langue.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Lien de référence (URL - commun à toutes les langues)';

  @override
  String get str14Gun2Hafta => '14 jours (2 semaines)';

  @override
  String get str10Bolum => '10 épisodes';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Il n’existe pas encore de données sur le genre.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Règles de la plateforme, conditions d\'utilisation et politiques de confidentialité.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Avatar circulaire qui apparaîtra dans vos histoires et commentaires.';

  @override
  String get sehirDagilimi => '🏙️ DISTRIBUTION DES VILLES';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Envoie une notification à tous les utilisateurs.';

  @override
  String get tumHayaletVerileriSiler =>
      'Supprime toutes les données fantômes et synchronise les compteurs avec les données réelles.';

  @override
  String get altin => 'Or';

  @override
  String get enCokBegenilen => 'Les plus aimés';

  @override
  String get magazaUrunId => 'ID PRODUIT DU MAGASIN';

  @override
  String get enFazla2Secenek => 'Maximum 2 options';

  @override
  String get kisaBirAltNot =>
      'Vous pouvez ajouter une brève note de bas de page ou un contexte.';

  @override
  String get kapakResmiSec => 'Sélectionnez l\'image de couverture';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Texte d\'annonce à afficher aux utilisateurs...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Êtes-vous sûr de vouloir supprimer cette section ? Cette action ne peut pas être annulée.';

  @override
  String get nasilYapilir => 'Comment ?';

  @override
  String get dileOzelBildirim => 'AVIS SPÉCIFIQUE À LA LANGUE';

  @override
  String get fotografYuklenemediE => 'Échec du chargement de la photo : e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Nouvelle section créée et liée : placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Aucun message n\'a encore été envoyé à la chaîne.';

  @override
  String get ozelBirArkaPlan =>
      'Téléchargez une photo d\'arrière-plan personnalisée ou personnalisez les dégradés de couleurs.';

  @override
  String get yeniDuyuru => 'NOUVELLE ANNONCE';

  @override
  String get str90Gun3Ay => '90 jours (3 mois)';

  @override
  String get duyuruSilindi => 'L\'annonce a été supprimée.';

  @override
  String get hataSnapshoterror => 'Erreur : instantané.erreur';

  @override
  String get yorumGonderilemedi => 'Le commentaire n\'a pas pu être envoyé.';

  @override
  String get duyuruyuSil => 'Supprimer l\'annonce';

  @override
  String get buHikayeyeIlkYorumu =>
      'Soyez le premier à commenter cette histoire !';

  @override
  String get ilkBolumuYaz => 'Écrire le premier chapitre';

  @override
  String get gelismisDuzenleyici => 'Éditeur avancé';

  @override
  String get bildirimIcerigi => 'Contenu des notifications';

  @override
  String get bolumBasligi => 'Titre de la section...';

  @override
  String get buHikayeninTelifHaklari =>
      'Les droits d\'auteur de cette histoire m\'appartiennent.';

  @override
  String get coinMiktari1 => 'Quantité de pièces';

  @override
  String get sesEslemeleriKaydedildi => 'Matchs vocaux enregistrés !';

  @override
  String get str3YazarNotuAciklama =>
      '3. Note/description de l\'auteur (facultatif)';

  @override
  String get kirpBaslangic => 'Début de coupe';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Gagnez de l\'argent grâce à vos œuvres, augmentez votre statut d\'auteur et participez à des événements.';

  @override
  String get enCokOkunan => 'Les plus lus';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Annonce pop-up multilingue publiée avec succès !';

  @override
  String get sesliOkumaTts => 'Lire à haute voix (TTS)';

  @override
  String get fiyatCurrencysym => 'PRIX (deviseSym)';

  @override
  String get onizleTest => 'Aperçu (Test)';

  @override
  String get ceviriHatasiE => 'Erreur de traduction : e';

  @override
  String get hataE => 'Erreur : e';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Erreur lors de la sélection du fichier audio : e';

  @override
  String get konumAlinamadiE => 'Échec de l\'obtention de l\'emplacement : e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Les réparations enregistrent les données de séquence.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Livré avec succès à tous les utilisateurs.';

  @override
  String get anaSayfayaDon => 'Retour à la page d\'accueil';

  @override
  String get yeniSohbetBaslat => 'Démarrer une nouvelle discussion';

  @override
  String get satis => 'VENTES';

  @override
  String get vazgec => 'Annuler';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Écrivez une phrase ou une citation percutante qui attirera l’attention des lecteurs.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Mettez à niveau pour une expérience sans publicité, des épisodes exclusifs et bien plus encore.';

  @override
  String get koleksiyonAdi => 'Nom de la collection...';

  @override
  String get yeniYorum => 'Nouveau commentaire';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Votre histoire deviendra visible pour les lecteurs. Voulez-vous continuer ?';

  @override
  String get kucult => 'réduire';

  @override
  String get sistemOnarildiResult => '✅ Système réparé : résultat[';

  @override
  String get topluSistemMesaji => 'Message système en masse';

  @override
  String get str365Gun1Yil => '365 jours (1 an)';

  @override
  String get burasiHenuzBaglanmadi =>
      'Cet endroit n\'est pas encore connecté !';

  @override
  String get dileOzelTopluBildirim =>
      'Notification groupée spécifique à une langue';

  @override
  String get mesajIcerigi => 'Contenu du message';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Épisodes que vous pouvez écouter auprès des acteurs principaux';

  @override
  String get ayarlarYakindaEklenecek => 'Les paramètres seront bientôt ajoutés';

  @override
  String get simdiYukselt => 'METTRE À NIVEAU MAINTENANT';

  @override
  String get yorumBegenisi => 'Commentaires J\'aime';

  @override
  String get oynatmaHatasiE => 'Erreur de lecture : e';

  @override
  String get gorselAfisUrlIstege =>
      'URL de l\'image/de la bannière (Facultatif – Commun)';

  @override
  String get hemenBaslayalim => 'Commençons maintenant !';

  @override
  String get gecersizGorselUrl => '⚠️ URL d\'image invalide';

  @override
  String get ileri => 'Avant';

  @override
  String get gumus => 'Argent';

  @override
  String get yazarlar => 'Auteurs';

  @override
  String get siteyeDon => 'Retour au site';

  @override
  String get destekYaniti => 'Réponse de l\'assistance';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Partager des citations dans le fil de découverte';

  @override
  String get str1HikayeBaglantisiIstege =>
      '1. Lien vers l\'histoire (facultatif)';

  @override
  String get usernameStreakGunSeri =>
      '@username • 🔥 série de jours de séquence • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir =>
      'Renouvelé automatiquement mensuellement';

  @override
  String get ornIncele => 'Ex : Révision';

  @override
  String get yetiskinIcerik18 => 'Contenu adulte (18+)';

  @override
  String get yorumunuzGonderildi => 'Votre commentaire a été envoyé !';

  @override
  String get baskaBirHikayedenIlham => 'Inspiré d\'une autre histoire';

  @override
  String get baslikVeIcerikBos =>
      'Le titre et le contenu ne peuvent pas être vides !';

  @override
  String get lutfenOnceBirDilde =>
      'Veuillez d\'abord écrire le titre et le message dans une langue, puis traduire automatiquement.';

  @override
  String get herkeseGonder => 'ENVOYER À TOUS';

  @override
  String get kapakFotografi => 'Photo de couverture';

  @override
  String get cikar => 'INTÉRÊT';

  @override
  String get henuzYasVerisiBulunmuyor =>
      'Il n\'y a pas encore de données sur l\'âge.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      '';

  @override
  String get lutfenBirAlintiVeya =>
      'Veuillez saisir une citation ou un texte d\'accroche.';

  @override
  String get mesajiniz => 'Votre message...';

  @override
  String get hataOlustuE => 'Une erreur s\'est produite : e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Des notifications sont envoyées...';

  @override
  String get yalnizcaCodex => 'Codex uniquement';

  @override
  String get toplulugunEnCokOkudugu =>
      'Les histoires que la communauté lit et parle le plus';

  @override
  String get ortakliktanCikar => 'Quitter le partenariat';

  @override
  String get bolumKaydedildi => 'Épisode enregistré';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Accédez aux outils d’administration du système, de modération, de financement et de présentation.';

  @override
  String get alintilandi => 'Cité';

  @override
  String get dahaFazlaGor => 'Voir plus';

  @override
  String get sihirbazlaBaslaGiris2 => 'Commencez par Wizard (Intro + 2 fins)';

  @override
  String get str1Gun => '1 jour';

  @override
  String get gorselGonder => 'Envoyer l\'image';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'IL N’Y A AUCUNE DEMANDE D’ABONNEMENT EN ATTENTE.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Histoires et récits audio';

  @override
  String get bolumSilindi => 'Section supprimée';

  @override
  String get ornHarikaHaber => 'Ex : Excellente nouvelle ! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Détaillez votre histoire et partagez-la avec le monde';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Découvrez, écrivez et partagez vos histoires.';

  @override
  String get hikayeyiGoruntule => 'Voir l\'histoire';

  @override
  String get bildirimBasligi => 'Titre de la notification';

  @override
  String get ornYeniBolumYayinlandi =>
      'Ex : Le nouvel épisode est sorti, lisez-le maintenant ! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Nouveaux écrivains brillants de la communauté';

  @override
  String get silinecek => 'Sera supprimé';

  @override
  String get buPaneleErismekIcin =>
      'Vous devez vous connecter pour accéder à ce panneau.';

  @override
  String get str2AlintiTeaserMetni => '2. Texte de citation et d\'accroche';

  @override
  String get henuzAktifOkurVerisi =>
      'Il n\'y a pas encore de données de lecteur actives.';

  @override
  String get tirnakIcineAl => '❝ Mettez-le entre guillemets';

  @override
  String get ornBolum4 => 'Ex : Chapitre 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Annonce multilingue mise à jour !';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ comptez les profils manquants mis à jour et réparés par les utilisateurs !';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Des perles cachées avec des scores élevés qui attendent d\'être découvertes';

  @override
  String get fiyat => 'PRIX (\\)';

  @override
  String get kirpBitisSil => 'Fin de coupe (Supprimer)';

  @override
  String get kapsamliSistemOnarimi => 'Réparation complète du système';

  @override
  String get romanVeyaOykuKurgusu => 'Créer un roman ou une nouvelle';

  @override
  String get str4GorselDegradeTasarimi => '4. Conception visuelle et dégradée';

  @override
  String get henuzBolumEklenmemis => 'Aucun chapitre n\'a encore été ajouté.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Veuillez rédiger une citation ou un texte de présentation.';

  @override
  String get teaserPaylas => 'Partager le teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Gagner de l\'argent, acheter et responsabilités';

  @override
  String get voiceMappingsSaved => 'Matchs vocaux enregistrés !';

  @override
  String get storyLinkOptional => '1. Lien vers l\'histoire (facultatif)';

  @override
  String get quoteTeaserTextTitle => '2. Texte de citation et d\'accroche';

  @override
  String get writeCatchySentenceOrQuote =>
      'Écrivez une phrase ou une citation percutante qui attirera l’attention des lecteurs.';

  @override
  String get authorNoteOptional =>
      '3. Note/description de l\'auteur (facultatif)';

  @override
  String get addShortNoteOrContext =>
      'Vous pouvez ajouter une brève note de bas de page ou un contexte.';

  @override
  String get imageAndGradientDesign => '4. Conception visuelle et dégradée';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Téléchargez une photo d\'arrière-plan personnalisée ou personnalisez les dégradés de couleurs.';

  @override
  String get copyrightBelongsToMe =>
      'Les droits d\'auteur de cette histoire m\'appartiennent.';

  @override
  String get matureContent18 => 'Contenu adulte (18+)';

  @override
  String get storyContainsMatureContent =>
      'Cette histoire contient du contenu pour adultes.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Série exclusive que vous ne pouvez lire que sur Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Les histoires que la communauté lit et parle le plus';

  @override
  String get top10ReadStories => 'Top 10 des histoires les plus lues';

  @override
  String get audioStoriesAndNarrations => '🎙️ Histoires et récits audio';

  @override
  String get episodesNarratedByMasters =>
      'Épisodes que vous pouvez écouter auprès des acteurs principaux';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magie, aventure, école et univers immersifs';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Nouveaux écrivains brillants de la communauté';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Des perles cachées avec des scores élevés qui attendent d\'être découvertes';

  @override
  String get manageAccountSecurityPreferences =>
      'Gérez la sécurité de votre compte et les préférences utilisateur.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Gagnez de l\'argent grâce à vos œuvres, augmentez votre statut d\'auteur et participez à des événements.';

  @override
  String get platformRulesTermsPrivacy =>
      'Règles de la plateforme, conditions d\'utilisation et politiques de confidentialité.';

  @override
  String get accessAdminToolsAndFinance =>
      'Accédez aux outils d’administration du système, de modération, de financement et de présentation.';

  @override
  String get startNewStory => 'Commencer une nouvelle histoire';

  @override
  String get createNovelOrStoryPlot => 'Créer un roman ou une nouvelle';

  @override
  String get shareQuoteInExploreFeed =>
      'Partager des citations dans le fil de découverte';

  @override
  String get supportReply => 'Réponse de l\'assistance';

  @override
  String get invalidImageUrlWarning => '⚠️ URL d\'image invalide';

  @override
  String get incomeHeader => 'REVENU';

  @override
  String get expenseHeader => 'VA';

  @override
  String get salesHeader => 'VENTE';

  @override
  String get bulkSystemMessage => 'Message système en masse';

  @override
  String get sendsNotificationToAllUsers =>
      'Envoie une notification à tous les utilisateurs.';

  @override
  String get languageSpecificBulkNotification =>
      'Notification groupée spécifique à une langue';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Il envoie des notifications de fleurs emoji en fonction de la langue de l\'appareil des utilisateurs.';

  @override
  String get updateRankings => 'Mettre à jour le classement';

  @override
  String get repairsRecordOrderData =>
      'Les réparations enregistrent les données de séquence.';

  @override
  String get comprehensiveSystemRepair => 'Réparation complète du système';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Supprime toutes les données fantômes et synchronise les compteurs avec les données réelles.';

  @override
  String get coverPhotoLabel => 'Photo de couverture';

  @override
  String get coverPhotoDesc =>
      'Grande image qui apparaîtra en haut de votre profil. Recommandé : 1 500 x 500 px';

  @override
  String get profilePhotoLabel => 'Photo de profil';

  @override
  String get profilePhotoDesc =>
      'Avatar circulaire qui apparaîtra dans vos histoires et commentaires.';

  @override
  String get silverTier => 'argent';

  @override
  String get goldTier => 'or';

  @override
  String get payAction => 'PAYER';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Cette action ne peut pas être annulée. Votre histoire, ses chapitres et personnages sont complètement supprimés.';

  @override
  String get sendAction => 'ENVOYER';

  @override
  String get quotedLabel => 'Cité';

  @override
  String get likesLabel => 'comme';

  @override
  String get commentLikesLabel => 'Commentaires J\'aime';

  @override
  String get newReplyLabel => 'Nouvelle réponse';

  @override
  String get chaptersHeader => 'SECTIONS';

  @override
  String get appearanceHeader => 'VOIR';

  @override
  String get libraryNav => 'bibliothèque';

  @override
  String get evetOkumaEkraninda => 'Oui! Sur l\'écran de lecture';

  @override
  String get epikDunyalar => 'Mondes épiques';

  @override
  String get kaldiginYerdenDevamEt => 'Continuez là où vous vous êtes arrêté';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Le temps était une illusion ; Nous étions deux âmes perdues dans cette illusion.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Pour modifier les paramètres de tarification, vous devez d\'abord avoir publié une œuvre originale payante depuis le portail des auteurs.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Vous devrez peut-être l\'obtenir depuis ou simplement sur MainScreen';

  @override
  String get sifremiUnuttum => 'J\'ai oublié mon mot de passe ?';

  @override
  String get kalbimeDanisirim => 'je consulte mon coeur';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World est une section spéciale qui vous permet de détailler l\'univers d\'une histoire. Il comporte trois onglets :\\n\\n• Personnages : profils, caractéristiques et relations des personnages de l\'histoire.\\n• Monde et dictionnaire : termes, lieux et concepts spécifiques à l\'histoire.\\n• Chronologie : ordre chronologique des événements de l\'histoire.\\n\\nSur la page de détail de l\'histoire.';

  @override
  String get tartismaCodex => 'Discussion - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Chapitre';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Erreur de badge d\'auteur : $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'MESURES DE PERFORMANCE';

  @override
  String get hikayeDiliniSecin => 'Choisissez la langue de l\'histoire';

  @override
  String get maceraVeKesif => 'Aventure et exploration';

  @override
  String get baglanmadi => 'Pas connecté !';

  @override
  String get islemIptalEdildi => 'La transaction a été annulée.';

  @override
  String get googlePlayStoreGuvenli =>
      'Paiement sécurisé sur Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Utilisateur enregistré';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'L\'heure de fin doit être en avance sur le début !';

  @override
  String get kuslar => 'oiseaux';

  @override
  String get ispanya => 'Espagne';

  @override
  String get ctrOrani => 'Taux de CTR';

  @override
  String get premium => 'Prime\\';

  @override
  String get hizliGecildi => 'C\'ÉTAIT RAPIDE';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Débloquez avec des pièces $coinCost';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Ajouté : $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Erreur du gestionnaire de messages en arrière-plan : $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Remise sur les achats groupés (livre entier)';

  @override
  String get aytugCan => 'Aytug peut';

  @override
  String get empatiVeSefkat => 'Empathie et compassion';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Des fonds insuffisants ou une erreur s\'est produite.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Créez cette section uniquement pour vos abonnés.';

  @override
  String get codexCoinPackage => 'Paquet de pièces du Codex';

  @override
  String get muzikZatenCaliyor => 'La musique joue déjà.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Débogage ProfileCheckWrapper : uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Rapports de ventes';

  @override
  String get subscriptionpricecoins => 'abonnementPrixCoins';

  @override
  String get goToProfileSettings =>
      'Accédez à Profil > Paramètres > Langue pour basculer entre le turc, l\'anglais et d\'autres langues prises en charge.';

  @override
  String get hakkimizda => 'À propos de nous';

  @override
  String get kategori => 'Catégorie';

  @override
  String get guvendigimInsanlaraSorarim =>
      'Je demande aux gens en qui j\'ai confiance';

  @override
  String get kalpCarpintisi => 'Palpitations cardiaques';

  @override
  String get sistemTemaAyarlari => 'Paramètres du système et du thème';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Vitesse';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$plateformeFee Coins';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Vous pouvez y accéder avec le bouton.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Si vous ne voyez pas l\'e-mail dans votre boîte de réception, veuillez vérifier votre dossier **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return 'Il y a $diff.inDaysg';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Quelle arme choisiriez-vous au combat ?';

  @override
  String get insanSesiniOnPlana => 'Met la voix humaine au premier plan';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'Pour créer votre première histoire';

  @override
  String get aylikAbonelik => 'abonnement mensuel';

  @override
  String get gonderiniYenidenPaylasti => '] a repartagé votre message.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Erreur de flux populaire : $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistiques et performances';

  @override
  String get butonunuKullanin => 'Utilisez le bouton.';

  @override
  String get morRuya => 'Rêve violet';

  @override
  String get ruyalarindaNeGorursun => 'Que vois-tu dans tes rêves ?';

  @override
  String get liderBenYonetirim => 'Leader - je dirige';

  @override
  String get studyoYankisi => 'Écho de studio';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Devenez l\'investisseur providentiel de l\'auteur';

  @override
  String get str45CodexCoinsCredited =>
      '45 pièces Codex créditées automatiquement sur votre compte chaque mois.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Vous pouvez accéder à vos notifications depuis l\'icône en forme de cloche dans la barre supérieure. Vous recevrez des notifications d\'événements tels que de nouveaux abonnés, des likes d\'épisodes, des commentaires et des matchs.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Commencez à rédiger vos chapitres en choisissant l\'un des formats. Vous pouvez formater votre texte avec l\'éditeur de texte enrichi avancé.';

  @override
  String get baskalariniKorumayaCalisirim => 'J\'essaie de protéger les autres';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Vous n\'avez pas encore écrit cette partie de l\'histoire...';

  @override
  String get digerBelirtilmemis => 'Autre / Non précisé';

  @override
  String get hikayeTamamlandiMi => 'L\'histoire est-elle terminée ?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Erreur lors de la récupération du profil : $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Vous pouvez supprimer définitivement votre compte depuis Profil > Paramètres > Gestion du compte. La vérification du mot de passe est requise pour la suppression. Cette action est irréversible et toutes vos histoires, commentaires et données seront définitivement supprimés.';

  @override
  String get abonelikBasarili => 'Inscription réussie !';

  @override
  String get esi => 'femme';

  @override
  String get sirlar => 'secrets';

  @override
  String get enKaliteliGorunumIcin =>
      'Pour une qualité d\'affichage optimale, nous vous recommandons de choisir une image avec un rapport 1:1 (carré) et une taille d\'au moins 1 080 x 1 080 px.';

  @override
  String get rusca => '🇷🇺 Russe (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Brève description (Synopsis / Présentation)';

  @override
  String get kalkisaSonOnSaniye =>
      'Dix secondes avant le décollage. Je n\'ai pas regardé en arrière jusqu\'à ce que le monde devienne un petit point bleu en dessous. Nous étions les dernières personnes en vie.';

  @override
  String get ogle => 'midi';

  @override
  String get eserUcretlendirmesi => 'Tarifs des travaux';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays jours';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NON CONNECTÉ À PARTOUT (Appuyez pour sélectionner)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Investisseurs providentiels de l\'histoire (Boss Wall)';

  @override
  String get yonetimPaneli => 'Panneau d\'administration';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'L\'e-mail de vérification a été renvoyé à nouveau. Veuillez vérifier votre boîte de réception.';

  @override
  String get yeniProfilCercevenAktif =>
      'Votre nouveau cadre de profil est actif !';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Laisse-le courir vers la forêt sombre';

  @override
  String get yasSiniri => 'Limite d\'âge';

  @override
  String get kategori1 => 'CATÉGORIE *';

  @override
  String get seftali => '🍑 Pêche';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'réussi';

  @override
  String get ispanyolcaEs => 'Espagnol (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Toutes les publicités sont supprimées, expérience de lecture ininterrompue.';

  @override
  String get ortalamaOkunmaHikaye => 'LECTURES/HISTOIRES MOYENNES';

  @override
  String get derinSulardaGecenBir =>
      'Une lutte pour la survie en eaux profondes.';

  @override
  String get cevrimici => ') • En ligne';

  @override
  String get gecmistenSil => 'Supprimer de l\'historique';

  @override
  String get sosyalMedyaBaglantilar => 'Médias sociaux et liens';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle est en ligne ! Commencez à lire maintenant.';
  }

  @override
  String get userProfileSynced => '👤 Profil utilisateur synchronisé';

  @override
  String get kapakResmi => 'IMAGE DE COUVERTURE';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'écrit';

  @override
  String get tartismaKonusu => 'Sujet de discussion';

  @override
  String get googlePlayUzerinden => 'via Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Écoutez depuis $widget.storyTitle - $widget.chapterTitle\\n$formatDuration(_position) :\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$de réduction Remise groupée';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragraphes.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Titre de l\'histoire';

  @override
  String get hizSpeed => 'Vitesse';

  @override
  String get yeniMesajYaz => 'Écrire un nouveau message';

  @override
  String get yildizTozuGunlukleri => 'Chroniques de poussière d\'étoile';

  @override
  String get affederimHerkesHataYapar =>
      'Je suis désolé, tout le monde fait des erreurs';

  @override
  String get topluBildirimGonder => 'ENVOYER UNE NOTIFICATION DE MASSE';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Île mystérieuse : première étape';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Autorisation de notification accordée !';

  @override
  String get magarayaSaklan => 'cache-toi dans la grotte';

  @override
  String get arabic1 => 'arabe';

  @override
  String get kitapOkurArastirmaYaparim =>
      'Je lis des livres et fais des recherches.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrix Pièces / Chapitre';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) Vues';
  }

  @override
  String get earnedcoins => 'Pièces gagnées';

  @override
  String get birHikayeninDetaySayfasinda =>
      'Sur la page de détail d\'une histoire';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Je passe du temps avec mes amis';

  @override
  String get geriBildirimlerIletisim => 'Commentaires et contact';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Frais d\'abonnement mensuels (Codex Coin) :';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Erreur de suppression groupée des notifications (certaines ont peut-être déjà été supprimées) : \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Vous pouvez créer une nouvelle histoire en cliquant sur le bouton. Ajoutez un titre, une image de couverture, une catégorie, des balises et des informations sur les personnages à votre histoire. Puis';

  @override
  String get satinAlmalarGeriYukleniyor => 'Restauration des achats...';

  @override
  String get bolumlerHalinde => 'en sections';

  @override
  String get okumaEkranininAltKismindaki =>
      'Vous pouvez commenter l\'épisode en cliquant sur l\'icône de commentaire en bas de l\'écran de lecture. Vous pouvez également sélectionner un paragraphe dans le texte et laisser un commentaire en ligne directement dans cette section.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Erreur de synchronisation du profil utilisateur : $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Erreur de statistiques de synchronisation silencieuse : $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Classement hebdomadaire';

  @override
  String get toplamBegeni => 'Nombre total de j\'aime';

  @override
  String get okuyucuSeviyeGruplariRpg => 'GROUPES DE NIVEAU LECTEUR (RPG)';

  @override
  String get ingilizceEn => 'Anglais (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Avec une invention qui a changé le monde';

  @override
  String get mutluDonus => 'Bon retour';

  @override
  String get terkSayisi => 'Nombre d\'abandons';

  @override
  String get karanlikSular => 'Eaux sombres';

  @override
  String get studyoMikseri => 'Mélangeur de studio';

  @override
  String get golgeSehir => 'Ville de l\'Ombre';

  @override
  String get hikayeBasariylaYayinlandi => 'Histoire publiée avec succès !';

  @override
  String get zirveOdakClimax => 'FOCUS DU SOMMET (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Êtes-vous prêt à lire ?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Ajoutez des co-auteurs avec lesquels vous pouvez écrire ou modifier votre histoire.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Les changements de nom d\'utilisateur sont restreints. Après $jours, vous pouvez choisir un nouveau nom.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Je suis devenu ] ! Quel personnage es-tu ? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Lorsque je me trouvais aux confins de l’univers, il n’y avait plus rien sur quoi me retourner.';

  @override
  String get kitaplar => 'LIVRES';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Profil utilisateur mis en cache : $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin est une monnaie virtuelle intégrée à l\'application. Vous pouvez gagner des manières suivantes :\\n\\n• Connexion quotidienne\\n• Lecture d\'histoires\\n• Commentaires\\n• Gagner des badges de réussite\\n• Classement élevé dans le classement\\n\\nÉgalement Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Vous pouvez envoyer un pourboire à l\'auteur en cliquant sur l\'icône. C\'est une excellente façon de soutenir l\'auteur.';

  @override
  String get tumVerileriToplarim => 'Je collecte toutes les données';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match est une fonctionnalité sociale qui vous permet de vous mettre en relation avec d\'autres lecteurs ayant des goûts de lecture similaires. Vous pouvez aimer ou dépasser d’autres utilisateurs avec l’interface de balayage de type Tinder. S’il y a un like mutuel, vous serez mis en relation et vous pourrez démarrer une discussion directement. Vous pouvez spécifier vos critères de genre et de langue préférés avec les paramètres de filtre.';

  @override
  String get populer => 'POPULAIRE';

  @override
  String get dunya => 'monde';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Vous n\'avez pas encore ajouté de décision de lecteur.\\nVous pouvez ajouter un maximum de 2 manières différentes.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Impossible de créer le lecteur audio : $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'L\'abonnement est géré via Google Play. Il sera automatiquement renouvelé sauf annulation au moins 24 heures avant la date d\'expiration.';

  @override
  String get buyu => 'magie';

  @override
  String get yuksekOnemliBildirimler => 'Notifications importantes élevées';

  @override
  String get isimsiz => 'Sans titre';

  @override
  String get belcika => 'Belgique';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Prix mis à jour avec succès ! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Nous avons un lien de référence vers un email envoyé. Veuillez consulter votre message (et votre commande anti-spam) et cliquer sur le lien.';

  @override
  String get degradeRengiSecin => 'Choisissez la couleur du dégradé';

  @override
  String get yazardanOzel => '📖 Spécial de l\'auteur';

  @override
  String get ozelLinkUrlHttps => 'URL du lien personnalisé (https://...)';

  @override
  String get etiketler => 'ÉTIQUETTES';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Système réparé : $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Je vais agir immédiatement';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Erreur de recherche d\'histoire : $e';
  }

  @override
  String get bildirim => 'notification';

  @override
  String get hayattaEnOnemliDegerin =>
      'Quelle est votre valeur la plus importante dans la vie ?';

  @override
  String get buBolumSadeceYazarin =>
      'Cette section est réservée aux abonnés de l\'auteur uniquement. Vous devez vous abonner à l\'auteur pour le lire.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] a répondu au commentaire : $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      'dans l\'écran de lecture pour envoyer un pourboire à l\'auteur. C\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'L\'e-mail n\'a pas encore été vérifié. Veuillez cliquer sur le lien dans votre boîte de réception.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Répertoriez et gérez les utilisateurs que vous avez bloqués.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Je ne pouvais pas le quitter des yeux. Nous étions juste tous les deux sous la pluie et c\'était comme si le temps s\'était arrêté.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio est un outil professionnel qui vous permet d\'enregistrer votre histoire avec de l\'audio. Vous pouvez enregistrer de l\'audio, le mettre en pause, ajouter des marqueurs, ajuster la vitesse et modifier votre enregistrement. Les sons enregistrés peuvent être ajoutés à certaines parties de votre histoire sous forme de narration vocale.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Échec de l\'envoi de l\'e-mail de réinitialisation :';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Erreur : $logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => 'C\'est fait !';

  @override
  String get instagramKullaniciAdi => 'Nom d\'utilisateur Instagram';

  @override
  String get reenviarEmailDeVerificaco =>
      'Envoyer à nouveau l\'e-mail et vérifier';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Message reçu en arrière-plan : $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Erreur de création de chat : aucune donnée utilisateur trouvée';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- date de naissance=$profileData ![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Plugin Just Audio introuvable : $e';
  }

  @override
  String get profildekiKanalAdi => 'Nom de la chaîne dans le profil';

  @override
  String get yonet => 'Gérer';

  @override
  String get yazarAdiVeyaKullanici =>
      'Entrez le nom de l\'auteur ou le nom d\'utilisateur';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'Paramètres et métadonnées de l\'histoire';

  @override
  String get toplulukGundemi => 'Programme communautaire';

  @override
  String get userProfileSynced1 => '✅ Profil utilisateur synchronisé';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Erreur de recherche d\'argument : $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Si votre histoire est terminée, activez cette option.';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => 'recrue';

  @override
  String get baslangicSecildiIlerletip => 'Début sélectionné. avance';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Une fois que vous aurez confirmé, le montant spécifié sera déduit de votre portefeuille. Votre soutien parvient directement à l’auteur !';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Service de musique indisponible – ignoré.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Fichier d\'entrée introuvable : $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Vous possédez déjà une chaîne. Vous ne pouvez créer qu\'une seule chaîne.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ UTILISATEURS LES PLUS ACTIFS ET TEMPS DE LECTURE';

  @override
  String get toplamBolum => 'COUPE TOTALE';

  @override
  String get emailAdresineBirDogrulama =>
      'Nous avons envoyé un lien de vérification à email. Veuillez vérifier votre boîte de réception (et vos spams) et cliquer sur le lien.';

  @override
  String get isiHaritasi => 'Carte thermique';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Dans les histoires interactives, les lecteurs déterminent le cours de l’histoire grâce aux choix qu’ils font.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Les auteurs peuvent convertir une partie des revenus en pièces de monnaie de leurs sections verrouillées en argent réel. Vous pouvez voir vos revenus bruts, vos déductions fiscales et vos revenus nets sur l\'écran de votre portefeuille. Vous pouvez créer une demande de retrait lorsque vous atteignez le montant minimum.';

  @override
  String get favoriRepligimOldu => 'C\'est devenu ma ligne préférée';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Texte de l\'annonce ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Pièces';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Lisez des milliers d\'histoires originales, écrivez votre propre monde et interagissez avec une large communauté de lecteurs.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return 'Il y a $diff.inMinutesmin';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Profil utilisateur d\'erreur : $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Quelle est votre première réaction lorsque vous rencontrez un danger ?';

  @override
  String get maincharacters => 'personnages principaux';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBUTION VILLES ET PAYS';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Accédez à tous les outils administratifs, y compris les statistiques, les ventes, les demandes de retrait, les confirmations d\'auteur, la vitrine et les paramètres du système.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Les mots : la diplomatie est la meilleure arme';

  @override
  String get barisGetirenBirLider => 'En tant que leader qui apporte la paix';

  @override
  String get abonelikBasvurulari => 'Demandes d\'abonnement';

  @override
  String get icerikBos => 'Le contenu est vide...';

  @override
  String get silver => 'ARGENT';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'PIPELINE DE REVENUS FINANCIERS';

  @override
  String get emojiEkleHizliDokun => 'Ajouter un Emoji (appui rapide) :';

  @override
  String get ortalamaBegeniHikaye => 'LIKES / HISTOIRES MOYENNES';

  @override
  String get murdum => '🌙 Prune';

  @override
  String get epostamiDogruladim => 'J\'ai vérifié mon email';

  @override
  String get buEserUcretsizdirGelir =>
      'Ce travail est gratuit. Afin de voir les statistiques de revenus, vous devez rendre le produit premium/payé à partir du panneau des paramètres.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Débloquer tous les chapitres pour des pièces à prix \$ ? (20% de réduction !)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Échec de la récupération du compteur d\'utilisateurs dans CompleteProfileScreen : $e';
  }

  @override
  String get inceleniyor => 'EN RÉVISION';

  @override
  String get premiumUyeliginizAktif => 'Votre abonnement premium est actif !';

  @override
  String get enPopuler => 'Les plus populaires';

  @override
  String get ispremium => 'estPremium';

  @override
  String get bizeUlasin => 'Contactez-nous';

  @override
  String get sesiTakipEt => 'suivez la voix';

  @override
  String get startingCharacterSession =>
      '🤖 Démarrage de la session de personnage...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPrixCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Erreur de chargement du profil : $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Vous pouvez discuter en tête-à-tête avec d\'autres utilisateurs via la messagerie intégrée à l\'application. Vous pouvez également participer à des discussions de groupe en rejoignant les chaînes communautaires. Les chaînes sont organisées autour de sujets spécifiques.';

  @override
  String get yeniKesifler => '✨Nouvelles découvertes';

  @override
  String get okumaAlaniGenisligi => 'Largeur de la zone de lecture';

  @override
  String kesfetHatasiE(Object e) {
    return 'Erreur de découverte : $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Le classement classe les auteurs selon diverses mesures :\\n\\n• Nombre de mots\\n• Nombre d\'ouvrages\\n• Nombre de lectures\\n• Nombre de chapitres\\n• Note des critiques\\n• Nombre de commentaires\\n• Nombre d\'abonnés\\n\\nVous pouvez filtrer en sélectionnant différentes mesures. Les 3 meilleurs utilisateurs sont spécialement mis en avant sur le podium.';

  @override
  String get bolumBasinaUcret => 'Prix par épisode';

  @override
  String diffindaysGunOnce(Object diff) {
    return 'Il y a $diff.inDays jours';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Devenez supporter avec Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Commentaires sur le style du Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Avertissement : écrire des histoires à embranchements demande beaucoup de concentration et de planification. C\'est une espèce très difficile. Recommandé uniquement aux écrivains expérimentés.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Vous pouvez activer le mode Lecture à voix haute en cliquant sur l\'icône du haut-parleur dans la barre d\'outils de l\'écran de lecture. L\'application vous lit la section à haute voix. Vous pouvez régler la vitesse et le volume de lecture. Votre progression est automatiquement enregistrée.';

  @override
  String get kategoriOlustur => 'Créer une catégorie';

  @override
  String get premiumexpirydate => 'premiumDate d\'expiration';

  @override
  String get premiumSubscriptionProductNot =>
      'Produit d\'abonnement Premium introuvable';

  @override
  String get buOzellikSuAn =>
      'Cette fonctionnalité est actuellement désactivée par l\'administrateur.';

  @override
  String get premiumBenefits => 'Avantages premium';

  @override
  String get katiliSimdiAnladim => 'Je comprends le tueur maintenant';

  @override
  String get gemiSeniFarkEtti =>
      'Le navire vous a remarqué ! Vous avez retrouvé votre famille et votre domicile en toute sécurité.';

  @override
  String get onceki => 'Précédent';

  @override
  String get satirAraligi => 'Espacement des lignes';

  @override
  String get str0Bolum => '] ?? 0 Section';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Vous pouvez mettre à jour votre nom d\'utilisateur, votre biographie, votre profil et votre photo de couverture en cliquant sur le bouton.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Erreur d\'initialisation : $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Les achats n\'ont pas pu être restaurés : $e';
  }

  @override
  String get guncellendi => 'Mis à jour';

  @override
  String get ozetBlurb => 'RÉSUMÉ / SYNOPSIS';

  @override
  String get henuzAktifVeyaKayitli =>
      'Il n\'y a pas encore d\'annonces actives ou enregistrées';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI vous permet de discuter grâce à l\'IA avec des personnages de l\'histoire. Le modèle AI fonctionne directement sur votre appareil (Codex AI 2B), ne nécessite pas Internet et vos données ne quittent pas votre appareil. Vous pouvez accéder au chat des personnages depuis la page de détails de l\'histoire.';

  @override
  String get gencKizEdebiyati => 'Littérature pour jeunes filles';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Section audio : $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'Tout voir >';

  @override
  String get bilgiler => 'INFORMATIONS';

  @override
  String get aksam => 'soirée';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Entrez votre adresse e-mail pour recevoir un lien de réinitialisation de mot de passe.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Chapitres ($count.length)';
  }

  @override
  String get bilinmiyor => 'INCONNU';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Examinez votre lectorat, vos interactions et la courbe de croissance de votre histoire.';

  @override
  String get kaydirarakHikayeKesfet => 'Découvrez des histoires en glissant';

  @override
  String get dil => 'LANGUE *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Erreur de configuration audio : $e';
  }

  @override
  String get estetikOkumaTemalari => 'Thèmes de lecture esthétiques';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] a commenté son message : $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Le monde numérique de la littérature et de l\'imagination';

  @override
  String get vitrinIcerik => 'VITRINE ET CONTENU';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Épisode audio : $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENU DE GESTION';

  @override
  String get ozelKoleksiyonlar => 'Collections spéciales';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Tapez une balise et entrez';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Erreur de réinitialisation du badge : $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Nouveau chapitre !';
  }

  @override
  String get characterThoughts => 'PENSÉES DU PERSONNAGE';

  @override
  String get userprofilepic => 'utilisateurProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. CHAPITRE';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return 'Discussion sur $authorName - Codex';
  }

  @override
  String get fiyatUsd => 'Prix (\$ USD)';

  @override
  String get gunBatimi => 'coucher de soleil';

  @override
  String get netKazanc => 'Bénéfice net';

  @override
  String get onceAnalizEderim => 'J\'analyse d\'abord';

  @override
  String get kapiCalma => 'Frapper à la porte';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Lorsque toutes les portes furent fermées, des étoiles commencèrent à briller à travers les fenêtres.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Les meilleurs e-mails sont envoyés. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => '45 ans et plus';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Suivez votre solde et gérez vos demandes de paiement.';

  @override
  String get kapagiDegistir => 'Remplacer le couvercle';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Erreur de connexion Apple : $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Erreur lors de l\'enregistrement du profil complet : $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Retour d\'AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Avantages spéciaux pour les abonnés :';

  @override
  String get cinsiyetDagilimi => 'RÉPARTITION PAR GENRE';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Badge spécial Boss qui brille dans les commentaires et le profil';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Erreur de suppression du joueur : $e';
  }

  @override
  String get youCanCreateReading =>
      'Vous pouvez créer des listes de lecture à partir de votre profil ou de la section Explorer. Créez des collections thématiques à partager avec d\'autres utilisateurs (par exemple,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Erreur de chargement de l\'éditeur : $e';
  }

  @override
  String get yazarStudyosu => 'Atelier d\'écriture';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Découvrez comment vos données sont traitées.';

  @override
  String get yoneticiPaneliCodex => 'Panneau d\'administration - Codex';

  @override
  String get aliciBulunamadi => 'Acheteur introuvable';

  @override
  String get buHikayeyiVeDiger =>
      'Pour lire cette histoire et d\'autres chapitres, veuillez vous connecter à votre compte Codex.';

  @override
  String get hikayeSayfasindaki => '👑 Sur la page story';

  @override
  String get epostaniziDogrulayin => 'Vérifiez votre e-mail';

  @override
  String get yanitAlinamadi => 'Aucune réponse reçue.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Erreur de partage : $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Gérer les paramètres d\'abonnement';

  @override
  String bolumI1(Object i) {
    return 'Section $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Le moteur de discussion n\'a pas réussi à démarrer. Veuillez réessayer en fermant et en ouvrant l\'application.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Débogage ProfileCheckWrapper : supplierData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium offre les avantages suivants avec un abonnement mensuel :\\n\\n• Expérience sans publicité\\n• 45 pièces Codex chaque mois\\n• Badge premium spécial sur votre profil et vos commentaires\\n\\nL\'abonnement est géré via Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mail. Vérifiez votre caisse d\'entrée.';

  @override
  String get francais => 'français';

  @override
  String get yetersizCodexCoinBakiyesi =>
      'Solde de pièces du Codex insuffisant.';

  @override
  String get bolumdekiDigerOkurlar => 'Autres lecteurs de la section';

  @override
  String get kategorisiz => 'Non classé';

  @override
  String get yasGruplari => 'GROUPES D\'ÂGE';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Frais d\'abonnement mensuels (Codex Coin) :';

  @override
  String get isaret => 'signe';

  @override
  String get parazitFiltresi => 'Filtre de bruit';

  @override
  String paragrafIndex1(int index) {
    return 'Paragraphe #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Si l\'e-mail n\'est pas envoyé dans votre message, vous devrez vous attendre à ce que vous receviez **Spam/Commandes indésirables**.';

  @override
  String get dengeliAkis => '🟢 Flux équilibré';

  @override
  String get okumaEkranindaBirMetin =>
      'Sur l\'écran de lecture, sélectionnez un morceau de texte en appuyant longuement dessus, puis';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Vous pouvez enregistrer l\'histoire sur votre appareil en cliquant sur le bouton de téléchargement sur la page de détail de l\'histoire. Les histoires téléchargées peuvent être lues sans connexion Internet. Vous pouvez accéder à toutes les histoires que vous avez téléchargées depuis l\'onglet Bibliothèque > Téléchargements.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Erreur de suivi du flux : $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'J\'analyse la situation et j\'essaie de comprendre pourquoi';

  @override
  String get ilkYorumuSenYaz => 'Soyez le premier à commenter ! ✨';

  @override
  String get erisimi => 'accès';

  @override
  String get codexcoins => 'CodexPièces';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Erreur de vérification du statut d\'authentification : $e';
  }

  @override
  String get eBasin => 'Appuyez sur .';

  @override
  String get kaydetVeUygula => 'ENREGISTRER ET POSTULER';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Commentaire';
  }

  @override
  String get biyografiHakkimda => 'Biographie / À propos de moi';

  @override
  String get kararlilikVeGuc => 'Détermination et force';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Soutenez l’histoire dès le début et obtenez des privilèges spéciaux !';

  @override
  String get characteranalysis => 'caractèreAnalyse';

  @override
  String get edebiEstetikYaziTipleri => 'Polices littéraires et esthétiques';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragraphes.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) minutes/utilisateur';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Espagnol (Español)';

  @override
  String get pasif => 'PASSIF';

  @override
  String get studyodanCik => 'Quitter le studio ?';

  @override
  String get hedefKitleyiSecin => 'Choisissez le public cible';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Je me confronte, je parle directement';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($stories.length Résultat)';
  }

  @override
  String get takipEdiliyor => 'ÊTRE SUIVI';

  @override
  String get premiumAvantajlari => 'Avantages premium';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Vous pouvez commencer à écrire immédiatement en touchant les endroits que nous avons marqués !';

  @override
  String get isminiSuAnGeri =>
      'Vous pouvez récupérer votre nom dès maintenant.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(likes) J\'aime';
  }

  @override
  String get henuzYeniBirAktivite =>
      'Il n\'y a pas encore de nouvelles activités.';

  @override
  String get str3544Yas => '35 - 44 ans';

  @override
  String get francais1 => '🇫🇷English';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Publier régulièrement vos chapitres et répondre aux commentaires de vos lecteurs augmente le taux de découverte de votre histoire de 60 %.';

  @override
  String get gecersizDugum => 'Nœud invalide !';

  @override
  String get okuyucuSayfasi => 'Page du lecteur';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Erreur de cache clearAll : $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Renommer la catégorie';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Renvoyer l\'e-mail de vérification';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'sera dirigé vers le Coin Store.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Le panneau d\'administration est uniquement disponible pour les administrateurs système. Vous n\'avez pas la permission d\'accéder à cette page.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Erreur lors de la récupération des messages utilisateur : $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return 'Il y a $diff.inDays ~/ 365 ans';
  }

  @override
  String get paragraphindex => 'paragrapheIndex';

  @override
  String get yeniPaketEkle => 'Ajouter un nouveau package';

  @override
  String get coin => 'Pièce de monnaie';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Regardez et écoutez les citations et les bandes-annonces audio les plus marquantes des histoires sous forme de bobines.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName a publié une nouvelle histoire : $storyTitle';
  }

  @override
  String get buycoins => 'acheter des pièces';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Station de gestion et de contrôle du système';

  @override
  String get hikayeBulunamadi => 'Aucune histoire trouvée.';

  @override
  String get italyancaIt => 'Italien (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Conseil sur les revenus : votre taux de conversion est de $conversionRate.toStringAsFixed(1) % ! Pensez à ajuster le prix des chapitres de 5 à 8 pièces pour augmenter le revenu net de près de 60 %.';
  }

  @override
  String get karakterAdiYazipEnter => 'Tapez le nom du personnage et entrez';

  @override
  String get arapca => '🇸🇦Arabe (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Voulez-vous débloquer tous les chapitres avec des pièces à prix \$ ? (20% de réduction !)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Studio d\'écriture - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Impossible de créer le mot de passe : $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrix Pièce / Chapitre';
  }

  @override
  String get bildirimlerCodex => 'Notifications - Codex';

  @override
  String get okumaModuTercihi => 'PRÉFÉRENCE DU MODE LECTURE';

  @override
  String get ilkBolumeTiklaVe =>
      'Cliquez sur le premier chapitre et commencez à raconter votre histoire.';

  @override
  String get istatistik => 'STATISTIQUES';

  @override
  String get suresiDoldu => 'EXPIRÉ';

  @override
  String get epostaGonder => 'Envoyer un e-mail';

  @override
  String get newProfileFrameUnlocked => 'Nouveau cadre de profil débloqué !';

  @override
  String get coinMagazasiCodex => 'Magasin de pièces de monnaie - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length ajouté à la collection';
  }

  @override
  String get sistemDuyurusu => 'Annonce du système';

  @override
  String get hikayeOzeti => 'RÉSUMÉ DE L\'HISTOIRE';

  @override
  String get spirituel => 'spirituel';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 pièces Codex sont automatiquement ajoutées à votre compte chaque mois.';

  @override
  String get henuzCody => 'Cody encore';

  @override
  String get sagUstMenudekiCekmece =>
      'Depuis le menu du tiroir dans le menu en haut à droite';

  @override
  String get oGeceSokakLambalari =>
      'Les lampadaires ne se sont jamais éteints cette nuit-là. Mais l’obscurité était plus nette que jamais. Je ne savais pas ce qui m\'attendait...';

  @override
  String get ingilizceEnglish => '🇫🇷 Anglais';

  @override
  String get goToProfileSettings1 =>
      'Accédez à Profil > Paramètres > Gestion de compte pour supprimer définitivement votre compte. La vérification du mot de passe est requise. Cette action ne peut pas être annulée et supprimera définitivement toutes vos histoires, commentaires et données.';

  @override
  String get birDildeYazinTek =>
      'Écrivez dans une langue et il sera automatiquement traduit dans toutes les langues en un seul clic.';

  @override
  String get yourPremiumMembershipIs => 'Votre abonnement premium est actif !';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build : user=$user?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Erreur de sélection de la photo de profil : $e';
  }

  @override
  String get editorunSeckileri => 'Choix de l\'éditeur';

  @override
  String get begeniOrani => 'J\'aime le taux';

  @override
  String get someChaptersInOriginal =>
      'Certains chapitres des histoires de la série originale peuvent être verrouillés. Vous pouvez les débloquer en dépensant des pièces. Lorsque vous appuyez sur un chapitre verrouillé, le montant de pièces requis s\'affiche. Si tu ne le fais pas';

  @override
  String get kaderiniSec => 'CHOISISSEZ VOTRE DESTIN';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Erreur d\'enregistrement de la notification : $e';
  }

  @override
  String get yazarBulunamadi => 'Auteur introuvable.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Je trouverai une solution diplomatiquement';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Erreur de synchronisation du profil utilisateur : $e';
  }

  @override
  String get hizliEmojiEkle => 'Ajouter un Emoji rapide :';

  @override
  String get latestversion => 'dernière version';

  @override
  String get buKanalUygulamaIci =>
      'Cette chaîne est destinée aux alertes dans l\'application.';

  @override
  String get kilicDogrudanVeGuclu => 'Épée – directe et puissante';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Erreur lors du chargement du profil utilisateur : $e';
  }

  @override
  String get suresiz => 'Indéfiniment';

  @override
  String get duyurular => 'ANNONCES';

  @override
  String get bilinmeyenYazar => 'Auteur inconnu';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Vous pouvez créer des listes de lecture à partir de votre page de profil ou de la section Explorer. Vous pouvez préparer des listes thématiques et les partager avec d\'autres utilisateurs (par ex.';

  @override
  String get gizliSehir => 'Ville secrète';

  @override
  String get toUpdateYourUsername =>
      'pour mettre à jour votre nom d\'utilisateur, votre biographie, votre photo de profil et votre image de couverture.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Coin';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Les bruits étranges provenant des arbres vous font peur. Que ferez-vous ?';

  @override
  String get kesfetCodex => 'Découvrir - Codex';

  @override
  String get cevriliyor => 'Traduire...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned gagnées';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Prix ($currencySym)';
  }

  @override
  String get grossCoins => 'pièces brutes';

  @override
  String get linkDeRedefinicoEnviado =>
      'Lien de redéfinition envoyé pour email. Vérifiez le spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Une vie paisible avec ses proches';

  @override
  String get immersifKaydirma => 'Changement immersif';

  @override
  String get platformPayi30 => 'Part de plateforme (30 %)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$latestVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.firstAppearance : $firstAppearance';
  }

  @override
  String get issizSahil => 'Rivage déserte';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papier';

  @override
  String get ozetHizliAksiyon => 'Résumé et action rapide';

  @override
  String get profilEkraninizda => 'Sur l\'écran de votre profil';

  @override
  String get enCokBegeniAlan => 'AUTEURS LES PLUS AIMÉS';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'Message en masse';

  @override
  String get ask => '#amour';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Gérer - Codex';
  }

  @override
  String get silindi => ']!) (Supprimé)';

  @override
  String get etkilesim => 'INTERACTIONS';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Découvrir - Codex';
  }

  @override
  String get matchprofile => 'matchProfil';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Vous n\'avez pas d\'histoire publiée. Cody aussi de manière indépendante';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Vous pouvez inviter n\'importe quel auteur de votre choix en utilisant le bouton.';

  @override
  String get platformOzeti => 'RÉSUMÉ DE LA PLATEFORME';

  @override
  String get sessizOkumaOdasiSilent =>
      'Salle de lecture silencieuse (salon silencieux)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Bonjour, je m\'appelle $characterName. C\'est ma voix.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Vous pouvez changer la langue de l\'application entre le turc, l\'anglais ou d\'autres langues prises en charge dans la section Profil > Paramètres > Langue.';

  @override
  String get kesifAkisi => 'Flux de découverte';

  @override
  String get str14GunlukOkumaGrafigi => 'Tableau de lecture sur 14 jours';

  @override
  String get marsGunlukleri => 'Chroniques de Mars';

  @override
  String get ruscaRu => 'Russe (RU)';

  @override
  String get str2534Yas => '25 - 34 ans';

  @override
  String get sikSorulanSorular => 'Foire aux questions';

  @override
  String get sicakKumlarVeUcsuz =>
      'Sables chauds et mer sans fin... Il y a une silhouette à l\'horizon.';

  @override
  String get toplamOkunma => 'Nombre total de lectures';

  @override
  String genderprofiledata(Object profileData) {
    return '- genre=$profileData ![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Pour vous abonner à l\'auteur, veuillez vous abonner via l\'application mobile Codex.';

  @override
  String get tiktokKullaniciAdi => 'Nom d\'utilisateur TikTok';

  @override
  String get kapali => 'Fermé';

  @override
  String get kapakResmiIcin169 =>
      'Pour l\'image de couverture, il est recommandé de choisir une image haute résolution au format 16:9 (écran large) (Ex : 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Femme)';

  @override
  String get esyazar => 'Co-auteur';

  @override
  String get profilepic => 'photo de profil';

  @override
  String failedToUpdateUser(Object e) {
    return 'Échec de la mise à jour du compteur d\'utilisateurs dans CompleteProfileScreen : $e';
  }

  @override
  String get onYourProfileScreen => 'Sur l\'écran de votre profil, appuyez sur';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Recommandation de streaming : %$completionTaux de lecteurs lisent le livre jusqu\'à la fin. Vous pouvez renforcer les taux de cliffhanger (élément de curiosité) dans les premiers chapitres.';
  }

  @override
  String get yeniEklenenler => 'Récemment ajouté';

  @override
  String get insiraSeuEmailPara =>
      'Insérez votre e-mail pour recevoir un lien de redéfinition.';

  @override
  String get authorsCanConvertA =>
      'Les auteurs peuvent convertir une part des revenus des pièces de monnaie provenant de leurs chapitres verrouillés en argent réel. Dans votre écran Portefeuille, vous pouvez voir vos revenus bruts, vos déductions fiscales et vos revenus nets. Une fois que vous avez atteint le seuil minimum, vous pouvez soumettre une demande de retrait.';

  @override
  String get enCokYorumAlan => 'AUTEURS AVEC LE PLUS DE COMMENTAIRES';

  @override
  String get abonelik => 'ABONNEMENT';

  @override
  String get tekrarGonderSecondss => 'Renvoyer (secondes s)';

  @override
  String get appleAppStoreGuvenli =>
      'Paiement sécurisé sur l\'App Store d\'Apple (StoreKit)';

  @override
  String get cince => '🇨🇳 Chinois (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Félicitations ! Vous êtes devenu l\'investisseur providentiel officiel de $widget.storyTitle !';
  }

  @override
  String get okumakIcinGirisYapin => 'Connectez-vous pour lire';

  @override
  String get yayindanAl => 'Récupérer';

  @override
  String get oglu => 'fils';

  @override
  String get stratejikOyunlarOynarim => 'Je joue à des jeux stratégiques';

  @override
  String tokenHatasiE(Object e) {
    return 'Erreur de jeton : $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Choisissez une voix différente pour chaque personnage. Pendant la lecture TTS, les dialogues seront automatiquement lus avec la voix couplée.';

  @override
  String get kizi => 'fille';

  @override
  String get hazirDegradeTemalari => 'Thèmes dégradés prêts';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length paragraphe';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Erreur d\'opération de bibliothèque : $e';
  }

  @override
  String get ayarlarCodex => 'Paramètres - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Augmentez votre revenu net de 60% en augmentant';

  @override
  String get telifSecin => 'Sélectionnez le droit d\'auteur';

  @override
  String get anaKategori => 'Catégorie principale';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Exemple : 1 semaine d\'accès anticipé aux nouveaux épisodes, le droit de nommer le personnage...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Erreur de retrait du taux de change : $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Erreur de plateforme (musique) : $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper : l\'initialisation a expiré après 15 s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Utilisez l\'option. Les utilisateurs que vous avez bloqués peuvent être gérés dans Paramètres > Utilisateurs bloqués.';

  @override
  String get okunmaOrani => 'Taux de lecture';

  @override
  String get brutKazanc => 'Gains bruts';

  @override
  String get amerikaBirlesikDevletleri => 'États-Unis';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Vous pouvez changer votre nom d\'utilisateur toutes les 2 semaines. Vous pouvez récupérer votre ancien nom dans un délai de 2 semaines.';

  @override
  String get cormorantGaramond => 'Cormoran Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Erreur du service de notification : $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-mail vérifié avec succès !';

  @override
  String get kufur2 => 'jurer2';

  @override
  String get telifHakki => 'DROITS D\'AUTEUR';

  @override
  String get konumSehir => 'Localisation / Ville';

  @override
  String get gorselYuklenemedi => 'Échec du chargement de l\'image';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Aucun épisode sorti ou enregistré pour le moment';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen : la vérification des exigences a échoué ou a expiré : $e';
  }

  @override
  String get tartismalarCodex => 'Discussions - Codex';

  @override
  String get yazarlikAraclari => 'OUTILS D\'ÉCRITURE';

  @override
  String get kapi => 'porte';

  @override
  String get birArkadasinSeniHayal =>
      'Un ami vous a déçu. Quoi que tu fasses ?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Écrivez 2 fins différentes selon le choix du lecteur.';

  @override
  String get coinSales => 'Pièces et ventes';

  @override
  String get ucretsizEser => 'Travail gratuit';

  @override
  String hataOlustuE1(Object e) {
    return 'Une erreur s\'est produite : $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'On se reverra plus tard ! 👋';

  @override
  String get iletisim => 'Contacter';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Erreur de téléchargement de photo : $e';
  }

  @override
  String get telifHakkiLisansi => 'Licence de droit d\'auteur';

  @override
  String get muzikBittiVeDurdu =>
      'La musique s\'est terminée et s\'est arrêtée.';

  @override
  String get altMenudeki => 'Dans le sous-menu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email envoyé. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Utilisateur inconnu';

  @override
  String get seninleEtkilesimeGecti => 'interagi avec vous';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATE : $formatDate(données[';
  }

  @override
  String get str1317Yas => '13 - 17 ans';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Vous pouvez ajouter l\'histoire à votre bibliothèque en cliquant sur le bouton. Votre bibliothèque se compose de deux parties : liste de lecture (histoires que vous avez enregistrées) et téléchargements (histoires que vous avez téléchargées pour une lecture hors ligne).';

  @override
  String get paraCekmeTalepleri => 'Demandes de retrait';

  @override
  String get silver1 => 'Argent';

  @override
  String get basliksiz => 'SANS TITRE';

  @override
  String get enCokBegenilenler => 'LES PLUS AIMÉS';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Erreur de magasin : $response.error';
  }

  @override
  String get tanitimlar => '🎬Promotions';

  @override
  String get ortakYazarAraEkle => 'Rechercher et ajouter des co-auteurs';

  @override
  String get yazarlikStudyosu => 'Atelier d\'écriture';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Je vais essayer de résoudre la situation diplomatiquement.';

  @override
  String get ozelLinkBasligi => 'Titre du lien personnalisé';

  @override
  String get okuyucuReaksiyonlariDuygu => 'RÉACTIONS DES LECTEURS (ÉMOTION)';

  @override
  String profileInitErrorE(Object e) {
    return 'Erreur d\'initialisation du profil : $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Le processus de parrainage n\'a pas pu être complété. Il se peut que les fonds soient insuffisants.';

  @override
  String get hikayeyiYayinla => 'Publier l\'histoire';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Erreur d\'arrêt : $e';
  }

  @override
  String get yazarTavsiyesi => 'Recommandation de l\'auteur';

  @override
  String get henuzBirOrtakYazar => 'Aucun co-auteur n\'a encore été ajouté.';

  @override
  String get abonelikAppStoreUzerinden =>
      'L\'abonnement est géré via l\'App Store. Il sera automatiquement renouvelé sauf annulation au moins 24 heures avant la date d\'expiration.';

  @override
  String get maraton => 'marathon';

  @override
  String get characterdescription => 'personnageDescription';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Le personnage doit-il entrer dans le vieux château ou s’enfuir dans la forêt ?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Démarrez la conversation en envoyant le premier message !';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Histoires immersives de mystère et de thriller avant de dormir';

  @override
  String get yayinlananHikayeler => 'Histoires publiées';

  @override
  String get newprofileimage => 'nouveauProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Étape $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Utilisez l\'option. Votre devis sera créé sous forme de visuel élégant avec la couverture de l’histoire et vous pourrez la partager sur les réseaux sociaux.';

  @override
  String get cokDilliDuyuruSistemi => 'Système d\'annonces multilingues';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Faites passer votre expérience de lecture au niveau supérieur';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return 'Histoire $stories • $fmt(followers) Abonnés';
  }

  @override
  String get hizliAtlanan => '⚡ Saut rapide';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Thèmes de lecture esthétique et modes pastel';

  @override
  String usernameprofiledata(Object profileData) {
    return '- nom d\'utilisateur=$profileData ![';
  }

  @override
  String get eserUcretlendirmeAyarlari =>
      'Paramètres de tarification du travail';

  @override
  String get askinBinbirTonu => 'Mille nuances d\'amour';

  @override
  String get fransizcaFr => 'Français (FR)';

  @override
  String get kaldir => 'Supprimer';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => 'fournisseur premium';

  @override
  String get secenekA => 'Option A';

  @override
  String get incele => 'Examen';

  @override
  String get enviamosUmLinkDe =>
      'Envoyons un lien de vérification pour email. Vérifiez votre caixa de entrada (et pâtes de spam) et cliquez sur aucun lien.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Les discussions sont un espace de forum où les membres de la communauté peuvent publier des articles sur des histoires ou des sujets généraux. Vous pouvez créer des publications, commenter, aimer et rejoindre les publications des autres.';

  @override
  String get haftaninEnIyileri => 'LE MEILLEUR DE LA SEMAINE';

  @override
  String get acikTema => 'Thème ouvert';

  @override
  String get turkiye => 'Turquie';

  @override
  String get sesli => 'FORT';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Vous pensiez être piégé, mais vous vous êtes retrouvé dans une ville souterraine avancée...';

  @override
  String get ispremiumonly => 'estPremiumOnly';

  @override
  String get enAktifAksam => 'Le plus actif : le soir';

  @override
  String get gezinmekIcinYonTuslari =>
      'Touches fléchées/barre d\'espace pour naviguer';

  @override
  String get narrationBasariylaYuklendi =>
      'Narration téléchargée avec succès !';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Erreur de sélection d\'image : $e';
  }

  @override
  String get topluSistemMesaji1 => 'MESSAGE DU SYSTÈME EN VRAC';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragraphes.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Voyage dans le temps';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Erreur d\'écoute de la configuration : $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Marqueur ajouté : $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Retour de l\'échafaudage de chargement';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUTION DES LANGUES UTILISATEURS';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Que se passe-t-il ensuite dans l\'histoire ?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Vous pouvez rejoindre le système d\'abonnement des auteurs et soumettre votre candidature pour obtenir le soutien de vos lecteurs. Votre candidature sera examinée par les administrateurs.';

  @override
  String get bagimsizCody => 'Cody indépendant';

  @override
  String konumHatasiE(Object e) {
    return 'Erreur de localisation : $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Il n’y a pas encore de section publiée pour la carte thermique.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Le lien de réinitialisation du mot de passe a été envoyé à email. Vérifiez votre boîte de réception et votre dossier spam.';

  @override
  String get yazmayaDevamEtmekIcin => 'Cliquez pour continuer à écrire';

  @override
  String get yorumunuBegendi => ' a aimé votre commentaire.';

  @override
  String get studyoAraclari => 'Outils d\'atelier';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Les ténèbres arrivent, vous devez être préparé.';

  @override
  String get turkce => '🇹🇷 turc';

  @override
  String get yeniKoleksiyonOlustur => 'Créer une nouvelle collection';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Félicitations ! Vous avez trouvé le trésor perdu au fond de la forêt et êtes devenu riche.';

  @override
  String get yazarAbonesi => 'AUTEUR ABONNÉ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Accédez à la page de profil de l\'utilisateur que vous souhaitez bloquer et depuis le menu';

  @override
  String get ozelLinkUrl => 'URL du lien personnalisé';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Erreur de vérification de la bibliothèque : $e';
  }

  @override
  String get str1Bolum1 => 'Partie 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Échec de l\'initialisation de Firebase - Ignorer l\'authentification';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] a cité votre message : $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Médiateur — que tout le monde soit heureux';

  @override
  String get turkceAhmetemel => 'Turc (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Conditions d’utilisation du Codex et directives communautaires.';

  @override
  String get coinGelir => 'Pièces et revenus';

  @override
  String get devamEtmekIcinRecord => 'Enregistrez\\pour continuer.';

  @override
  String get hazirlaniyor => 'Se préparer...';

  @override
  String get moderasyonBasvuru => 'MODÉRATION ET APPLICATION';

  @override
  String get codexAiLetsYou =>
      'Codex AI vous permet de discuter avec des personnages de l\'histoire en utilisant l\'intelligence artificielle. Le modèle AI (Codex AI 2B) fonctionne entièrement sur votre appareil, ne nécessite pas d\'Internet et vos données ne quittent jamais votre téléphone. Accédez au chat des personnages depuis la page de détails de l’histoire.';

  @override
  String get iniKesfet => 'Découvrez';

  @override
  String get platformIstatistikleri => 'Statistiques de la plateforme';

  @override
  String get charactername => 'Nom du personnage';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Supprimez définitivement votre compte. Cette action ne peut pas être annulée.';

  @override
  String get sadeceAbonelerIcin => 'Pour les abonnés uniquement';

  @override
  String get buyuBilgiGuctur => 'Magie : la connaissance, c\'est le pouvoir';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Certains chapitres des histoires de la série originale peuvent être verrouillés. Vous pouvez ouvrir ces sections en dépensant des pièces. Lorsque vous cliquez sur une section verrouillée, le nombre de pièces requis s\'affiche. Si vous n\'avez pas assez de fonds, visitez Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Intérêts et genres';

  @override
  String get ozelAbonelikSistemiIle =>
      'Commencez à générer des revenus avec un système d\'abonnement spécial.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Créé avec Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Total $sortedEntries.length Langue différente';
  }

  @override
  String get firstappearance => 'premièreApparence';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspirer les foules';

  @override
  String get toplamOkunma1 => 'LECTURES TOTALES';

  @override
  String get secenekEklenmemisYolKesik => 'Aucune option ajoutée (Voie coupée)';

  @override
  String get oGeceSokakLambalari1 =>
      'Les lampadaires ne se sont jamais éteints cette nuit-là. Mais l’obscurité était plus nette que jamais.';

  @override
  String get ask1 => 'amour';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Donnez à votre histoire un nom frappant';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'MESSAGE SPÉCIAL POUR $userName';
  }

  @override
  String get henuzBirBolumYok => 'Il n\'y a pas encore de chapitres';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'Messages - Codex';

  @override
  String get kullaniciAdiHandle => 'Nom d\'utilisateur (@handle)';

  @override
  String get appStoreUzerinden => 'via l\'App Store';

  @override
  String get anaKarakterler => 'PERSONNAGES PRINCIPAUX';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return 'Pièce $selectedGift!.cost';
  }

  @override
  String get baslik => 'TITRE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'L\'auteur écrira le chapitre suivant selon l\'option ayant obtenu le plus de votes ! ($poll.totalVotes votes exprimés)';
  }

  @override
  String get efektlerUygulaniyor => 'Les effets sont appliqués...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'La musique a été arrêtée manuellement.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Rédigez une brève description qui attirera les lecteurs. Ceci est le texte vitrine de votre histoire...';

  @override
  String get hikayeTaslagaAlindi => 'Histoire rédigée';

  @override
  String hataEmessage(Object e) {
    return 'Erreur : $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Le moteur n\'a pas démarré)';

  @override
  String get icgudumeGuvenirim => 'Je fais confiance à mon instinct';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Débloquez avec $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'DE L\'ESPRIT DU HÉROS';

  @override
  String get enCokOkunanlar => 'LES PLUS LUS';

  @override
  String get birKullanici => 'un utilisateur';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Oui ! En tant qu\'auteur, vous pouvez ajouter des notes vocales à vos chapitres. Les lecteurs peuvent écouter la note vocale de l\'auteur tout en lisant le chapitre. Cette fonctionnalité renforce le lien lecteur-écrivain.';

  @override
  String get fransizcaFrancais => '🇫🇷 Français (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Erreur de chargement de la configuration : $e';
  }

  @override
  String get populerYazarlar => 'Auteurs populaires';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Écrivez de nouvelles fictions, dirigez des chapitres et développez votre lectorat.';

  @override
  String yorumHatasiE(Object e) {
    return 'Erreur de commentaire : $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Amours passionnés, rencontres inoubliables et émotions intenses';

  @override
  String get premiumOnly => 'Premium uniquement';

  @override
  String get seniEnIyiTanimlayan =>
      'Quelle caractéristique vous définit le mieux ?';

  @override
  String get uyeliginizAktif => 'Votre adhésion est active';

  @override
  String get cografiKonum => 'SITUATION GÉOGRAPHIQUE';

  @override
  String get kararNoktasi => 'POINT DE DÉCISION';

  @override
  String get example1WeekEarly =>
      'Exemple : 1 semaine d\'accès anticipé aux chapitres, droits de dénomination des personnages...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Utilisez le panneau de gauche pour démarrer la messagerie ou ouvrir une nouvelle conversation.';

  @override
  String get editorunVitrini => 'VITRINE DE L\'EDITEUR';

  @override
  String get paylastiginBirSeyiBegendi =>
      'j\'ai aimé quelque chose que tu as partagé';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Vous ne pouvez pas interagir avec cet utilisateur.';

  @override
  String get str0Coin => '] ?? 0 PIÈCE';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count utilisateurs (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'appeler à l\'aide';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Royaumes magiques, dragons et voyages légendaires';

  @override
  String get bolumBitirmeOrani => 'Taux d\'achèvement du département';

  @override
  String get yetersiz => 'INSUFFISANT';

  @override
  String get alintiBegeni => 'Citer / J\'aime';

  @override
  String get sonAktiviteler => 'DERNIÈRES ACTIVITÉS';

  @override
  String get codexOrijinal => 'ORIGINAL CODEX';

  @override
  String get ingiltere => 'Angleterre';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Augmentez votre crédibilité en obtenant un badge d\'auteur vérifié.';

  @override
  String get gunlukOkuma => 'Lecture quotidienne';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Envoyez des notifications attrayantes avec des emojis pour attirer les utilisateurs vers l\'application.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Ajoutez un sondage à la fin de la section où les lecteurs peuvent voter.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Erreur d\'extraction de texte : $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Erreur de sortie : $e';
  }

  @override
  String get yasDagilimi => '🎂 RÉPARTITION PAR ÂGE';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Conseil sur les revenus : votre taux de conversion est de $conversionRate.toStringAsFixed(1) % ! Coût des pièces par épisode : 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Échec de la vérification du statut Premium : $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 RÉPARTITION PAR GENRE';

  @override
  String get birKullanici1 => 'Un utilisateur';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Il n\'y a pas encore d\'historique de messagerie.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Erreur d\'écoute FCM : $e';
  }

  @override
  String get normalBolumUcreti => 'Frais de section normale';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'La description de l\'histoire n\'a pas encore été ajoutée.';

  @override
  String get sesNetlestirme => 'Clarification vocale';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Erreur de sélection de l\'image de couverture : $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Ajouter à la collection';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Envoyé !';
  }

  @override
  String get seviyeAtladin => 'VOUS AVEZ AUGMENTÉ LE NIVEAU ! 🎉';

  @override
  String get birGruptaHangiRolu => 'Quel rôle jouez-vous dans un groupe ?';

  @override
  String get finansMagaza => 'FINANCES ET MAGASIN';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Vous pouvez basculer entre le mode nuit et le mode jour à l\'aide du commutateur à bascule de thème dans le menu du tiroir dans le menu en haut à droite.';

  @override
  String get enCokTakipciliYazarlar => 'AUTEURS LES PLUS SUIVÉS';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Il a offert son rôle !';

  @override
  String get firtinaHerSeyiYok =>
      'La tempête a tout détruit. Vous êtes désormais le nouveau dirigeant de cette île...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Lisez cette superbe histoire interactive dans l\'application Codex : $storyTitle';
  }

  @override
  String get akisKayip => 'Flux et perte';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Erreur de récupération de tendance : $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Aucune biographie n\'a encore été ajoutée.';

  @override
  String get coinprice => 'piècePrix';

  @override
  String get sonYildizGemisi => 'Le dernier vaisseau spatial';

  @override
  String get iyiBirBaslikVe =>
      'Un bon titre et un bon résumé attirent 60 % plus votre lecteur. Écrivez court et engageant.';

  @override
  String get profileimg => 'profilImg';

  @override
  String get ozgurluk => 'liberté';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Si vous partez, votre inscription sera supprimée. Es-tu sûr?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Un badge premium spécial apparaît sur votre profil et vos commentaires.';

  @override
  String get isvicre => 'Suisse';

  @override
  String bolumDocid(Object doc) {
    return 'Section $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'LE PLUS COMMENTÉ';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Les premiers pas de la vie sur la planète rouge.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Erreur de création de chat : $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Il n’existe pas encore de chronique ou de description détaillée de cette région.';

  @override
  String get yukle => 'Télécharger';

  @override
  String get efsaneOlarakHatirlananBir => 'Avec un héros resté dans la légende';

  @override
  String get hataOlustu1 => 'Une erreur s\'est produite :';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Vous pouvez repartir de zéro ou créer votre histoire en quelques secondes à l\'aide de notre modèle prêt à l\'emploi.';

  @override
  String get girisYapKayitOl => 'Connexion / Inscription';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Message reçu au premier plan : $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Renommer la salle';

  @override
  String get onemliBilgilendirme => '⚠️ INFORMATIONS IMPORTANTES';

  @override
  String get isimsizDugum => 'Nœud sans titre';

  @override
  String diffindays30AyOnce(Object diff) {
    return 'Il y a $diff.inDays ~/ 30 mois';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Mettez à jour le mot de passe de votre compte en toute sécurité.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Vous n\'avez pas encore d\'historique de lecture.\\nCommencez à lire une histoire !';

  @override
  String bolumI11(Object i) {
    return 'Section $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'POINT D\'ABANDON À RISQUE';

  @override
  String get gizliGucSessizceHallederim =>
      'Pouvoir caché - je le gère tranquillement';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Lorsque vous avez ouvert les yeux, vous vous êtes retrouvé sur une île inconnue. Il y a deux chemins devant vous...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Bienvenue, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Erreur de connexion Google : $e';
  }

  @override
  String get cikVeSil => 'Quitter et supprimer';

  @override
  String get codexIkiAnaHikaye =>
      'Codex propose deux formats d\'histoire principaux :\\n\\n• Histoire normale : rédaction de chapitres dans le style d\'un livre traditionnel.\\n• Histoire de chat : narration au format de messagerie (dialogue de style WhatsApp).\\n\\nVous pouvez ajouter, modifier et publier des chapitres dans les deux formats.';

  @override
  String get codexPremiumMonthlySubscription =>
      'L\'abonnement mensuel Codex Premium offre :\\n\\n• Une expérience sans publicité\\n• 45 pièces Codex chaque mois\\n• Un badge premium exclusif sur votre profil et vos commentaires\\n\\nL\'abonnement est géré via Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Nom d\'utilisateur Twitter/X';

  @override
  String get bolumSayisi => 'Nombre d\'épisodes';

  @override
  String get kitaplikta => 'dans la bibliothèque';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Énumérez 2 décisions différentes que le lecteur peut prendre.';

  @override
  String get yazarOnaylariMaviTik => 'Approbation de l\'auteur (coche bleue)';

  @override
  String get yayinlananHikaye => 'HISTOIRE PUBLIÉE';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Cliquez ci-dessus pour afficher une annonce spéciale aux utilisateurs qui ouvrent l\'application.';

  @override
  String get yayinlaniyor => 'Publication...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return 'Prix en $price/mois';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Se connecter/déconnecter avec un autre compte';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Ce message sera envoyé à tous les utilisateurs de la plateforme sans exception. Veuillez utiliser avec précaution.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Le temps presse. Trouverons-nous la vérité ?';

  @override
  String get yazarStudyosu1 => 'ATELIER D\'ÉCRIVAIN';

  @override
  String get secki => 'SÉLECTION';

  @override
  String get danismanPlanYaparim => 'Consultant — Je fais des projets';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Lorsque je me trouvais aux confins de l’univers, il n’y avait plus rien sur quoi me retourner. Juste un murmure et un souvenir brillant.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Erreur de téléchargement de mémo vocal : $e';
  }

  @override
  String get herTurluSoruVe => 'Pour toutes questions et suggestions';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Pluie légère et rythme lofi en synchronisation avec les lecteurs dans une pièce calme';

  @override
  String get profilCodex1 => ' - Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Erreur de lecture de musique : $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Appuyez sur l\'icône de commentaire en bas de l\'écran de lecture pour rédiger un commentaire sur le chapitre. Vous pouvez également sélectionner un paragraphe pour laisser un commentaire en ligne directement sur cette section spécifique.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Hier $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Repose-yeux (filtre de lumière bleue)';

  @override
  String get podcastTarzi => 'style podcast';

  @override
  String get tumHikayeler => 'Toutes les histoires';

  @override
  String get baslangic => 'Début';

  @override
  String get kararAnketiEkle => 'Ajouter une enquête de décision';

  @override
  String get buttonInTheBottom =>
      'dans le menu du bas pour créer une nouvelle histoire. Ajoutez un titre, une image de couverture, une catégorie, des balises et des informations sur le personnage. Choisissez ensuite entre';

  @override
  String get dileGoreBildirimGonder => 'ENVOYER UNE NOTIFICATION PAR LANGUE';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Cliquez sur une histoire sur la page d\'accueil ou dans la section Explorer. Sur la page de détail de l\'histoire';

  @override
  String get oGeceSokakLambalari2 =>
      'Les lampadaires ne se sont jamais éteints cette nuit-là. Mais l\'obscurité était plus nette que jamais...';

  @override
  String get interaktif => 'interactif';

  @override
  String get codexYazari => 'Auteur du Codex';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService : Erreur lors de la lecture des balayages (vérifier les règles) : $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'En vous abonnant à cet auteur, vous avez accès à des épisodes exclusifs, du contenu en coulisses et aux privilèges de la communauté des auteurs.';

  @override
  String diffinhourssOnce(Object diff) {
    return 'Il y a $diff.inHours';
  }

  @override
  String get comez => 'novice';

  @override
  String get introduceTuCorreoPara =>
      'Introduisez votre courrier pour recevoir un lien de rétablissement.';

  @override
  String get dileGoreBildirim => 'Notification par langue';

  @override
  String get topluAlimdaBolumUcreti => 'Frais de section pour l\'achat en gros';

  @override
  String get fotograf => 'photos';

  @override
  String get donusumOrani => 'Taux de conversion';

  @override
  String get kategoriSecin => 'Sélectionnez la catégorie';

  @override
  String get netGelirYazaraKalan => 'Revenu net (reste à l\'auteur)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Dans les chapitres avec narration audio, un lecteur audio premium s\'ouvre. Il offre des fonctionnalités telles que le suivi de texte de style karaoké, l\'égaliseur, la création de favoris, le contrôle de la vitesse, la minuterie d\'arrêt et les téléchargements.';

  @override
  String get geceOkumalari => 'Lectures nocturnes';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Un badge exclusif apparaît sur votre profil et vos commentaires.';

  @override
  String get profileimageurl => 'profilImageUrl';

  @override
  String get thisStoryIsFree =>
      'Cette histoire est gratuite. Modifiez les options de tarification dans les paramètres pour commencer à gagner des pièces.';

  @override
  String get kullaniciDuzeltildi => '] utilisateur corrigé.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Ici, tout est bien différent de ce qu\'il paraît...';

  @override
  String get genelBakis => 'APERÇU';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return 'Erreur : $e';
  }

  @override
  String get secenekB => 'Option B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:dit|il demanda|cria|chuchoté|dit)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] PIÈCE DU CODEX';

  @override
  String get codexCoinsAreThe =>
      'Les Codex Coins sont la monnaie virtuelle intégrée à l\'application. Vous pouvez les gagner en :\\n\\n• Connexion quotidienne\\n• Lecture d\'histoires\\n• Quitter\\n• Gagner des badges de réussite\\n• Se classer en haut du classement\\n\\nVous pouvez également acheter des pièces dans le Coin Store via Google Play.';

  @override
  String get yonetDuzenle => 'Gérer et modifier';

  @override
  String get sonSoruSeninHikyen =>
      'Dernière question : Comment votre histoire doit-elle se terminer ?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Vous pouvez commencer la lecture en appuyant sur le bouton. Vous pouvez modifier la taille du texte, la police, l\'espacement des lignes et le thème de lecture (Clair, Foncé, Sépia, Papier) sur l\'écran de lecture.';

  @override
  String get tamamlandi1 => 'terminé';

  @override
  String get takipciler => 'abonnés';

  @override
  String get dugum => 'Nœud';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Rejoignez-nous pour écrire votre propre histoire, discuter avec la communauté et bien plus encore.';

  @override
  String get premiumEserinizBulunmuyor => 'Vous n\'avez pas d\'œuvre premium';

  @override
  String get huzun => '#tristesse';

  @override
  String get buyukSavaslarVeZaferler => 'Grandes batailles et victoires';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Retour de CompleteProfileScreen';

  @override
  String get takipEt => 'SUIVRE';

  @override
  String get noPremiumStoriesYet => 'Pas encore d\'histoires premium';

  @override
  String get turkceTr => 'Turc (TR)';

  @override
  String get islemler => 'Opérations';

  @override
  String get dengeliOkuma => 'LECTURE ÉQUILIBRÉE';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Les ombres du passé nous suivent...';

  @override
  String get ortKalmaSuresi => 'Moy. Durée du séjour';

  @override
  String get kufur1 => 'jurer1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Section : $optionTexte';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Aidez cet auteur à produire de meilleures histoires et à créer de nouveaux mondes en le soutenant ! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Associez le vôtre à une de vos histoires publiées.';

  @override
  String get aktifKullanicilarGorecek => 'Actif (les utilisateurs verront)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders lit dans cette section';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Découvrir - Codex';
  }

  @override
  String get butonunaTiklayin => 'Cliquez sur le bouton.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'J\'ai un gros secret à vous dire... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount personnes lisent actuellement cette histoire avec vous';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Discussions - Codex';
  }

  @override
  String get channelNameOnProfile => 'Nom de la chaîne sur le profil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Erreur du message initial : $e';
  }

  @override
  String get gununAktifOkumaSaatleri =>
      'HEURES DE LECTURE ACTIVE DE LA JOURNÉE';

  @override
  String get profilimCodex => 'Mon profil - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'En cliquant sur , vous pouvez voir toutes les histoires que vous avez lues, le dernier épisode que vous avez arrêté et votre temps de lecture.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Retour de l\'écran principal !';

  @override
  String get bunuOkuyanlarSunuDa =>
      'Les personnes qui lisent ceci lisent également ceci';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Gérez ici les annonces qui apparaissent lorsque les utilisateurs ouvrent l\'application ou le site Web, leur durée et les taux de visualisation/clic.';

  @override
  String get banaGercektenGuveniyorMusun => 'Tu me fais vraiment confiance ?';

  @override
  String get yazaski => 'ÉtéAmour';

  @override
  String get kagit1 => 'papier';

  @override
  String get chaptersWithAudioNarration =>
      'Les chapitres avec narration audio ouvrent un lecteur audio haut de gamme doté d\'un suivi de texte de style karaoké, d\'un égaliseur, d\'un signet, d\'un contrôle de vitesse, d\'une minuterie d\'arrêt et d\'options de téléchargement.';

  @override
  String get isimsizEser => 'Œuvre sans titre';

  @override
  String get henuzHikayeBulunamadi => 'Aucune histoire trouvée pour l\'instant';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Explorer - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Le son que vous entendez lorsque vous fermez les yeux est en réalité le cri silencieux du passé.';

  @override
  String get kullaniciYok => 'Aucun utilisateur !';

  @override
  String get str1824Yas => '18 - 24 ans';

  @override
  String get yorumOrani => 'Taux de commentaires';

  @override
  String get isimsizKitap => 'Livre sans titre';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'La musique a commencé avec just_audio.';

  @override
  String get terkNoktasi => '🔴 Point d\'abandon';

  @override
  String get italya => 'Italie';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Coins';
  }

  @override
  String get sistemYapilandirma => 'SYSTÈME ET CONFIGURATION';

  @override
  String diffinminutesDkOnce(Object diff) {
    return 'Il y a $diff.inMinutes minutes';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'Que faites-vous pendant votre temps libre ?';

  @override
  String get ara => 'Rechercher...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return 'Il y a $diff.inHours heures';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned gagnées';
  }

  @override
  String get acilisPopupDuyurulari => 'Ouverture des annonces contextuelles';

  @override
  String get zorBirKararVermek =>
      'Vous devez prendre une décision difficile. Quoi que tu fasses ?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] a aimé quelque chose que vous avez partagé.';

  @override
  String get profilepicurl => 'profilPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Laissez-le ouvrir la porte secrète du château';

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
      'Ex. : Un dialogue inoubliable du Chapitre 4...';

  @override
  String get profilFotografiSubtitle =>
      'Avatar circulaire qui apparaîtra dans vos histoires et commentaires.';

  @override
  String get kapakFotografiSubtitle =>
      'Image large qui apparaîtra en haut de votre profil. Recommandé : 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName vous a offert le chapitre \"$chapterTitle\" !';
  }

  @override
  String get birOkur => 'Un Lecteur';

  @override
  String get codysStudyo => 'STUDIO CODY\'S';

  @override
  String get yeniCodysTeaserOlustur => 'Créer un nouveau teaser Cody\'s';

  @override
  String get codysYayinla => 'Publier Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publier le teaser Cody\'s sur Explorer';

  @override
  String get hikayeBaglantisiIstegeBagli =>
      '1. Lien avec l\'histoire (Optionnel)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Associez votre teaser Cody\'s à l\'une de vos histoires publiées.';

  @override
  String get alintiTeaserMetni => '2. Citation & Texte du teaser';

  @override
  String get yazarNotuAciklama =>
      '3. Note de l\'auteur / Description (Optionnel)';

  @override
  String get gorselDegradeTasarimi => '4. Design Visuel & Dégradé';

  @override
  String get bagimsizCodys => 'Cody\'s Indépendant';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Vous n\'avez pas d\'histoire publiée. Vous pouvez également publier des Cody\'s de manière indépendante.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Vous devez vous connecter pour partager un Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s publié avec succès ! 🎉';

  @override
  String get codysOlusturCodex => 'Créer Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Voulez-vous vraiment supprimer le nœud \"$title\" ?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" supprimé.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Lisez cette incroyable histoire interactive sur l\'application Codex : $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Rédigez une courte description pour captiver les lecteurs. C\'est le texte de vitrine de votre histoire...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Impossible de créer le mot de passe : $error';
  }

  @override
  String get buradanBaslaUst => '1. COMMENCEZ ICI';

  @override
  String get hikayeSonuUst => 'FIN DE L\'HISTOIRE';

  @override
  String get kararNoktasiUst => 'POINT DE DÉCISION';

  @override
  String get son => 'Fin';

  @override
  String get eksik => 'Incomplet';

  @override
  String get baslikZorunlu => 'TITRE *';

  @override
  String get kategoriZorunlu => 'CATÉGORIE *';

  @override
  String get dilZorunlu => 'LANGUE *';

  @override
  String get hedefKitle => 'PUBLIC CIBLE';

  @override
  String get kapakResmiUst => 'IMAGE DE COUVERTURE';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Histoire sans titre';

  @override
  String get azOnce => 'À l\'instant';

  @override
  String get begen => 'J\'aime';

  @override
  String get yorum => 'Commentaire';

  @override
  String get hediye => 'Cadeau';

  @override
  String get geri => 'Retour';

  @override
  String get yetiskin => 'Adulte';

  @override
  String get karakterler => 'Personnages';

  @override
  String get evet => 'Oui';

  @override
  String get hayir => 'Non';

  @override
  String get genel => 'Général';

  @override
  String get detaylar => 'Détails';

  @override
  String get ayarlar => 'Paramètres';

  @override
  String get yeniHikayeOlustur => 'Créer une nouvelle histoire';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Définissez les informations de base de votre histoire';

  @override
  String get anonim => 'Anonyme';

  @override
  String get bolumlerUpper => 'CHAPITRES';

  @override
  String get yazarUpper => 'AUTEUR';

  @override
  String get yorumlarUpper => 'COMMENTAIRES';

  @override
  String get duetBadge => 'DUO';

  @override
  String get interaktifUpper => 'INTERACTIF';

  @override
  String get goruntulenmeStat => 'Vues';

  @override
  String get begeniStat => 'J\'aime';

  @override
  String get yorumStat => 'Commentaires';

  @override
  String get kelimeStat => 'Mots';

  @override
  String get okumaStat => 'Temps de lecture';

  @override
  String get yayinTarihiLabel => 'Date de publication';

  @override
  String get durumLabel => 'Statut';

  @override
  String get dilLabel => 'Langue';

  @override
  String get telifLabel => 'Droits d\'auteur';

  @override
  String get hedefKitleLabel => 'Public cible';

  @override
  String get kelimeSuffix => 'mots';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Chapitre $number';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'Lectures';

  @override
  String get likesCountSuffix => 'J\'aime';

  @override
  String get collectionNightReadsTitle => 'Lectures Nocturnes';

  @override
  String get collectionNightReadsSubtitle =>
      'Histoires captivantes de mystère et de suspense avant de dormir';

  @override
  String get collectionEpicWorldsTitle => 'Mondes Épiques';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Royaumes magiques, dragons et voyages légendaires';

  @override
  String get collectionHeartbeatTitle => 'Battements de Cœur';

  @override
  String get collectionHeartbeatSubtitle =>
      'Amours passionnées, rencontres inoubliables et émotions intenses';

  @override
  String get tagTrailers => '🎬 Bandes-annonces';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Nouvelles Découvertes';

  @override
  String get startCodysFeed => 'Lancer le flux Cody\'s';

  @override
  String get firstChapter => 'Chapitre 1';

  @override
  String get untitledBook => 'Livre sans titre';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Le plus récent';

  @override
  String get sonuc => 'Résultats';

  @override
  String get aboutUs => 'À propos de nous';

  @override
  String get rules => 'Règles de la communauté';

  @override
  String get contact => 'Contact et assistance';

  @override
  String get legalNotice => 'Mentions légales';

  @override
  String get aboutUsTitle => 'À propos du Codex';

  @override
  String get aboutUsContent =>
      'BIENVENUE AU CODEX - L\'AVENIR DE LA CONTE NUMÉRIQUE\n\n1. QUI NOUS SOMMES\nCodex est une plateforme interactive de lecture d\'histoires et d\'écriture créative de nouvelle génération conçue pour les lecteurs et les auteurs du monde entier. Nous combinons une conception visuelle immersive, des mécanismes de choix narratifs basés sur les branches, des discussions communautaires et la monétisation des créateurs dans une expérience multiplateforme transparente disponible sur le Web, iOS et Android.\n\n2. EXPÉRIENCE DE LECTURE INTERACTIVE\n- Choix du lecteur : façonnez le scénario aux points de jonction clés et explorez des fins alternatives.\n- Cody Short Quotes : découvrez des moments d\'histoire captivants, des citations et des teasers créés avec des cartes dégradées personnalisées.\n- Audio et narration : écoutez des histoires avec une narration riche et une lecture de bande sonore immersive.\n- Discussions en direct et commentaires en ligne : connectez-vous avec d\'autres lecteurs directement dans les paragraphes des chapitres.\n\n3. POUR LES ÉCRIVAINS ET CRÉATEURS\n- Monétisation des créateurs : gagnez des revenus grâce à vos histoires grâce à des verrouillages de chapitres premium, des pourboires aux lecteurs et des abonnements exclusifs aux auteurs.\n- Creator Studio : rédigez des histoires, gérez les feuilles de personnage, définissez des nœuds de branche, suivez les analyses et personnalisez les tarifs de déverrouillage des chapitres.\n- Badges d\'auteur vérifiés : bâtissez votre réputation, gagnez en visibilité sur les panneaux d\'affichage des tendances et retirez vos revenus directement sur votre compte bancaire.\n\n4. ACCESSIBILITÉ MONDIALE\nCodex est localisé dans 60 langues mondiales avec une traduction instantanée et une conception Web réactive, permettant ainsi aux conteurs et aux lecteurs de tous les continents.\n\nMission : Permettre à chaque voix de raconter son histoire et offrir aux lecteurs des mondes immersifs sans limites.';

  @override
  String get communityRulesTitle =>
      'Lignes directrices de la communauté et règles de contenu';

  @override
  String get communityRulesContent =>
      'DIRECTIVES COMMUNAUTAIRES DU CODEX ET POLITIQUES RELATIVES AU CONTENU\nDernière mise à jour : 2026\n\n1. RESPECT ET SÉCURITÉ\nLe Codex est une communauté accueillante pour l\'expression créative. Nous maintenons une tolérance zéro pour :\n- Harcèlement, intimidation, menaces ou discours de haine ciblant la race, l\'origine ethnique, la religion, le handicap, le sexe ou l\'orientation sexuelle.\n- Doxxing, partage de données personnelles privées ou usurpation de l\'identité d\'autres personnes ou créateurs.\n\n2. PROPRIÉTÉ INTELLECTUELLE ET ŒUVRE ORIGINALE\n- Vous conservez 100 % de vos droits de propriété intellectuelle sur les histoires originales publiées sur Codex.\n- Le plagiat, la copie, la traduction sans autorisation explicite ou le téléchargement d\'œuvres protégées par le droit d\'auteur sont strictement interdits.\n- Une violation répétée du droit d\'auteur entraîne la suspension permanente du compte et la suppression du contenu.\n\n3. CONTENU MATURE ET SENSIBLE\n- Les histoires contenant des thèmes matures (violence, romance explicite, thrillers psychologiques) doivent être correctement étiquetées avec le label 18+ Mature lors de leur publication.\n- Les contenus explicites non étiquetés ou les contenus préjudiciables aux mineurs seront définitivement supprimés immédiatement.\n\n4. UTILISATION ÉQUITABLE ET CONDUITE COMMUNAUTAIRE\n- Ne spammez pas les sections de commentaires, les forums de discussion ou les listes de lecture contenant des liens promotionnels ou du contenu non pertinent.\n- La manipulation des mesures de lecture, l\'augmentation artificielle des votes ou le botting des comptes sont strictement interdits.';

  @override
  String get contactUsTitle => 'Centre de contact et d\'aide';

  @override
  String get contactUsContent =>
      'BESOIN D\'AIDE OU VOUS AVEZ DES QUESTIONS ? NOUS SOMMES LÀ POUR VOUS\n\n1. COURRIEL D\'ASSISTANCE OFFICIELLE\nPour une assistance technique, des demandes de renseignements sur votre compte, des questions sur le paiement/le portefeuille ou des commentaires généraux :\n- E-mail : hello@codexstories.com\n- Délai de réponse typique : Dans les 24 à 48 heures ouvrables.\n\n2. SUPPORT AUTEUR ET VÉRIFICATION\nSi vous êtes un écrivain demandant le statut de badge vérifié, un partenariat de revenus d\'abonnement ou des demandes de renseignements sur un contrat :\n- Préfixe de la ligne d\'objet : [Assistance auteur] ou [Demande de vérification]\n- Envoyer à : hello@codexstories.com\n\n3. AVIS DE RETRAIT DE COPYRIGHT ET DMCA\nSi vous pensez que le contenu du Codex porte atteinte à vos droits d\'auteur, veuillez fournir :\n- Identification de l\'œuvre protégée.\n- URL/Lien du matériel contrefait.\n- Preuve de propriété et coordonnées.\n- Envoyer à : hello@codexstories.com avec pour objet [Avis DMCA].\n\n4. SOCIAL ET COMMUNAUTAIRE\nSuivez nos chaînes officielles pour les mises à jour de la plateforme, les concours d\'écriture et les défis de lecture.';

  @override
  String get legalDisclosureFullContent =>
      'INFORMATIONS JURIDIQUES, POLITIQUE DE MONÉTISATION ET AVIS DE NON-RESPONSABILITÉ\nDernière mise à jour : 2026\n\n1. ÉCONOMIE NUMÉRIQUE DES PIÈCES\n- Les pièces achetées dans le Codex sont des biens virtuels intégrés à l\'application utilisés exclusivement pour débloquer des chapitres premium, donner des conseils aux auteurs et accéder à du contenu exclusif.\n- Les pièces virtuelles ne contiennent aucun équivalent en espèces et ne peuvent être remboursées ou transférées en dehors de la plateforme.\n\n2. REVENUS ET RETRAITS DES ÉCRIVAINS\n- Les écrivains vérifiés qui gagnent des pièces grâce à des chapitres verrouillés, des laissez-passer d\'abonné et des pourboires peuvent demander des paiements fiduciaires via le Writer Wallet.\n- Les demandes de paiement sont soumises à des seuils de retrait minimaux, à une vérification de traitement standard et à la réglementation fiscale régionale.\n\n3. FRAIS DE PLATEFORME ET COÛTS DE FONCTIONNEMENT\n- Codex conserve des frais de plate-forme standard pour couvrir l\'infrastructure du serveur, le stockage des données dans le cloud, les commissions du processeur de paiement et la maintenance continue des fonctionnalités.\n\n4. EXCLUSION DE RESPONSABILITÉ\n- Toutes les histoires, commentaires et discussions générés par les utilisateurs représentent uniquement les points de vue de leurs auteurs respectifs.\n- Codex ne garantit pas que le service sera ininterrompu ou sans erreur, mais s\'efforce d\'assurer une fiabilité et une intégrité des données maximales.';

  @override
  String get webGuestBannerText =>
      'Veuillez vous connecter pour lire des histoires et des chapitres sur le Codex.';

  @override
  String get storyPricingSettings =>
      'Paramètres de tarification de l\'histoire';

  @override
  String get manageStory => 'Gérer';

  @override
  String get notificationsSeoDesc =>
      'Centre de notifications et de commentaires du Codex.';

  @override
  String get notificationsSubtitle =>
      'Activité sur vos histoires, interactions de lecture et annonces de la communauté';

  @override
  String get markAllReadSuccess =>
      'Toutes les notifications marquées comme lues.';

  @override
  String get supportAndFeedback => 'Assistance et commentaires';

  @override
  String get noNotificationsYet => 'Aucune notification pour l\'instant.';

  @override
  String get contactCodexTeam => 'Contacter l\'équipe du Codex';

  @override
  String get contactCodexTeamDesc =>
      'Partagez vos commentaires, idées de fonctionnalités ou problèmes techniques avec nous.';

  @override
  String get feedbackSentSuccess =>
      'Votre commentaire a été envoyé avec succès. Merci!';

  @override
  String get loginToViewNotifications =>
      'Connectez-vous pour consulter vos notifications';

  @override
  String get leaderboardSeoDesc =>
      'Classement du Codex : auteurs les mieux classés, ouvrages tendance et lecteurs les plus actifs.';

  @override
  String get leaderboardSubtitle =>
      'Écrivains les mieux classés, ouvrages tendance et lecteurs les plus actifs sur le Codex';

  @override
  String get metricReads => 'Lit';

  @override
  String get liste => 'Liste';

  @override
  String get alinti => 'Citation';

  @override
  String get kategorilerVeKanallar => 'Catégories et chaînes';

  @override
  String get tartismaBaslatAciklama =>
      'Partagez vos réflexions avec la communauté, posez des questions ou discutez de théories.';

  @override
  String get reklamKoduHtmlScript =>
      'Code d\'annonce (HTML/Script/Google AdSense)';

  @override
  String get yayinlaKisaYol => 'publier rapidement';

  @override
  String get gundemdekiKonular => 'Sujets tendance';

  @override
  String get ilkTartismayiSenBaslat =>
      'Aucun sujet n\'a encore été ouvert ici. Soyez le premier à démarrer une discussion !';

  @override
  String get etiketEkleHint =>
      'Ajoutez des balises (par exemple #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Contenu des discussions';

  @override
  String get hikayeBagla => 'Joindre une histoire';

  @override
  String get reklamKoduHint =>
      'Collez votre code <script>...</script> ou <ins class=\'adsbygoogle\'>...</ins> ici';

  @override
  String get inceleDetay => 'Explorer';

  @override
  String get sohbetlerdeAra => 'Rechercher dans les chats...';

  @override
  String get bannerBaslik => 'Titre de la bannière';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Permet le placement d\'annonces natives et scriptées sur le site Web.';

  @override
  String get saatOnce => 'il y a des heures';

  @override
  String get lutfenBirBaslikGirin => 'Veuillez saisir un titre';

  @override
  String get sponsorlu => 'Sponsorisé';

  @override
  String get sponsorluIcerik => 'Contenu sponsorisé';

  @override
  String get gorsel => 'Images';

  @override
  String get kanallardaAra => 'Rechercher dans les chaînes...';

  @override
  String get sen => 'Vous';

  @override
  String get tartismaBasariylaOlusturuldu => 'Discussion publiée avec succès !';

  @override
  String get oku => 'Lire';

  @override
  String get tartismaIcerikHint =>
      'Quelles sont vos pensées ? Écrivez les détails ici...';

  @override
  String get hikayeSec => 'Sélectionnez une histoire';

  @override
  String get tartismaBasligiHint =>
      'Écrivez un titre convaincant résumant le sujet principal...';

  @override
  String get sponsorluIcerikAciklama =>
      'Recommandations organisées et annonces d\'éditeurs pour notre communauté.';

  @override
  String get baglantiPanoyaKopyalandi => 'Lien copié dans le presse-papier !';

  @override
  String get haftaninYazarlari => 'Écrivains de la semaine';

  @override
  String get egik => 'Italique';

  @override
  String get birHataOlustu => 'Une erreur s\'est produite';

  @override
  String get teoriVeInceleme => 'Théorie et révision';

  @override
  String get yenile => 'Actualiser';

  @override
  String get gorselEkle => 'Ajouter une image';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'Paramètres enregistrés avec succès !';

  @override
  String get lutfenBirIcerikGirin =>
      'Veuillez entrer le contenu de la discussion';

  @override
  String get yazarlarYukleniyor => 'Chargement des rédacteurs...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Paramètres personnalisés du sponsor/bannière de promotion';

  @override
  String get sonucBulunamadi => 'Aucun résultat trouvé';

  @override
  String get ornekBannerAciklama =>
      'ex. : Découvrez dès maintenant notre nouvelle série fantastique !';

  @override
  String get yeniBirTartismaBaslat => 'Démarrer une nouvelle discussion';

  @override
  String get iptal => 'Annuler';

  @override
  String get dakikaOnce => 'il y a quelques minutes';

  @override
  String get mesajlar => 'Messages';

  @override
  String get toplulukKurallariKisa =>
      'Utilisez un langage respectueux, mettez en garde contre les spoilers et respectez les droits d\'auteur.';

  @override
  String get ornekBannerBaslik => 'par exemple : Livre vedette de la semaine';

  @override
  String get birKanalSecin => 'Sélectionnez une chaîne';

  @override
  String get reklamAyarlariniKaydet =>
      'Enregistrer les paramètres de l\'annonce';

  @override
  String get bannerHedefBaglanti => 'Lien cible de la bannière (URL)';

  @override
  String get kanallar => 'Canaux';

  @override
  String get reklamlariEtkinlestir => 'Activer les annonces';

  @override
  String get tartismaBasligi => 'Titre de la discussion';

  @override
  String get kalin => 'Audacieux';

  @override
  String get hikayeAraHint =>
      'Rechercher le titre ou l\'auteur de l\'histoire...';

  @override
  String get bagliHikaye => 'Histoire ci-jointe';

  @override
  String get yeniBirSohbetBaslatin =>
      'Recherchez ou utilisez le bouton de nouveau message pour commencer à discuter avec un lecteur ou un écrivain.';

  @override
  String get tartismayiYayinla => 'Publier une discussion';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Conseils en rédaction';

  @override
  String get kod => 'Coder';

  @override
  String get reklamYonetimi => 'Gestion des annonces';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Partagez vos réflexions, théories ou questions avec la communauté...';

  @override
  String get reklamYonetimiAciklama =>
      'Configurez les espaces publicitaires et sponsors sur le site Web.';

  @override
  String get toplulukKurallari => 'Lignes directrices de la communauté';

  @override
  String get hikayeHakkinda => 'À propos de l\'histoire';

  @override
  String get bannerAciklama => 'Description de la bannière';

  @override
  String get bannerGorselUrl => 'URL de l’image de la bannière';

  @override
  String get direktMesajlar => 'Messages directs';

  @override
  String get kesfet => 'Explorer';

  @override
  String get birSohbetSecin => 'Sélectionnez une discussion';

  @override
  String get pulseSixtyLanguagesLiterature => 'Littérature en 60 langues';

  @override
  String get pulseAudioStoriesAndNarration => 'Histoires audio et récits';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interactif et multi-auteurs';

  @override
  String get pulseWriterAndReaderClubs => 'Clubs d\'écrivains et de lecteurs';

  @override
  String get appleSignInAdminTitle => 'Se connecter avec Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Afficher ou masquer l\'option Se connecter avec Apple pour les utilisateurs web et mobiles.';

  @override
  String get secureAuthNote =>
      'Connexion sécurisée et cryptée • Votre confidentialité est protégée';

  @override
  String get kitapKulubu => 'Club de lecture';

  @override
  String get yazarlikTavsiyeleri => 'Conseils d\'écriture';

  @override
  String get karakterAnalizi => 'Analyse de personnage';

  @override
  String get evrenTasarimi => 'Création d\'univers';

  @override
  String get sesliHikayeler => 'Histoires audio';

  @override
  String get codexUyesi => 'Membre Codex';

  @override
  String get tartisma => 'Discussion';

  @override
  String get tumAkis => 'Tout le flux';

  @override
  String get populerVeTrend => 'Populaire & Tendances';

  @override
  String get benimBasliklarim => 'Mes sujets';

  @override
  String get okur => 'Lecteur';

  @override
  String get anladim => 'COMPRIS';

  @override
  String get baglantiyiKopyala => 'Copier le lien';

  @override
  String get tartisBaglantiKopyalandi =>
      'Lien de discussion copié dans le presse-papiers !';

  @override
  String get buYorumuSilmekIstediginize =>
      'Êtes-vous sûr de vouloir supprimer ce commentaire ?';

  @override
  String get yorumuSil => 'Supprimer le commentaire';

  @override
  String get userProfileNotFoundDesc =>
      'Le profil utilisateur que vous recherchez n\'existe pas ou a été supprimé.';

  @override
  String get accountDeleted => 'Compte supprimé';

  @override
  String get accountDeletedDesc =>
      'Cet utilisateur a supprimé son compte ou le compte n\'est plus actif.';

  @override
  String get yazaraAboneOl => 'S\'abonner à l\'auteur';

  @override
  String get jetonPaketleri => 'Packs de pièces';

  @override
  String get codyBaglantisiKopyalandi =>
      'Lien de Cody\'s copié dans le presse-papiers !';

  @override
  String get seckinIcerik => 'Contenu premium';

  @override
  String get yazarProfilineGit => 'ALLER AU PROFIL';

  @override
  String get kayitliKitaplar => 'Histoires enregistrées';

  @override
  String get kutuphanemdeAraHint =>
      'Rechercher dans la bibliothèque (titre, auteur)...';

  @override
  String get sonEklenenler => 'Récemment ajoutés';

  @override
  String get sonOkunanlar => 'Récemment lus';

  @override
  String get dilVeBolge => 'Langue et région';

  @override
  String get gorselIipucu => 'Conseil d\'image';

  @override
  String get galeriyiAc => 'Ouvrir la galerie';

  @override
  String get versiyon => 'Version';

  @override
  String get bugunKatildin => 'Inscrit aujourd\'hui';

  @override
  String get bugunKatildi => 'Inscrit aujourd\'hui';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Vous n\'avez pas encore d\'abonnement.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Vous pouvez vous abonner à vos auteurs préférés pour les soutenir.';

  @override
  String get toplamAbonelik => 'Total des abonnements';

  @override
  String get sizeOzelAvantajlar => 'Vos avantages exclusifs :';

  @override
  String get bolumOkundu => 'chap. lus';

  @override
  String get kararSorusu => 'Question de décision';

  @override
  String get kararSorusuOrnek => 'ex. Sarah doit-elle ouvrir la porte ?';

  @override
  String get henuzAbonenizBulunmuyor => 'Vous n\'avez pas encore d\'abonnés.';

  @override
  String get satinAlAction => 'ACHETER';

  @override
  String get tumunuSatinAl => 'Acheter tous les chapitres';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'Débloquer tous les chapitres en une fois';

  @override
  String get tumBolumlerAcildi => 'Tous les chapitres sont débloqués ! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'Tarification mise à jour avec succès ! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Définir les tarifs des chapitres et du déblocage groupé';

  @override
  String get yetersizBakiyeHata =>
      'Solde insuffisant ou une erreur s\'est produite.';

  @override
  String get readAction => 'Lire';

  @override
  String get inceleAction => 'Voir';

  @override
  String get yeniListeOlustur => 'Créer une nouvelle liste';

  @override
  String get koleksiyonOlusturuldu => 'Collection créée !';

  @override
  String get listeyiSil => 'Supprimer la liste';

  @override
  String get listeSilindi => 'Liste supprimée.';

  @override
  String get inLibrary => 'Dans la bibliothèque';

  @override
  String get addToLibrary => 'Ajouter à la bibliothèque';

  @override
  String get harikaExclamation => 'Génial !';

  @override
  String get abonelereSunulanAvantajlar => 'Avantages pour les abonnés :';

  @override
  String get toplamAbone => 'Total des abonnés';

  @override
  String get communityNewsHeadline => 'Pouls communautaire';

  @override
  String get communityLiveBadge => 'EN DIRECT';

  @override
  String communityUserJoined(String name) {
    return '$name a rejoint Codex ! Bienvenue ! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name a publié son premier livre : «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name a partagé une nouvelle histoire : «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» est en tendance ! 🔥';
  }

  @override
  String get communityJustNow => 'À l\'instant';

  @override
  String get communityViewAction => 'Voir';

  @override
  String get differentExperiences => 'Expériences Uniques';

  @override
  String get interactiveStoriesTitle => 'Histoires Interactives';

  @override
  String get interactiveStoriesSubtitle => 'Façonnez la fin avec vos choix';

  @override
  String get interactiveStoriesBadge => 'Votre Choix';

  @override
  String get duetStoriesTitle => 'Histoires en Duo';

  @override
  String get duetStoriesSubtitle => 'Deux auteurs, une légende';

  @override
  String get duetStoriesBadge => 'Co-écrit';

  @override
  String dailyReadingStreak(int count) {
    return 'Série de lecture de $count jours';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return '$current/$target min lues aujourd\'hui • Bravo !';
  }

  @override
  String get dailyQuoteTitle => 'CITATION DU JOUR';

  @override
  String get quoteSampleText =>
      '« Les mots sont comme des étoiles dans le ciel ; seuls ils brillent, mais ensemble ils créent un univers. »';

  @override
  String get quoteAuthor => 'Club Littéraire Codex';

  @override
  String get quoteStory => 'Le Murmure des Étoiles';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'Découvrez le profil de $name (@$username) sur Codex :\n$url';
  }

  @override
  String get channelTitle => 'Chaîne';

  @override
  String monthlySupportCoins(int price) {
    return 'Soutien mensuel : $price pièces Codex';
  }

  @override
  String get confirmUpper => 'CONFIRMER';

  @override
  String get newReadingListTitle => 'Nouvelle liste de lecture';

  @override
  String get enterListNameHint => 'Entrez le nom de la liste...';

  @override
  String get addFirstBoardPhoto => 'Ajoutez votre première photo de tableau';

  @override
  String get codysTeasersTitle => 'TEASERS CODYS';

  @override
  String get followingStatus => 'Abonné';

  @override
  String get followAction => 'Suivre';

  @override
  String get ratingUpper => 'NOTE';

  @override
  String get savedUpper => 'ENREGISTRÉ';

  @override
  String get authorsNoteUpper => 'NOTE DE L\'AUTEUR';

  @override
  String get showLess => 'Voir moins';

  @override
  String get readMore => 'Lire la suite';

  @override
  String charactersCountNoun(int count) {
    return '$count personnages';
  }

  @override
  String get vibeDarkAtmosphere => 'Atmosphère Sombre';

  @override
  String get vibeTimeTravel => 'Voyage dans le Temps';

  @override
  String get vibeEmotionalDepth => 'Profondeur Émotionnelle';

  @override
  String get vibeMysteryIntrigue => 'Mystère & Intrigue';

  @override
  String get vibeFastPaced => 'Rythme Soutenu';

  @override
  String get vibeEpicMagic => 'Magie Épique';

  @override
  String get vibeImmersiveStory => 'Récit Immersif';

  @override
  String get vibeUniqueWorld => 'Monde Unique';

  @override
  String get storyVibesUpper => 'AMBIANCE DU RÉCIT';

  @override
  String get characterThoughtsUpper => 'PENSÉES DU PERSONNAGE';

  @override
  String get tableOfContentsUpper => 'TABLE DES MATIÈRES';

  @override
  String get searchChaptersTooltip => 'Rechercher des chapitres';

  @override
  String get sortNewestFirst => 'Plus récents d\'abord';

  @override
  String get sortOldestFirst => 'Plus anciens d\'abord';

  @override
  String get searchChapterHint => 'Rechercher le nom ou numéro du chapitre...';

  @override
  String get noMatchingChapters => 'Aucun chapitre correspondant trouvé';

  @override
  String get audioUpper => 'AUDIO';

  @override
  String get nextUpper => 'SUIVANT';

  @override
  String readingTimeRemaining(int minutes) {
    return 'Encore $minutes min de lecture';
  }

  @override
  String get bookCompletedMessage => 'Livre terminé ! 🎉';

  @override
  String get readingProgressUpper => 'PROGRESSION DE LECTURE';

  @override
  String reviewsCount(int count) {
    return '$count avis';
  }

  @override
  String get rateAndReview => 'Évaluer et Noter';

  @override
  String get rateAndReviewUpper => 'NOTER';

  @override
  String get rateAndReviewDesc =>
      'Partagez vos impressions sur l\'histoire avec les lecteurs.';

  @override
  String get writeReviewHint => 'Écrivez votre avis ici...';

  @override
  String get reviewSharedSuccess => 'Avis partagé avec succès !';

  @override
  String get submitReviewUpper => 'ENVOYER L\'AVIS';

  @override
  String get reReadUpper => 'RELIRE';

  @override
  String continueFromChapter(int chapter, int pct) {
    return 'CONTINUER CH. $chapter ($pct%)';
  }

  @override
  String get readersAlsoRead => 'Les lecteurs ont aussi aimé';

  @override
  String angelInvestorSuccess(String title) {
    return 'Félicitations ! Vous êtes devenu l\'Ange Investisseur officiel de $title !';
  }

  @override
  String get angelInvestorFailed =>
      'Le parrainage n\'a pas pu être complété. Votre solde est peut-être insuffisant.';

  @override
  String get tierGold => 'Or';

  @override
  String get perkPatronWall =>
      'Nom permanent sur le \'Mur des Patrons\' de la page de l\'histoire';

  @override
  String get perkSecretEpilogue =>
      'Accès exclusif à l\'\'Épilogue Secret / Coulisses\' de l\'auteur';

  @override
  String get perkPatronBadge =>
      'Badge exclusif de Patron brillant dans les commentaires et sur le profil';

  @override
  String becomePatronWithCoins(int coins) {
    return 'Devenez un Patron avec $coins pièces Codex';
  }

  @override
  String get exploreSubtitle =>
      'Découvrez des histoires, des univers et des auteurs';

  @override
  String get popularGenres => 'Genres Populaires';

  @override
  String get genresCountSuffix => 'Genres';

  @override
  String get curatedBadge => 'Sélection';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TENDANCE';

  @override
  String get storyCountUnit => 'œuvres';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Nouveautés';

  @override
  String get popularAuthors => 'Auteurs Populaires';

  @override
  String get anonymousUser => 'Anonyme';

  @override
  String get newBadge => 'NOUVEAU';

  @override
  String get chapterDecisionPoll => 'SONDAGE DE DÉCISION DE FIN DE CHAPITRE';

  @override
  String get pollClosed => 'Terminé';

  @override
  String pollSubtitleDesc(int count) {
    return 'L\'auteur peut façonner le prochain chapitre selon l\'option gagnante • $count votes';
  }

  @override
  String pollVoteCount(int count) {
    return '$count votes';
  }

  @override
  String get endOfChapterPollTitle => 'Sondage de décision de fin de chapitre';

  @override
  String get addEndOfChapterPoll => 'Ajouter un sondage de fin de chapitre';

  @override
  String get endOfChapterPollDesc =>
      'Les lecteurs peuvent voter sur les choix de l\'histoire à la fin du chapitre.';

  @override
  String get updateChapterAndPollDesc =>
      'Mettre à jour les modifications et le sondage.';

  @override
  String get pollBadge => 'Sondage';

  @override
  String get versionHistory => 'Historique des versions';

  @override
  String get versionPreview => 'Aperçu de la version';

  @override
  String get restoreThisVersion => 'Restaurer cette version';

  @override
  String get restoreVersionDialogTitle => 'Restaurer cette version ?';

  @override
  String get restoreVersionDialogDesc =>
      'The editor text will be replaced with this version. It is not published; save when you are ready. The change is kept as a new version so it can be undone.';

  @override
  String get versionSourceInitial => 'Original';

  @override
  String get versionSourceRestore => 'Restauré';

  @override
  String get versionSourceSave => 'Enregistré';

  @override
  String get versionLatest => 'Plus récent';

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
  String get wordsUnit => 'mots';

  @override
  String get vsCurrentText => 'vs. current text';

  @override
  String differingParagraphs(int count) {
    return '$count differing paragraphs';
  }

  @override
  String get whatHappenedPreviously => 'Que s\'est-il passé précédemment ?';

  @override
  String get onDeviceAiSummary => '🤖 Résumé IA sur l\'appareil';

  @override
  String get smartRecapReminder => '📖 Rappel de résumé';

  @override
  String get recapUnderstood => 'Compris, je m\'en souviens';

  @override
  String get summarizingChapter => 'Résumé du chapitre...';

  @override
  String get localAiAnalyzing => 'On-device AI model is analyzing...';

  @override
  String get chapterSummaryAiTitle => 'Résumé du chapitre (Codex AI)';

  @override
  String get chapterSummaryTitle => 'Résumé du chapitre';

  @override
  String get copySummary => 'Copier le résumé';

  @override
  String get summaryCopied => 'Résumé copié dans le presse-papiers !';

  @override
  String get summarizeAction => 'Résumer';

  @override
  String get summaryFailed => 'Could not generate summary.';
}
