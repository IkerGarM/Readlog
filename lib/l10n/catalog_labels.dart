import 'package:flutter/widgets.dart';

import '../core/constants/catalogs.dart';
import '../domain/models/book.dart';
import '../domain/models/goal_and_profile.dart';
import '../data/services/book_search_service.dart';
import '../data/services/google_drive_sync_service.dart';
import '../domain/models/reading_activity.dart';
import 'context_localizations.dart';

/// Resolución de las etiquetas de catálogo (géneros, idiomas, velocidades,
/// maderas y decoraciones) y de los enums de UI al idioma activo.
/// Los valores almacenados no cambian: siguen siendo los canónicos en español.

/// Género canónico (valor almacenado) → etiqueta localizada.
String catalogGenreLabel(BuildContext context, String stored) {
  final l10n = context.l10n;
  return switch (stored) {
    'Ficción' => l10n.genreFiction,
    'No ficción' => l10n.genreNonfiction,
    'Fantasía' => l10n.genreFantasy,
    'Ciencia ficción' => l10n.genreSciFi,
    'Misterio y suspense' => l10n.genreMysterySuspense,
    'Romance' => l10n.genreRomance,
    'Terror' => l10n.genreHorror,
    'Novela histórica' => l10n.genreHistoricalFiction,
    'Clásicos' => l10n.genreClassics,
    'Poesía' => l10n.genrePoetry,
    'Ensayo' => l10n.genreEssay,
    'Biografía y memorias' => l10n.genreBiographyMemoir,
    'Historia' => l10n.genreHistory,
    'Filosofía' => l10n.genrePhilosophy,
    'Psicología' => l10n.genrePsychology,
    'Ciencia y divulgación' => l10n.genreScience,
    'Tecnología' => l10n.genreTechnology,
    'Desarrollo personal' => l10n.genreSelfHelp,
    'Negocios y economía' => l10n.genreBusinessEconomics,
    'Cómic y novela gráfica' => l10n.genreComics,
    'Manga' => l10n.genreManga,
    'Juvenil (YA)' => l10n.genreYoungAdult,
    'Infantil' => l10n.genreChildren,
    'Aventura' => l10n.genreAdventure,
    'Arte y diseño' => l10n.genreArtDesign,
    'Viajes' => l10n.genreTravel,
    'Cocina' => l10n.genreCooking,
    'Religión y espiritualidad' => l10n.genreReligion,
    'Teatro' => l10n.genreDrama,
    'Humor' => l10n.genreHumor,
    _ => stored,
  };
}

/// Etiqueta localizada de un código de idioma (o «Sin especificar»).
String catalogLanguageLabel(BuildContext context, String? code) {
  final l10n = context.l10n;
  if (code == null || code.trim().isEmpty) return l10n.unspecified;
  final normalized = code.trim().toLowerCase();
  final shortCode = normalized.split('-').first.split('_').first;
  return switch (shortCode) {
    'es' => l10n.langEs,
    'en' => l10n.langEn,
    'fr' => l10n.langFr,
    'de' => l10n.langDe,
    'it' => l10n.langIt,
    'pt' => l10n.langPt,
    'ca' => l10n.langCa,
    'gl' => l10n.langGl,
    'eu' => l10n.langEu,
    'ja' => l10n.langJa,
    'ko' => l10n.langKo,
    'zh' => l10n.langZh,
    'ru' => l10n.langRu,
    'pl' => l10n.langPl,
    'nl' => l10n.langNl,
    'lv' => l10n.langLv,
    'la' => l10n.langLa,
    'other' => l10n.langOther,
    _ => ReadlogCatalogs.languages[normalized] ??
        ReadlogCatalogs.languages[shortCode] ??
        code.toUpperCase(),
  };
}

String readingSpeedPresetLabel(BuildContext context, int pagesPerHour) {
  final l10n = context.l10n;
  return switch (pagesPerHour) {
    20 => l10n.speedCalm,
    30 => l10n.speedRelaxed,
    40 => l10n.speedSteady,
    50 => l10n.speedBrisk,
    65 => l10n.speedSwift,
    _ => '$pagesPerHour',
  };
}

