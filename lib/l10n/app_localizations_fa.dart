// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String playbackRetryWaiting(int attempt, int total, int seconds) {
    return 'اتصال نیست. تلاش $attempt/$total تا $seconds ثانیه دیگر';
  }

  @override
  String playbackRetryRunning(int attempt, int total) {
    return 'در حال اتصال مجدد… تلاش $attempt/$total';
  }

  @override
  String playbackRetryThrottled(int attempt, int total, int seconds) {
    return 'Spotify درخواست‌ها را محدود کرده است. تلاش $attempt/$total در $seconds ثانیه';
  }

  @override
  String get appTitle => 'نوا بتا';

  @override
  String get shellBack => 'بازگشت';

  @override
  String get shellForward => 'جلو';

  @override
  String get shellHome => 'خانه';

  @override
  String get shellSearchShortcut => 'Ctrl K';

  @override
  String get shellAccountMenu => 'حساب کاربری';

  @override
  String get shellCollapseLibrary => 'جمع‌کردن کتابخانهٔ شما';

  @override
  String get shellExpandLibrary => 'گسترش کتابخانه شما';

  @override
  String get shellPlaybackStatus => 'وضعیت پخش';

  @override
  String get shellHidePanel => 'پنهان‌کردن';

  @override
  String get shellAboutArtist => 'دربارهٔ هنرمند';

  @override
  String shellMonthlyFollowers(String count) {
    return '$count دنبال‌کننده';
  }

  @override
  String get shellSignInTitle => 'برای دیدن کتابخانه‌تان وارد شوید';

  @override
  String get shellSignInMessage =>
      'پلی‌لیست‌ها، آلبوم‌ها و هنرمندان ذخیره‌شده اینجا نمایش داده می‌شوند.';

  @override
  String get shellSignIn => 'ورود';

  @override
  String get windowMinimize => 'کوچک‌کردن';

  @override
  String get windowMaximize => 'بزرگ‌نمایی';

  @override
  String get windowRestore => 'بازگردانی';

  @override
  String get windowClose => 'بستن';

  @override
  String get menuPlayback => 'پخش';

  @override
  String get menuNavigate => 'پیمایش';

  @override
  String get menuEdit => 'ویرایش';

  @override
  String get menuUndo => 'واگرد';

  @override
  String get menuRedo => 'انجام دوباره';

  @override
  String get menuCut => 'برش';

  @override
  String get menuCopy => 'کپی';

  @override
  String get menuPaste => 'چسباندن';

  @override
  String get menuSelectAll => 'انتخاب همه';

  @override
  String get menuWindow => 'پنجره';

  @override
  String get menuSettings => 'تنظیمات…';

  @override
  String get commonCancel => 'لغو';

  @override
  String get commonCreate => 'ایجاد';

  @override
  String get commonDone => 'انجام شد';

  @override
  String get commonClose => 'بستن';

  @override
  String get commonClear => 'پاک کردن';

  @override
  String get commonRemove => 'حذف';

  @override
  String get commonRetry => 'تلاش دوباره';

  @override
  String get commonLoadMore => 'بارگذاری بیشتر';

  @override
  String get commonMoreOptions => 'گزینه‌های بیشتر';

  @override
  String get commonShowAll => 'نمایش همه';

  @override
  String get commonSeeMore => 'مشاهدهٔ بیشتر';

  @override
  String get commonShowLess => 'نمایش کمتر';

  @override
  String get commonSettings => 'تنظیمات';

  @override
  String get commonShare => 'اشتراک‌گذاری';

  @override
  String subtitleJoin(String first, String second) {
    return '$first • $second';
  }

  @override
  String get navHome => 'خانه';

  @override
  String get navSearch => 'جستجو';

  @override
  String get navLibrary => 'کتابخانه شما';

  @override
  String get typeTrack => 'آهنگ';

  @override
  String get typeArtist => 'هنرمند';

  @override
  String get typePlaylist => 'پلی‌لیست';

  @override
  String get typePodcast => 'پادکست';

  @override
  String podcastEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قسمت',
      one: '1 قسمت',
    );
    return '$_temp0';
  }

  @override
  String get podcastPlayed => 'پخش‌شده';

  @override
  String podcastResumeFrom(String position) {
    return 'در $position';
  }

  @override
  String get podcastEmpty => 'هنوز قسمتی نیست';

  @override
  String get podcastLoadFailed =>
      'بارگذاری برنامه ناموفق بود. اتصال را بررسی کنید و دوباره تلاش کنید';

  @override
  String get typeAlbum => 'آلبوم';

  @override
  String get typeSingle => 'تک‌آهنگ';

  @override
  String get typeCompilation => 'مجموعه';

  @override
  String get filterAll => 'همه';

  @override
  String get filterMusic => 'موسیقی';

  @override
  String get filterPodcasts => 'پادکست‌ها';

  @override
  String get filterSongs => 'آهنگ‌ها';

  @override
  String get filterArtists => 'هنرمندان';

  @override
  String get filterPlaylists => 'پلی‌لیست‌ها';

  @override
  String get filterAlbums => 'آلبوم‌ها';

  @override
  String songCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آهنگ',
      one: '1 آهنگ',
    );
    return '$_temp0';
  }

  @override
  String songCountLoaded(int count) {
    return '$count بارگذاری شد';
  }

  @override
  String followerCount(String count) {
    return '$count دنبال‌کننده';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours ساعت $minutes دقیقه';
  }

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes دقیقه $seconds ثانیه';
  }

  @override
  String countAndDuration(String count, String duration) {
    return '$count، $duration';
  }

  @override
  String get greetingMorning => 'صبح بخیر';

  @override
  String get greetingAfternoon => 'عصر بخیر';

  @override
  String get greetingEvening => 'عصر بخیر';

  @override
  String get likedSongs => 'آهنگ‌های پسندیده';

  @override
  String get likedSongsDescription => 'همه آهنگ‌های مورد علاقه‌تان در یک جا.';

  @override
  String get playlistPlayingCachedCopy =>
      'این پلی‌لیست تازه نشد. نسخهٔ ذخیره‌شده پخش می‌شود.';

  @override
  String get likeAdd => 'ذخیره در آهنگ‌های پسندیده';

  @override
  String get likeRemove => 'حذف از آهنگ‌های پسندیده';

  @override
  String get libraryAdd => 'ذخیره در کتابخانه شما';

  @override
  String get libraryRemove => 'حذف از کتابخانهٔ شما';

  @override
  String get homeLoadFailedTitle => 'پیشنهادها بارگذاری نشد';

  @override
  String get homeLoadFailedMessage => 'اتصال را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get authSessionExpiredTitle => 'نشست شما منقضی شده است';

  @override
  String get authSessionExpiredMessage =>
      'Spotify این ورود را پایان داده است (مثلاً همه‌جا خارج شده‌اید یا رمزتان را تغییر داده‌اید). لطفاً دوباره وارد شوید.';

  @override
  String get authSignInAgain => 'ورود دوباره';

  @override
  String get homeEmptyTitle => 'هنوز چیزی اینجا نیست';

  @override
  String get homeEmptyMessage => 'فیلتر دیگری را امتحان کنید یا بعداً برگردید.';

  @override
  String get homeClearFilter => 'پاک‌کردن فیلتر';

  @override
  String get homePodcastUnsupported => 'پادکست‌ها هنوز پشتیبانی نمی‌شوند';

  @override
  String get homeTypePodcast => 'پادکست';

  @override
  String get homeTypeEpisode => 'قسمت';

  @override
  String get searchHint => 'می‌خوای چی گوش بدی؟';

  @override
  String get searchRecent => 'جستجوهای اخیر';

  @override
  String get searchClearAll => 'پاک‌کردن همه';

  @override
  String get searchBrowseAll => 'مرور همه';

  @override
  String get watchFeedDiscoverTitle => 'چیز تازه‌ای کشف کنید';

  @override
  String get watchFeedBadge => 'کشف';

  @override
  String get watchFeedPaused => 'متوقف شد. برای ادامه بزن';

  @override
  String get watchFeedMute => 'بی‌صدا';

  @override
  String get watchFeedUnmute => 'لغو بی‌صدا';

  @override
  String watchFeedMonthlyListeners(String count) {
    return '$count شنونده ماهانه';
  }

  @override
  String watchFeedEntityTooltip(String name) {
    return '$name را در ویدیوهای کوتاه کاوش کنید';
  }

  @override
  String get searchCategoriesFailedTitle => 'دسته‌ها بارگذاری نشدند';

  @override
  String get searchCategoriesFailedMessage =>
      'اتصالت را بررسی کن و دوباره تلاش کن.';

  @override
  String get searchFailedTitle => 'نتایج جستجو بارگذاری نشد';

  @override
  String get searchFailedMessage =>
      'اتصال را بررسی کنید و دوباره تلاش کنید. نتایج بارگذاری‌شده اینجا می‌مانند.';

  @override
  String searchNoResultsTitle(String query) {
    return 'نتیجه‌ای برای «$query» پیدا نشد';
  }

  @override
  String get searchNoResultsMessage =>
      'لطفاً املا را بررسی کنید یا چیز دیگری جستجو کنید.';

  @override
  String get searchFilterEmptyTitle => 'در این دسته چیزی نیست';

  @override
  String get searchFilterEmptyMessage =>
      'برای دیدن نتایج بیشتر، فیلتر دیگری را امتحان کن.';

  @override
  String searchCategoryMix(String name) {
    return 'میکس $name';
  }

  @override
  String searchCategoryMixDescription(String name) {
    return 'بهترین‌های $name با حال‌وهوای تازه.';
  }

  @override
  String get librarySearchHint => 'جستجو در کتابخانه شما';

  @override
  String get libraryCloseSearch => 'بستن جستجو';

  @override
  String get libraryCreatePlaylist => 'ساخت پلی‌لیست';

  @override
  String get libraryClearFilter => 'حذف فیلتر';

  @override
  String get librarySortRecent => 'اخیراً افزوده‌شده';

  @override
  String get librarySortAlphabetical => 'الفبایی';

  @override
  String get libraryListView => 'نمای فهرستی';

  @override
  String get libraryGridView => 'نمای شبکه‌ای';

  @override
  String get libraryEmptyTitle => 'هنوز چیزی اینجا نیست';

  @override
  String get libraryEmptyMessage =>
      'پلی‌لیست‌ها، هنرمندان و آلبوم‌های ذخیره‌شده اینجا نمایش داده می‌شوند.';

  @override
  String libraryNewPlaylistName(int number) {
    return 'پلی‌لیست من #$number';
  }

  @override
  String get playlistDelete => 'حذف پلی‌لیست';

  @override
  String get playlistLikedEmpty =>
      'آهنگ‌هایی که می‌پسندید اینجا نمایش داده می‌شوند.\nبا ضربه روی نماد قلب، آهنگ‌ها را ذخیره کنید.';

  @override
  String get playlistOwnEmpty =>
      'بیایید چیزی برای پلی‌لیست‌تان پیدا کنیم.\nاز منوی هر آهنگ «افزودن به پلی‌لیست» را انتخاب کنید.';

  @override
  String get playlistEmpty => 'این پلی‌لیست خالی است.';

  @override
  String get albumNoTracks => 'برای این آلبوم آهنگی موجود نیست.';

  @override
  String albumMoreBy(String name) {
    return 'بیشتر از $name';
  }

  @override
  String get artistPopular => 'محبوب';

  @override
  String get artistNoPopular => 'هنوز آهنگ محبوبی نیست.';

  @override
  String get artistNoAlbums => 'هنوز آلبومی موجود نیست.';

  @override
  String get artistNoSongs => 'هنوز آهنگی در دسترس نیست.';

  @override
  String get artistDiscography => 'آثار';

  @override
  String get artistFollow => 'دنبال کردن';

  @override
  String get artistFollowing => 'دنبال می‌کنید';

  @override
  String get artistLatestRelease => 'آخرین انتشار';

  @override
  String get artistAlbums => 'آلبوم‌ها';

  @override
  String get artistSingles => 'تک‌آهنگ‌ها و EPها';

  @override
  String get artistRelated => 'طرفداران همچنین می‌پسندند';

  @override
  String get artistAbout => 'درباره';

  @override
  String get artistGoToRadio => 'رفتن به رادیوی هنرمند';

  @override
  String artistFeaturing(String name) {
    return 'با حضور $name';
  }

  @override
  String get artistDiscoveredOn => 'کشف‌شده در';

  @override
  String get artistRadioUnavailable =>
      'برای این هنرمند رادیوی هنرمند در دسترس نیست';

  @override
  String get artistRadioFailed =>
      'رادیوی هنرمند شروع نشد. بعداً دوباره تلاش کن.';

  @override
  String artistMonthlyListeners(String count) {
    return '$count شنونده ماهانه';
  }

  @override
  String get playingFromPlaylist => 'در حال پخش از پلی‌لیست';

  @override
  String get playingFromAlbum => 'در حال پخش از آلبوم';

  @override
  String get playingFromArtist => 'در حال پخش از هنرمند';

  @override
  String get playingFromSearch => 'در حال پخش از جستجو';

  @override
  String get playingFromLibrary => 'پخش از کتابخانهٔ شما';

  @override
  String get playingSong => 'در حال پخش آهنگ';

  @override
  String get playingFromPodcast => 'در حال پخش از پادکست';

  @override
  String get playingFromRadio => 'در حال پخش از رادیو';

  @override
  String get playingFromQueue => 'در حال پخش از صف';

  @override
  String get playingFromFeed => 'در حال پخش از کشف';

  @override
  String get playingAutoplay => 'پیشنهادشده برای شما';

  @override
  String get nowPlaying => 'در حال پخش';

  @override
  String get openNowPlaying => 'بازکردن در حال پخش';

  @override
  String get playerNothingPlayingTitle => 'چیزی در حال پخش نیست';

  @override
  String get playerNothingPlayingMessage =>
      'برای شروع گوش دادن، آهنگ، آلبوم یا پلی‌لیستی انتخاب کنید.';

  @override
  String get playerIdleHint =>
      'چیزی پخش نمی‌شود — چیزی برای گوش‌دادن انتخاب کنید';

  @override
  String get playerThisDevice => 'در حال گوش دادن روی این دستگاه';

  @override
  String get playerShuffleOn => 'فعال کردن پخش تصادفی';

  @override
  String get playerShuffleOff => 'خاموش‌کردن پخش تصادفی';

  @override
  String get playerRepeatOn => 'فعال کردن تکرار';

  @override
  String get playerRepeatOneOn => 'فعال‌کردن تکرار یک آهنگ';

  @override
  String get playerRepeatOff => 'غیرفعال‌کردن تکرار';

  @override
  String get playerNext => 'بعدی';

  @override
  String get playerPrevious => 'قبلی';

  @override
  String get playerMute => 'بی‌صدا';

  @override
  String get playerUnmute => 'لغو بی‌صدا';

  @override
  String get playerLyricsFullscreen => 'متن آهنگ تمام‌صفحه';

  @override
  String get playerSwipeHint => 'برای تغییر آهنگ، کاور را بکشید';

  @override
  String get playbackErrorSignIn => 'برای پخش موسیقی وارد شو';

  @override
  String get playbackErrorWebSignIn =>
      'پخش کامل آهنگ ابتدا نیاز به ورود وب دارد';

  @override
  String get webLoginAction => 'ورود از وب';

  @override
  String get webLoginSuccess => 'ورود وب کامل شد — پخش کامل آهنگ آماده است';

  @override
  String playbackErrorUnavailable(String track) {
    return '«$track» فعلاً در دسترس نیست';
  }

  @override
  String playbackErrorSkipped(String track) {
    return '«$track» فعلاً در دسترس نیست، رد شد';
  }

  @override
  String playbackErrorNetwork(String track) {
    return '«$track» بارگذاری نشد. اتصالت را بررسی کن.';
  }

  @override
  String playbackErrorThrottled(String track) {
    return 'Spotify درخواست‌ها را محدود کرده است، بنابراین «$track» پخش نشد. چند دقیقه دیگر دوباره تلاش کنید.';
  }

  @override
  String get playbackErrorRegionBlocked =>
      'شبکهٔ شما از چین اصلی خارج می‌شود که Spotify در آن کار نمی‌کند. به یک گرهٔ خارج از کشور وصل شوید و دوباره تلاش کنید';

  @override
  String get regionCheckSectionTitle => 'بررسی منطقه شبکه';

  @override
  String get regionCheckSectionSubtitle =>
      'پیش از ورود یا پخش، محل خروج شبکه را تأیید کنید؛ چین سرزمین اصلی باعث توقف فهرست می‌شود';

  @override
  String get regionCheckEnabled => 'فعال‌کردن بررسی منطقه';

  @override
  String get regionCheckEnabledHint =>
      'وقتی خاموش باشد، هیچ بررسی‌ای انجام نمی‌شود و نه ورود و نه پخش مسدود نمی‌شود';

  @override
  String get regionCheckOnNetworkChange => 'هنگام تغییر شبکه دوباره بررسی شود';

  @override
  String get regionCheckOnNetworkChangeHint =>
      'پس از تغییر Wi-Fi یا پروکسی دوباره تشخیص بده؛ وقتی خاموش است، آخرین نتیجه تا اجرای بعدی دوباره استفاده می‌شود';

  @override
  String get regionCheckSkipThisRun => 'رد کردن بررسی‌ها تا اجرای بعدی';

  @override
  String get regionCheckSkipThisRunHint =>
      'فقط برای این اجرا اعمال می‌شود؛ در اجرای بعدی شناسایی از سر گرفته می‌شود';

  @override
  String get playbackErrorRegionSkipAction => 'این بار رد کن';

  @override
  String playbackErrorWidevine(String track) {
    return 'رمزگشایی «$track» ممکن نیست: Widevine DRM روی این دستگاه در دسترس نیست';
  }

  @override
  String playbackErrorFairPlay(String track) {
    return 'رمزگشایی «$track» ممکن نیست: این دستگاه نتوانست جلسه FairPlay ایجاد کند';
  }

  @override
  String playbackErrorAutoPaused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آهنگ پشت سر هم پخش نشد، پس پخش متوقف شد',
      one: 'یک آهنگ پخش نشد، پس پخش متوقف شد',
    );
    return '$_temp0';
  }

  @override
  String get detailSignInRequired => 'برای دیدن اینجا وارد شوید';

  @override
  String get detailLoadFailed =>
      'بارگذاری ناموفق بود. اتصال را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get queueTitle => 'صف پخش';

  @override
  String get queueNextInQueue => 'بعدی در صف';

  @override
  String get queueClear => 'پاک کردن صف';

  @override
  String get queueNextUp => 'بعدی';

  @override
  String queueNextFrom(String name) {
    return 'بعدی از: $name';
  }

  @override
  String get queueEmpty => 'چیزی در صف بعدی نیست';

  @override
  String get lyricsTitle => 'متن آهنگ';

  @override
  String get lyricsNotPlaying => 'در حال پخش نیست';

  @override
  String get lyricsNothingPlayingMessage =>
      'آهنگی پخش کنید تا متن آن اینجا نمایش داده شود.';

  @override
  String get lyricsUnavailableTitle => 'متن آهنگ در دسترس نیست';

  @override
  String get lyricsUnavailableMessage =>
      'هنوز متن این آهنگ را نداریم.\nاز موسیقی لذت ببرید!';

  @override
  String get lyricsUnsynced => 'این متن هنوز با آهنگ همگام نشده است.';

  @override
  String get lyricsFromLrclib => 'متن از LRCLIB';

  @override
  String get lyricsFromQqMusic => 'متن آهنگ از QQ Music';

  @override
  String get lyricsFromNetease => 'متن از NetEase Music';

  @override
  String get lyricsFromAmllTtml => 'متن از AMLL TTML';

  @override
  String get lyricsFromSpotify => 'متن آهنگ از Spotify';

  @override
  String get lyricsImmersive => 'متن آهنگ فراگیر';

  @override
  String get lyricsExpand => 'بازکردن متن آهنگ';

  @override
  String get lyricsCollapse => 'جمع کردن متن آهنگ';

  @override
  String get lyricsExitImmersive => 'خروج از متن (Esc)';

  @override
  String get lyricsFillScreen => 'تمام‌صفحه (F11)';

  @override
  String get lyricsFillWindow => 'جا دادن در پنجره (F11)';

  @override
  String get lyricsPinControls => 'سنجاق‌کردن کنترل‌ها (خودکار پنهان نشوند)';

  @override
  String get lyricsUnpinControls => 'آزادکردن کنترل‌ها';

  @override
  String get deviceConnectTitle => 'اتصال به یک دستگاه';

  @override
  String get deviceConnectShort => 'اتصال';

  @override
  String get deviceConnectDescription =>
      'Spotify Connect به شما امکان می‌دهد بی‌وقفه به رایانه، گوشی یا بلندگوهای هوشمندتان پخش کنید.';

  @override
  String get deviceCurrent => 'دستگاه پخش فعلی';

  @override
  String get deviceSpotifyConnect => 'Spotify Connect';

  @override
  String get connectThisDevice => 'این دستگاه';

  @override
  String get connectTakeOver => 'ادامهٔ پخش در اینجا';

  @override
  String connectPlayingOn(String device) {
    return 'در حال پخش روی $device';
  }

  @override
  String get connectOtherDevices => 'انتخاب دستگاه دیگر';

  @override
  String get connectNoDevices => 'دستگاه دیگری پیدا نشد';

  @override
  String get connectNoDevicesHint =>
      'Spotify را روی تلفن، رایانه یا بلندگویی که با همان حساب وارد شده باز کنید';

  @override
  String get connectUnavailable =>
      'برای کنترل Spotify روی دستگاه‌های دیگرتان با روش دسکتاپ وارد شوید';

  @override
  String get connectConnecting => 'در حال اتصال به Spotify Connect…';

  @override
  String get connectOffline => 'اتصال قطع شد، در حال تلاش دوباره…';

  @override
  String get connectSameNetwork => 'همان شبکه';

  @override
  String get connectCommandFailed =>
      'نشد: حساب‌های رایگان شاید این کنترل از راه دور را پشتیبانی نکنند';

  @override
  String connectVolumeUnsupported(String device) {
    return '$device از کنترل از راه دور صدا پشتیبانی نمی‌کند';
  }

  @override
  String get connectVolume => 'صدای دستگاه';

  @override
  String get trackAddToPlaylist => 'افزودن به پلی‌لیست';

  @override
  String get trackAddToQueue => 'افزودن به صف';

  @override
  String get trackGoToAlbum => 'رفتن به آلبوم';

  @override
  String get trackGoToRadio => 'رفتن به رادیوی آهنگ';

  @override
  String get trackViewCredits => 'مشاهدهٔ عوامل';

  @override
  String get creditsTitle => 'دست‌اندرکاران';

  @override
  String get creditsSources => 'منابع';

  @override
  String get creditsEmpty => 'اطلاعات سازندگان برای این آهنگ موجود نیست';

  @override
  String get radioUnavailable => 'برای این آهنگ رادیو در دسترس نیست';

  @override
  String trackGoToArtist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رفتن به هنرمندان',
      one: 'رفتن به هنرمند',
    );
    return '$_temp0';
  }

  @override
  String get trackNewPlaylist => 'پلی‌لیست جدید';

  @override
  String get trackQuickAdd => 'افزودن';

  @override
  String get trackQuickLike => 'پسندیدن';

  @override
  String get trackQuickLiked => 'پسندیده شد';

  @override
  String get toastLikeAdded => 'به آهنگ‌های پسندیده اضافه شد';

  @override
  String get toastLikeRemoved => 'از آهنگ‌های پسندیده حذف شد';

  @override
  String get toastAddedToQueue => 'به صف افزوده شد';

  @override
  String get shareCopyLink => 'کپی لینک';

  @override
  String get shareCopyUri => 'کپی URI';

  @override
  String get shareOpenWeb => 'باز کردن وب';

  @override
  String get shareCopied => 'کپی شد';

  @override
  String get shareEmbedTitle => 'جاسازی';

  @override
  String get shareEmbedSubtitle =>
      'در HTML صفحه‌تان بچسبانید تا پخش‌کنندهٔ Spotify نمایش داده شود';

  @override
  String get shareEmbedStandard => 'استاندارد';

  @override
  String get shareEmbedCompact => 'فشرده';

  @override
  String get shareEmbedDark => 'تیره';

  @override
  String get shareEmbedCopy => 'کپی کد';

  @override
  String get shareEmbedUnavailable =>
      'WebView سیستم در دسترس نیست. همچنان می‌توانید کد جاسازی زیر را کپی کنید.';

  @override
  String get shareEmbedFailed =>
      'جاسازی Spotify بارگذاری نشد. اتصال را بررسی و دوباره تلاش کنید.';

  @override
  String toastAddedTo(String name) {
    return 'به $name اضافه شد';
  }

  @override
  String toastAddToPlaylistFailed(String name) {
    return 'افزودن به $name ممکن نشد. بعداً دوباره تلاش کن.';
  }

  @override
  String toastAlreadyIn(String name) {
    return 'از قبل در $name هست';
  }

  @override
  String get createPlaylistTitle => 'برای پلی‌لیستتان نام بگذارید';

  @override
  String get createPlaylistHint => 'نام پلی‌لیست';

  @override
  String get createPlaylistDefaultName => 'پلی‌لیست من';

  @override
  String get settingsAppearanceSection => 'ظاهر';

  @override
  String get settingsThemeMode => 'پوسته';

  @override
  String get settingsThemeSystem => 'سیستم';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String get settingsThemeDark => 'تیره';

  @override
  String get settingsPureBlack => 'مشکی خالص';

  @override
  String get settingsPureBlackSubtitle =>
      'برای صرفه‌جویی در باتری صفحه‌های OLED در حالت تیره از مشکی خالص استفاده کن';

  @override
  String get settingsAccentSection => 'رنگ تأکیدی';

  @override
  String get settingsAccentCustom => 'رنگ سفارشی';

  @override
  String get settingsDynamicAccent => 'هماهنگ با جلد آلبوم';

  @override
  String get settingsDynamicAccentSubtitle =>
      'رنگ تأکیدی از جلد آهنگ در حال پخش پیروی می‌کند';

  @override
  String get settingsGlassSection => 'متریال';

  @override
  String get settingsGlassPreview => 'پیش‌نمایش شیشه‌ای';

  @override
  String get settingsGlassBlur => 'محو کردن';

  @override
  String get settingsGlassOpacity => 'کدری';

  @override
  String get settingsGlassMaterial => 'متریال';

  @override
  String get settingsGlassMaterialLiquid => 'MD3E';

  @override
  String get settingsGlassMaterialNative => 'Liquid Glass بومی';

  @override
  String get settingsNativeGlassNote =>
      'در iOS 26 یا جدیدتر از Liquid Glass و در نسخه‌های قبلی از بلور سیستم استفاده می‌کند. حالت ذخیره انرژی شیشه بومی را خاموش می‌کند.';

  @override
  String get settingsGlassMaterialImmersive => 'نور فراگیر HarmonyOS';

  @override
  String get settingsImmersiveGlassNote =>
      'نوار پایینی، منوها، گفت‌وگوهای تأیید و پیام‌های موقت با متریال نور غوطه‌ور HarmonyOS رسم می‌شوند. بقیه برنامه شبیه MD3E است. حالت صرفه‌جویی انرژی آن را خاموش می‌کند.';

  @override
  String get settingsImmersiveGlassUnsupported =>
      'این دستگاه متریال نور فراگیر را ندارد (به HarmonyOS 7.0 یا جدیدتر نیاز دارد)، پس ظاهر MD3E استفاده می‌شود.';

  @override
  String get settingsGlassMaterialHyper => 'شیشه نور ملایم (بتا)';

  @override
  String get settingsHyperGlassPreview => 'شیشهٔ نور ملایم';

  @override
  String get settingsHyperBlurPreview => 'بلور';

  @override
  String get settingsHyperGlassNote =>
      'شیشهٔ نور ملایم (بتا): منوها، گفت‌وگوها، برگه‌های پایینی، اعلان‌ها، نوار پایین و پخش‌کننده از متریال‌های HyperOS استفاده می‌کنند. شیدرها پس از اجرا در پس‌زمینه کامپایل می‌شوند.';

  @override
  String get settingsTextShapeSection => 'متن و شکل';

  @override
  String get settingsFontScale => 'اندازهٔ متن';

  @override
  String get settingsFontPreview => 'درخشان‌ترین ستاره در آسمان شب';

  @override
  String get settingsCornerStyle => 'گوشه‌ها';

  @override
  String get settingsCornerRounded => 'گرد';

  @override
  String get settingsCornerStandard => 'استاندارد';

  @override
  String get settingsCornerSquare => 'مربعی';

  @override
  String get settingsPlaybackSection => 'پخش';

  @override
  String get settingsAutoplay => 'پخش خودکار';

  @override
  String get settingsAutoplaySubtitle =>
      'وقتی موسیقی تمام شد، آهنگ‌های مشابه را ادامه بده';

  @override
  String get settingsGestureSection => 'ژست‌های کشیدن';

  @override
  String get settingsCategoryAccount => 'حساب و اتصال';

  @override
  String get settingsCategoryPlayback => 'پخش و متن آهنگ';

  @override
  String get settingsCategoryAppearance => 'ظاهر و زبان';

  @override
  String get settingsCategoryStorage => 'حافظه و پشتیبان‌گیری';

  @override
  String get settingsCategoryStartup => 'راه‌اندازی و میانبرها';

  @override
  String get settingsCategoryAbout => 'اطلاعات برنامه';

  @override
  String get settingsSmartPrevious => 'قبلی هوشمند';

  @override
  String get settingsSmartPreviousSubtitle =>
      'در 3.5 ثانیه اول، «قبلی» به آهنگ قبلی می‌رود؛ بعد از آن آهنگ فعلی از ابتدا پخش می‌شود';

  @override
  String get settingsSwipePlayNext => 'کشیدن به راست برای پخش بعدی';

  @override
  String get settingsSwipePlayNextSubtitle =>
      'در پلی‌لیست‌ها و آلبوم‌ها آهنگ را به راست بکشید تا بعدی پخش شود';

  @override
  String get settingsSwipeLibrary => 'برای افزودن به کتابخانه به چپ بکشید';

  @override
  String get settingsSwipeLibrarySubtitle =>
      'در پلی‌لیست‌ها و آلبوم‌ها آهنگ را به چپ بکشید تا در آهنگ‌های پسندیده Spotify شما ذخیره یا از آن حذف شود';

  @override
  String get settingsLyricsKeepAwake => 'روشن نگه داشتن صفحه برای متن آهنگ';

  @override
  String get settingsLyricsKeepAwakeSubtitle =>
      'تا وقتی متن آهنگ باز است صفحه خاموش نمی‌شود. نمایش طولانی یک تصویر ثابت می‌تواند روی صفحه‌های OLED سوختگی ایجاد کند';

  @override
  String get settingsLyricsKeepAwakeWarningTitle =>
      'صفحه برای متن آهنگ روشن بماند؟';

  @override
  String get settingsLyricsKeepAwakeWarningMessage =>
      'وقتی متن آهنگ باز است، صفحه روشن می‌ماند و خودبه‌خود خاموش نمی‌شود و باتری بیشتری هم مصرف می‌کند.\n\nدر صفحه‌های OLED / AMOLED، نمایش طولانی یک تصویر ثابت (مثل پس‌زمینه متن آهنگ یا دکمه‌ها) می‌تواند تصویر شبح ماندگاری به جا بگذارد که به آن سوختگی صفحه می‌گویند. وقتی استفاده نمی‌کنید، متن آهنگ را ببندید یا گوشی را قفل کنید.';

  @override
  String get settingsLyricsKeepAwakeEnable => 'به‌هرحال روشن کن';

  @override
  String get settingsLyricsRhythm => 'پس‌زمینه متن با ریتم هماهنگ می‌شود';

  @override
  String get settingsLyricsRhythmSubtitle =>
      'هنگام پخش موسیقی، هر ضرب نقطهٔ تازه‌ای از پس‌زمینهٔ متن آهنگ را با رنگ‌های کاور روشن می‌کند و آن را می‌چرخاند؛ هنگام توقف، مانند قبل آزادانه جریان دارد';

  @override
  String get toastPlayNext => 'پخش بعدی';

  @override
  String get settingsPauseAfterFailures =>
      'توقف وقتی آهنگ‌ها مدام پخش نمی‌شوند';

  @override
  String settingsPauseAfterFailuresSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'توقف رد کردن خودکار پس از $count آهنگ غیرقابل‌پخش پشت سر هم',
      one: 'توقف رد کردن خودکار پس از 1 آهنگ غیرقابل‌پخش',
    );
    return '$_temp0';
  }

  @override
  String get settingsMotionSection => 'حرکت';

  @override
  String get settingsCollapseMiniPlayer =>
      'جمع‌کردن پخش‌کننده کوچک هنگام اسکرول';

  @override
  String get settingsCollapseMiniPlayerSubtitle =>
      'برای جمع کردن نوار پایین، روی صفحه به بالا بکش. برای باز کردنش به بالا اسکرول کن یا دکمهٔ سمت چپ را بزن.';

  @override
  String get settingsReduceMotion => 'کاهش حرکت';

  @override
  String get settingsReduceMotionSubtitle =>
      'پس‌زمینه‌های روان، گذارها و انیمیشن‌های هاور را خاموش می‌کند';

  @override
  String get settingsIncreaseContrast => 'افزایش کنتراست';

  @override
  String get settingsIncreaseContrastSubtitle =>
      'کنتراست رنگ بین پیش‌زمینه و پس‌زمینه را افزایش دهید. صفحات آلبوم از پس‌زمینهٔ معمولی استفاده می‌کنند.';

  @override
  String get settingsPowerSaving => 'ذخیره انرژی';

  @override
  String get settingsPowerSavingSubtitle =>
      'شیشه از رنگ مات استفاده می‌کند و پس‌زمینهٔ متن آهنگ از جریان می‌ایستد؛ اسکرول متن و افکت‌ها باقی می‌مانند';

  @override
  String get settingsFrameRate => 'محدودیت نرخ فریم';

  @override
  String get settingsFrameRateSubtitle =>
      'مقادیر کمتر مصرف GPU را محسوس کم می‌کند؛ سرعت انیمیشن تغییر نمی‌کند';

  @override
  String get settingsFrameRateFollow => 'نمایشگر';

  @override
  String get settingsFrameRateCustom => 'سفارشی';

  @override
  String settingsFrameRateValue(int fps) {
    return '$fps فریم‌برثانیه';
  }

  @override
  String get settingsResetAppearance => 'بازنشانی ظاهر';

  @override
  String get settingsCustomColorTitle => 'رنگ تأکیدی سفارشی';

  @override
  String get settingsHue => 'رنگ‌مایه';

  @override
  String get settingsSaturation => 'اشباع رنگ';

  @override
  String get settingsBrightness => 'روشنایی';

  @override
  String get settingsLanguageSection => 'زبان';

  @override
  String get settingsLanguage => 'زبان برنامه';

  @override
  String get settingsLanguageSubtitle =>
      'متن ارائه‌شده توسط Spotify، مانند عنوان‌های فید خانه را هم تغییر می‌دهد';

  @override
  String get settingsLanguageSystem => 'سیستم';

  @override
  String get settingsLanguageZh => '简体中文';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsStorageSection => 'حافظه';

  @override
  String get settingsAudioCache => 'حافظهٔ نهان صوتی';

  @override
  String settingsAudioCacheUsage(String used, String limit) {
    return '$used از $limit استفاده شده';
  }

  @override
  String get settingsAudioCacheCalculating => 'در حال محاسبه…';

  @override
  String get settingsAudioCacheLimit => 'حد حافظه نهان';

  @override
  String get settingsAudioCacheLimitSubtitle =>
      'آهنگ‌هایی که طولانی‌تر پخش نشده‌اند، اول حذف می‌شوند';

  @override
  String get settingsClearAudioCache => 'پاک‌کردن حافظه صوتی';

  @override
  String get settingsClearAudioCacheTitle => 'حافظهٔ نهان صوتی پاک شود؟';

  @override
  String get settingsClearAudioCacheMessage =>
      'آهنگ‌های دانلودشده حذف می‌شوند و هنگام پخش دوباره دانلود خواهند شد. آهنگ در حال پخش نگه داشته می‌شود.';

  @override
  String settingsAudioCacheCleared(String size) {
    return '$size آزاد شد';
  }

  @override
  String get settingsLyricsSection => 'متن آهنگ';

  @override
  String get settingsLyricsFocusPosition => 'موقعیت خط فعلی';

  @override
  String get settingsLyricsFocusPositionSubtitle =>
      'خط جاری را در محدوده قابل‌مشاهده متن تنظیم کنید. مقادیر بالاتر آن را پایین‌تر می‌برند.';

  @override
  String get lyricsTranslationFromNetease => 'ترجمه‌ها از جامعهٔ NetEase Music';

  @override
  String get lyricsTranslationFromQqMusic => 'ترجمه‌ها از QQ Music';

  @override
  String get lyricsTranslationFromAmllTtml => 'ترجمه‌ها از AMLL TTML';

  @override
  String get settingsLyricsSize => 'اندازه متن آهنگ';

  @override
  String get settingsLyricsAlign => 'ترازبندی';

  @override
  String get settingsLyricsAlignLeft => 'چپ';

  @override
  String get settingsLyricsAlignCenter => 'وسط';

  @override
  String get settingsLyricsImmersiveScreen => 'متن تمام‌صفحه کل صفحه را پر کند';

  @override
  String get settingsLyricsImmersiveScreenSubtitle =>
      'وقتی خاموش است، فقط پنجره را پر می‌کنند. در متن تمام‌صفحه F11 را بزنید تا جابه‌جا شود';

  @override
  String get settingsLyricsFallback => 'پر کردن متن‌های گمشده';

  @override
  String get settingsLyricsFallbackSubtitle =>
      'وقتی Spotify متن همگام با زمان ندارد، آن را به زبان اصلی آهنگ از کتابخانهٔ باز LRCLIB بگیرید';

  @override
  String get settingsLyricsSourceOrder => 'اولویت منبع متن آهنگ';

  @override
  String get settingsLyricsSourceOrderSubtitle =>
      'برای مرتب‌سازی دوباره، دستگیره را بکش؛ منابع بالاتر زودتر امتحان می‌شوند. متن اصلی و ترجمه‌های چینی هر دو با همین ترتیب در منابع جستجو می‌شوند.';

  @override
  String get settingsLyricsSourceAmllTtml => 'AMLL TTML';

  @override
  String get settingsLyricsSourceSpotify => 'Spotify';

  @override
  String get settingsLyricsSourceQqMusic => 'QQ Music';

  @override
  String get settingsLyricsSourceNetease => 'NetEase Music';

  @override
  String get settingsLyricsSourceLrclib => 'LRCLIB';

  @override
  String get settingsLyricsSourceRoleAmllTtml =>
      'متن کلمه‌به‌کلمه، ترجمه و تلفظ';

  @override
  String get settingsLyricsSourceRoleSpotify => 'متن اصلی، ترجمه داخلی';

  @override
  String get settingsLyricsSourceRoleLrclib => 'متن اصلی و ترجمه';

  @override
  String get settingsLyricsSourceRoleCommunity =>
      'متن کلمه‌به‌کلمه، ترجمه چینی و تلفظ';

  @override
  String get settingsLyricsSourceDisabled =>
      'در «تکمیل متن‌های گمشده» خاموش شده است';

  @override
  String get settingsLyricsSourceDrag => 'برای جابه‌جایی بکشید';

  @override
  String get settingsLyricsBilingual => 'ترجمه‌های متنی جامعه';

  @override
  String get settingsLyricsBilingualSubtitle =>
      'ترجمه‌های چینی را از QQ Music، سپس NetEase و در نهایت با فعال بودن جایگزین از LRCLIB پیش‌بارگذاری کنید. متن نوار وظیفه هم از آن‌ها استفاده می‌کند. خاموش کردن این گزینه همچنان جستجوی دستی و خودکار را ممکن می‌کند. عنوان آهنگ و هنرمند به منابع ارسال می‌شوند.';

  @override
  String get settingsTaskbarLyricsSection => 'متن آهنگ نوار وظیفه';

  @override
  String get settingsTaskbarLyrics => 'نمایش متن آهنگ در نوار وظیفه';

  @override
  String get settingsTaskbarLyricsSubtitle =>
      'وقتی نمادهای نوار وظیفه وسط‌چین‌اند در سمت چپ، و وقتی چپ‌چین‌اند درست سمت چپ سینی سیستم نمایش داده می‌شود؛ در نوارهای وظیفهٔ عمودی متوقف است. برای کنترل پخش نشانگر را نگه دارید، برای بازکردن نوا کلیک کنید، برای بارگذاری دوبارهٔ متن راست‌کلیک کنید';

  @override
  String get settingsTaskbarLyricsColor => 'رنگ متن';

  @override
  String get settingsTaskbarLyricsCustomColor => 'رنگ سفارشی';

  @override
  String get settingsTaskbarLyricsChangeColor => 'تغییر';

  @override
  String get settingsTaskbarLyricsOpacity => 'میزان ماتی';

  @override
  String get settingsTaskbarLyricsFontSize => 'اندازه قلم';

  @override
  String get settingsTaskbarLyricsOffset => 'موقعیت افقی';

  @override
  String get settingsTaskbarLyricsOffsetSubtitle =>
      'اگر متن روی آیکن‌هایتان می‌افتد، آن را به چپ یا راست بکشید';

  @override
  String get settingsHomeWidgetsSection => 'ابزارک‌های صفحهٔ اصلی';

  @override
  String get settingsHomeWidgetsSubtitle =>
      'در HyperOS، نوا را زیر ابزارک‌های Android در پایین فهرست ابزارک‌ها پیدا کنید، یا برای قرار دادن مستقیم روی «افزودن» اینجا بزنید. برای تغییر اندازه طولانی نگه دارید';

  @override
  String get homeWidgetNowPlaying => 'نوار در حال پخش';

  @override
  String get homeWidgetNowPlayingDesc =>
      'نوار باریک با جلد، عنوان و قبلی / پخش / بعدی؛ به‌طور پیش‌فرض 4×1';

  @override
  String get homeWidgetAlbumCard => 'کارت آلبوم';

  @override
  String get homeWidgetAlbumCardDesc =>
      'کاور بزرگ با رنگ‌های برگرفته از جلد؛ به‌طور پیش‌فرض 4×2';

  @override
  String get homeWidgetCover => 'کاور';

  @override
  String get homeWidgetCoverDesc => 'تصویر تمام‌عرض با دکمه پخش؛ پیش‌فرض 2×2';

  @override
  String get homeWidgetUpNext => 'بعدی';

  @override
  String get homeWidgetUpNextDesc =>
      'آهنگ فعلی و صف پخش؛ برای پخش روی ردیف ضربه بزنید؛ به‌طور پیش‌فرض 4×3';

  @override
  String get homeWidgetAdd => 'افزودن';

  @override
  String get homeWidgetPinUnsupported =>
      'این لانچر نمی‌تواند از داخل برنامه ویجت اضافه کند. صفحه اصلی را نگه دارید و از فهرست ویجت‌ها اضافه‌اش کنید';

  @override
  String get settingsCopyLog => 'کپی گزارش تشخیصی';

  @override
  String get settingsCopyLogSubtitle =>
      'هنگام گزارش مشکل آن را بچسبانید؛ شامل سوابق اجرا است، بدون رمز عبور';

  @override
  String get settingsCopyLogDone => 'گزارش در کلیپ‌بورد کپی شد';

  @override
  String get settingsCopyLogEmpty => 'هنوز گزارشی نیست';

  @override
  String get settingsExportLog => 'برون‌بری گزارش تشخیصی';

  @override
  String get settingsExportLogSubtitle =>
      'ذخیره گزارش کامل اجرا به‌صورت فایل .log یا .txt';

  @override
  String get settingsExportLogFormat => 'قالب خروجی را انتخاب کن';

  @override
  String settingsExportLogDone(String path) {
    return 'گزارش صادر شد: $path';
  }

  @override
  String get settingsExportLogFailed => 'خروجی‌گرفتن از گزارش ناموفق بود';

  @override
  String get taskbarLyricsColorAuto => 'خودکار';

  @override
  String get taskbarLyricsColorWhite => 'سفید';

  @override
  String get taskbarLyricsColorBlack => 'مشکی';

  @override
  String get taskbarLyricsColorAccent => 'تأکیدی';

  @override
  String get taskbarLyricsColorCustom => 'سفارشی';

  @override
  String get taskbarLyricsMenuOpen => 'بازکردن نوا';

  @override
  String get taskbarLyricsMenuRefetch => 'بارگذاری دوباره متن آهنگ';

  @override
  String get taskbarLyricsMenuDisable => 'خاموش‌کردن متن نوار وظیفه';

  @override
  String get taskbarLyricsPreviewLine1 =>
      'متن آهنگ هنگام پخش اینجا اسکرول می‌شود';

  @override
  String get taskbarLyricsPreviewLine2 =>
      'برای رد کردن یا توقف، نشانگر را نگه دار';

  @override
  String get taskbarLyricsPreviewLine3 => 'رنگ و کدری فوراً اعمال می‌شوند';

  @override
  String get settingsOff => 'خاموش';

  @override
  String get settingsNormalize => 'یکدست‌سازی صدا';

  @override
  String get settingsNormalizeSubtitle =>
      'با دادهٔ بلندی صدای Spotify، آهنگ‌های بلند را تا سطحی یکدست کم می‌کند';

  @override
  String get settingsVolumeGain => 'تقویت صدا';

  @override
  String get settingsVolumeGainSubtitle =>
      'برای کم کردن خروجی کلی وقتی همه‌چیز خیلی بلند است، مثلاً روی هدفون، روشن کن';

  @override
  String get settingsVolumeGainAmount => 'میزان تقویت صدا';

  @override
  String settingsDecibels(String value) {
    return '$value dB';
  }

  @override
  String get settingsFade => 'محو تدریجی بین آهنگ‌ها';

  @override
  String get settingsFadeSubtitle =>
      'پایان آهنگ را محو و آغاز بعدی را تدریجی می‌کند';

  @override
  String settingsSeconds(int count) {
    return '$count ثانیه';
  }

  @override
  String get settingsStartupSection => 'راه‌اندازی';

  @override
  String get settingsStartPage => 'باز شدن هنگام اجرا';

  @override
  String get settingsStartPageHome => 'خانه';

  @override
  String get settingsStartPageLibrary => 'کتابخانه';

  @override
  String get settingsStartPageLast => 'صفحهٔ آخر';

  @override
  String get settingsDefaultRepeat => 'حالت تکرار پیش‌فرض';

  @override
  String get settingsDefaultRepeatSubtitle =>
      'حالت تکراری که هنگام تعویض پلی‌لیست یا آلبوم به‌صورت پیش‌فرض اعمال می‌شود';

  @override
  String get settingsRepeatOff => 'بدون تکرار';

  @override
  String get settingsRepeatList => 'تکرار فهرست';

  @override
  String get settingsRepeatTrack => 'تکرار آهنگ';

  @override
  String get settingsRememberWindow => 'اندازه و موقعیت پنجره را به خاطر بسپار';

  @override
  String get settingsRememberWindowSubtitle =>
      'در اجرای بعدی بازیابی می‌شود؛ اگر صفحه‌ای که روی آن بود نباشد، دوباره وسط قرار می‌گیرد';

  @override
  String get settingsSpotifyLinks => 'باز کردن پیوندهای Spotify با نوا';

  @override
  String get settingsSpotifyLinksSubtitle =>
      'پیوندهای spotify: که در مرورگر یا برنامه دیگری کلیک می‌شوند در نوا پخش می‌شوند';

  @override
  String settingsSpotifyLinksOther(String app) {
    return 'در حال حاضر با $app باز می‌شود';
  }

  @override
  String get settingsSpotifyLinksSystem =>
      'در برنامه‌های پیش‌فرض Windows برنامه دیگری برای پیوندهای spotify: انتخاب شده است. آنجا نوا را انتخاب کنید.';

  @override
  String get settingsConnectSection => 'Spotify Connect';

  @override
  String get settingsConnectEnabled => 'فعال‌کردن Spotify Connect';

  @override
  String get settingsConnectEnabledSubtitle =>
      'پخش روی دستگاه‌های دیگرت را نشان بده و کنترل کن';

  @override
  String get settingsConnectDeviceName => 'نام دستگاه';

  @override
  String get settingsConnectDeviceNameSubtitle =>
      'نحوهٔ نمایش نوا در فهرست دستگاه‌های دیگرتان. برای پیش‌فرض خالی بگذارید';

  @override
  String get settingsConnectUseDeviceName => 'استفاده از نام دستگاه';

  @override
  String get settingsConnectReportOnLaunch => 'همگام‌سازی پخش هنگام راه‌اندازی';

  @override
  String get settingsConnectReportOnLaunchSubtitle =>
      'به‌محض بازشدن نوا، آهنگ جاری آن را روی دستگاه‌های دیگرتان نشان بده، حتی پیش از پخش (نشست بیکار را در دست می‌گیرد)';

  @override
  String get settingsRemoteLyricsLead => 'جلوافتادگی متن از راه دور';

  @override
  String get settingsRemoteLyricsLeadSubtitle =>
      'وقتی دستگاه دیگری در حال پخش است: اگر متن از خواندن عقب است آن را افزایش دهید، اگر جلو است کاهش دهید';

  @override
  String get settingsNetworkSection => 'شبکه';

  @override
  String get settingsProxy => 'پروکسی';

  @override
  String get settingsProxySystem => 'سیستم';

  @override
  String get settingsProxyNone => 'هیچ‌کدام';

  @override
  String get settingsProxyManual => 'دستی';

  @override
  String settingsProxySystemDetected(String endpoint) {
    return 'پروکسی سیستم: $endpoint';
  }

  @override
  String get settingsProxySystemEmpty =>
      'پروکسی سیستمی تنظیم نشده — اتصال مستقیم';

  @override
  String get settingsProxySystemAuto =>
      'سیستم از پیکربندی خودکار پروکسی استفاده می‌کند (PAC / شناسایی خودکار)';

  @override
  String get settingsProxyNoneSubtitle =>
      'همهٔ درخواست‌ها مستقیم و بدون پروکسی متصل می‌شوند';

  @override
  String get settingsProxyManualSubtitle =>
      'نشانی و پورت یک پروکسی HTTP را وارد کنید';

  @override
  String get settingsProxyServer => 'سرور پروکسی';

  @override
  String get settingsProxyHostHint => '127.0.0.1';

  @override
  String get settingsProxyPortHint => 'پورت';

  @override
  String get settingsProxyInvalid =>
      'نشانی معتبر و درگاهی بین 1 تا 65535 وارد کنید';

  @override
  String get settingsProxyAuth => 'احراز هویت پروکسی (اختیاری)';

  @override
  String get settingsProxyUsernameHint => 'نام کاربری';

  @override
  String get settingsProxyPasswordHint => 'گذرواژه';

  @override
  String get settingsProxyUsernameInvalid =>
      'نام کاربری نمی‌تواند دونقطه (:) داشته باشد. این علامت نام کاربری را از رمز عبور جدا می‌کند، بنابراین پروکسی اطلاعات ورود را رد می‌کند';

  @override
  String get settingsProxyAuthIncomplete =>
      'HTTPS می‌تواند اعتبار یک‌طرفه داشته باشد؛ احراز هویت پروکسی HTTP به هر دو فیلد نیاز دارد';

  @override
  String get settingsProxyTest => 'آزمودن اتصال';

  @override
  String get settingsProxyTesting => 'در حال اتصال به Spotify…';

  @override
  String settingsProxyTestOk(int ms) {
    return 'در $ms میلی‌ثانیه وصل شد';
  }

  @override
  String settingsProxyTestFailed(String error) {
    return 'اتصال ناموفق بود: $error';
  }

  @override
  String get settingsProxyFootnote =>
      'فقط پروکسی‌های HTTP پشتیبانی می‌شوند (پورت ترکیبی Clash یا v2rayN کار می‌کند). پروکسی دستی می‌تواند نام کاربری و رمز عبور داشته باشد، مثلاً یک رله خودمیزبان. صفحه ورود همیشه از پروکسی سیستم پیروی می‌کند.';

  @override
  String get settingsPrivacySection => 'حریم خصوصی';

  @override
  String get settingsClearSearchHistory => 'پاک کردن سابقه جستجو';

  @override
  String settingsSearchHistoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جستجو',
      one: '1 جستجو',
    );
    return '$_temp0';
  }

  @override
  String get settingsSearchHistoryEmpty => 'تاریخچه جستجو خالی است';

  @override
  String get settingsClearLyricsCache => 'پاک کردن حافظهٔ نهان متن آهنگ';

  @override
  String get settingsClearLyricsCacheSubtitle =>
      'متن آهنگ دوباره از Spotify گرفته می‌شود';

  @override
  String get settingsCleared => 'پاک شد';

  @override
  String get settingsAboutSection => 'درباره';

  @override
  String get settingsVersion => 'نسخه';

  @override
  String get shortcutEditHint =>
      'برای تغییر یک میانبر روی آن کلیک کنید و کلیدهای جدید را بزنید. Esc لغو می‌کند، Backspace پاک می‌کند.';

  @override
  String get shortcutPressKeys => 'کلیدها را فشار بده…';

  @override
  String get shortcutNone => 'تنظیم نشده';

  @override
  String get shortcutNeedsModifier =>
      'باید شامل Ctrl، Alt یا Win باشد، مگر کلید تابعی (F1–F24) باشد.';

  @override
  String get shortcutUnsupportedKey =>
      'این کلید را نمی‌توان به‌عنوان میانبر سراسری ثبت کرد. کلید دیگری را امتحان کنید.';

  @override
  String shortcutConflict(String action) {
    return 'قبلاً توسط «$action» استفاده شده است.';
  }

  @override
  String get shortcutGlobalSection => 'میانبرهای سراسری';

  @override
  String get shortcutGlobalHint =>
      'پخش را وقتی پنجره در پس‌زمینه است کنترل کن.';

  @override
  String shortcutGlobalFailed(String actions) {
    return 'ثبت این میانبرهای سراسری ممکن نشد، شاید برنامه دیگری از آن‌ها استفاده می‌کند: $actions';
  }

  @override
  String get shortcutResetAll => 'بازنشانی به پیش‌فرض';

  @override
  String get settingsCloseToTray => 'کوچک کردن به سینی هنگام بستن';

  @override
  String get settingsCloseToTraySubtitle =>
      'پس از بستن پنجره، بدون توقف موسیقی در سینی سیستم در حال اجرا بماند.';

  @override
  String get settingsPlatformSection => 'یکپارچگی با سیستم';

  @override
  String get settingsMediaControls => 'کنترل‌های رسانهٔ سیستم';

  @override
  String get settingsMediaControlsSubtitle =>
      'آهنگ را روی کارت رسانه دسکتاپ شما نشان می‌دهد و به کلیدهای رسانه صفحه‌کلید و دکمه‌های هدست پاسخ می‌دهد.';

  @override
  String get settingsJumpList => 'منوی راست‌کلیک نوار وظیفه';

  @override
  String get settingsJumpListSubtitle =>
      'روی نماد نوا در نوار وظیفه راست‌کلیک کنید تا پخش را کنترل کنید یا پلی‌لیست‌ها، آلبوم‌ها و هنرمندان اخیراً پخش‌شده را باز کنید.';

  @override
  String get settingsIconShortcuts => 'میانبرهای نماد برنامه';

  @override
  String get settingsIconShortcutsSubtitle =>
      'آیکن نوا را نگه دارید تا پخش را ادامه دهید، جستجو کنید، یا آهنگ‌های پسندیده و پخش‌های اخیرتان را باز کنید.';

  @override
  String get settingsAppleWidgets => 'ابزارک‌ها و میان‌برها';

  @override
  String get settingsAppleWidgetsSubtitle =>
      'برای افزودن ابزارک نوا (iOS 17+) یک نقطه خالی از صفحه اصلی را لمس و نگه دارید. پخش، مکث و رد کردن در برنامه Shortcuts (iOS 16+) هستند و با Siri کار می‌کنند.';

  @override
  String get settingsQuickTile => 'کاشی تنظیمات سریع';

  @override
  String get settingsQuickTileSubtitle =>
      'سایه اعلان‌ها را پایین بکشید تا آهنگ فعلی را ببینید. برای پخش یا توقف ضربه بزنید.';

  @override
  String get settingsQuickTileManual =>
      'آهنگ فعلی را در سایهٔ اعلان ببینید و برای پخش یا توقف ضربه بزنید. برای استفاده، تنظیمات سریع را ویرایش و نوا را به داخل بکشید.';

  @override
  String get settingsQuickTileAdd => 'افزودن';

  @override
  String get settingsQuickTilePresent => 'نوا از قبل در تنظیمات سریع هست';

  @override
  String get settingsQuickTileFailed =>
      'سیستم آن را اضافه نکرد. هنگام ویرایش تنظیمات سریع خودتان اضافه‌اش کنید';

  @override
  String get settingsBackPreview => 'پیش‌نمایش حرکت بازگشت';

  @override
  String get settingsBackPreviewSubtitle =>
      'کشیدن از لبه، اول صفحه قبلی را نشان می‌دهد. رها کنید تا برگردید، یا برگردانید تا بمانید.';

  @override
  String get shortcutResume => 'ادامه';

  @override
  String get settingsDockMenu => 'منوی داک';

  @override
  String get settingsDockMenuSubtitle =>
      'روی آیکون نوا در Dock راست‌کلیک کن تا پخش را کنترل کنی یا پلی‌لیست‌ها، آلبوم‌ها و هنرمندان اخیراً پخش‌شده را باز کنی.';

  @override
  String get settingsMenuBarPlayer => 'پخش‌کننده نوار منو';

  @override
  String get settingsMenuBarPlayerSubtitle =>
      'آیکنی به نوار منو اضافه می‌کند. برای دیدن جلد و پیشرفت و کنترل پخش روی آن کلیک کنید.';

  @override
  String get menuBarPlayerIdle => 'چیزی در حال پخش نیست';

  @override
  String get iconMenuRecent => 'اخیراً پخش‌شده';

  @override
  String get mediaPlay => 'پخش';

  @override
  String get mediaPause => 'توقف';

  @override
  String get trayShow => 'نمایش نوا';

  @override
  String get trayQuit => 'خروج';

  @override
  String get settingsShortcuts => 'میانبرهای صفحه‌کلید';

  @override
  String get settingsLicenses => 'مجوزهای متن‌باز';

  @override
  String get shortcutPlayPause => 'پخش / مکث';

  @override
  String get shortcutNext => 'آهنگ بعدی';

  @override
  String get shortcutPrevious => 'آهنگ قبلی';

  @override
  String get shortcutVolumeUp => 'افزایش صدا';

  @override
  String get shortcutVolumeDown => 'کم کردن صدا';

  @override
  String get shortcutShuffle => 'پخش تصادفی';

  @override
  String get shortcutRepeat => 'تغییر حالت تکرار';

  @override
  String get shortcutSearch => 'جستجو';

  @override
  String get shortcutBack => 'بازگشت';

  @override
  String get shortcutForward => 'جلو';

  @override
  String get shortcutImmersive => 'متن آهنگ تمام‌صفحه';

  @override
  String get shortcutImmersiveMode => 'در متن تمام‌صفحه: پرکردن صفحه / پنجره';

  @override
  String get shortcutExitImmersive => 'خروج از متن تمام‌صفحه';

  @override
  String get accountTitle => 'حساب Spotify';

  @override
  String get accountSignedOutMessage => 'برای همگام‌سازی کتابخانه وارد شوید';

  @override
  String get accountSignIn => 'ورود';

  @override
  String get accountSignOut => 'خروج';

  @override
  String get accountSignOutTitle => 'خروج؟';

  @override
  String get accountSignOutMessage =>
      'ورود ذخیره‌شده و حافظه کتابخانه شما از این دستگاه حذف می‌شود. باید دوباره وارد شوید.';

  @override
  String get accountSignOutConfirm => 'خروج';

  @override
  String get sleepTimer => 'زمان‌سنج خواب';

  @override
  String sleepTimerMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقه',
      one: '۱ دقیقه',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerHour => '1 ساعت';

  @override
  String get sleepTimerEndOfTrack => 'پایان آهنگ';

  @override
  String get sleepTimerOff => 'خاموش‌کردن تایمر';

  @override
  String sleepTimerRemaining(String time) {
    return 'تایمر خواب: $time مانده';
  }

  @override
  String get sleepTimerEndOfTrackActive => 'زمان‌سنج خواب: مکث در پایان آهنگ';

  @override
  String toastSleepTimerSet(String label) {
    return 'تایمر خواب تنظیم شد: $label';
  }

  @override
  String get toastSleepTimerOff => 'تایمر خواب خاموش شد';

  @override
  String shortcutOnHoveredTrack(String action) {
    return 'آهنگ زیر نشانگر: $action';
  }

  @override
  String get trackColumnTitle => 'عنوان';

  @override
  String get trackColumnArtist => 'هنرمند';

  @override
  String get trackColumnAlbum => 'آلبوم';

  @override
  String get trackColumnAddedAt => 'تاریخ افزودن';

  @override
  String get trackColumnDuration => 'مدت';

  @override
  String get trackSortBy => 'مرتب‌سازی بر اساس';

  @override
  String get trackSortCustom => 'ترتیب دلخواه';

  @override
  String get trackViewAs => 'نمایش به‌صورت';

  @override
  String get trackViewList => 'فهرست';

  @override
  String get trackViewCompact => 'فشرده';

  @override
  String get trackSearchHint => 'جستجو در پلی‌لیست';

  @override
  String get trackSearchClose => 'بستن جستجو';

  @override
  String trackSearchNoResults(String query) {
    return '«$query» پیدا نشد';
  }

  @override
  String get addedToday => 'امروز';

  @override
  String addedDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز پیش',
      one: '1 روز پیش',
    );
    return '$_temp0';
  }

  @override
  String addedWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count هفته پیش',
      one: '۱ هفته پیش',
    );
    return '$_temp0';
  }

  @override
  String get settingsGateway => 'درگاه Spotify';

  @override
  String get settingsGatewayDescription =>
      'از طریق سرورتان به APIها، رسانه و Connect در Spotify متصل شوید. ورود مرورگر در Spotify می‌ماند. پس از ذخیره، برای اتصال‌های جدید اعمال می‌شود.';

  @override
  String get settingsGatewayUrl => 'نشانی URL درگاه (همراه مسیر)';

  @override
  String get settingsGatewayUser => 'نام کاربری دروازه';

  @override
  String get settingsGatewayPassword => 'رمز عبور دروازه';

  @override
  String get settingsGatewayInvalid =>
      'یک نشانی HTTPS معتبر با یک بخش مسیر، نام کاربری و رمز عبور وارد کنید.';

  @override
  String get settingsApply => 'ذخیره';

  @override
  String get settingsCacheLocation => 'محل حافظهٔ نهان';

  @override
  String get settingsAudioCacheLocation => 'محل حافظه صوتی';

  @override
  String get settingsArtworkCacheLocation => 'محل حافظهٔ نهان کاور';

  @override
  String get settingsLyricsCacheLocation => 'محل حافظه پنهان متن آهنگ';

  @override
  String get settingsCacheAppData => 'داده‌های برنامه (AppData)';

  @override
  String get settingsCacheApplication => 'پوشه نصب / برنامه قابل‌حمل';

  @override
  String get settingsCacheCustom => 'پوشهٔ سفارشی';

  @override
  String get settingsClearAllCache => 'پاک‌کردن همه حافظه‌ها';

  @override
  String get settingsClearAllCacheHelp =>
      'حافظه‌های نهان موقت صوتی، کاور، متن آهنگ و مرورگر را پاک کن. ورود، تنظیمات، کتابخانه و سابقهٔ پخش تو حفظ می‌شود، همچنین صوت در حال استفاده یا دانلود.';

  @override
  String get settingsCacheLocationHelp =>
      'حافظه‌های پنهان موجود جابه‌جا می‌شوند و پس از تأیید، نسخه‌های اصلی حذف می‌شوند. صدای در حال استفاده یا دانلود هنگام آزاد شدن جابه‌جا می‌شود. محل‌های سفارشی از پوشه نواCache داخل پوشه انتخاب‌شده استفاده می‌کنند.';

  @override
  String settingsCacheMigrated(int files, int deferred, int failed) {
    return '$files فایل منتقل شد؛ $deferred در حال استفاده؛ $failed ناموفق';
  }

  @override
  String settingsCacheCleared(String size, int deferred, int failed) {
    return '$size آزاد شد؛ $deferred در حال استفاده؛ $failed ناموفق';
  }

  @override
  String get settingsCacheLocationInvalid =>
      'این پوشه قابل نوشتن نیست یا مسیر نامعتبر است. پوشهٔ محلی‌ای انتخاب کنید که برنامه به آن دسترسی داشته باشد.';

  @override
  String get settingsCacheLocationSaved => 'محل حافظه به‌روز شد';

  @override
  String get settingsCacheLocationHint => 'مسیر مطلق پوشه';

  @override
  String get settingsCacheChooseDirectory => 'انتخاب پوشه';

  @override
  String get settingsCachePickerFailed =>
      'انتخاب‌گر پوشه باز نشد. دوباره تلاش کنید یا مسیری وارد کنید.';

  @override
  String get settingsGatewayAutomatic => 'تغییر خودکار درگاه';

  @override
  String get settingsGatewayAutomaticHelp =>
      'کشور/منطقهٔ خروجی را هنگام راه‌اندازی، تغییر شبکه، ادامهٔ کار و هر ۲ دقیقه از طریق Cloudflare با تنظیمات فعلی پروکسی بررسی می‌کند. اگر بررسی ناموفق باشد، مسیر فعلی می‌ماند.';

  @override
  String get settingsGatewayDirectCountries =>
      'کشورها/مناطقی که اجازه اتصال مستقیم دارند';

  @override
  String get settingsGatewayDirectCountriesHelp =>
      'کدهای اختیاری دوحرفی که با کاما یا فاصله جدا شده‌اند. خالی: فقط CN از دروازه استفاده می‌کند و بقیه مستقیم وصل می‌شوند. پرشده: فقط کشورها/مناطق فهرست‌شده مستقیم وصل می‌شوند و بقیه از دروازه استفاده می‌کنند.';

  @override
  String get settingsGatewayCountriesInvalid =>
      'از کدهای دوحرفی کشور/منطقه استفاده کنید، مثلاً US، JP، HK.';

  @override
  String get settingsGatewayLookupFailed =>
      'جست‌وجوی کشور/منطقه ناموفق بود؛ مسیر فعلی حفظ می‌شود.';

  @override
  String get settingsGatewayCountryPending =>
      'در انتظار کشور/منطقه شبکه؛ مسیر فعلی حفظ می‌شود.';

  @override
  String settingsGatewayCountryStatus(String country, String route) {
    return 'کشور/منطقهٔ شبکه: $country · $route';
  }

  @override
  String get settingsGatewayRouteProxy => 'درگاه فعال است';

  @override
  String get settingsGatewayRouteDirect => 'اتصال مستقیم';

  @override
  String get settingsGatewayRecheck => 'بررسی دوباره کشور/منطقه';

  @override
  String get lyricsTranslate => 'نمایش ترجمه';

  @override
  String get lyricsCancelTranslation => 'پنهان کردن ترجمه';

  @override
  String get lyricsTranslationFailed =>
      'ترجمه‌ای پیدا نشد. برای تلاش دوباره ضربه بزنید';

  @override
  String get lyricsTranslating => 'در حال یافتن ترجمه‌ها · برای لغو بزنید';

  @override
  String get settingsLyricsAutoTranslate => 'ترجمهٔ خودکار متن آهنگ';

  @override
  String get settingsLyricsAutoTranslateSubtitle =>
      'ترجمه‌های موجود را بر اساس عنوان آهنگ و هنرمند پیدا کنید: QQ Music، سپس NetEase و در نهایت با فعال بودن جایگزین LRCLIB. نتیجه کامل‌تر فقط وقتی استفاده می‌شود که همه خطوط ترجمه‌شده قبلی را حفظ کند. خط چینی از رابط کاربری پیروی می‌کند.';

  @override
  String get settingsLyricsExcludeInterface => 'ردکردن زبان رابط کاربری';

  @override
  String get settingsLyricsExcluded => 'زبان‌های دیگر برای رد کردن';

  @override
  String get settingsLyricsExcludedHint =>
      'جدا شده با ویرگول: en, ja, zh-Hans (ساده‌شده)، zh-Hant (سنتی)؛ zh هر دو را حذف می‌کند. برای پاک‌کردن خالی بگذارید.';

  @override
  String get settingsLyricsExcludedInvalid =>
      'کدهای زبان را وارد کنید، مثلاً en, ja, zh-Hans, zh-Hant';

  @override
  String get settingsCanvas => 'Spotify Canvas';

  @override
  String get settingsCanvasSubtitle =>
      'تصویر رسمی حلقه‌ای را هنگام پخش نشان دهید. وقتی موجود نیست یا کاهش حرکت فعال است از تصویر ثابت استفاده کنید.';

  @override
  String get settingsAppleMusicArtist => 'ویدیوهای هنرمند Apple Music';

  @override
  String get settingsAppleMusicArtistSubtitle =>
      'ویدیوهای هنرمند Apple Music را در صورت وجود پخش کن؛ در غیر این صورت عکس اصلی هنرمند Spotify را نگه دار. نام هنرمند را به Apple می‌فرستد.';

  @override
  String get settingsLanguageZhHant => '繁體中文';

  @override
  String get lyricsTranslationUnavailable => 'ترجمه‌ای به این زبان نیست';

  @override
  String get settingsLanguageJa => '日本語';

  @override
  String get homeRefresh => 'تازه‌سازی خانه';

  @override
  String get homeRefreshFailed =>
      'تازه‌سازی نشد. اتصال را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get loginTitle => 'ورود به Spotify';

  @override
  String get loginSubtitle =>
      'یک‌بار در صفحهٔ رسمی Spotify وارد شوید.\nمراحل باقی‌ماندهٔ مجوز خودکار تمام می‌شوند.';

  @override
  String get loginTermsNotice =>
      'ورود به‌عنوان کلاینت رسمی با شرایط استفاده Spotify سازگار نیست. استفاده از حساب دوم را در نظر بگیرید.';

  @override
  String get loginPasswordPrivate => 'نوا به گذرواژهٔ تو دسترسی ندارد';

  @override
  String get loginOfficialPage => 'ورود با صفحه رسمی Spotify';

  @override
  String get loginRemoteDevices =>
      'پس از ورود، دستگاه‌های دیگر Spotify خود را کنترل کنید';

  @override
  String loginSignedInAs(String name) {
    return 'وارد شده به‌عنوان $name';
  }

  @override
  String get loginPlaybackReady => 'پخش کامل آهنگ آماده است';

  @override
  String get loginBack => 'بازگشت';

  @override
  String get loginFailed => 'ورود ناموفق بود';

  @override
  String get webLoginTitle => 'پخش کامل آهنگ: ورود وب';

  @override
  String get webLoginCardTitle => 'پخش کامل آهنگ (ورود از وب)';

  @override
  String get webLoginReady => 'آماده پخش کامل آهنگ‌ها';

  @override
  String get webLoginRequired =>
      'برای فعال‌کردن پخش کامل آهنگ یک‌بار وارد شوید';

  @override
  String get webLoginConsentHint =>
      'اگر صفحه تأیید خواست، برای پایان مجوزدهی Agree را انتخاب کنید. بقیه مراحل خودکار انجام شده‌اند.';

  @override
  String get webLoginPreparing => 'در حال آماده‌سازی اعتبارنامه‌های پخش…';

  @override
  String get webLoginAuthorizing => 'در حال تکمیل مجوز حساب…';

  @override
  String get webLoginFinishing => 'در حال پایان ورود…';

  @override
  String get webLoginBackgroundHint =>
      'وارد شده‌اید. مراحل باقی‌مانده به‌طور خودکار کامل می‌شوند.';

  @override
  String get webLoginSocialHint =>
      'با Google یا Apple ثبت‌نام کرده‌اید؟ اینجا با ایمیل و رمزتان وارد شوید. اگر رمز ندارید، با «رمز را فراموش کرده‌ام» در وب‌سایت Spotify یکی بسازید.';

  @override
  String webLoginOldWebViewHint(String version) {
    return 'WebView سیستم قدیمی است (Chrome $version)، پس صفحه‌های ورود Apple و ارائه‌دهندگان دیگر ممکن است کار نکنند. ابتدا در مرورگرتان برای Spotify رمز بگذارید (اگر ایمیلتان را با Apple پنهان کرده‌اید، از نشانی ساخته‌شده توسط Apple استفاده کنید)، سپس اینجا با ایمیل و رمز وارد شوید. یا «Android System WebView» را در فروشگاه برنامه به‌روز کنید و دوباره تلاش کنید.';
  }

  @override
  String get webLoginSignUp => 'ثبت‌نام در Spotify';

  @override
  String get webLoginBrowserFailed =>
      'صفحه Spotify باز نشد. اتصال خود را بررسی و دوباره تلاش کنید.';

  @override
  String get webLoginSetPassword => 'تنظیم رمز عبور';

  @override
  String get manualLoginEntry => 'ورود دستی';

  @override
  String get manualLoginTitle => 'ورود دستی';

  @override
  String get manualLoginIntro =>
      'اگر صفحه ورود بارگذاری نمی‌شود یا گیر می‌کند (مثلاً هدیونیت خودرو با WebView قدیمی)، در مرورگری که کار می‌کند وارد open.spotify.com شوید، سپس کوکی sp_dc را اینجا کپی کنید. مرورگر کامپیوتر یا گوشی هر دو کار می‌کنند.';

  @override
  String get manualLoginSteps =>
      'Chrome / Edge روی رایانه: پس از ورود به open.spotify.com، کلید F12 را بزن، Application ← Cookies ← https://open.spotify.com را باز کن، sp_dc را پیدا کن و مقدارش را کپی کن. می‌توانی کل رشتهٔ کوکی را هم بچسبانی تا sp_dc از آن جدا شود.';

  @override
  String get manualLoginWarning =>
      'sp_dc نشست واردشده شماست. آن را فقط اینجا بچسبانید و هرگز برای کسی نفرستید. خروج از آن مرورگر ممکن است آن را نامعتبر کند.';

  @override
  String get manualLoginSpDcLabel => 'sp_dc';

  @override
  String get manualLoginSpDcHint => 'مقدار sp_dc یا کل رشته کوکی را بچسبانید';

  @override
  String get manualLoginUaLabel => 'User-Agent (اختیاری)';

  @override
  String get manualLoginUaHint =>
      'در کنسول آن مرورگر navigator.userAgent را اجرا و نتیجه را کپی کنید؛ برای استفاده از نمونه داخلی خالی بگذارید';

  @override
  String get manualLoginSubmit => 'ورود';

  @override
  String get manualLoginInvalidSpDc =>
      'sp_dc معتبری پیدا نشد. لطفاً آنچه چسباندید را بررسی کنید.';

  @override
  String get manualLoginInvalidUa => 'User-Agent باید یک خط متن ASCII باشد';

  @override
  String get manualLoginRejected =>
      'Spotify این sp_dc را رد کرد. شاید منقضی شده یا خروج انجام شده باشد؛ لطفاً دوباره از مرورگر کپی کنید.';

  @override
  String manualLoginFailed(String detail) {
    return 'ورود تمام نشد: $detail';
  }

  @override
  String get webLoginPopupTitle => 'ورود';

  @override
  String get loginBrowserFallback =>
      'مرورگر باز نشد. پیوند ورود کپی شد؛ آن را در مرورگرت بچسبان.';

  @override
  String get loginBrowserTitle => 'ورود را با مرورگرتان کامل کنید';

  @override
  String get loginBrowserSubtitle =>
      'این صفحه پس از ورود و تأیید دسترسی، خودکار ادامه می‌یابد.';

  @override
  String get loginReopen => 'باز کردن دوباره';

  @override
  String get loginLinkCopied => 'پیوند ورود کپی شد';

  @override
  String get loginCopyLink => 'کپی لینک';

  @override
  String get updatesTitle => 'به‌روزرسانی‌های نرم‌افزار';

  @override
  String get updatesChannel => 'کانال به‌روزرسانی';

  @override
  String get updatesChannelHint =>
      'فقط به شمارهٔ ساخت بالاتر می‌روید. تغییر کانال هرگز تنزل نمی‌دهد.';

  @override
  String get updatesChannelRelease => 'انتشار (پایدار)';

  @override
  String get updatesChannelBeta => 'بتا';

  @override
  String get updatesChannelSelfTest => 'خودآزمایی (فقط توسعه‌دهندگان)';

  @override
  String get updatesSelfTestWarningTitle => 'به نسخه‌های خودآزمایی تغییر کند؟';

  @override
  String get updatesSelfTestWarning =>
      'نسخه‌های خودآزمایی به‌صورت خودکار برای هر commit ساخته می‌شوند و کاملاً تأییدنشده‌اند. ممکن است اجرا نشوند، داده از دست بدهند یا تنظیمات را خراب کنند، پس روزانه از آن‌ها استفاده نکنید. نسخه‌ها فقط رو به جلو حرکت می‌کنند: پس از نصب یکی، تا انتشار نسخه‌ای با شماره ساخت بالاتر نمی‌توانید به نسخه انتشار برگردید.';

  @override
  String get updatesSelfTestConfirm => 'توسعه‌دهنده‌ام، به‌هرحال تغییر بده';

  @override
  String updatesBuild(int build) {
    return 'ساخت $build';
  }

  @override
  String get updatesMode => 'ترجیح به‌روزرسانی';

  @override
  String get updatesManual => 'به‌روزرسانی دستی';

  @override
  String get updatesAutomatic => 'دانلود خودکار';

  @override
  String get updatesDisabled => 'بررسی نکن';

  @override
  String get updatesHint =>
      'نسخه‌های جدید را خودکار بررسی کن. حالت خودکار در پس‌زمینه دانلود می‌کند و بدون قطع پخش، منتظر تأیید شما برای نصب می‌ماند.';

  @override
  String get updatesCheck => 'بررسی به‌روزرسانی‌ها';

  @override
  String get updatesChecking => 'در حال بررسی به‌روزرسانی‌ها…';

  @override
  String get updatesCurrent => 'نسخه فعلی';

  @override
  String get updatesUpToDate => 'به‌روز هستی';

  @override
  String get updatesAvailable => 'نسخه جدید موجود است';

  @override
  String get updatesNotes => 'یادداشت‌های انتشار';

  @override
  String get updatesNoNotes => 'یادداشت انتشاری ارائه نشده است.';

  @override
  String get updatesDownload => 'دانلود به‌روزرسانی';

  @override
  String get updatesDownloading => 'در حال دانلود و بررسی…';

  @override
  String get updatesReady => 'به‌روزرسانی آماده است';

  @override
  String get updatesReadyHint =>
      'به‌روزرسانی دانلود و تأیید شده است. نصب برنامه را می‌بندد؛ می‌توانید بعداً در تنظیمات ادامه دهید.';

  @override
  String get updatesAndroidHint =>
      'APK دانلود و تأیید شد. برای بازکردن نصب‌کنندهٔ سیستم تأیید کنید.';

  @override
  String get updatesInstall => 'راه‌اندازی مجدد و نصب';

  @override
  String get updatesInstallApk => 'نصب APK';

  @override
  String get updatesInstalling => 'در حال آماده‌سازی نصب…';

  @override
  String get updatesSkip => 'رد کردن این نسخه';

  @override
  String get updatesLater => 'بعداً';

  @override
  String get updatesPage => 'به‌روزرسانی دستی · صفحهٔ انتشار';

  @override
  String get updatesFailed =>
      'به‌روزرسانی ناموفق بود. دوباره تلاش کنید یا به صفحه انتشار بروید.';

  @override
  String get updatesPermission =>
      'به نوا اجازه دهید برنامه‌های ناشناخته را نصب کند، سپس برگردید و دوباره «نصب APK» را بزنید.';

  @override
  String get updatesUnsupported =>
      'نصب درون‌برنامه‌ای در این پلتفرم در دسترس نیست. برای به‌روزرسانی دستی از صفحه انتشار استفاده کنید.';

  @override
  String get updatesDetails => 'مشاهدهٔ به‌روزرسانی';

  @override
  String get webLoginRegionChecking => 'در حال بررسی منطقه شبکه…';

  @override
  String get webLoginRegionCheckingHint =>
      'پیش از بارگذاری صفحهٔ ورود، محل خروج شبکهٔ شما تأیید می‌شود تا ورود در منطقهٔ پشتیبانی‌نشده ناموفق نباشد.';

  @override
  String get webLoginRegionBlockedTitle =>
      'شبکه شما از چین سرزمین اصلی خارج می‌شود';

  @override
  String get webLoginRegionBlockedBody =>
      'Spotify در چین سرزمین اصلی در دسترس نیست، پس ورود احتمالاً ناموفق یا محدود خواهد بود. پروکسی را روشن کنید، به گره‌ای خارجی بروید و دوباره بررسی کنید.';

  @override
  String get webLoginRegionRecheck => 'بررسی دوباره';

  @override
  String get webLoginRegionForceSkip => 'به هر حال رد کن';

  @override
  String get webLoginRegionSkipThisRun => 'رد کردن بررسی‌ها تا اجرای بعدی';

  @override
  String get settingsAnimDebugSection => 'اشکال‌زدایی انیمیشن (موقت)';

  @override
  String get settingsAnimDebugFooter =>
      'فقط برای این اجرا اعمال می‌شود و با راه‌اندازی مجدد بازنشانی می‌شود. برای پیدا کردن علت افت فریم از آن استفاده کنید: موارد را یکی‌یکی خاموش کنید و ببینید کدام روانش می‌کند.';

  @override
  String get settingsAnimDebugResetAll => 'بازیابی همه';

  @override
  String get settingsAnimDebugAllMotion => 'خاموش‌کردن همه انیمیشن‌های گذار';

  @override
  String get settingsAnimDebugAllMotionSubtitle =>
      'همان «حذف انیمیشن‌ها»ی سیستم: گذارهای رابط کاربری و پس‌زمینهٔ جاری متوقف می‌شوند';

  @override
  String get settingsAnimDebugLyricsLine => 'خاموش کردن انیمیشن تمرکز خط متن';

  @override
  String get settingsAnimDebugLyricsLineSubtitle =>
      'تغییرات مقیاس، تاری و ماتی به‌جای نرم‌شدن، فوری جابه‌جا می‌شوند';

  @override
  String get settingsAnimDebugLyricsScroll =>
      'خاموش کردن پیمایش تغییر خط متن آهنگ';

  @override
  String get settingsAnimDebugLyricsScrollSubtitle =>
      'فهرست هنگام تغییر خط مستقیم به موقعیت می‌پرد، بدون گذار حرکتی';

  @override
  String get settingsAnimDebugLyricsMask => 'خاموش‌کردن ماسک محو لبه متن';

  @override
  String get settingsAnimDebugLyricsMaskSubtitle =>
      'ماسک تمام‌ناحیهٔ خارج از صفحه را که برای محو کردن لبه‌های بالا و پایین استفاده می‌شود حذف می‌کند';

  @override
  String get settingsAnimDebugGlass => 'خاموش کردن تاری پس‌زمینه شیشه‌ای';

  @override
  String get settingsAnimDebugGlassSubtitle =>
      'کارت‌ها و دکمه‌های شیشه‌ای دیگر هر فریم پشتشان را تار نمی‌کنند';

  @override
  String get settingsAnimDebugBackground => 'خاموش کردن پس‌زمینه روان';

  @override
  String get settingsAnimDebugBackgroundSubtitle =>
      'پس‌زمینهٔ متن روی یک قاب ثابت می‌ماند';

  @override
  String get settingsExternalLyricsSection => 'متن خودرو و نوار وضعیت';

  @override
  String get settingsBluetoothLyrics => 'متن آهنگ بلوتوث';

  @override
  String get settingsBluetoothLyricsSubtitle =>
      'وقتی دستگاه صوتی Bluetooth متصل است، عنوان رسانه خط فعلی متن را نشان می‌دهد و هنرمند/آلبوم «آهنگ - هنرمند» را نشان می‌دهند تا نمایشگرهای خودرو متن را خط به خط نشان دهند';

  @override
  String get bluetoothLyricsOff => 'خاموش';

  @override
  String get bluetoothLyricsCar => 'دستگاه‌های خودرو';

  @override
  String get bluetoothLyricsAll => 'همهٔ دستگاه‌ها';

  @override
  String get settingsBluetoothLyricsTranslation => 'شامل ترجمه باشد';

  @override
  String get settingsBluetoothLyricsTranslationSubtitle =>
      'وقتی ترجمه‌ای وجود دارد، عنوان «اصلی / ترجمه» را نشان می‌دهد';

  @override
  String get settingsBluetoothPermission => 'اجازه تشخیص دستگاه Bluetooth';

  @override
  String get settingsBluetoothPermissionSubtitle =>
      'تشخیص دستگاه‌های خودرو به مجوز «دستگاه‌های نزدیک» نیاز دارد';

  @override
  String get settingsBluetoothPermissionGrant => 'اجازه دادن';

  @override
  String get settingsBluetoothDevices => 'دستگاه‌های بلوتوث متصل';

  @override
  String get settingsBluetoothDevicesEmpty =>
      'هیچ دستگاه صوتی بلوتوثی وصل نیست';

  @override
  String get bluetoothDeviceUnnamed => 'دستگاه بدون نام';

  @override
  String get bluetoothDeviceCar =>
      'به‌عنوان دستگاه خودرو شناسایی شد؛ متن به‌صورت خودکار نشان داده می‌شود';

  @override
  String get bluetoothDeviceAll =>
      'متن آهنگ در حالت همهٔ دستگاه‌ها خودکار نمایش داده می‌شود';

  @override
  String get bluetoothDeviceManual => 'نمایش متن آهنگ روی این دستگاه هم';

  @override
  String get settingsFlymeLyrics => 'متن نوار وضعیت Flyme';

  @override
  String get settingsFlymeLyricsSubtitle =>
      'هنگام پخش، خط جاری متن را در نوار وضعیت Meizu Flyme نشان بده';

  @override
  String get settingsLiveLyrics => 'اعلان متن زندهٔ آهنگ';

  @override
  String get settingsLiveLyricsSubtitle =>
      'خط در حال خواندن را هنگام پخش در نوار وضعیت و صفحه قفل نشان می‌دهد. یک اعلان دیگر اضافه می‌کند.';

  @override
  String get settingsLiveLyricsBlocked => 'هنوز مجاز نیست';

  @override
  String get settingsLiveLyricsBlockedSubtitle =>
      'در تنظیمات سیستم، اعلان‌ها و اعلان‌های زنده را برای نوا مجاز کنید.';

  @override
  String get settingsLockScreenLyricsSection => 'متن صفحهٔ قفل';

  @override
  String get settingsIslandLyrics => 'متن صفحه قفل و Dynamic Island';

  @override
  String get settingsIslandLyricsSubtitle =>
      'خط در حال خوانده‌شدن را روی صفحهٔ قفل و در Dynamic Island نشان می‌دهد. پخش را با برنامهٔ باز شروع کن. iOS ممکن است به‌روزرسانی در پس‌زمینه را رد کند؛ آن‌وقت فقط آهنگ و پیشرفت نشان داده می‌شود.';

  @override
  String get settingsIslandLyricsBlockedSubtitle =>
      'Live Activities را برای نوا در تنظیمات اجازه دهید.';

  @override
  String get liveLyricsChannel => 'متن زندهٔ آهنگ';

  @override
  String get audioOutputTitle => 'خروجی صدا در این دستگاه';

  @override
  String get audioOutputSystemDefault => 'پیش‌فرض سیستم';

  @override
  String get audioOutputSelected => 'در حال پخش اینجا';

  @override
  String get audioOutputSystemSwitcher => 'انتخاب دستگاه خروجی';

  @override
  String get audioOutputSystemSwitcherSubtitle =>
      'پنل خروجی سیستم را باز کنید: بلندگوی تلفن، Bluetooth، هدفون سیمی';

  @override
  String get audioOutputSystemUnavailable => 'این سیستم انتخاب‌گر خروجی ندارد';

  @override
  String get audioOutputWebViewNote =>
      'پخش از طریق موتور مرورگر؛ تغییر هنوز پشتیبانی نمی‌شود، از پیش‌فرض سیستم استفاده می‌شود';

  @override
  String playbackEngineCurrent(String engine) {
    return 'موتور پخش: $engine';
  }

  @override
  String get playbackEngineLocal => 'پخش‌کننده محلی';

  @override
  String get playbackEngineWebView => 'WebView (موتور مرورگر)';

  @override
  String get playbackEngineAndroid => 'بومی Android';

  @override
  String get backupTitle => 'پشتیبان پلی‌لیست';

  @override
  String get backupFooter =>
      'آهنگ‌های پسندیده و پلی‌لیست‌های هر حساب را مرور کنید و هر انتخابی را به این حساب وارد کنید.';

  @override
  String get backupUnsyncedTitle => 'همگام‌سازی پلی‌لیست‌های محلی با Spotify';

  @override
  String backupUnsyncedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count پلی‌لیست فقط روی این دستگاه است و هنوز در کتابخانه حساب شما نیست',
      one: '1 پلی‌لیست فقط روی این دستگاه است و هنوز در کتابخانه حساب شما نیست',
    );
    return '$_temp0';
  }

  @override
  String get backupEnable => 'فعال کردن پشتیبان‌گیری پلی‌لیست';

  @override
  String get backupEnableSubtitle =>
      'از حساب این دستگاه به‌صورت خودکار، یا از حساب‌های دیگر از طریق WebView جداگانه پشتیبان بگیرید';

  @override
  String get backupAutoCurrent => 'پشتیبان خودکار از این حساب';

  @override
  String get backupAutoCurrentSubtitle =>
      'تغییرات را فوراً ذخیره کن، به‌جای انتظار برای پشتیبان‌گیری زمان‌بندی‌شده بعدی';

  @override
  String get backupInterval => 'فاصلهٔ پشتیبان‌گیری';

  @override
  String get backupIntervalSubtitle =>
      'دست‌کم 20 دقیقه، برای جلوگیری از محدودیت نرخ سرور';

  @override
  String backupIntervalMinutes(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String backupIntervalHours(int hours) {
    return '$hours ساعت';
  }

  @override
  String backupIntervalDays(int days) {
    return '$days روز';
  }

  @override
  String get backupAddAccount => 'افزودن حساب برای همگام‌سازی';

  @override
  String get backupAddAccountSubtitle =>
      'برای خواندن پلی‌لیست‌های ذخیره‌شده‌اش، در WebView جداگانه وارد open.spotify.com شوید';

  @override
  String get backupSyncToAccount =>
      'همگام‌سازی پلی‌لیست‌های پشتیبان‌گیری‌شده با این حساب';

  @override
  String get backupSyncToAccountSubtitle =>
      'آهنگ‌های پسندیدهٔ حساب‌های علامت‌خورده را در این حساب ادغام کن و پلی‌لیست‌هایشان را همگام کن';

  @override
  String get backupNow => 'همین حالا از همه حساب‌ها پشتیبان بگیر';

  @override
  String get backupNowSubtitle =>
      'آخرین موارد ذخیره‌شده از همهٔ حساب‌ها را بگیر و محلی ذخیره کن';

  @override
  String backupAccountAdded(String title, String liked, String playlists) {
    return 'از «$title» پشتیبان گرفته شد ($liked، $playlists)';
  }

  @override
  String backupAccountAddFailed(String error) {
    return 'افزودن حساب پشتیبان ناموفق بود: $error';
  }

  @override
  String backupSynced(String playlists, String liked) {
    return '$playlists همگام و $liked ادغام شد';
  }

  @override
  String backupImporting(String playlists) {
    return 'در حال وارد کردن $playlists در پس‌زمینه…';
  }

  @override
  String backupImported(String playlists, String liked) {
    return '$playlists وارد و $liked ادغام شد';
  }

  @override
  String get backupSavedAll => 'پلی‌لیست‌های همهٔ حساب‌ها ذخیره شد';

  @override
  String backupSelectedHeader(int selected, int total) {
    return 'پلی‌لیست‌های ذخیره‌شده ($selected از $total انتخاب شده)';
  }

  @override
  String backupImportSelected(int count) {
    return 'واردکردن انتخاب‌شده‌ها ($count)';
  }

  @override
  String get backupBadgePrevious => 'قبلاً وارد شده';

  @override
  String get backupBadgeExternal => 'حساب پشتیبان خارجی';

  @override
  String get backupBadgeCurrent => 'این حساب';

  @override
  String get backupFromThisAccount => 'از این حساب';

  @override
  String get backupPublic => 'عمومی';

  @override
  String get backupNotPublic => 'عمومی نیست';

  @override
  String get backupPublicHint => 'بدون ورود باز می‌شود';

  @override
  String get backupNotPublicHint => 'بدون ورود نمی‌توان آن را باز کرد';

  @override
  String backupTracksNotSaved(String songs) {
    return '$songs (ذخیره نشده)';
  }

  @override
  String backupAccountTitle(String title, String badge) {
    return '$title ($badge)';
  }

  @override
  String backupAccountSubtitle(String liked, String playlists) {
    return '$liked · $playlists ذخیره شده';
  }

  @override
  String get backupIncludeInSync => 'در همگام‌سازی گنجانده شود';

  @override
  String get backupRemoveAccount => 'حذف این حساب پشتیبان';

  @override
  String get backupExitMultiSelect => 'خروج از انتخاب چندگانه';

  @override
  String get backupPickTracksImport => 'آهنگ‌ها را برای وارد کردن انتخاب کنید';

  @override
  String get backupPickTracks => 'آهنگ‌هایی برای ذخیره انتخاب کنید';

  @override
  String backupDialogImportTitle(String name) {
    return 'انتخاب آهنگ‌ها برای وارد کردن · $name';
  }

  @override
  String backupDialogPickTitle(String name) {
    return 'آهنگ‌ها را برای ذخیره انتخاب کنید · $name';
  }

  @override
  String get backupDeselectAll => 'لغو انتخاب همه';

  @override
  String backupSelectedCount(int selected, int total) {
    return '$selected از $total انتخاب شده';
  }

  @override
  String backupImportedAsPlaylist(String songs, String name) {
    return '$songs به‌عنوان پلی‌لیست «$name» وارد شد';
  }

  @override
  String backupImportAsPlaylist(int count) {
    return 'واردکردن به‌عنوان پلی‌لیست ($count)';
  }

  @override
  String get backupImportAsPlaylistShort => 'وارد کردن به‌عنوان پلی‌لیست';

  @override
  String backupLikedMerged(String songs, int added) {
    return '$songs در آهنگ‌های پسندیده ادغام شد ($added جدید)';
  }

  @override
  String backupLikedSaved(String songs, int added) {
    return '$songs ذخیره شد ($added جدید)';
  }

  @override
  String backupMergeLiked(int count) {
    return 'ادغام در آهنگ‌های پسندیده ($count)';
  }

  @override
  String get backupMergeLikedShort => 'ادغام در آهنگ‌های پسندیده';

  @override
  String backupSaveSelected(int count) {
    return 'ذخیرهٔ انتخاب‌شده‌ها ($count)';
  }

  @override
  String get backupLoginTitle => 'وارد حساب Spotify برای پشتیبان‌گیری شوید';

  @override
  String get playlistSyncTitle => 'همگام‌سازی پلی‌لیست‌ها با Spotify';

  @override
  String get playlistSyncIntro =>
      'در نسخه‌های قدیمی، پلی‌لیست‌هایی که ذخیره، ساخته یا از پشتیبان وارد کرده بودید روی این دستگاه می‌ماندند، پس برنامه رسمی و پخش‌کننده وب نمی‌توانستند آن‌ها را ببینند. پلی‌لیست‌های انتخاب‌شده در حساب شما نوشته می‌شوند: پلی‌لیست‌های دیگران به کتابخانه‌تان اضافه و پلی‌لیست‌های خودتان با همان نام دوباره ساخته می‌شوند.';

  @override
  String playlistSyncDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'انجام شد: $count پلی‌لیست با حسابت همگام شد.',
      one: 'انجام شد: 1 پلی‌لیست با حسابت همگام شد.',
    );
    return '$_temp0';
  }

  @override
  String playlistSyncPartial(int done, int failed) {
    return 'انجام شد: $done همگام و $failed ناموفق. می‌توانید ناموفق‌ها را دوباره تلاش کنید.';
  }

  @override
  String get playlistSyncAllDone =>
      'همهٔ پلی‌لیست‌ها از قبل با Spotify همگام‌اند.';

  @override
  String get playlistSyncRunning =>
      'در حال همگام‌سازی — لطفاً این صفحه را باز نگه دارید…';

  @override
  String playlistSyncSelected(int count) {
    return '$count انتخاب شد';
  }

  @override
  String get playlistSyncStart => 'شروع همگام‌سازی';

  @override
  String playlistSyncCreate(String songs) {
    return 'ایجاد در حسابت ($songs)';
  }

  @override
  String get playlistSyncAdd => 'افزودن به کتابخانه';

  @override
  String get playlistSyncStateRunning => 'در حال همگام‌سازی…';

  @override
  String get playlistSyncStateDone => 'همگام‌سازی شد';

  @override
  String playlistSyncStateFailed(String error) {
    return 'ناموفق: $error';
  }

  @override
  String playlistSyncPromptTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلی‌لیست با Spotify همگام نیست',
      one: '1 پلی‌لیست با Spotify همگام نیست',
    );
    return '$_temp0';
  }

  @override
  String get playlistSyncPromptBody =>
      'در نسخه‌های قدیمی‌تر، پلی‌لیست‌هایی که ذخیره، ایجاد یا از پشتیبان وارد می‌کردی روی همین دستگاه می‌ماندند، بنابراین برنامهٔ رسمی و پخش‌کنندهٔ وب نمی‌توانستند آن‌ها را ببینند. ذخیره کردن و حذف از ذخیره‌ها اکنون با حسابت همگام می‌شود و می‌توانی پلی‌لیست‌های باقی‌مانده را همین حالا همگام کنی.\n\nبعداً هم می‌توانی این را در تنظیمات ← ذخیره‌سازی و پشتیبان‌گیری ← پشتیبان‌گیری پلی‌لیست پیدا کنی.';

  @override
  String get playlistSyncPromptLater => 'الان نه';

  @override
  String get playlistSyncPromptGo => 'همگام‌سازی کن';

  @override
  String get playerCanvasPlay => 'پخش Canvas';

  @override
  String get playerCanvasStop => 'توقف Canvas';

  @override
  String playlistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلی‌لیست',
      one: '1 پلی‌لیست',
    );
    return '$_temp0';
  }

  @override
  String likedSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آهنگ پسندیده',
      one: '1 آهنگ پسندیده',
    );
    return '$_temp0';
  }

  @override
  String get authErrorSessionInvalidated =>
      'ورود شما دیگر معتبر نیست. لطفاً دوباره وارد شوید.';

  @override
  String get authErrorSessionExpired =>
      'ورود شما منقضی شده است. لطفاً دوباره وارد شوید.';

  @override
  String get authErrorNetwork =>
      'دسترسی به Spotify ممکن نیست. شبکه یا پروکسی را بررسی کنید.';

  @override
  String authErrorFailed(String detail) {
    return 'ورود ناموفق بود: $detail';
  }

  @override
  String webLoginSaveSessionFailed(String detail) {
    return 'نشست وب ذخیره نشد: $detail';
  }

  @override
  String get webLoginSessionRejected =>
      'Spotify این ورود را رد کرد (HTTP 401). دوباره تلاش کن؛ اگر ادامه داشت، خروجی پروکسی یا VPN تو احتمالاً مسدود است.';

  @override
  String webLoginTlsIntercepted(String detail) {
    return 'تأیید گواهی TLS ناموفق بود، بنابراین دسترسی به Spotify ممکن نیست ($detail). اگر پروکسی یا نرم‌افزار امنیتی HTTPS را رهگیری می‌کند، به آن گواهی عمومی بدهید یا خاموشش کنید.';
  }

  @override
  String webLoginTokenPending(String detail) {
    return 'هنوز توکن وب گرفته نشد ($detail). خودکار دوباره تلاش می‌شود.';
  }

  @override
  String get webLoginPreparationFailed =>
      'پاک کردن کوکی‌های WebView ممکن نشد. لطفاً دوباره تلاش کنید.';

  @override
  String get radioFailed =>
      'راه‌اندازی رادیوی آهنگ ناموفق بود. بعداً دوباره تلاش کنید.';

  @override
  String startupFailed(String stage) {
    return 'راه‌اندازی ناموفق بود: $stage';
  }

  @override
  String startupTimeout(String stage) {
    return '$stage خیلی طول کشیده است. برنامه همچنان تلاش می‌کند و وقتی تمام شود خودش باز می‌شود.';
  }

  @override
  String get startupCopyHint =>
      'تشخیص‌ها را کپی و گزارش کنید، سپس برنامه را ببندید و دوباره باز کنید.';

  @override
  String get startupCopyDiagnostics => 'کپی اطلاعات تشخیصی';

  @override
  String get startupRestart => 'راه‌اندازی مجدد';

  @override
  String get startupRestartHint =>
      'برای تلاش دوباره «راه‌اندازی مجدد» را بزنید. اگر باز هم ناموفق بود، اطلاعات تشخیصی را کپی و گزارش کنید.';

  @override
  String get hyperGlassPresetLarge => 'کارت بزرگ';

  @override
  String get hyperGlassPresetPurple => 'ته‌رنگ بنفش';

  @override
  String get hyperGlassPresetBlue => 'ته‌رنگ آبی';

  @override
  String get hyperGlassPresetBionic => 'شیشهٔ بیونیک';

  @override
  String hyperGlassPreviewHint(String name) {
    return '$name · نگه دارید تا برجستگی شکست نور را حس کنید';
  }

  @override
  String get libraryErrorNotSignedIn =>
      'وارد نشده‌اید، پس چیزی با حساب Spotify شما همگام نمی‌شود.';

  @override
  String libraryErrorRead(String detail) {
    return 'کتابخانه شما خوانده نشد: $detail';
  }

  @override
  String libraryErrorWrite(String detail) {
    return 'همگام‌سازی ناموفق بود: $detail';
  }

  @override
  String libraryErrorBadResponse(String detail) {
    return 'Spotify داده غیرمنتظره‌ای برگرداند: $detail';
  }

  @override
  String libraryErrorPartial(String detail) {
    return 'پلی‌لیست ساخته شد، اما افزودن آهنگ‌هایش ناموفق بود: $detail';
  }

  @override
  String libraryErrorSaveToLibrary(String detail) {
    return 'افزودن به کتابخانه شما ناموفق بود: $detail';
  }

  @override
  String libraryErrorCreatePlaylist(String detail) {
    return 'ساخت پلی‌لیست ناموفق بود: $detail';
  }

  @override
  String libraryErrorAddNewToLibrary(String detail) {
    return 'پلی‌لیست ساخته شد، اما افزودنش به کتابخانه‌تان ناموفق بود: $detail';
  }

  @override
  String backupFailed(String detail) {
    return 'پشتیبان‌گیری ناموفق بود: $detail';
  }

  @override
  String backupAccountFailed(String title, String detail) {
    return 'پشتیبان‌گیری از «$title» ممکن نشد: $detail';
  }

  @override
  String get creditsFailed =>
      'بارگذاری عوامل ناموفق بود. لطفاً دوباره تلاش کنید.';

  @override
  String get lyricsShowTranslation => 'ترجمه';

  @override
  String get lyricsShowPronunciation => 'تلفظ';

  @override
  String get lyricsOptions => 'گزینه‌های متن آهنگ';

  @override
  String get lyricsSource => 'منبع متن آهنگ';

  @override
  String get lyricsSourceAuto => 'خودکار';

  @override
  String get lyricsSourceAutoSubtitle => 'از اولویت تنظیمات پیروی می‌کند';

  @override
  String get lyricsSourceSyllable => 'همگام با کلمه';

  @override
  String get lyricsSourceLine => 'همگام با خط';

  @override
  String get lyricsSourceUnsynced => 'همگام نیست';

  @override
  String get lyricsSourceNone => 'برای این آهنگ متنی نیست';

  @override
  String get lyricsSourceFailed => 'بررسی ممکن نشد';

  @override
  String get lyricsSourceInUse => 'در حال استفاده';

  @override
  String get lyricsRichFeatureTitle => 'متن غنی و تدریجی Apple Music';

  @override
  String get lyricsRichFeatureSubtitle =>
      'پیمایش تدریجی هجاها، بالارفتن فنری، ترازبندی دونفره، آواز پس‌زمینه و متن غنی چندمنبعی را فعال کنید؛ برای متن کلاسیک خاموش کنید';

  @override
  String get lyricsKaraokeTitle => 'کارائوکه کلمه‌به‌کلمه و حرکت غنی';

  @override
  String get lyricsKaraokeSubtitle =>
      'حرکت پرمانند هجاها، بالارفتن فنری، تراز دونفره و صداهای پس‌زمینه را فعال کن؛ برای نمایش خط‌به‌خط خاموش کن';

  @override
  String get lyricsParticlesTitle => 'ذرات کلمه‌به‌کلمه';

  @override
  String get lyricsParticlesSubtitle =>
      'ذرات حروف را جایی که آهنگ الان است شکل می‌دهند. فقط برای متن کلمه‌به‌کلمه';

  @override
  String get lyricsParticlesOff => 'خاموش';

  @override
  String get lyricsParticlesKind => 'نوع ذره';

  @override
  String get lyricsParticlesSpecks => 'ذرات ریز';

  @override
  String get lyricsParticlesSnow => 'برف';

  @override
  String get lyricsParticlesStars => 'ستاره‌ها';

  @override
  String get lyricsParticlesPetals => 'گلبرگ‌ها';

  @override
  String get lyricsParticlesBubbles => 'حباب‌ها';

  @override
  String get lyricsParticlesEmbers => 'جرقه‌ها';

  @override
  String get lyricsParticlesSample => 'بخوانش';

  @override
  String get lyricsPreferRichTitle => 'ترجیح متن غنی کلمه‌به‌کلمه';

  @override
  String get lyricsPreferRichSubtitle =>
      'وقتی منبع اول فقط متن همگام با خط دارد، برای زمان‌بندی هجاها AMLL، QQ Music، NetEase و LRCLIB را همچنان بررسی کنید و بدون وقفه ارتقا دهید';

  @override
  String get lyricsAutoPronunciationTitle => 'نمایش خودکار تلفظ';

  @override
  String get lyricsAutoPronunciationSubtitle =>
      'وقتی در دسترس است، روماجی یا پین‌یین را به‌طور خودکار نمایش بده و تلفظ گمشده را از QQ Music یا NetEase بگیر';

  @override
  String get lyricsAmllMirrorTitle => 'نشانی آینهٔ AMLL TTML';

  @override
  String get lyricsAmllMirrorHint =>
      'پیش‌فرض: آینه شخص ثالث amll-ttml-db.stevexmh.net، با بازگشت به GitHub';

  @override
  String get lyricsAmllMirrorSubtitle =>
      'وقتی خالی باشد، شناسه‌های آهنگ به آینهٔ شخص ثالث amll-ttml-db.stevexmh.net فرستاده می‌شوند (در README مخزن AMLL فهرست شده و از چین اصلی آسان‌تر در دسترس است) و اگر ناموفق بود به مخزن GitHub برمی‌گردد؛ یا پیشوند آینهٔ دیگری یا URL قالبی با جای‌نگهدار trackId وارد کن';

  @override
  String get lyricsAmllMirrorInvalid =>
      'نشانی معتبر http:// یا https:// وارد کنید، یا برای بازنشانی به پیش‌فرض خالی بگذارید';

  @override
  String get lyricsAmllMirrorReset => 'بازنشانی به پیش‌فرض';

  @override
  String get settingsLyricsCacheTtl => 'نگهداری هوشمند حافظه نهان متن آهنگ';

  @override
  String get settingsLyricsCacheTtlSubtitle =>
      'به‌طور پیش‌فرض متن همهٔ آهنگ‌ها را در حافظهٔ نهان نگه دارید؛ آهنگ‌های پخش‌نشده در این بازه را حذف کنید';

  @override
  String settingsLyricsCacheTtlSubtitleWithCount(int count) {
    return 'حافظه متن برای هر آهنگ و حذف موارد پخش‌نشده · $count مورد در حافظه';
  }

  @override
  String settingsLyricsCacheTtlDays(int days) {
    return '$days روز';
  }

  @override
  String get settingsLyricsCacheTtlNever => 'هرگز';

  @override
  String settingsClearLyricsCacheCount(int count) {
    return '$count آهنگ کش‌شده — پس از پاک‌کردن، متن‌ها دوباره گرفته می‌شوند';
  }

  @override
  String get onboardingSkip => 'رد کردن';

  @override
  String get onboardingNext => 'بعدی';

  @override
  String get onboardingBack => 'بازگشت';

  @override
  String get onboardingStart => 'شروع کن';

  @override
  String onboardingStepLabel(int current, int total) {
    return 'گام $current از $total';
  }

  @override
  String get onboardingAppearanceTitle => 'ظاهری را که دوست دارید انتخاب کنید';

  @override
  String get onboardingAppearanceBody =>
      'هر وقت بخواهید می‌توانید پوسته، جنس و رنگ تأکیدی را در تنظیمات تغییر دهید. شیشه نور ملایم، شیشه مات به سبک HyperOS است و هنوز در مرحله بتا قرار دارد.';

  @override
  String get onboardingConnectTitle => 'Spotify Connect';

  @override
  String get onboardingConnectBody =>
      'وقتی روشن باشد، گوشی‌ها، کامپیوترها و بلندگوهای شما با همان حساب می‌توانند نوا را ببینند، پخش را تحویل دهند و همدیگر را کنترل کنند.';

  @override
  String get onboardingConnectStatus => 'این دستگاه';

  @override
  String get onboardingConnectOnline =>
      'در فهرست دستگاه‌ها روی دستگاه‌های دیگر شما نمایش داده می‌شود';

  @override
  String get onboardingConnectPending =>
      'در حال پیوستن به فهرست دستگاه‌ها، کمی صبر کنید';

  @override
  String get onboardingConnectOffline =>
      'الان دسترسی به Spotify ممکن نیست. وقتی آنلاین شوید دوباره تلاش می‌کند';

  @override
  String get onboardingConnectSignedOut =>
      'پس از ورود، این دستگاه در فهرست دستگاه‌های دیگرتان ظاهر می‌شود';

  @override
  String get onboardingConnectOff =>
      'خاموش. دستگاه‌های دیگرتان این دستگاه را نمی‌بینند';

  @override
  String get onboardingPlaybackTitle => 'پخش';

  @override
  String get onboardingPlaybackBody =>
      'حالت تکراری را که نوا با آن شروع می‌کند انتخاب کنید و اینکه وقتی فهرستی تمام می‌شود آهنگ‌های مشابه همچنان پخش شوند یا نه.';

  @override
  String get onboardingLyricsTitle => 'متن آهنگ';

  @override
  String get onboardingLyricsBody =>
      'متن غنی Apple Music برجسته‌سازی کلمه‌به‌کلمه و چیدمان دونفره اضافه می‌کند. به‌طور پیش‌فرض خاموش است و می‌توانید اینجا روشنش کنید. همچنین می‌توانید تراز، اندازه و ترتیب منابع متن آهنگ را انتخاب کنید.';

  @override
  String get onboardingDeviceTitle => 'روی این دستگاه';

  @override
  String get onboardingDeviceBody =>
      'این‌ها فقط روی این دستگاه در دسترس‌اند. اگر لازمشان ندارید رد شوید.';

  @override
  String get onboardingDoneTitle => 'همه‌چیز آماده است';

  @override
  String get onboardingDoneBody =>
      'می‌توانید هر یک از این‌ها را در تنظیمات تغییر دهید. برای گذراندن دوباره این راهنما، تنظیمات، سپس راه‌اندازی، سپس شروع کار را باز کنید.';

  @override
  String get settingsOnboarding => 'شروع کار';

  @override
  String get settingsOnboardingSubtitle =>
      'راهنمای راه‌اندازی اولیه را دوباره مرور کنید';

  @override
  String get superScreenTitle => 'متن فوق‌العاده';

  @override
  String get superScreenIntro =>
      'متن تمام صفحه را پر می‌کند. در کامپیوتر تمام‌صفحه، در گوشی افقی.';

  @override
  String get superScreenOpen => 'باز کردن متن فوق‌العاده';

  @override
  String get superScreenExit => 'بستن متن سوپر';

  @override
  String get superScreenKeepOthers => 'اینجا ببند، نمایشگرهای دیگر را نگه دار';

  @override
  String get superScreenAdjust => 'تنظیم';

  @override
  String get superScreenRotate => 'تلفن را افقی بچرخانید';

  @override
  String get superScreenHelpExit =>
      'برای خروج نگه دارید، یا دوبار بازگشت را بزنید';

  @override
  String get superScreenHelpExitRear => 'برای خروج نگه دار';

  @override
  String get superScreenHelpExitDesktop =>
      'برای خروج Esc را فشار دهید، راست‌کلیک کنید یا طولانی نگه دارید';

  @override
  String get superScreenHelpPause => 'برای توقف دوبار بزنید';

  @override
  String superScreenHelpPauseKeys(String keys) {
    return 'دوبار کلیک کنید یا $keys برای توقف';
  }

  @override
  String get superScreenHelpSkip => 'برای بعدی به چپ و برای قبلی به راست بکشید';

  @override
  String superScreenHelpSkipKeys(String keys) {
    return 'برای بعدی به چپ، برای قبلی به راست بکشید، یا از $keys استفاده کنید';
  }

  @override
  String get superScreenHelpAgain =>
      'یک بار بزن تا این را دوباره در گوشه ببینی';

  @override
  String get superScreenBackAgain => 'برای خروج دوباره بازگشت را فشار دهید';

  @override
  String get superScreenEnter => 'شروع';

  @override
  String get superScreenGuideSkip => 'دیگر نشان نده';

  @override
  String get superScreenReveal => 'واژه‌ها را هنگام خوانده‌شدن نشان بده';

  @override
  String get superScreenRevealSubtitle =>
      'کلماتی که هنوز خوانده نشده‌اند پنهان می‌مانند، خط بعدی هم همین‌طور. فقط برای متن کلمه‌به‌کلمه';

  @override
  String get superScreenShowGuide => 'نمایش کنترل‌ها پیش از باز کردن';

  @override
  String get superScreenOpenApp =>
      'چیزی در نوا پخش کنید تا متن اینجا نمایش داده شود';

  @override
  String get superScreenMinimal => 'مینیمال';

  @override
  String get superScreenMinimalSubtitle =>
      'فقط خط فعلی، هرچه زیر آن است پنهان است';

  @override
  String get superScreenShowPrevious => 'خط قبلی';

  @override
  String get superScreenShowNext => 'خط بعدی';

  @override
  String get superScreenShowTranslation => 'ترجمه';

  @override
  String get superScreenShowTranslationSubtitle =>
      'ابتدا «ترجمه‌های متن جامعه» را در تنظیمات متن روشن کنید';

  @override
  String get superScreenShowCover => 'جلد';

  @override
  String get superScreenShowTitle => 'عنوان و هنرمند';

  @override
  String get superScreenShowProgress => 'نوار پیشرفت';

  @override
  String get superScreenShowClock => 'ساعت';

  @override
  String get superScreenFontScale => 'اندازهٔ متن';

  @override
  String get superScreenWeight => 'ضخامت متن';

  @override
  String get superScreenWeightRegular => 'معمولی';

  @override
  String get superScreenWeightBold => 'پررنگ';

  @override
  String get superScreenAlign => 'ترازبندی';

  @override
  String get superScreenAlignLeft => 'چپ';

  @override
  String get superScreenAlignCenter => 'وسط';

  @override
  String get superScreenAlignRight => 'راست';

  @override
  String get superScreenTextColor => 'رنگ متن';

  @override
  String get superScreenTextColorWhite => 'سفید';

  @override
  String get superScreenTextColorCover => 'جلد';

  @override
  String get superScreenTextColorAccent => 'رنگ تأکیدی';

  @override
  String get superScreenBackground => 'پس‌زمینه';

  @override
  String get superScreenBackgroundFlow => 'جلد شناور';

  @override
  String get superScreenBackgroundColor => 'رنگ جلد';

  @override
  String get superScreenBackgroundBlack => 'سیاه';

  @override
  String get superScreenDim => 'تیره‌کردن پس‌زمینه';

  @override
  String get superScreenMargin => 'حاشیه';

  @override
  String get superScreenAnimation => 'تغییر خط';

  @override
  String get superScreenAnimationSlide => 'لغزشی';

  @override
  String get superScreenAnimationScale => 'بزرگ‌نمایی';

  @override
  String get superScreenAnimationFade => 'محو شدن';

  @override
  String get superScreenAnimationNone => 'هیچ‌کدام';

  @override
  String get superScreenLead => 'زمان‌بندی متن';

  @override
  String get superScreenLeadSubtitle => 'مثبت یعنی زودتر، منفی یعنی دیرتر';

  @override
  String get superScreenDisplays => 'نمایشگرهای دیگر';

  @override
  String get superScreenDisplaysSubtitle =>
      'یکی را روشن کنید تا متن آنجا هم نمایش داده شود';

  @override
  String get superScreenNoDisplays => 'نمایشگر دیگری پیدا نشد';

  @override
  String superScreenDisplayNumber(int number) {
    return 'نمایشگر $number';
  }

  @override
  String get superScreenDisplayRear => 'نمایشگر پشتی';

  @override
  String get superScreenDisplayRefused => 'سیستم این نمایشگر را اجازه نداد';

  @override
  String get superScreenRearInset => 'حاشیه چپ نمایشگر پشتی';

  @override
  String get superScreenRearInsetSubtitle => 'از دوربین‌ها فاصله نگه می‌دارد';

  @override
  String get superScreenRearNote =>
      'قبل از قفل کردن گوشی، نمایشگر پشتی را روشن کنید. اگر سیستم ساعتش را برگرداند، باز کردن نوا دوباره متن آهنگ را نشان می‌دهد.';

  @override
  String get superScreenReset => 'بازنشانی به پیش‌فرض‌ها';

  @override
  String get superScreenStop => 'بستن متن تمام‌صفحه';

  @override
  String superScreenOnDisplay(String name) {
    return 'متن فوق‌العاده روی $name است';
  }

  @override
  String get superScreenNewDisplayTitle =>
      'متن سوپر روی نمایشگر جدید شروع شود؟';

  @override
  String superScreenNewDisplayBody(String name) {
    return '$name تازه وصل شد. متن آهنگ آن نمایشگر را پر می‌کند و این یکی برای کارهای دیگر آزاد می‌ماند.';
  }

  @override
  String get superScreenNewDisplayStart => 'شروع';

  @override
  String get superScreenNewDisplayNever => 'دیگر نپرس';

  @override
  String get superScreenAskNewDisplay => 'هنگام وصل‌شدن نمایشگر بپرس';

  @override
  String get superScreenAskNewDisplaySubtitle =>
      'پیشنهاد شروع متن فوق‌العاده روی آن نمایشگر را می‌دهد';

  @override
  String get superScreenDisplaysDesktop =>
      'متن فقط روی نمایشگرهایی که روشن‌اند نشان داده می‌شود، هم اکنون و هم دفعه بعد، و این یکی برای کارهای دیگر آزاد می‌ماند. با Esc، راست‌کلیک یا نگه داشتن طولانی در آنجا، یا با دکمه TV اینجا خارج شوید. برای استفاده دوباره از این نمایشگر کلید را خاموش کنید.';

  @override
  String get settingsOhosSection => 'فقط HarmonyOS';

  @override
  String get settingsOhosFooter =>
      'فقط آنچه این دستگاه پشتیبانی می‌کند فهرست شده است.';

  @override
  String get ohosHoldingHand => 'دست نگه‌دارنده را دنبال کن';

  @override
  String get ohosHoldingHandSubtitle =>
      'وقتی گوشی در دست چپتان است دکمه‌های پخش به چپ می‌روند';

  @override
  String get ohosDesktopLyrics => 'متن شناور سیستم';

  @override
  String get ohosDesktopLyricsSubtitle =>
      'متن بالای برنامه‌های دیگر شناور می‌شود. اگر آن را بستید، این گزینه را خاموش و دوباره روشن کنید تا برگردد';

  @override
  String get ohosControlCenterLyrics => 'متن آهنگ در کنترل‌های پخش';

  @override
  String get ohosControlCenterLyricsSubtitle =>
      'نمایش متن آهنگ در کنترل‌های پخش سیستم';

  @override
  String get ohosStandLyrics => 'متن هنگام ایستادن';

  @override
  String get ohosStandLyricsSubtitle =>
      'هنگام پخش موسیقی گوشی را سرپا بگذارید تا متن تمام‌صفحه باز شود؛ برش دارید تا بسته شود';

  @override
  String get ohosContinuation => 'ادامه روی دستگاهی دیگر';

  @override
  String get ohosContinuationSubtitle =>
      'از همان موقعیت روی تبلت، رایانه یا تلفن با همان حساب Huawei ادامه دهید';

  @override
  String ohosContinued(String track) {
    return 'ادامهٔ «$track»';
  }

  @override
  String get downloadTrack => 'دانلود';

  @override
  String downloadDownloading(int percent) {
    return 'در حال دانلود… $percent٪';
  }

  @override
  String get downloadDownloaded => 'دانلود شده';

  @override
  String get downloadRemove => 'حذف دانلود';

  @override
  String get downloadFailed => 'دانلود ناموفق بود';

  @override
  String get downloadRetry => 'تلاش دوباره برای دانلود';

  @override
  String get downloadsTitle => 'دانلودشده‌ها';

  @override
  String get downloadsEmptyTitle => 'هنوز آهنگی دانلود نشده';

  @override
  String get downloadsEmptyMessage =>
      'از منوی هر آهنگ «دانلود» را بزنید تا برای پخش آفلاین اینجا نگه داشته شود.';

  @override
  String downloadsTotalSize(String size) {
    return 'حجم کل: $size';
  }

  @override
  String get toastDownloadRemoved => 'دانلود حذف شد';

  @override
  String get settingsPlaybackQuality => 'کیفیت پخش';

  @override
  String get settingsPlaybackQualitySubtitle =>
      'بالا یعنی 256 kbps؛ اگر حساب اجازه ندهد، خودکار با 128 kbps پخش می‌شود';

  @override
  String get settingsDownloadQuality => 'کیفیت دانلود';

  @override
  String get settingsDownloadQualitySubtitle =>
      'کیفیت آهنگ‌هایی که برای پخش آفلاین دانلود می‌شوند';

  @override
  String get settingsQualityHigh => 'بالا (256 kbps)';

  @override
  String get settingsQualityStandard => 'معمولی (128 kbps)';
}
