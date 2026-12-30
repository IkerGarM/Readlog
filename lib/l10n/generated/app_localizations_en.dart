// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get addBook => 'Add book';

  @override
  String get library => 'Library';

  @override
  String get statistics => 'Statistics';

  @override
  String get explore => 'Explore';

  @override
  String get profile => 'Profile';

  @override
  String get add => 'Add';

  @override
  String get save => 'Save';

  @override
  String driveSyncTooltip(String state) {
    return 'Drive: $state';
  }

  @override
  String get decoration => 'Decoration';

  @override
  String get shelfDecorationTooltip => 'Add decoration to the shelf';

  @override
  String decorationEditTooltip(String decoration) {
    return '$decoration (tap to edit)';
  }

  @override
  String get searchBooksHint => 'Search by title, author or ISBN...';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get selectAll => 'Select all';

  @override
  String get cancelSelection => 'Cancel selection';

  @override
  String get closeSearch => 'Close search';

  @override
  String get searchInBooks => 'Search your books';

  @override
  String get sortAndFilter => 'Sort and filter';

  @override
  String get moreOptions => 'More options';

  @override
  String get selectBooks => 'Select books';

  @override
  String get shelvesAndDisplay => 'Shelves and display';

  @override
  String get newShelf => 'New shelf';

  @override
  String get series => 'Series';

  @override
  String get quotesAndNotes => 'Quotes and notes';

  @override
  String get purchaseRecords => 'Purchase records';

  @override
  String quotesCount(int count) {
    return 'Quotes and notes ($count)';
  }

  @override
  String purchasesCount(int count) {
    return 'Purchases ($count)';
  }

  @override
  String get moveShelf => 'Move shelf';

  @override
  String get format => 'Format';

  @override
  String get language => 'Language';

  @override
  String get addGenre => 'Add genre';

  @override
  String get addTag => 'Add tag';

  @override
  String get stack => 'Stack';

  @override
  String get delete => 'Delete';

  @override
  String get moveSelectedBooksTo => 'Move selected books to...';

  @override
  String get changeFormat => 'Change format';

  @override
  String get assignLanguage => 'Assign language';

  @override
  String get newGenreOptional => 'New genre (optional)';

  @override
  String get cancel => 'Cancel';

  @override
  String get create => 'Create';

  @override
  String get tagName => 'Tag name';

  @override
  String get apply => 'Apply';

  @override
  String get newShelfName => 'Shelf name';

  @override
  String shelfShareTitle(String shelf, int count) {
    return 'Shelf \"$shelf\" on Readlog ($count books):';
  }

  @override
  String sortShelfTitle(String shelf) {
    return 'Sort \"$shelf\"';
  }

  @override
  String get resetManual => 'Reset to Manual';

  @override
  String get applyOrder => 'Apply order';

  @override
  String customizeShelfTitle(String shelf) {
    return 'Customize \"$shelf\"';
  }

  @override
  String get chooseIcon => 'Choose icon';

  @override
  String get chooseColor => 'Choose color';

  @override
  String get chooseShelfBoardColor => 'Choose shelf board color';

  @override
  String get reset => 'Reset';

  @override
  String get saveCustomization => 'Save customization';

  @override
  String bookNooksTitle(String shelf) {
    return 'Book Nooks · $shelf';
  }

  @override
  String get bookNooksDescription =>
      'Add decorative objects on your shelf board (all unlocked).';

  @override
  String get editDecoration => 'Edit decoration';

  @override
  String get editCorners => 'Edit corners';

  @override
  String get cornerEditTitle => 'Corner edit mode';

  @override
  String get cornerEditHint =>
      'Tap + to add a decoration. Tap one to resize it or long-press to move it.';

  @override
  String get cornerEditDone => 'Done!';

  @override
  String get removeDecoration => 'Remove decoration';

  @override
  String get horizontalPosition => 'Horizontal position on the board';

  @override
  String get size => 'Size';

  @override
  String get remove => 'Remove';

  @override
  String get clearAll => 'Clear all';

  @override
  String get sortBy => 'Sort by';

  @override
  String get byShelf => 'By shelf';

  @override
  String get byFormat => 'By format';

  @override
  String get byAuthors => 'By authors';

  @override
  String get byGenres => 'By genres';

  @override
  String get byDate => 'By date';

  @override
  String get onlyBooksWithoutPageCount => 'Show only books without page counts';

  @override
  String get displayMode => 'Display mode';

  @override
  String get layout => 'Layout';

  @override
  String get bookHeight => 'Book height';

  @override
  String get spacing => 'Spacing';

  @override
  String get progressAndRatingIndicators => 'Progress and rating indicators';

  @override
  String get progressInReadingBooks => 'Progress on Reading books';

  @override
  String get progressInToReadBooks => 'Progress on To Read books';

  @override
  String get ratingInFinishedBooks => 'Rating on Finished books';

  @override
  String get progressInAbandonedBooks => 'Progress on Abandoned books';

  @override
  String get visualElements => 'Visual elements';

  @override
  String get bookCountPerShelf => 'Book count per shelf';

  @override
  String get goalBadges => 'Goal badges';

  @override
  String get favoriteBadges => 'Favorite badges';

  @override
  String get shelfColors => 'Shelf colors';

  @override
  String get shareShelf => 'Share shelf';

  @override
  String get sortBooks => 'Sort books';

  @override
  String get customizeShelf => 'Customize shelf';

  @override
  String emptyShelf(String shelf) {
    return 'No books in \"$shelf\" yet.';
  }

  @override
  String get noMatchingBooks => 'No books match your search or filters.';

  @override
  String pageAbbreviation(int count) {
    return '$count p.';
  }

  @override
  String bookListStatus(String status) {
    return 'Status: $status';
  }

  @override
  String bookListGenre(String genre) {
    return 'Genre: $genre';
  }

  @override
  String get libraryReady => 'Your library is ready';

  @override
  String get libraryEmptyDescription =>
      'Scan an ISBN, search online or add your first book manually to organize your shelves and log readings.';

  @override
  String get addFirstBook => 'Add first book';

  @override
  String shareShelfBookLine(String title, String author) {
    return '• $title — $author';
  }

  @override
  String get shelf => 'Shelf';

  @override
  String get shelfNotFound => 'Shelf not found.';

  @override
  String get filterInShelf => 'Filter in this shelf...';

  @override
  String get stackBooks => 'Stack books';

  @override
  String get exitSelection => 'Exit selection';

  @override
  String noBooksInShelf(String shelf) {
    return 'No books in \"$shelf\".';
  }

  @override
  String get manualSort => 'Manual';

  @override
  String get createSeries => 'Create series';

  @override
  String seriesBooksCount(int count) {
    return '$count books';
  }

  @override
  String get standaloneBooks => 'Standalone';

  @override
  String standaloneBooksCount(int count) {
    return '$count books without a series';
  }

  @override
  String get newSeries => 'New series';

  @override
  String get seriesName => 'Series name';

  @override
  String get quotes => 'Quotes';

  @override
  String get quote => 'Quote';

  @override
  String get note => 'Note';

  @override
  String get notes => 'Notes';

  @override
  String get newQuoteNote => 'New quote/note';

  @override
  String get searchQuotesHint => 'Search quotes, notes or titles...';

  @override
  String get all => 'All';

  @override
  String get noQuotesNotes => 'No quotes or notes logged yet.';

  @override
  String get deletedBook => 'Deleted book';

  @override
  String pageNumber(int page) {
    return 'p. $page';
  }

  @override
  String get newQuoteOrNote => 'New quote or note';

  @override
  String get book => 'Book';

  @override
  String get content => 'Content';

  @override
  String get optionalPage => 'Page (optional)';

  @override
  String get searchPurchaseHint => 'Search by book or store...';

  @override
  String get purchasesTotal => 'Total logged in purchases';

  @override
  String get noPurchaseRecords =>
      'No records yet. You can add purchases, loans or gifts from any book\'s page.';

  @override
  String get readingGoals => 'Reading goals';

  @override
  String get newGoal => 'New goal';

  @override
  String get createFirstGoal => 'Create first goal';

  @override
  String goalTitleFallback(String metric, String period) {
    return '$metric goal ($period)';
  }

  @override
  String goalDateRange(String start, String end, String activity) {
    return '$start – $end · $activity';
  }

  @override
  String goalProgress(int current, int target, String metric, int percent) {
    return '$current of $target $metric ($percent%)';
  }

  @override
  String get editGoal => 'Edit goal';

  @override
  String get whatToCount => 'What to count';

  @override
  String get period => 'Period';

  @override
  String get thisMonth => 'This month';

  @override
  String get next30Days => 'Next 30 days';

  @override
  String get restOfYear => 'Rest of the year';

  @override
  String get targetAndName => 'Amount and name';

  @override
  String get targetAmount => 'Target amount';

  @override
  String estimatedPace(String pace, String metric) {
    return 'Estimated required pace: ~$pace $metric per month';
  }

  @override
  String get optionalName => 'Optional name';

  @override
  String get pinToProfile => 'Pin to profile';

  @override
  String get ringColor => 'Ring color';

  @override
  String get chooseSpecificBooks => 'Choose specific books (optional)';

  @override
  String get personalNote => 'Personal note';

  @override
  String get saveGoal => 'Save goal';

  @override
  String get shareProfile => 'Share profile';

  @override
  String get settings => 'Settings';

  @override
  String get view => 'View';

  @override
  String get createReadingGoal => 'Create your reading goal';

  @override
  String get createGoal => 'Create goal';

  @override
  String completedPercent(int percent) {
    return '$percent% completed';
  }

  @override
  String get detail => 'Detail';

  @override
  String get bookNotFound => 'Book not found.';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get markFavorite => 'Mark as favorite';

  @override
  String get privateBook => 'Private book';

  @override
  String get visibleBook => 'Visible book';

  @override
  String get editBookDetails => 'Edit details';

  @override
  String get startReread => 'Start reread';

  @override
  String get changeCover => 'Change cover';

  @override
  String get customSpine => 'Upload/adjust real spine';

  @override
  String get takeSpinePhoto => 'Take spine photo';

  @override
  String get editSpinePhoto => 'Adjust spine photo';

  @override
  String get rotateSpinePhoto => 'Rotate 90°';

  @override
  String get spineCrop => 'Crop';

  @override
  String get spineBrightness => 'Brightness';

  @override
  String get spineSaturation => 'Saturation';

  @override
  String get imageCouldNotBeEdited =>
      'The selected image could not be processed.';

  @override
  String get spineImagePickFailed =>
      'The spine photo could not be opened or saved.';

  @override
  String get deleteBook => 'Delete book';

  @override
  String readingProgress(int current, int total, int percent) {
    return 'Progress: $current / $total p. ($percent%)';
  }

  @override
  String currentPage(int page) {
    return 'Current page: $page';
  }

  @override
  String get logReading => 'Log reading';

  @override
  String get pause => 'Pause';

  @override
  String get start => 'Start';

  @override
  String get bookInfoTab => 'Details';

  @override
  String get sessionsTab => 'Sessions';

  @override
  String get purchasesLoansTab => 'Purchases / Loans';

  @override
  String get readingSessionTitle => 'Log reading session';

  @override
  String get audiobookSession => 'Listening session (audiobook)';

  @override
  String get durationMinutes => 'Duration (min)';

  @override
  String pageReached(int page) {
    return 'Page reached (before: $page)';
  }

  @override
  String get shortNoteOptional => 'Short note (optional)';

  @override
  String get saveSession => 'Save session';

  @override
  String get addQuoteOrNote => 'Add quote or note';

  @override
  String get text => 'Text';

  @override
  String get purchaseLoanGiftTitle => 'Log purchase / loan / gift';

  @override
  String get purchase => 'Purchase';

  @override
  String get loan => 'Loan';

  @override
  String get gift => 'Gift';

  @override
  String get priceOptional => 'Price (optional)';

  @override
  String get storeOrPerson => 'Store or person';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get description => 'Description';

  @override
  String get genres => 'Genres';

  @override
  String get tags => 'Tags';

  @override
  String get isbn => 'ISBN';

  @override
  String get publisher => 'Publisher';

  @override
  String get publication => 'Publication';

  @override
  String get seriesNameLabel => 'Series';

  @override
  String get readingStart => 'Reading start';

  @override
  String get readingFinish => 'Finish';

  @override
  String get readingHistory => 'Readings and rereads';

  @override
  String readNumber(int number) {
    return 'Reading $number';
  }

  @override
  String readStartedAt(String date) {
    return 'Start: $date';
  }

  @override
  String readFinishedAt(String date) {
    return 'End: $date';
  }

  @override
  String get firstReadingSession => 'Log first session';

  @override
  String readingSessionSummary(int pages, int minutes) {
    return '$pages p. · $minutes min';
  }

  @override
  String get noBookQuotes => 'No quotes or notes for this book.';

  @override
  String pageNumberFull(int page) {
    return 'Page $page';
  }

  @override
  String get registerPurchaseLoan => 'Log purchase / loan';

  @override
  String get noBookPurchases => 'No purchase or loan records.';

  @override
  String get title => 'Title';

  @override
  String get authorsSeparatedByComma => 'Authors (separated by comma)';

  @override
  String get pages => 'Pages';

  @override
  String get scanBarcode => 'Scan barcode';

  @override
  String get isbnCameraOrScanner => 'ISBN reading via camera or USB scanner';

  @override
  String get searchOnline => 'Search online';

  @override
  String get searchTitleAuthorIsbnFilters =>
      'Title, author or ISBN with filters';

  @override
  String get addManually => 'Add manually';

  @override
  String get recommendations => 'Recommendations';

  @override
  String get gutenbergOptionTitle => 'Free books (Gutenberg)';

  @override
  String get gutenbergOptionSubtitle =>
      'Public domain: download the EPUB for free';

  @override
  String get gutenbergSearchTitle => 'Gutenberg';

  @override
  String get gutenbergFreeBadge => 'Public domain';

  @override
  String gutenbergDownloads(int count) {
    return '$count downloads';
  }

  @override
  String get gutenbergDownload => 'Download';

  @override
  String get gutenbergRead => 'Read';

  @override
  String get gutenbergImporting => 'Adding…';

  @override
  String get gutenbergNoResults =>
      'No matching free books.\nTry another title or author.';

  @override
  String get gutenbergSearchError => 'Could not search Gutenberg. Try again.';

  @override
  String get gutenbergImportError => 'Could not add the book. Try again.';

  @override
  String gutenbergAddedToReading(String title) {
    return '\"$title\" added to To Read.';
  }

  @override
  String get done => 'Done';

  @override
  String get ebookNoEpub => 'This book has no EPUB file.';

  @override
  String get ebookLoadError => 'Could not open the ebook. Try again.';

  @override
  String get ebookReaderSettings => 'Reading settings';

  @override
  String get ebookFontSize => 'Font size';

  @override
  String get ebookLineHeight => 'Line height';

  @override
  String get ebookTheme => 'Theme';

  @override
  String get ebookThemeLight => 'Light';

  @override
  String get ebookThemeSepia => 'Sepia';

  @override
  String get ebookThemeDark => 'Dark';

  @override
  String get ebookUseGlobalSettings => 'Use global settings';

  @override
  String get ebookSaveAsDefaults => 'Save as defaults';

  @override
  String get ebookChapters => 'Chapters';

  @override
  String ebookChapterNumber(int number) {
    return 'Chapter $number';
  }

  @override
  String ebookChapterOf(int current, int total) {
    return 'Chapter $current of $total';
  }

  @override
  String get ebookPreviousChapter => 'Previous chapter';

  @override
  String get ebookNextChapter => 'Next chapter';

  @override
  String ebookReadingTime(int minutes) {
    return 'Reading time: $minutes min';
  }

  @override
  String ebookTimeLeft(int minutes) {
    return 'Time left: $minutes min';
  }

  @override
  String ebookProgressPercent(String percent) {
    return 'Progress: $percent%';
  }

  @override
  String get ebookPreviousPage => 'Previous page';

  @override
  String get ebookNextPage => 'Next page';

  @override
  String get ebookActionNote => 'Take note';

  @override
  String get ebookActionHighlight => 'Highlight';

  @override
  String get ebookActionTranslate => 'Translate';

  @override
  String get ebookActionCopy => 'Copy';

  @override
  String get ebookActionSearchBook => 'Search in book';

  @override
  String get ebookActionDictionary => 'Dictionary';

  @override
  String get ebookActionWeb => 'Search the web';

  @override
  String get ebookActionNarrate => 'Narrate text';

  @override
  String get ebookActionReadFrom => 'Read from here';

  @override
  String get ebookActionAskAi => 'Ask AI';

  @override
  String get ebookPopupCustomize => 'Customize pop-up menu';

  @override
  String ebookPopupLimitHint(int max) {
    return 'You can enable up to $max options';
  }

  @override
  String get ebookPopupDragHint => 'Drag to reorder';

  @override
  String get ebookCopied => 'Text copied.';

  @override
  String get ebookComingSoon => 'This feature is coming soon.';

  @override
  String get ebookHighlightFailed =>
      'Could not highlight this selection (it spans several paragraphs).';

  @override
  String get ebookSearchNoResults => 'No results';

  @override
  String get ebookAddEbook => 'Add ebook';

  @override
  String get ebookAddEpubFile => 'Choose EPUB file';

  @override
  String get ebookSearchGutenbergForBook => 'Search free libraries';

  @override
  String get ebookRemoveEbook => 'Remove ebook';

  @override
  String get ebookEpubAttached => 'EPUB added to the book.';

  @override
  String get ebookEpubRemoved => 'EPUB removed from the book.';

  @override
  String get ebookPickEpub => 'Select a .epub file';

  @override
  String get ebookInvalidEpub => 'The file is not a valid EPUB.';

  @override
  String get ebookAddDocument => 'Add EPUB/PDF';

  @override
  String get ebookPickDocument => 'Select a .epub or .pdf file';

  @override
  String get ebookPdfAttached => 'PDF added to the book.';

  @override
  String get ebookPdfRemoved => 'PDF removed from the book.';

  @override
  String get ebookInvalidPdf => 'The file is not a valid PDF.';

  @override
  String get ebookReadPdf => 'Read PDF';

  @override
  String get ebookRemovePdf => 'Remove PDF';

  @override
  String get ebookImportFile => 'Import EPUB/PDF file';

  @override
  String get ebookImportFileSubtitle => 'EPUB or PDF from your device';

  @override
  String get ebookImportFileError => 'Could not import the file. Try again.';

  @override
  String documentAddedToReading(String title) {
    return '\"$title\" added to To Read.';
  }

  @override
  String get pdfNoFile => 'This book has no PDF file.';

  @override
  String get pdfLoadError => 'Could not open the PDF. Try again.';

  @override
  String pdfPageOf(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get ebookQuote => 'Save quote or note';

  @override
  String get ebookQuoteCopyFirst =>
      'Select and copy the chapter text before saving the quote.';

  @override
  String get quoteSaved => 'Quote saved.';

  @override
  String get ebookBookmarkAdd => 'Save bookmark';

  @override
  String get ebookBookmarkRemove => 'Remove bookmark from this chapter';

  @override
  String get ebookBookmarks => 'Bookmarks';

  @override
  String get noBookmarksYet => 'No bookmarks in this book yet.';

  @override
  String addedToBulkQueue(String title) {
    return 'Added to batch: $title';
  }

  @override
  String pageCount(int count) {
    return '$count pages';
  }

  @override
  String get addToLibrary => 'Add to library';

  @override
  String bookAddedToLibrary(String title) {
    return '\"$title\" added to your library.';
  }

  @override
  String booksAdded(int count) {
    return '$count books added.';
  }

  @override
  String get scanIsbn => 'Scan ISBN';

  @override
  String get flash => 'Flash';

  @override
  String get bulkMode => 'Bulk mode';

  @override
  String get isbnExample => 'E.g. 9788497592208';

  @override
  String get retry => 'Retry';

  @override
  String get saveAll => 'Save all';

  @override
  String get scanBarcodeTooltip => 'Scan barcode';

  @override
  String get advancedSearchTooltip => 'Advanced search';

  @override
  String get searchTitleAuthorIsbn => 'Title, author or ISBN...';

  @override
  String sortOrder(String sort) {
    return 'Order: $sort';
  }

  @override
  String addBookNamed(String title) {
    return 'Add \"$title\"';
  }

  @override
  String bookSavedToLibrary(String title) {
    return '\"$title\" saved to your library.';
  }

  @override
  String get clear => 'Clear';

  @override
  String get allFormats => 'All';

  @override
  String get author => 'Author';

  @override
  String get externalAverageRating => 'Average rating (0–5)';

  @override
  String get applyFilters => 'Apply filters';

  @override
  String get advancedSearch => 'Advanced search';

  @override
  String get unspecified => 'Unspecified';

  @override
  String get saveToLibrary => 'Save to library';

  @override
  String get exploreRecommendations => 'Explore & Recommendations';

  @override
  String get refresh => 'Refresh';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get lastYear => 'Last year';

  @override
  String milestonesCount(int unlocked, int total) {
    return 'Milestones $unlocked/$total';
  }

  @override
  String get goalsChip => 'Goals';

  @override
  String goalsChipProgress(int current, int target) {
    return 'Goals $current/$target';
  }

  @override
  String get readingSummaries => 'Reading summaries';

  @override
  String get statisticsFilters => 'Statistics filters';

  @override
  String monthlySummaryTitle(String month, int year) {
    return '$month $year summary';
  }

  @override
  String yearlySummaryTitle(int year) {
    return '$year yearly summary';
  }

  @override
  String get shareCard => 'Share card';

  @override
  String get shareSummaryImage => 'Share image';

  @override
  String get saveSummaryImage => 'Save image';

  @override
  String summaryImageError(String error) {
    return 'Could not generate or share the image: $error';
  }

  @override
  String get includeWishlist => 'Include Wishlist';

  @override
  String get applyStatisticsFilters => 'Apply filters';

  @override
  String get booksInMetrics => 'Books in metrics';

  @override
  String get finished => 'Finished';

  @override
  String get pagesRead => 'Pages read';

  @override
  String get daysRead => 'Days read';

  @override
  String get averagePagesPerDay => 'Average p./day';

  @override
  String get sessionsBestStreak => 'Sessions / Best streak';

  @override
  String levelProgress(int current, int max) {
    return 'Level $current/$max';
  }

  @override
  String get averageLength => 'Average length';

  @override
  String get longestBook => 'Longest book';

  @override
  String get booksByGenre => 'Books by genre';

  @override
  String get booksByAuthor => 'Books by author';

  @override
  String get formatDistribution => 'Format distribution';

  @override
  String get languageDistribution => 'Language distribution';

  @override
  String get pageCountDistribution => 'Page count distribution';

  @override
  String get ratingDistribution => 'Rating distribution';

  @override
  String get averageDaysToFinish => 'Average days to finish';

  @override
  String get fastestFinish => 'Fastest finish';

  @override
  String get mostPagesInDay => 'Most pages in a day';

  @override
  String get shortestBook => 'Shortest book';

  @override
  String get readingSpeed => 'Reading speed';

  @override
  String get averageRating => 'Average rating';

  @override
  String get abandonmentRate => 'Abandonment rate';

  @override
  String get abandonedBooks => 'Abandoned books';

  @override
  String get notEnoughData => 'Not enough data yet.';

  @override
  String get manualBookSubtitle => 'Full details, cover and publishing info';

  @override
  String get recommendationsSubtitle =>
      'Popular and fiction / non-fiction lists';

  @override
  String isbnNotFound(String isbn) {
    return 'Book not found ($isbn)';
  }

  @override
  String get noIsbnMatch =>
      'We couldn\'t find an automatic match for this code. You can retry or search for it manually online.';

  @override
  String scannedBooksCount(int count) {
    return 'Scanned in batch ($count)';
  }

  @override
  String get desktopScannerTitle => 'Desktop mode / USB scanner';

  @override
  String get desktopScannerDescription =>
      'Scan the barcode with a USB scanner or type the ISBN-10 / ISBN-13 and press Enter.';

  @override
  String get isbnCodeDigits => 'ISBN code (10 or 13 digits)';

  @override
  String get flashlight => 'Flash';

  @override
  String get searchLanguage => 'Language';

  @override
  String yearRange(int start, int end) {
    return 'Year $start–$end';
  }

  @override
  String get genre => 'Genre';

  @override
  String get recentSearches => 'Recent searches';

  @override
  String get noOnlineResults =>
      'We couldn\'t find results with those criteria.\nTry another term or add the book manually.';

  @override
  String get searchFilters => 'Search filters';

  @override
  String get byLanguage => 'By language';

  @override
  String get byGenre => 'By genre';

  @override
  String publicationYearRange(int start, int end) {
    return 'Publication year: $start – $end';
  }

  @override
  String get bookType => 'Book type';

  @override
  String get search => 'Search';

  @override
  String get inLibrary => 'IN LIBRARY';

  @override
  String get addCopy => 'Add copy';

  @override
  String get bookDetails => 'Book details';

  @override
  String get coverSelected => 'Cover selected';

  @override
  String get coverFromFile => 'Cover from file';

  @override
  String get coverUrlOptional => 'or cover URL';

  @override
  String get titleRequired => 'Title *';

  @override
  String get enterTitle => 'Enter a title';

  @override
  String get authorsSeparatedByCommaLabel => 'Author(s), separated by comma';

  @override
  String get totalPages => 'Total pages';

  @override
  String get startDate => 'Start date';

  @override
  String startDateValue(String date) {
    return 'Start: $date';
  }

  @override
  String get endDate => 'End date';

  @override
  String endDateValue(String date) {
    return 'End: $date';
  }

  @override
  String get tagsSeparatedByComma => 'Tags (separated by comma)';

  @override
  String get publicationDetails => 'Publishing details';

  @override
  String get publicationDate => 'Publication date';

  @override
  String get exploreOfflineError => 'Could not load recommendations offline.';

  @override
  String get tabActivity => 'Activity';

  @override
  String get tabMilestones => 'Milestones';

  @override
  String get tabBooks => 'Books';

  @override
  String get tabHistory => 'History';

  @override
  String get tabInsights => 'Insights';

  @override
  String monthlyPagesRead(int count) {
    return '$count pages';
  }

  @override
  String monthlySessionsStreak(int sessions, int days) {
    return '$sessions sessions · Current streak: $days days';
  }

  @override
  String booksFinishedCount(int count) {
    return '$count books finished';
  }

  @override
  String pagesBestStreak(int pages, int days) {
    return '$pages pages · Best streak: $days days';
  }

  @override
  String shareSummaryText(String title, String value, String detail) {
    return 'Readlog · $title: $value ($detail)';
  }

  @override
  String get wishlistMetricNote =>
      'Excluded by default to keep real reading metrics.';

  @override
  String get shelvesFilter => 'By shelf';

  @override
  String get formatFilter => 'By format';

  @override
  String yearComparison(int year, int current, int previous) {
    return 'Comparison with $year: $current p. vs $previous p.';
  }

  @override
  String get nextMilestone => 'Next milestone';

  @override
  String milestoneLevel(int current, int max) {
    return 'Level $current/$max';
  }

  @override
  String milestoneCompleted(int current, String unit) {
    return 'Completed ($current $unit)';
  }

  @override
  String daysCount(int count) {
    return '$count days';
  }

  @override
  String pagesCount(int count) {
    return '$count p.';
  }

  @override
  String get recentlyAdded => 'Recently added';

  @override
  String pagesPerHour(String count) {
    return '$count pages/hour';
  }

  @override
  String ratingStars(String rating) {
    return '$rating ★';
  }

  @override
  String abandonedBooksSummary(int abandoned, int started) {
    return '$abandoned of $started';
  }

  @override
  String daysCountFormatted(String count) {
    return '$count days';
  }

  @override
  String profileShareMessage(
    String name,
    String username,
    int books,
    int pages,
    int days,
  ) {
    return 'Reading profile of $name ($username) on Readlog: $books books finished, $pages pages read, $days days read.';
  }

  @override
  String get editProfile => 'Edit profile';

  @override
  String get profileName => 'Name';

  @override
  String get profileUsername => 'Username';

  @override
  String get profileBio => 'Bio';

  @override
  String get changeProfilePhoto => 'Change photo';

  @override
  String get profileCardStats => 'Statistics';

  @override
  String get profileCardGoal => 'Reading goal';

  @override
  String get profileCardCalendar => 'Calendar';

  @override
  String get profileCardShelves => 'Shelves';

  @override
  String get profileCardReadingNow => 'Reading now';

  @override
  String get profileCardLibrarySummary => 'Reading summary';

  @override
  String get profileCardReadingIdentity => 'Quick info';

  @override
  String get profileCardCustomShelf => 'Custom shelf';

  @override
  String get profileCardQuoteOfDay => 'Quote of the day';

  @override
  String get profileCardFavoriteBooks => 'Favorite books';

  @override
  String get librarySummaryTitle => 'Reading summary';

  @override
  String get summaryTotalBooks => 'Total books';

  @override
  String get summaryFinishedBooks => 'Finished';

  @override
  String get summaryTotalPages => 'Pages';

  @override
  String get summaryDaysRead => 'Days read';

  @override
  String get summaryCurrentStreak => 'Current streak';

  @override
  String get summaryBestStreak => 'Best streak';

  @override
  String get readingIdentityTitle => 'Quick info';

  @override
  String get insufficientData => 'Insufficient data';

  @override
  String get bestReadingDay => 'Best reading day';

  @override
  String get averageSessionDuration => 'Average session';

  @override
  String get notApplicable => 'N/A';

  @override
  String pagesPerDay(int pages) {
    return '$pages p./day';
  }

  @override
  String hoursMinutes(int hours, int mins) {
    return '${hours}h ${mins}min';
  }

  @override
  String minutesOnly(int mins) {
    return '${mins}min';
  }

  @override
  String get customShelfTitle => 'Custom shelf';

  @override
  String get quoteOfTheDayTitle => 'Quote of the day';

  @override
  String get favoriteBooksTitle => 'Favorite books';

  @override
  String profilePhotoError(String error) {
    return 'Could not select the photo: $error';
  }

  @override
  String profileSaveError(String error) {
    return 'Could not save the profile: $error';
  }

  @override
  String get summaryStatistics => 'Summary statistics';

  @override
  String get booksReading => 'Books (reading)';

  @override
  String libraryTotalWishlist(int count) {
    return 'Total in library (including Wishlist): $count';
  }

  @override
  String get goalEmptyDescription =>
      'Set books, pages or time for this year or month.';

  @override
  String get shelves => 'Shelves';

  @override
  String get readingNow => 'Reading now';

  @override
  String goalYear(int year) {
    return '$year goal';
  }

  @override
  String goalCurrentProgress(int current, int target, String metric) {
    return '$current / $target $metric';
  }

  @override
  String goalStartsInDays(int days) {
    return 'Starts in $days days';
  }

  @override
  String goalUntilDate(String date) {
    return 'Until $date';
  }

  @override
  String get readingCalendar => 'Reading calendar';

  @override
  String get calendarOptions => 'Calendar options';

  @override
  String get calendarFirstDay => 'First day of the week';

  @override
  String get calendarAdjacentDays => 'Show adjacent month days';

  @override
  String get calendarTimelineLines => 'Show timeline lines';

  @override
  String get calendarTimelineSection => 'Book timeline lines';

  @override
  String get calendarTimelineAlways => 'Always';

  @override
  String get calendarTimelineEmptyBooksOnly => 'Only for books without entries';

  @override
  String get calendarTimelineNever => 'Never';

  @override
  String get calendarPreview => 'Preview';

  @override
  String get monday => 'Monday';

  @override
  String get tuesday => 'Tuesday';

  @override
  String get wednesday => 'Wednesday';

  @override
  String get thursday => 'Thursday';

  @override
  String get friday => 'Friday';

  @override
  String get saturday => 'Saturday';

  @override
  String get sunday => 'Sunday';

  @override
  String calendarSaveError(String error) {
    return 'Could not save the options: $error';
  }

  @override
  String pagesReadForYear(int year) {
    return 'Pages read · $year';
  }

  @override
  String get viewCover => 'View cover';

  @override
  String get view3dSpine => 'View 3D spine';

  @override
  String get themeMidnight => 'Midnight';

  @override
  String get themeObsidian => 'Warm obsidian';

  @override
  String get themeForest => 'Night forest';

  @override
  String get themePlum => 'Deep plum';

  @override
  String get themeParchment => 'Light parchment';

  @override
  String get themePaper => 'Nordic paper';

  @override
  String get themeCustom => 'Custom';

  @override
  String get themeUnknown => 'Theme';

  @override
  String searchIndexError(String error) {
    return 'Could not search the library: $error';
  }

  @override
  String get driveAvailablePlatforms =>
      'Google Drive sync is available on Android, iOS and Windows.';

  @override
  String driveConnectError(String error) {
    return 'Could not connect Google Drive: $error';
  }

  @override
  String get driveUnsupportedPlatform =>
      'Google Drive sync is not configured for this platform.';

  @override
  String get configureGoogleDrive => 'Set up Google Drive';

  @override
  String get desktopOAuthClientId => 'Desktop OAuth Client ID';

  @override
  String get googleClientIdHint => '...apps.googleusercontent.com';

  @override
  String get saveAndConnect => 'Save and connect';

  @override
  String get googleBooks => 'Google Books';

  @override
  String get apiKeyOptional => 'API key (optional)';

  @override
  String get missingLocalImage => 'No local image found to export.';

  @override
  String get saveReadlogExport => 'Save Readlog export';

  @override
  String createBackupError(String error) {
    return 'Could not create the backup: $error';
  }

  @override
  String get cannotAccessSelectedFile => 'Could not access the selected file.';

  @override
  String get cannotReadSelectedFile => 'Could not read the selected file.';

  @override
  String invalidFileError(String error) {
    return 'The file is not valid: $error';
  }

  @override
  String importNamedFile(String name) {
    return 'Import $name';
  }

  @override
  String completeBackupDetails(int books, int sessions, int quotes) {
    return 'The backup contains $books books, $sessions sessions, $quotes quotes/notes and the rest of your data and settings. It will merge by ID without duplicating records.';
  }

  @override
  String importBookCounts(int books, int duplicates) {
    return '$books new books and $duplicates duplicates that will be skipped.';
  }

  @override
  String get import => 'Import';

  @override
  String restoreBackupError(String error) {
    return 'Could not restore the backup: $error';
  }

  @override
  String get completeBackupRestored => 'Readlog complete backup restored.';

  @override
  String importResultSummary(String name, int added, int duplicates) {
    return '$name: $added added, $duplicates duplicates skipped.';
  }

  @override
  String get cannotAccessKoboFile => 'Could not access the Kobo file.';

  @override
  String koboImportSummary(int books, int quotes) {
    return 'Kobo: $books books processed, $quotes quotes and notes imported.';
  }

  @override
  String koboImportError(String error) {
    return 'Could not import the Kobo database: $error';
  }

  @override
  String get configuration => 'Settings';

  @override
  String get synchronization => 'Synchronization';

  @override
  String get driveNotConnected => 'Google Drive is not connected.';

  @override
  String driveAccount(String email) {
    return 'Account: $email';
  }

  @override
  String get sync => 'Sync';

  @override
  String get connect => 'Connect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get exportLibrary => 'Export library';

  @override
  String get exportLibraryDescription =>
      'Choose what to include and save the ZIP.';

  @override
  String get importKoboDatabase => 'Import Kobo database';

  @override
  String get importKoboDescription =>
      'Progress, bookmarks and annotations from KoboReader.sqlite.';

  @override
  String get exportSection => 'Export';

  @override
  String get importSection => 'Import';

  @override
  String get exportContentsNote =>
      'Everything is included by default; social features do not exist in Readlog. If you include Reading, books always go with it.';

  @override
  String get exportGroupBooks => 'Books and images';

  @override
  String get exportGroupReading => 'Reading: sessions, quotes, notes and goals';

  @override
  String get exportGroupLibrary =>
      'Library: shelves, genres, tags, series, purchases and decorations';

  @override
  String get exportGroupAccount => 'Account: profile and settings';

  @override
  String get importFromGoodreads => 'Import from Goodreads';

  @override
  String get importFromStoryGraph => 'Import from StoryGraph';

  @override
  String get importFromBookmory => 'Import from Bookmory';

  @override
  String get importFromReadlog => 'Import Readlog backup';

  @override
  String get importGoodreadsSubtitle => 'CSV or ZIP of your Goodreads library';

  @override
  String get importStoryGraphSubtitle => 'StoryGraph CSV';

  @override
  String get importBookmorySubtitle => 'Bookmory CSV';

  @override
  String get importReadlogSubtitle => 'Complete readlog_export.zip backup';

  @override
  String get importInstructionsGoodreads =>
      'In Goodreads go to Settings → Import/Export and click \"Export Library\". Download the ZIP and choose the file here (the ZIP or the CSV inside works).';

  @override
  String get importInstructionsStoryGraph =>
      'In StoryGraph go to Settings → Import/Export and click \"Export data\" to download your CSV.';

  @override
  String get importInstructionsBookmory =>
      'In Bookmory export your library to CSV from your account\'s export option.';

  @override
  String get importInstructionsReadlog =>
      'In the other Readlog installation: Settings → Import and export → Export library. Choose the readlog_export.zip file.';

  @override
  String get selectFile => 'Select file';

  @override
  String get searchServices => 'Search services';

  @override
  String get catalogKeys => 'Catalog keys';

  @override
  String get googleBooksOptional => 'Google Books (optional).';

  @override
  String get theme => 'Theme';

  @override
  String get searchSettings => 'Search settings...';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get customTheme => 'Custom theme (4 colors)';

  @override
  String get themeBackgroundColor => 'Background';

  @override
  String get themeSurfaceColor => 'Surface';

  @override
  String get themeAccentColor => 'Accent';

  @override
  String get themeTextColor => 'Text';

  @override
  String get hexColor => 'Hex color (RRGGBB or AARRGGBB)';

  @override
  String get invalidHexColor => 'Enter 6 or 8 hexadecimal digits.';

  @override
  String get backgrounds => 'Backgrounds';

  @override
  String get backgroundPattern => 'Background style';

  @override
  String get backgroundNone => 'None';

  @override
  String get backgroundDots => 'Dots';

  @override
  String get backgroundLines => 'Lines';

  @override
  String get backgroundPaper => 'Grid paper';

  @override
  String get settingsSectionLibrary => 'LIBRARY';

  @override
  String get settingsSectionDevices => 'DEVICES';

  @override
  String get settingsSectionHelp => 'HELP AND INFORMATION';

  @override
  String get settingsSectionHelpSubtitle => 'Tips, updates and legal';

  @override
  String get settingsThemeSubtitle => 'Light, dark or custom';

  @override
  String get settingsLanguageSubtitle => 'English';

  @override
  String get settingsProfileDesign => 'Profile design';

  @override
  String get settingsProfileDesignSubtitle => 'Cards and shelves';

  @override
  String get profileDesignChooseCards => 'Choose your cards';

  @override
  String get profileDesignChooseCardsDescription =>
      'Enable the cards you want to see on your profile. This is how they will look.';

  @override
  String get profileDesignShelfStyleTitle => 'Profile shelf view';

  @override
  String get profileDesignShelfStyleDescription =>
      'How your shelves are shown in the Shelves widget.';

  @override
  String get profileShelfStyleStandard => 'Default';

  @override
  String get profileShelfStyleMini => 'Mini shelf';

  @override
  String get profileShelfStyleSpine => 'Spine';

  @override
  String get profileDesignWidgetsTitle => 'Widgets and order';

  @override
  String get profileDesignWidgetsDescription =>
      'Show or hide each widget and drag to change the order.';

  @override
  String get profileDesignWidgetProfileCards => 'Profile cards';

  @override
  String get profileDesignWidgetGoal => 'Yearly goal';

  @override
  String get profileDesignWidgetShelves => 'Shelves';

  @override
  String get profileDesignDragHandle => 'Drag to reorder';

  @override
  String get profileDesignReset => 'Restore defaults';

  @override
  String get profileDesignResetDone => 'Profile defaults restored.';

  @override
  String get profileDesignPreviewEmpty => 'No data to show here yet.';

  @override
  String get settingsCalendarDisplay => 'Calendar display';

  @override
  String get settingsCalendarDisplaySubtitle => 'Timeline lines';

  @override
  String get settingsCoverColors => 'Cover colors';

  @override
  String get settingsCoverColorsSubtitle => 'Color ring';

  @override
  String get coverColorsExtract => 'Extract colors from covers';

  @override
  String get coverColorsExtractHint =>
      'Use the dominant color of each new cover';

  @override
  String get coverColorsAllDone => 'All your books already have colors';

  @override
  String coverColorsGenerate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Generate colors ($count books)',
      one: 'Generate colors (1 book)',
    );
    return '$_temp0';
  }

  @override
  String coverColorsGenerated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Colors generated for $count books',
      one: 'Color generated for 1 book',
      zero: 'Could not read any cover',
    );
    return '$_temp0';
  }

  @override
  String get coverColorsRingTitle => 'Your library in color';

  @override
  String get coverColorsRingHint =>
      'Each slice is a book, by its pages. Tap or swipe the ring to explore';

  @override
  String coverColorsPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get coverColorsOpenBook => 'View book';

  @override
  String get coverColorsToneWarm => 'Your dominant tone is warm';

  @override
  String get coverColorsToneCold => 'Your dominant tone is cool';

  @override
  String get coverColorsToneNeutral => 'Your dominant tone is neutral';

  @override
  String get colorGroupRed => 'Reds';

  @override
  String get colorGroupOrange => 'Oranges';

  @override
  String get colorGroupYellow => 'Yellows';

  @override
  String get colorGroupGreen => 'Greens';

  @override
  String get colorGroupBlue => 'Blues';

  @override
  String get colorGroupPurple => 'Purples';

  @override
  String get colorGroupPink => 'Pinks';

  @override
  String get colorGroupLight => 'Light';

  @override
  String get colorGroupDark => 'Dark';

  @override
  String get colorGroupGray => 'Grays';

  @override
  String coverColorsTonePages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'average of $count pages',
      one: 'average of 1 page',
    );
    return '$_temp0';
  }

  @override
  String get coverColorsEmpty => 'Add books to see the ring';

  @override
  String coverColorsTotal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String get settingsSeriesSubtitle => 'View all series';

  @override
  String get settingsSortLibrary => 'Sort library';

  @override
  String get settingsSortLibrarySubtitle => 'Alphabetical, date, etc.';

  @override
  String get settingsReadingSpeedSubtitle => 'N pages/hour';

  @override
  String get readingSpeedPagesPerHour => 'pages per hour';

  @override
  String get settingsSummaries => 'Summaries';

  @override
  String get settingsSummariesSubtitle => 'Monthly and yearly';

  @override
  String get settingsQuotesAndNotes => 'Quotes and notes';

  @override
  String get settingsQuotesAndNotesSubtitle => 'All your quotes';

  @override
  String get settingsPurchaseRecords => 'Purchase records';

  @override
  String get settingsPurchaseRecordsSubtitle => 'Price and date';

  @override
  String get settingsKoboSync => 'Kobo Sync';

  @override
  String get settingsTips => 'Tips and tours';

  @override
  String get settingsTipsSubtitle => 'Quick guides';

  @override
  String get settingsPreviousUpdates => 'Previous updates';

  @override
  String get settingsPreviousUpdatesSubtitle => 'Change history';

  @override
  String get settingsSuggestions => 'Suggestions';

  @override
  String get settingsSuggestionsSubtitle => 'Send feedback';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsAboutSubtitle => 'Version and license';

  @override
  String get settingsTerms => 'Terms of use';

  @override
  String get settingsTermsSubtitle => 'Terms of service';

  @override
  String get settingsPrivacy => 'Privacy policy';

  @override
  String get settingsPrivacySubtitle => 'Your data and Drive';

  @override
  String get settingsLegacySubtitle =>
      'Full settings (while screens are migrated)';

  @override
  String get settingsAccountSubtitle => 'Edit profile, Drive and delete data';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsSubtitle =>
      'Reminders, battery and monthly summary';

  @override
  String get settingsRemindersEnabled => 'Reading reminders';

  @override
  String get settingsRemindersEnabledSubtitle => 'Get notified to keep reading';

  @override
  String get settingsReminderDays => 'DAYS';

  @override
  String get settingsReminderTime => 'TIME';

  @override
  String get settingsBatteryWarning => 'Battery optimization notice';

  @override
  String get settingsBatteryWarningSubtitle =>
      'Shown when you enable reminders';

  @override
  String get settingsBatteryOptimization => 'Battery optimization';

  @override
  String get settingsBatteryOptimizationSubtitle =>
      'Allow notifications to work in the background';

  @override
  String get settingsMonthlySummary => 'Monthly summary';

  @override
  String get settingsMonthlySummarySubtitle =>
      'On the 1st of each month, if there was activity';

  @override
  String get monthlySummaryNotificationTitle => 'Your month summary';

  @override
  String get monthlySummaryNotificationBody =>
      'See how your reading went last month.';

  @override
  String get notificationsNotAvailable => 'Notifications not available';

  @override
  String get notificationsAndroidOnly =>
      'This feature is only available on Android';

  @override
  String get notificationsPermissionDenied => 'Notification permission denied';

  @override
  String get batterySettingsError => 'Error opening battery settings';

  @override
  String get settingsSaved => 'Settings saved';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsAccountName => 'NAME';

  @override
  String get settingsAccountNameLabel => 'Full name';

  @override
  String get settingsAccountUsername => 'USERNAME';

  @override
  String get settingsAccountUsernameLabel => 'Username';

  @override
  String get settingsAccountBio => 'BIO';

  @override
  String get settingsAccountBioLabel => 'Bio (optional)';

  @override
  String get settingsAccountInfo => 'ACCOUNT INFORMATION';

  @override
  String get settingsAccountEmail => 'Email';

  @override
  String get settingsAccountEmailNotConnected => 'Not connected';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutConfirm => 'Sign out? Your local data will remain intact.';

  @override
  String get signOutDescription =>
      'Disconnect Google Drive (your local data stays)';

  @override
  String get signedOut => 'Signed out';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountExportWarning =>
      'For security, export your data before deleting your account.';

  @override
  String get deleteAccountTypeToConfirm => 'Type \'delete\' to confirm.';

  @override
  String get deleteAccountConfirmWord => 'delete';

  @override
  String get deleteAccountDrive => 'Delete account and Drive data';

  @override
  String get deleteAccountDriveWarning =>
      'Also delete your library copy in Google Drive? If you keep it, Drive will be signed out so it does not restore itself.';

  @override
  String get accountDeleted => 'Account deleted';

  @override
  String get deleteAccountError => 'Error deleting account';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get driveDisconnected => 'Drive disconnected';

  @override
  String get driveDisconnectConfirm =>
      'Disconnect Google Drive? Your local data will remain intact.';

  @override
  String get readingSpeedAdjustment => 'Fine adjustment (10–120 p./h)';

  @override
  String get pastSummaries => 'Previous summaries';

  @override
  String get pastSummariesMonths => 'Months';

  @override
  String get pastSummariesYears => 'Years';

  @override
  String get pastSummariesEmpty =>
      'No previous months or years with activity yet';

  @override
  String pastMonthDetail(String sessions, String books) {
    return '$sessions sessions · $books books finished';
  }

  @override
  String readingSpeedSubtitle(String pages, String minutes) {
    return '$pages pages/h · $minutes min/page';
  }

  @override
  String get manageLibraryData => 'Manage shelves and catalogs';

  @override
  String get libraryCatalogsTitle => 'Shelves and catalogs';

  @override
  String get shelvesTab => 'Shelves';

  @override
  String get genresTab => 'Genres';

  @override
  String get tagsTab => 'Tags';

  @override
  String get newGenreName => 'Genre name';

  @override
  String get newTagName => 'Tag name';

  @override
  String get renameShelfTitle => 'Rename shelf';

  @override
  String get renameGenreTitle => 'Rename genre';

  @override
  String get renameTagTitle => 'Rename tag';

  @override
  String get renameAction => 'Rename';

  @override
  String get shelfHiddenStatus => 'Hidden';

  @override
  String get hideShelf => 'Hide shelf';

  @override
  String get showShelf => 'Show shelf';

  @override
  String deleteShelfConfirmation(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Its # books will be moved to \"To Read\".',
      one: 'Its only book will be moved to \"To Read\".',
      zero: 'It contains no books.',
    );
    return 'Delete \"$name\"? $_temp0';
  }

  @override
  String deleteCatalogConfirmation(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'It will be removed from # books.',
      one: 'It will be removed from one book.',
      zero: 'It is not assigned to any book.',
    );
    return 'Delete \"$name\"? $_temp0';
  }

  @override
  String get personalReview => 'Personal review';

  @override
  String get chaptersTotalOptional => 'Total chapters (optional)';

  @override
  String get chaptersReadOptional => 'Chapters read (optional)';

  @override
  String chaptersTotalCount(int count) {
    return 'Total chapters: $count';
  }

  @override
  String get chaptersRead => 'Chapters read';

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# chapters',
      one: '1 chapter',
      zero: '0 chapters',
    );
    return '$_temp0';
  }

  @override
  String get chapterCountMustBePositive =>
      'Total chapters must be a number greater than zero.';

  @override
  String get chaptersReadMustBeNonNegative =>
      'Chapters read must be zero or more.';

  @override
  String get tidyLibraryTitle => 'Tidy and clean library';

  @override
  String get tidyLibraryIntro =>
      'Review similar authors and genres and unify them. You will see the changes before applying them and can undo them.';

  @override
  String get tidyLibraryEmpty => 'We found no authors or genres to unify.';

  @override
  String get tidyKindAuthor => 'Author';

  @override
  String get tidyKindGenre => 'Genre';

  @override
  String tidyAffectedBooks(int count) {
    return 'Affected books: $count';
  }

  @override
  String tidyApply(int count) {
    return 'Apply changes ($count)';
  }

  @override
  String get tidyConfirmTitle => 'Apply the changes?';

  @override
  String get tidyConfirmBody =>
      'The books in the checked suggestions will be updated. You can undo it from this screen.';

  @override
  String tidyApplied(int count) {
    return 'Books updated: $count';
  }

  @override
  String get tidyUndo => 'Undo';

  @override
  String get tidyUndone => 'Changes undone.';

  @override
  String get tidyLibraryMenu => 'Tidy and clean library';

  @override
  String isbnInvalid(String isbn) {
    return 'The code $isbn is not a valid ISBN. Check the digits.';
  }

  @override
  String get readingReminders => 'Reading reminders';

  @override
  String get readingRemindersDescription =>
      'Get a daily reminder to continue your reading.';

  @override
  String get readingReminderTime => 'Reminder time';

  @override
  String get readingReminderPermissionDenied =>
      'Allow notifications to enable reminders.';

  @override
  String get readingReminderNotificationTitle => 'Time to read';

  @override
  String get readingReminderNotificationBody =>
      'Spend a few minutes on today\'s book.';

  @override
  String get reminderBatteryTitle => 'Battery optimization';

  @override
  String get reminderBatteryMessage =>
      'For reminders to arrive on time, disable battery optimization for Readlog in Android settings.';

  @override
  String get reminderBatteryOpenSettings => 'Open settings';

  @override
  String get reminderBatteryDismiss => 'Not now';

  @override
  String get desktopOAuthClientSecret =>
      'Client secret (leave empty if already saved)';

  @override
  String get bookshelfSettings => 'Bookshelf';

  @override
  String get shelfWoodLabel => 'Shelf wood';

  @override
  String get shelfLightingLabel => 'Shelf lighting';

  @override
  String get shelfLightingNone => 'No light';

  @override
  String get shelfLightingWarm => 'Warm light';

  @override
  String get shelfLightingCool => 'Cool light';

  @override
  String get shelfLightingSpotlight => 'Soft spotlight';

  @override
  String get shelfWallLabel => 'Wall background';

  @override
  String get shelfWallNone => 'Theme';

  @override
  String get shelfWallPlaster => 'Soft plaster';

  @override
  String get shelfWallWoodPanel => 'Wood panel';

  @override
  String get shelfWallBrick => 'Subtle brick';

  @override
  String get shelfWallClassic => 'Classic library';

  @override
  String get shelfPreview => 'Preview';

  @override
  String get settingsSectionAccount => 'Account';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsSectionReading => 'Reading';

  @override
  String get importExport => 'Import and export';

  @override
  String get importExportSubtitle => 'Backup, CSV, ZIP and Kobo';

  @override
  String get settingsKeywordsSync =>
      'drive google cloud backup account sync connect disconnect';

  @override
  String get settingsKeywordsReminders =>
      'reminders notifications alerts alarm time days';

  @override
  String get settingsKeywordsTheme =>
      'theme colors dark light mode custom accent';

  @override
  String get settingsKeywordsBackground =>
      'background pattern dots lines paper';

  @override
  String get settingsKeywordsShelf =>
      'shelf bookcase wood light wall cover spine list height spacing indicators';

  @override
  String get settingsKeywordsImportExport =>
      'export import csv zip kobo goodreads storygraph bookmory backup';

  @override
  String get settingsKeywordsCatalogKeys =>
      'api key keys google books catalog search books';

  @override
  String get settingsKeywordsReadingSpeed =>
      'speed pace pages hour minutes reading';

  @override
  String settingsNoResults(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String settingsVersion(String version) {
    return 'Readlog v$version';
  }

  @override
  String get settingsComingSoon =>
      'Coming soon: this screen is built in its corresponding task.';

  @override
  String get koboSyncImportOnlyTitle => 'Import from Kobo';

  @override
  String get koboSyncImportOnlyDescription =>
      'Continuous bidirectional sync with Kobo is not viable without modifying the device. This screen lets you import reading data from KoboReader.sqlite.';

  @override
  String get koboSyncStepsTitle => 'Steps to import from Kobo';

  @override
  String get koboSyncStep1 => 'Connect your Kobo e-reader to your PC via USB.';

  @override
  String get koboSyncStep2 =>
      'Open the reader on your PC and copy the KoboReader.sqlite file (located in .kobo/KoboReader.sqlite) to a folder on your PC.';

  @override
  String get koboSyncStep3 =>
      'Safely eject the reader and disconnect it from the PC.';

  @override
  String get koboSyncStep4 =>
      'Use the button below to select the file and import your data.';

  @override
  String get appName => 'Readlog';

  @override
  String get appDescription =>
      'Personal library, reading tracking, goals and statistics.';

  @override
  String get licenses => 'Licenses';

  @override
  String get deleteAccountContinue => 'Continue';

  @override
  String get deleteAccountKeepDriveCopy => 'Keep copy';

  @override
  String get deleteAccountDriveError =>
      'Your local data was deleted, but the Drive copy could not be deleted.';

  @override
  String get themeAndColors => 'Theme and colors';

  @override
  String get themesTab => 'Themes';

  @override
  String get backgroundTab => 'Background';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String customThemeName(int n) {
    return 'Custom theme $n';
  }

  @override
  String get createCustomTheme => 'Create custom theme';

  @override
  String get editCustomTheme => 'Edit theme';

  @override
  String get deleteCustomTheme => 'Delete theme';

  @override
  String get deleteCustomThemeConfirm =>
      'Delete this custom theme? If it is in use, it will switch back to the Midnight theme.';

  @override
  String get customThemeLimit => 'Maximum 3 custom themes.';

  @override
  String get backgroundYourPhoto => 'Your photo';

  @override
  String get backgroundPickPhoto => 'Choose photo';

  @override
  String get backgroundChangePhoto => 'Change photo';

  @override
  String backgroundPhotoError(String error) {
    return 'Could not use the photo: $error';
  }

  @override
  String get backgroundImageArcos => 'Arches';

  @override
  String get backgroundImageAurora => 'Aurora';

  @override
  String get backgroundImageBauhaus => 'Bauhaus';

  @override
  String get backgroundImageBibliotecaNogal => 'Walnut library';

  @override
  String get backgroundImageBokeh => 'Bokeh';

  @override
  String get backgroundImageBotanico => 'Botanical';

  @override
  String get backgroundImageConfeti => 'Confetti';

  @override
  String get backgroundImageCosmos => 'Cosmos';

  @override
  String get backgroundImageCuadricula => 'Grid';

  @override
  String get backgroundImageCurvasNivel => 'Contour lines';

  @override
  String get backgroundImageDamero => 'Checkerboard';

  @override
  String get backgroundImageEspectro => 'Spectrum';

  @override
  String get backgroundImageEspiga => 'Wheat ear';

  @override
  String get backgroundImageEstanteriaRoble => 'Oak bookshelf';

  @override
  String get backgroundImageFlujo => 'Flow';

  @override
  String get backgroundImageIsometrico => 'Isometric';

  @override
  String get backgroundImageMarmoleado => 'Marbled';

  @override
  String get backgroundImagePapel => 'Paper (texture)';

  @override
  String get backgroundImageParedLadrillo => 'Brick wall';

  @override
  String get backgroundImageParedYeso => 'Plaster wall';

  @override
  String get backgroundImagePergamino => 'Parchment';

  @override
  String get backgroundImagePuntos => 'Dots (texture)';

  @override
  String get backgroundImageResplandor => 'Glow';

  @override
  String get backgroundImageSemitono => 'Halftone';

  @override
  String get backgroundImageSemitono2 => 'Halftone 2';

  @override
  String get backgroundImageTejido => 'Weave';

  @override
  String get backgroundImageTerrazo => 'Terrazzo';

  @override
  String get settingsHomeWidgets => 'Home screen widgets';

  @override
  String get settingsHomeWidgetsSubtitle => 'Shelf, quote, timer and more';

  @override
  String get widgetAddInstructions =>
      'Long-press an empty spot on the home screen, tap \"Widgets\", find Readlog and drag the one you want. They update when you use the app.';

  @override
  String get widgetShelfName => 'Shelf';

  @override
  String get widgetShelfHelp => 'Covers of your current or recent reads.';

  @override
  String get widgetQuoteHelp =>
      'Your profile quote or, if none, one of your saved quotes each day.';

  @override
  String get widgetTimerName => 'Timer';

  @override
  String get widgetTimerHelp =>
      'Opens your current book with the timer running.';

  @override
  String get widgetProgressName => 'Progress';

  @override
  String get widgetProgressHelp => 'Progress of the book you are reading.';

  @override
  String get widgetGoalName => 'Reading goal';

  @override
  String get widgetGoalHelp =>
      'Your active goal, prioritizing the one pinned to your profile.';

  @override
  String get widgetStreakName => 'Streak';

  @override
  String get widgetStreakHelp => 'Consecutive days reading.';

  @override
  String get widgetCalendarName => 'Calendar';

  @override
  String get widgetCalendarHelp => 'Days of the month with recorded reading.';

  @override
  String get widgetReading => 'Reading';

  @override
  String get widgetShelfRecent => 'Recent';

  @override
  String get widgetNoBooks => 'No books yet';

  @override
  String get widgetNoQuotes => 'Save a quote to see it here';

  @override
  String get widgetNoCurrentBook => 'You are not reading any book';

  @override
  String get widgetOpenLibrary => 'Open library';

  @override
  String get widgetNoGoal => 'No active goals';

  @override
  String get widgetWeekdays => 'M T W T F S S';

  @override
  String get widgetMonths =>
      'January February March April May June July August September October November December';

  @override
  String widgetProgressValue(int percent, int current, int total) {
    return '$percent% · page $current of $total';
  }

  @override
  String widgetGoalBooks(int done, int target) {
    return '$done of $target books';
  }

  @override
  String widgetGoalPages(int done, int target) {
    return '$done of $target pages';
  }

  @override
  String widgetGoalMinutes(int done, int target) {
    return '$done of $target minutes';
  }

  @override
  String widgetStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String catalogBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
      zero: '0 books',
    );
    return '$_temp0';
  }

  @override
  String get shelfSortTooltip => 'Sort shelves';

  @override
  String get shelfSortManual => 'Manual order';

  @override
  String get shelfSortAlphaAsc => 'Alphabetical (A–Z)';

  @override
  String get shelfSortAlphaDesc => 'Alphabetical (Z–A)';

  @override
  String get shelfSortBookCount => 'By book count';

  @override
  String get shelfIconLabel => 'Icon';

  @override
  String get shelfColorLabel => 'Color';

  @override
  String get editShelfTitle => 'Edit shelf';

  @override
  String get newShelfTitle => 'New shelf';

  @override
  String get editAction => 'Edit';

  @override
  String catalogSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
    );
    return '$_temp0';
  }

  @override
  String get catalogSelectAll => 'Select all';

  @override
  String catalogDeleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Delete the $count selected items? They will be removed from the books that use them.',
      one: 'Delete the selected item? It will be removed from the books that use it.',
    );
    return '$_temp0';
  }

  @override
  String get emptyTagsTitle => 'You have no tags yet';

  @override
  String get emptyTagsSubtitle =>
      'Create tags to organize your books by topic, mood or collection.';

  @override
  String get addTagButton => 'Add tag';

  @override
  String get emptyGenresTitle => 'You have no genres yet';

  @override
  String get addGenreButton => 'Add genre';

  @override
  String get openDedicatedCatalogs => 'Open detailed view';

  @override
  String get shelfSystemBadge => 'System';

  @override
  String get shelfOnlyWithBooks => 'Only with books';

  @override
  String shelfReadingProgress(int percent) {
    return 'Average progress: $percent%';
  }

  @override
  String get catalogDuplicateTitle => 'Possible duplicate';

  @override
  String catalogDuplicateBody(String existing, String candidate) {
    return '\"$existing\" already exists, which is similar to \"$candidate\" (difference in accents or capitalization). Do you want to add it anyway?';
  }

  @override
  String get catalogAddAnyway => 'Add anyway';

  @override
  String get freeLibrariesTitle => 'Free libraries';

  @override
  String get freeLibrariesOptionTitle => 'Free book libraries';

  @override
  String get freeLibrariesOptionSubtitle =>
      'Gutenberg, Open Library, Internet Archive and more';

  @override
  String get bookSources => 'Book sources';

  @override
  String get bookSourcesSubtitle => 'Libraries and sites to search for EPUBs';

  @override
  String get settingsKeywordsBookSources =>
      'sources libraries gutenberg openlibrary archive internet epub download free';

  @override
  String get addBookSource => 'Add source';

  @override
  String get sourceNameLabel => 'Name';

  @override
  String get sourceDomainLabel => 'Domain';

  @override
  String get sourceFieldsRequired => 'Enter the source name and domain.';

  @override
  String get sourceDomainInvalid =>
      'Invalid domain. Use something like manybooks.net.';

  @override
  String get sourceKindApi => 'API';

  @override
  String get sourceKindSite => 'Web search';

  @override
  String get googleCseTitle => 'Google Custom Search';

  @override
  String get googleCseConfigured => 'Configured: results are shown in the app';

  @override
  String get googleCseNotConfigured =>
      'Not configured: web search opens Google in the browser';

  @override
  String get googleCseExplanation =>
      'Optional. Shows results from sources without API (site:domain) inside Readlog. Create an engine at programmablesearchengine.google.com and copy the API key and CX.';

  @override
  String get googleCseApiKey => 'Google API key';

  @override
  String get googleCseCx => 'Search engine CX';

  @override
  String siteSearchNeedsGoogle(String query, String domain) {
    return 'This source has no API. To search \"$query\" Google will open with site:$domain.';
  }

  @override
  String get openInBrowser => 'Open in browser';

  @override
  String get sourceSearchError => 'Could not search. Try again.';

  @override
  String get sourceNoResults => 'No results in this source.';

  @override
  String sourceAddedToReading(String title) {
    return '\"$title\" added to To Read.';
  }

  @override
  String get sourceImportError => 'Could not add the book. Try again.';

  @override
  String get download => 'Download';

  @override
  String get read => 'Read';

  @override
  String get importing => 'Adding…';

  @override
  String get freeBadge => 'Free';

  @override
  String get noBookSourcesEnabled =>
      'No active sources. Enable them in Settings → Book sources.';

  @override
  String get genreFiction => 'Fiction';

  @override
  String get genreNonfiction => 'Nonfiction';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreSciFi => 'Science fiction';

  @override
  String get genreMysterySuspense => 'Mystery & suspense';

  @override
  String get genreRomance => 'Romance';

  @override
  String get genreHorror => 'Horror';

  @override
  String get genreHistoricalFiction => 'Historical fiction';

  @override
  String get genreClassics => 'Classics';

  @override
  String get genrePoetry => 'Poetry';

  @override
  String get genreEssay => 'Essay';

  @override
  String get genreBiographyMemoir => 'Biography & memoir';

  @override
  String get genreHistory => 'History';

  @override
  String get genrePhilosophy => 'Philosophy';

  @override
  String get genrePsychology => 'Psychology';

  @override
  String get genreScience => 'Science';

  @override
  String get genreTechnology => 'Technology';

  @override
  String get genreSelfHelp => 'Self-help';

  @override
  String get genreBusinessEconomics => 'Business & economics';

  @override
  String get genreComics => 'Comics & graphic novels';

  @override
  String get genreManga => 'Manga';

  @override
  String get genreYoungAdult => 'Young adult (YA)';

  @override
  String get genreChildren => 'Children';

  @override
  String get genreAdventure => 'Adventure';

  @override
  String get genreArtDesign => 'Art & design';

  @override
  String get genreTravel => 'Travel';

  @override
  String get genreCooking => 'Cooking';

  @override
  String get genreReligion => 'Religion & spirituality';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreHumor => 'Humor';

  @override
  String get langEs => 'Spanish';

  @override
  String get langEn => 'English';

  @override
  String get langFr => 'French';

  @override
  String get langDe => 'German';

  @override
  String get langIt => 'Italian';

  @override
  String get langPt => 'Portuguese';

  @override
  String get langCa => 'Catalan';

  @override
  String get langGl => 'Galician';

  @override
  String get langEu => 'Basque';

  @override
  String get langJa => 'Japanese';

  @override
  String get langKo => 'Korean';

  @override
  String get langZh => 'Chinese';

  @override
  String get langRu => 'Russian';

  @override
  String get langPl => 'Polish';

  @override
  String get langNl => 'Dutch';

  @override
  String get langLv => 'Latvian';

  @override
  String get langLa => 'Latin';

  @override
  String get langOther => 'Other';

  @override
  String get speedCalm => 'Calm';

  @override
  String get speedRelaxed => 'Relaxed';

  @override
  String get speedSteady => 'Steady';

  @override
  String get speedBrisk => 'Brisk';

  @override
  String get speedSwift => 'Swift';

  @override
  String get woodPerShelf => 'Per shelf';

  @override
  String get woodWalnut => 'Dark walnut';

  @override
  String get woodOak => 'Warm oak';

  @override
  String get woodPine => 'Natural pine';

  @override
  String get woodCedar => 'Cedar';

  @override
  String get woodEbony => 'Ebony';

  @override
  String get woodBirch => 'Light birch';

  @override
  String get unknownAuthor => 'Unknown author';

  @override
  String get goalMetricBooks => 'Books';

  @override
  String get goalMetricPages => 'Pages';

  @override
  String get goalMetricMinutes => 'Time (minutes)';

  @override
  String get goalFilterBoth => 'Reading and listening';

  @override
  String get goalFilterReadingOnly => 'Reading only';

  @override
  String get goalFilterListeningOnly => 'Listening only';

  @override
  String get goalPeriodDaily => 'Every day';

  @override
  String get goalPeriodWeekly => 'Every week';

  @override
  String get goalPeriodMonthly => 'Every month';

  @override
  String get goalPeriodYearly => 'This year';

  @override
  String get goalPeriodCustom => 'Custom';

  @override
  String get shelfViewCover => 'Cover';

  @override
  String get shelfViewSpine3d => '3D spine';

  @override
  String get shelfViewSpineFlat => 'Flat spine';

  @override
  String get shelfViewMixed => 'Mix covers and spines';

  @override
  String get shelfLayoutShelf => 'Shelf';

  @override
  String get shelfLayoutList => 'List';

  @override
  String get shelfSpacingTight => 'Tight';

  @override
  String get shelfSpacingSmall => 'Small';

  @override
  String get shelfSpacingMedium => 'Medium';

  @override
  String get shelfSpacingLarge => 'Large';

  @override
  String get sortManual => 'Manual';

  @override
  String get sortTitle => 'Title';

  @override
  String get sortAuthorLast => 'Author';

  @override
  String get sortAuthorFirst => 'Author (first name)';

  @override
  String get sortDateAdded => 'Date added';

  @override
  String get sortDateStarted => 'Start date';

  @override
  String get sortDateFinished => 'Finish date';

  @override
  String get sortLastRead => 'Last read date';

  @override
  String get sortRating => 'Rating';

  @override
  String get sortPublishedDate => 'Publication date';

  @override
  String get sortTags => 'Tags';

  @override
  String get sortPages => 'Pages';

  @override
  String get sortGenres => 'Genres';

  @override
  String get filterDateNone => 'None';

  @override
  String get filterDateAdded => 'Book added';

  @override
  String get filterDateStarted => 'Started';

  @override
  String get filterDateFinished => 'Finished';

  @override
  String get formatHardcover => 'Hardcover';

  @override
  String get formatPaperback => 'Paperback';

  @override
  String get formatEbook => 'Ebook';

  @override
  String get formatAudiobook => 'Audiobook';

  @override
  String get formatMixed => 'Mixed';

  @override
  String get formatOther => 'Other';

  @override
  String get quoteKindQuote => 'Quote';

  @override
  String get quoteKindNote => 'Note';

  @override
  String get purchaseKindPurchase => 'Purchase';

  @override
  String get purchaseKindLoan => 'Loan';

  @override
  String get purchaseKindGift => 'Gift';

  @override
  String get decoCatPlants => 'Plants';

  @override
  String get decoCatFood => 'Food';

  @override
  String get decoCatClocks => 'Clocks';

  @override
  String get decoCatCandles => 'Candles';

  @override
  String get decoCatVehicles => 'Vehicles';

  @override
  String get decoCatBuildings => 'Buildings';

  @override
  String get decoCatDecoration => 'Decoration';

  @override
  String get decoCatFrames => 'Frames';

  @override
  String get decoCatSports => 'Sports';

  @override
  String get decoCatParties => 'Parties';

  @override
  String get decoCatOther => 'Other';

  @override
  String get decoCatLandmarks => 'Landmarks';

  @override
  String get decoCatScience => 'Science & exploration';

  @override
  String get decoCatArt => 'Art & culture';

  @override
  String get decoCatCuriosities => 'Curiosities';

  @override
  String get decoCatHome => 'Home & nature';

  @override
  String get decoCatGames => 'Games & toys';

  @override
  String get decoPlantMonstera => 'Monstera';

  @override
  String get decoPlantCactus => 'Cactus';

  @override
  String get decoPlantBonsai => 'Bonsai';

  @override
  String get decoPlantSucculent => 'Succulent';

  @override
  String get decoFoodCoffee => 'Coffee mug';

  @override
  String get decoFoodTea => 'Teapot';

  @override
  String get decoFoodCroissant => 'Croissant';

  @override
  String get decoFoodCookie => 'Cookies';

  @override
  String get decoClockVintage => 'Vintage clock';

  @override
  String get decoClockHourglass => 'Hourglass';

  @override
  String get decoClockHourglassWood => 'Wooden hourglass';

  @override
  String get decoClockPocket => 'Pocket watch';

  @override
  String get decoCandleWarm => 'Scented candle';

  @override
  String get decoCandleLamp => 'Table lamp';

  @override
  String get decoCandleLantern => 'Lantern';

  @override
  String get decoVehicleTrain => 'Model train';

  @override
  String get decoVehicleRocket => 'Rocket';

  @override
  String get decoVehicleSteamTrain => 'Steam locomotive';

  @override
  String get decoBuildingCastle => 'Tower / Castle';

  @override
  String get decoBuildingLibrary => 'Classical temple';

  @override
  String get decoDecorGlobe => 'Globe';

  @override
  String get decoDecorGlasses => 'Reading glasses';

  @override
  String get decoDecorCat => 'Reading cat';

  @override
  String get decoDecorBookends => 'Bookends';

  @override
  String get decoFramePhoto => 'Classical frame';

  @override
  String get decoFrameArt => 'Picture frame';

  @override
  String get decoFramePolaroid => 'Polaroid';

  @override
  String get decoSportChess => 'Chess / Trophy';

  @override
  String get decoSportCompass => 'Compass';

  @override
  String get decoPartyStar => 'Festive star';

  @override
  String get decoPartyGift => 'Gift';

  @override
  String get decoOtherFeather => 'Quill';

  @override
  String get decoOtherMusic => 'Gramophone / Music';

  @override
  String get decoOtherVinyl => 'Vinyl record';

  @override
  String get decoLandmarkEiffel => 'Eiffel Tower';

  @override
  String get decoLandmarkPisa => 'Tower of Pisa';

  @override
  String get decoLandmarkBigBen => 'Big Ben';

  @override
  String get decoLandmarkColosseum => 'Colosseum';

  @override
  String get decoLandmarkPagoda => 'Pagoda';

  @override
  String get decoLandmarkLiberty => 'Statue of Liberty';

  @override
  String get decoLandmarkPyramid => 'Pyramid';

  @override
  String get decoLandmarkMoai => 'Moai';

  @override
  String get decoLandmarkArc => 'Arc de Triomphe';

  @override
  String get decoLandmarkTajMahal => 'Taj Mahal';

  @override
  String get decoScienceGlobe => 'Antique globe';

  @override
  String get decoScienceArmillary => 'Armillary sphere';

  @override
  String get decoScienceTelescope => 'Telescope';

  @override
  String get decoScienceMicroscope => 'Microscope';

  @override
  String get decoScienceCompass => 'Pocket compass';

  @override
  String get decoScienceBarometer => 'Barometer';

  @override
  String get decoScienceOrrery => 'Orrery';

  @override
  String get decoNavCompassRose => 'Compass rose';

  @override
  String get decoSpaceAstronaut => 'Astronaut';

  @override
  String get decoSpaceSaturn => 'Saturn';

  @override
  String get decoCultureTypewriter => 'Typewriter';

  @override
  String get decoCultureMask => 'Venetian mask';

  @override
  String get decoCultureClapperboard => 'Clapperboard';

  @override
  String get decoCultureCamera => 'Antique camera';

  @override
  String get decoCultureGuitar => 'Guitar';

  @override
  String get decoCultureFountainPen => 'Fountain pen and ink';

  @override
  String get decoCultureMusicBox => 'Music box';

  @override
  String get decoCurioSkull => 'Skull';

  @override
  String get decoCurioShipBottle => 'Ship in a bottle';

  @override
  String get decoCurioSandBottle => 'Sand bottle';

  @override
  String get decoCurioIcosahedron => 'Icosahedron';

  @override
  String get decoCurioChest => 'Treasure chest';

  @override
  String get decoCurioBell => 'Brass bell';

  @override
  String get decoCurioFossil => 'Ammonite fossil';

  @override
  String get decoCurioLayeredJar => 'Layered jar';

  @override
  String get decoNatureBonsai => 'Bonsai';

  @override
  String get decoDecorVase => 'Vase';

  @override
  String get decoDecorOrigamiCrane => 'Origami crane';

  @override
  String get decoDecorLantern => 'Country lantern';

  @override
  String get decoDecorRoseDome => 'Rose under a dome';

  @override
  String get decoDecorLighthouse => 'Lighthouse';

  @override
  String get decoToyFigure => 'Collectible figure';

  @override
  String get decoGameBlock => 'Turf block';

  @override
  String get decoGameHandheld => 'Handheld console';

  @override
  String get decoGameCube => 'Color cube';

  @override
  String get decoGameChessKnight => 'Chess knight';

  @override
  String get decoToyDinosaur => 'Dinosaur';

  @override
  String get sortRelevance => 'Relevance';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortOldest => 'Oldest';

  @override
  String get sortTopRated => 'Top rated';

  @override
  String get pagesBucketLt200 => '< 200 p.';

  @override
  String get pagesBucket200 => '200–399 p.';

  @override
  String get pagesBucket400 => '400–599 p.';

  @override
  String get pagesBucket600 => '600+ p.';

  @override
  String get syncStateDisconnected => 'Disconnected';

  @override
  String get syncStateConnecting => 'Connecting...';

  @override
  String get syncStateIdle => 'Synced';

  @override
  String get syncStateSyncing => 'Syncing...';

  @override
  String get syncStateOfflinePending => 'Pending offline';

  @override
  String get syncStateError => 'Sync error';

  @override
  String get milestoneBooksReadTitle => 'Books read';

  @override
  String get milestoneBooksReadDesc =>
      'Finish books from your library to level up.';

  @override
  String get milestoneBooksReadUnit => 'books';

  @override
  String get milestonePagesReadTitle => 'Pages read';

  @override
  String get milestonePagesReadDesc =>
      'Accumulate pages in sessions and finished reads.';

  @override
  String get milestonePagesReadUnit => 'pages';

  @override
  String get milestoneSessionsTitle => 'Reading sessions';

  @override
  String get milestoneSessionsDesc => 'Log timed or manual sessions.';

  @override
  String get milestoneSessionsUnit => 'sessions';

  @override
  String get milestoneReadingHoursTitle => 'Reading hours';

  @override
  String get milestoneReadingHoursDesc => 'Total time spent reading.';

  @override
  String get milestoneReadingHoursUnit => 'hours';

  @override
  String get milestoneListeningHoursTitle => 'Listening hours';

  @override
  String get milestoneListeningHoursDesc =>
      'Total time listening to audiobooks.';

  @override
  String get milestoneListeningHoursUnit => 'hours';

  @override
  String get milestoneQuotesTitle => 'Saved quotes';

  @override
  String get milestoneQuotesDesc => 'Keep memorable phrases and passages.';

  @override
  String get milestoneQuotesUnit => 'quotes';

  @override
  String get milestoneReviewsTitle => 'Reviews and ratings';

  @override
  String get milestoneReviewsDesc => 'Rate and review the books you finish.';

  @override
  String get milestoneReviewsUnit => 'reviews';

  @override
  String get milestoneStreakTitle => 'Reading streak';

  @override
  String get milestoneStreakDesc => 'Consecutive days with reading activity.';

  @override
  String get milestoneStreakUnit => 'days';

  @override
  String get milestoneEpicBooksTitle => 'Epic books';

  @override
  String get milestoneEpicBooksDesc => 'Finish books of 500 pages or more.';

  @override
  String get milestoneEpicBooksUnit => 'books';

  @override
  String get helpGoTo => 'Go to';

  @override
  String get helpLoadError => 'Could not load this document.';

  @override
  String get tipsIntro => 'Quick guides to get the most out of Readlog.';

  @override
  String get tipShelfTitle => 'Organize your shelf';

  @override
  String get tipShelfBody =>
      'Customize wood, lighting, wall backdrop, and add decorations on the shelves with edit mode.';

  @override
  String get tipEbooksTitle => 'Read EPUB and PDF in the app';

  @override
  String get tipEbooksBody =>
      'Attach local files or search free books from Gutenberg, Open Library, and Internet Archive.';

  @override
  String get tipSyncTitle => 'Sync with Google Drive';

  @override
  String get tipSyncBody =>
      'Connect your Google account to keep your library in sync across Android and Windows with no custom server.';

  @override
  String get tipBackupTitle => 'Back up your data';

  @override
  String get tipBackupBody =>
      'Export a full ZIP backup or import your reads from Goodreads, StoryGraph, Bookmory, or Kobo.';

  @override
  String get tipRemindersTitle => 'Set reading reminders';

  @override
  String get tipRemindersBody =>
      'Choose the days and time to receive weekly reminders and your monthly summary.';

  @override
  String get suggestionsIntro =>
      'Have an idea or found a bug? Open an issue in the Readlog repository on GitHub.';

  @override
  String get suggestionsOpenButton => 'Open issues on GitHub';

  @override
  String get suggestionsOpenError => 'Could not open the link in the browser.';
}