String shelfWoodPresetLabel(BuildContext context, String id) {
  final l10n = context.l10n;
  return switch (id) {
    'per_shelf' => l10n.woodPerShelf,
    'walnut' => l10n.woodWalnut,
    'oak' => l10n.woodOak,
    'pine' => l10n.woodPine,
    'cedar' => l10n.woodCedar,
    'ebony' => l10n.woodEbony,
    'birch' => l10n.woodBirch,
    _ => id,
  };
}

/// Categoría de decoraciones (clave del mapa `decorationCategories`).
String decorationCategoryLabel(BuildContext context, String category) {
  final l10n = context.l10n;
  return switch (category) {
    'Plantas' => l10n.decoCatPlants,
    'Comida' => l10n.decoCatFood,
    'Relojes' => l10n.decoCatClocks,
    'Velas' => l10n.decoCatCandles,
    'Vehículos' => l10n.decoCatVehicles,
    'Edificios' => l10n.decoCatBuildings,
    'Decoración' => l10n.decoCatDecoration,
    'Marcos' => l10n.decoCatFrames,
    'Deportes' => l10n.decoCatSports,
    'Fiestas' => l10n.decoCatParties,
    'Otros' => l10n.decoCatOther,
    'Monumentos' => l10n.decoCatLandmarks,
    'Ciencia y exploración' => l10n.decoCatScience,
    'Arte y cultura' => l10n.decoCatArt,
    'Curiosidades' => l10n.decoCatCuriosities,
    'Hogar y naturaleza' => l10n.decoCatHome,
    'Juegos y juguetes' => l10n.decoCatGames,
    _ => category,
  };
}

/// Nombre localizado de un objeto de decoración (por su clave estable).
String decorationItemLabel(BuildContext context, DecorationCatalogItem item) {
  final l10n = context.l10n;
  return switch (item.key) {
    'plant_monstera' => l10n.decoPlantMonstera,
    'plant_cactus' => l10n.decoPlantCactus,
    'plant_bonsai' => l10n.decoPlantBonsai,
    'plant_succulent' => l10n.decoPlantSucculent,
    'food_coffee' => l10n.decoFoodCoffee,
    'food_tea' => l10n.decoFoodTea,
    'food_croissant' => l10n.decoFoodCroissant,
    'food_cookie' => l10n.decoFoodCookie,
    'clock_vintage' => l10n.decoClockVintage,
    'clock_hourglass' => l10n.decoClockHourglass,
    'clock_hourglass_wood' => l10n.decoClockHourglassWood,
    'clock_pocket' => l10n.decoClockPocket,
    'candle_warm' => l10n.decoCandleWarm,
    'candle_lamp' => l10n.decoCandleLamp,
    'candle_lantern' => l10n.decoCandleLantern,
    'vehicle_train' => l10n.decoVehicleTrain,
    'vehicle_rocket' => l10n.decoVehicleRocket,
    'vehicle_steam_train' => l10n.decoVehicleSteamTrain,
    'building_castle' => l10n.decoBuildingCastle,
    'building_library' => l10n.decoBuildingLibrary,
    'decor_globe' => l10n.decoDecorGlobe,
    'decor_glasses' => l10n.decoDecorGlasses,
    'decor_cat' => l10n.decoDecorCat,
    'decor_bookends' => l10n.decoDecorBookends,
    'frame_photo' => l10n.decoFramePhoto,
    'frame_art' => l10n.decoFrameArt,
    'frame_polaroid' => l10n.decoFramePolaroid,
    'sport_chess' => l10n.decoSportChess,
    'sport_compass' => l10n.decoSportCompass,
    'party_star' => l10n.decoPartyStar,
    'party_gift' => l10n.decoPartyGift,
    'other_feather' => l10n.decoOtherFeather,
    'other_music' => l10n.decoOtherMusic,
    'other_vinyl' => l10n.decoOtherVinyl,
    'landmark_eiffel' => l10n.decoLandmarkEiffel,
    'landmark_pisa' => l10n.decoLandmarkPisa,
    'landmark_big_ben' => l10n.decoLandmarkBigBen,
    'landmark_colosseum' => l10n.decoLandmarkColosseum,
    'landmark_pagoda' => l10n.decoLandmarkPagoda,
    'landmark_liberty' => l10n.decoLandmarkLiberty,
    'landmark_pyramid' => l10n.decoLandmarkPyramid,
    'landmark_moai' => l10n.decoLandmarkMoai,
    'landmark_arc' => l10n.decoLandmarkArc,
    'landmark_taj_mahal' => l10n.decoLandmarkTajMahal,
    'science_globe' => l10n.decoScienceGlobe,
    'science_armillary' => l10n.decoScienceArmillary,
    'science_telescope' => l10n.decoScienceTelescope,
    'science_microscope' => l10n.decoScienceMicroscope,
    'science_compass' => l10n.decoScienceCompass,
    'science_barometer' => l10n.decoScienceBarometer,
    'science_orrery' => l10n.decoScienceOrrery,
    'nav_compass_rose' => l10n.decoNavCompassRose,
    'space_astronaut' => l10n.decoSpaceAstronaut,
    'space_saturn' => l10n.decoSpaceSaturn,
    'culture_typewriter' => l10n.decoCultureTypewriter,
    'culture_mask' => l10n.decoCultureMask,
    'culture_clapperboard' => l10n.decoCultureClapperboard,
    'culture_camera' => l10n.decoCultureCamera,
    'culture_guitar' => l10n.decoCultureGuitar,
    'culture_fountain_pen' => l10n.decoCultureFountainPen,
    'culture_music_box' => l10n.decoCultureMusicBox,
    'curio_skull' => l10n.decoCurioSkull,
    'curio_ship_bottle' => l10n.decoCurioShipBottle,
    'curio_sand_bottle' => l10n.decoCurioSandBottle,
    'curio_icosahedron' => l10n.decoCurioIcosahedron,
    'curio_chest' => l10n.decoCurioChest,
    'curio_bell' => l10n.decoCurioBell,
    'curio_fossil' => l10n.decoCurioFossil,
    'curio_layered_jar' => l10n.decoCurioLayeredJar,
    'nature_bonsai' => l10n.decoNatureBonsai,
    'decor_vase' => l10n.decoDecorVase,
    'decor_origami_crane' => l10n.decoDecorOrigamiCrane,
    'decor_lantern' => l10n.decoDecorLantern,
    'decor_rose_dome' => l10n.decoDecorRoseDome,
    'decor_lighthouse' => l10n.decoDecorLighthouse,
    'toy_figure' => l10n.decoToyFigure,
    'game_block' => l10n.decoGameBlock,
    'game_handheld' => l10n.decoGameHandheld,
    'game_cube' => l10n.decoGameCube,
    'game_chess_knight' => l10n.decoGameChessKnight,
    'toy_dinosaur' => l10n.decoToyDinosaur,
    _ => item.label,
  };
}

// ---------------------------------------------------------------------------
// Etiquetas localizadas de los enums de UI (el `.code` sigue siendo el valor
// persistido; `.label` queda como respaldo en español).
// ---------------------------------------------------------------------------

extension GoalMetricLabels on GoalMetric {
  String localizedLabel(BuildContext context) => switch (this) {
    GoalMetric.books => context.l10n.goalMetricBooks,
    GoalMetric.pages => context.l10n.goalMetricPages,
    GoalMetric.minutes => context.l10n.goalMetricMinutes,
  };
}

extension GoalActivityFilterLabels on GoalActivityFilter {
  String localizedLabel(BuildContext context) => switch (this) {
    GoalActivityFilter.both => context.l10n.goalFilterBoth,
    GoalActivityFilter.readingOnly => context.l10n.goalFilterReadingOnly,
    GoalActivityFilter.listeningOnly => context.l10n.goalFilterListeningOnly,
  };
}

extension GoalPeriodTypeLabels on GoalPeriodType {
  String localizedLabel(BuildContext context) => switch (this) {
    GoalPeriodType.daily => context.l10n.goalPeriodDaily,
    GoalPeriodType.weekly => context.l10n.goalPeriodWeekly,
    GoalPeriodType.monthly => context.l10n.goalPeriodMonthly,
    GoalPeriodType.yearly => context.l10n.goalPeriodYearly,
    GoalPeriodType.custom => context.l10n.goalPeriodCustom,
  };
}

extension ShelfViewModeLabels on ShelfViewMode {
  String localizedLabel(BuildContext context) => switch (this) {
    ShelfViewMode.cover => context.l10n.shelfViewCover,
    ShelfViewMode.spine3d => context.l10n.shelfViewSpine3d,
    ShelfViewMode.spineFlat => context.l10n.shelfViewSpineFlat,
    ShelfViewMode.mixed => context.l10n.shelfViewMixed,
  };
}

extension ShelfLayoutModeLabels on ShelfLayoutMode {
  String localizedLabel(BuildContext context) => switch (this) {
    ShelfLayoutMode.shelf => context.l10n.shelfLayoutShelf,
    ShelfLayoutMode.list => context.l10n.shelfLayoutList,
  };
}

extension ShelfSpacingLabels on ShelfSpacing {
  String localizedLabel(BuildContext context) => switch (this) {
    ShelfSpacing.tight => context.l10n.shelfSpacingTight,
    ShelfSpacing.small => context.l10n.shelfSpacingSmall,
    ShelfSpacing.medium => context.l10n.shelfSpacingMedium,
    ShelfSpacing.large => context.l10n.shelfSpacingLarge,
  };
}

extension BookSortOptionLabels on BookSortOption {
  String localizedLabel(BuildContext context) => switch (this) {
    BookSortOption.manual => context.l10n.sortManual,
    BookSortOption.title => context.l10n.sortTitle,
    BookSortOption.authorLast => context.l10n.sortAuthorLast,
    BookSortOption.authorFirst => context.l10n.sortAuthorFirst,
    BookSortOption.dateAdded => context.l10n.sortDateAdded,
    BookSortOption.dateStarted => context.l10n.sortDateStarted,
    BookSortOption.dateFinished => context.l10n.sortDateFinished,
    BookSortOption.lastRead => context.l10n.sortLastRead,
    BookSortOption.rating => context.l10n.sortRating,
    BookSortOption.publishedDate => context.l10n.sortPublishedDate,
    BookSortOption.tags => context.l10n.sortTags,
    BookSortOption.pages => context.l10n.sortPages,
    BookSortOption.genres => context.l10n.sortGenres,
  };
}

extension FilterDateFieldLabels on FilterDateField {
  String localizedLabel(BuildContext context) => switch (this) {
    FilterDateField.none => context.l10n.filterDateNone,
    FilterDateField.added => context.l10n.filterDateAdded,
    FilterDateField.started => context.l10n.filterDateStarted,
    FilterDateField.finished => context.l10n.filterDateFinished,
  };
}

extension BookFormatLabels on BookFormat {
  String localizedLabel(BuildContext context) => switch (this) {
    BookFormat.hardcover => context.l10n.formatHardcover,
    BookFormat.paperback => context.l10n.formatPaperback,
    BookFormat.ebook => context.l10n.formatEbook,
    BookFormat.audiobook => context.l10n.formatAudiobook,
    BookFormat.mixed => context.l10n.formatMixed,
    BookFormat.other => context.l10n.formatOther,
  };
}

extension QuoteNoteKindLabels on QuoteNoteKind {
  String localizedLabel(BuildContext context) => switch (this) {
    QuoteNoteKind.quote => context.l10n.quoteKindQuote,
    QuoteNoteKind.note => context.l10n.quoteKindNote,
  };
}

extension PurchaseKindLabels on PurchaseKind {
  String localizedLabel(BuildContext context) => switch (this) {
    PurchaseKind.purchase => context.l10n.purchaseKindPurchase,
    PurchaseKind.loan => context.l10n.purchaseKindLoan,
    PurchaseKind.gift => context.l10n.purchaseKindGift,
  };
}

extension OnlineSearchSortLabels on OnlineSearchSort {
  String localizedLabel(BuildContext context) => switch (this) {
    OnlineSearchSort.relevance => context.l10n.sortRelevance,
    OnlineSearchSort.newest => context.l10n.sortNewest,
    OnlineSearchSort.oldest => context.l10n.sortOldest,
    OnlineSearchSort.topRated => context.l10n.sortTopRated,
  };
}

extension BookHeightSizeLabels on BookHeightSize {
  // 'S', 'M' y 'L' son iguales en todos los idiomas.
  String localizedLabel(BuildContext context) => label;
}

/// Texto localizado de un hito de estadísticas (por su `id` estable).
String milestoneTitle(BuildContext context, String id) {
  final l10n = context.l10n;
  return switch (id) {
    'books_read' => l10n.milestoneBooksReadTitle,
    'pages_read' => l10n.milestonePagesReadTitle,
    'sessions' => l10n.milestoneSessionsTitle,
    'reading_hours' => l10n.milestoneReadingHoursTitle,
    'listening_hours' => l10n.milestoneListeningHoursTitle,
    'quotes' => l10n.milestoneQuotesTitle,
    'reviews' => l10n.milestoneReviewsTitle,
    'streak' => l10n.milestoneStreakTitle,
    'epic_books' => l10n.milestoneEpicBooksTitle,
    _ => id,
  };
}

String milestoneDescription(BuildContext context, String id) {
  final l10n = context.l10n;
  return switch (id) {
    'books_read' => l10n.milestoneBooksReadDesc,
    'pages_read' => l10n.milestonePagesReadDesc,
    'sessions' => l10n.milestoneSessionsDesc,
    'reading_hours' => l10n.milestoneReadingHoursDesc,
    'listening_hours' => l10n.milestoneListeningHoursDesc,
    'quotes' => l10n.milestoneQuotesDesc,
    'reviews' => l10n.milestoneReviewsDesc,
    'streak' => l10n.milestoneStreakDesc,
    'epic_books' => l10n.milestoneEpicBooksDesc,
    _ => id,
  };
}

String milestoneUnit(BuildContext context, String id) {
  final l10n = context.l10n;
  return switch (id) {
    'books_read' || 'epic_books' => l10n.milestoneBooksReadUnit,
    'pages_read' => l10n.milestonePagesReadUnit,
    'sessions' => l10n.milestoneSessionsUnit,
    'reading_hours' || 'listening_hours' => l10n.milestoneReadingHoursUnit,
    'quotes' => l10n.milestoneQuotesUnit,
    'reviews' => l10n.milestoneReviewsUnit,
    'streak' => l10n.milestoneStreakUnit,
    _ => id,
  };
}

/// Tramos de páginas de la distribución (claves estables del snapshot).
String pageBucketLabel(BuildContext context, String key) {
  final l10n = context.l10n;
  return switch (key) {
    'lt200' => l10n.pagesBucketLt200,
    'b200_399' => l10n.pagesBucket200,
    'b400_599' => l10n.pagesBucket400,
    'gte600' => l10n.pagesBucket600,
    _ => key,
  };
}

extension SyncConnectionStateLabels on SyncConnectionState {
  String localizedLabel(BuildContext context) {
    final l10n = context.l10n;
    return switch (this) {
      SyncConnectionState.disconnected => l10n.syncStateDisconnected,
      SyncConnectionState.connecting => l10n.syncStateConnecting,
      SyncConnectionState.idle => l10n.syncStateIdle,
      SyncConnectionState.syncing => l10n.syncStateSyncing,
      SyncConnectionState.offlinePending => l10n.syncStateOfflinePending,
      SyncConnectionState.error => l10n.syncStateError,
    };
  }
}
