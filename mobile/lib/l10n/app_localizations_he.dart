// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'Sure Finances';

  @override
  String get commonCancel => 'ביטול';

  @override
  String get commonSave => 'שמירה';

  @override
  String get commonTryAgain => 'ניסיון נוסף';

  @override
  String get commonDelete => 'מחיקה';

  @override
  String get commonAll => 'הכול';

  @override
  String get commonRefresh => 'רענון';

  @override
  String get commonClose => 'סגירה';

  @override
  String get commonUndo => 'ביטול פעולה';

  @override
  String get chatSuggestionNetWorth => 'מה השווי הנקי שלי כרגע?';

  @override
  String get chatSuggestionSpending => 'איך השתנו ההוצאות שלי החודש?';

  @override
  String get chatSuggestionSavings => 'איך אפשר לשפר את שיעור החיסכון שלי?';

  @override
  String get chatSuggestionExpenses => 'מה ההוצאות הגדולות שלי לאחרונה?';

  @override
  String get loginEmailLabel => 'אימייל';

  @override
  String get loginEmailRequired => 'יש להזין אימייל';

  @override
  String get loginEmailInvalid => 'נא להזין כתובת אימייל תקינה';

  @override
  String get loginPasswordLabel => 'סיסמה';

  @override
  String get loginPasswordRequired => 'יש להזין סיסמה';

  @override
  String get loginSignIn => 'כניסה';

  @override
  String get loginSignInWithGoogle => 'כניסה עם Google';

  @override
  String get loginMfaLabel => 'קוד אימות';

  @override
  String get loginApiKeyLabel => 'מפתח API';

  @override
  String get navHome => 'בית';

  @override
  String get navIntro => 'מבוא';

  @override
  String get navAssistant => 'עוזר';

  @override
  String get navMore => 'עוד';

  @override
  String get dashboardSyncError => 'הסנכרון נכשל';

  @override
  String get dashboardSyncFailed => 'הסנכרון נכשל. נא לנסות שוב.';

  @override
  String get dashboardRefreshing => 'מרענן חשבונות…';

  @override
  String get dashboardAccountsUpdated => 'החשבונות עודכנו';

  @override
  String get dashboardSyncing => 'מסנכרן נתונים מהשרת…';

  @override
  String get dashboardSynced => 'מסונכרן';

  @override
  String get dashboardErrorLoadingAccounts => 'לא ניתן היה לטעון את החשבונות';

  @override
  String get dashboardNoAccounts => 'אין עדיין חשבונות';

  @override
  String get dashboardNoAccountsSubtitle =>
      'כדי לראות כאן חשבונות, יש להוסיף אותם באפליקציית האינטרנט.';

  @override
  String get dashboardFilterEmpty => 'אין חשבונות שמתאימים לסינון הנוכחי';

  @override
  String get chatListTitle => 'צ׳אטים';

  @override
  String get chatListNewChat => 'צ׳אט חדש';

  @override
  String get chatListEmpty => 'אין עדיין צ׳אטים';

  @override
  String get chatListEmptySubtitle => 'אפשר להתחיל שיחה עם עוזר ה-AI שלך';

  @override
  String get chatListDeleteTitle => 'מחיקת צ׳אט';

  @override
  String get chatConversationNewTitle => 'שיחה חדשה';

  @override
  String get chatConversationMessageHint => 'אפשר לשאול כל דבר על הכספים שלך…';

  @override
  String chatConversationGreetingWithName(String firstName) {
    return 'היי $firstName, איך אפשר לעזור?';
  }

  @override
  String get chatConversationGreetingNoName => 'היי, איך אפשר לעזור?';

  @override
  String get transactionFormNewTitle => 'תנועה חדשה';

  @override
  String get transactionFormTypeLabel => 'סוג';

  @override
  String get transactionFormTypeExpense => 'הוצאה';

  @override
  String get transactionFormTypeIncome => 'הכנסה';

  @override
  String get transactionFormAmountLabel => 'סכום';

  @override
  String get transactionFormAmountRequired => 'יש להזין סכום';

  @override
  String get transactionFormAmountInvalid => 'נא להזין סכום תקין';

  @override
  String get transactionFormDateLabel => 'תאריך';

  @override
  String get transactionFormNameLabel => 'שם';

  @override
  String get transactionFormCategoryLabel => 'קטגוריה';

  @override
  String get transactionEditTitle => 'עריכת תנועה';

  @override
  String get transactionEditNameLabel => 'שם';

  @override
  String get transactionEditNameRequired => 'יש להזין שם';

  @override
  String get transactionEditNotesLabel => 'הערות';

  @override
  String get transactionEditCategoryLabel => 'קטגוריה';

  @override
  String get transactionEditMerchantLabel => 'בית עסק';

  @override
  String get transactionEditTagsLabel => 'תגיות';

  @override
  String get transactionEditSaving => 'שומר…';

  @override
  String get transactionsListDeleteTitle => 'מחיקת תנועה';

  @override
  String transactionsListDeleteSingleContent(String name) {
    return 'למחוק את \"$name\"?';
  }

  @override
  String get transactionsListDeleteMultiTitle => 'מחיקת תנועות';

  @override
  String get transactionsListDeleteMultiContent => 'למחוק את התנועות שנבחרו?';

  @override
  String get transactionsListEmpty => 'אין תנועות';

  @override
  String get transactionsListAuthFailed => 'האימות נכשל: יש להיכנס שוב';

  @override
  String get transactionsListNoTransactionsYet => 'אין עדיין תנועות';

  @override
  String get transactionsListEmptyAddFirst =>
      'להוספת התנועה הראשונה יש להקיש על +';

  @override
  String get transactionsListNoCategoryMatch => 'אין תנועות בקטגוריה הזו';

  @override
  String get transactionsListRetry => 'ניסיון נוסף';

  @override
  String get transactionsListDeletedSuccess => 'התנועה נמחקה';

  @override
  String get transactionsListSingleDeleteFailed => 'מחיקת התנועה נכשלה';

  @override
  String transactionsListDeletedMulti(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תנועות נמחקו',
      two: 'שתי תנועות נמחקו',
      one: 'תנועה אחת נמחקה',
    );
    return '$_temp0';
  }

  @override
  String get transactionsListDeleteFailed => 'מחיקת התנועות נכשלה';

  @override
  String get transactionsListDeleteNoToken => 'המחיקה נכשלה: אין טוקן גישה';

  @override
  String get transactionsListUndoTitle => 'ביטול פעולה בתנועה';

  @override
  String get transactionsListUndoRemovePending => 'להסיר את התנועה הממתינה?';

  @override
  String get transactionsListUndoRestoreConfirm => 'לשחזר את התנועה?';

  @override
  String get transactionsListUndoPendingRemoved => 'התנועה הממתינה הוסרה';

  @override
  String get transactionsListUndoRestored => 'התנועה שוחזרה';

  @override
  String get transactionsListUndoFailed => 'ביטול הפעולה נכשל';

  @override
  String get settingsSectionDisplay => 'תצוגה';

  @override
  String get settingsSectionConnection => 'חיבור';

  @override
  String get settingsSectionDataManagement => 'ניהול נתונים';

  @override
  String get settingsSectionSecurity => 'אבטחה';

  @override
  String get settingsSectionDangerZone => 'אזור מסוכן';

  @override
  String get settingsThemeLabel => 'ערכת נושא';

  @override
  String get settingsThemeSystem => 'לפי המערכת';

  @override
  String get settingsThemeLight => 'בהיר';

  @override
  String get settingsThemeDark => 'כהה';

  @override
  String get settingsProxyHeadersLabel => 'כותרות פרוקסי מותאמות אישית';

  @override
  String get settingsPrivacyHideAmountsLabel => 'הסתרת סכומים';

  @override
  String get settingsPrivacyHideAmountsContent =>
      'הסתרת סכומי כסף בכל האפליקציה';

  @override
  String get settingsBiometricLabel => 'נעילה ביומטרית';

  @override
  String get settingsBiometricEnable => 'להפעיל נעילה ביומטרית?';

  @override
  String get settingsBiometricEnableContent =>
      'יידרש אימות ביומטרי בחזרה לאפליקציה.';

  @override
  String get settingsCheckForUpdates => 'בדיקת עדכונים';

  @override
  String get settingsUpdateAvailableTitle => 'יש עדכון זמין';

  @override
  String settingsUpdateAvailableContent(String version) {
    return 'גרסה $version זמינה. לעדכן עכשיו?';
  }

  @override
  String get settingsUpdateNewerVersionFallback => 'חדשה יותר';

  @override
  String get settingsUpdateNow => 'עדכון עכשיו';

  @override
  String get settingsNoUpdateAvailable => 'הגרסה העדכנית ביותר כבר מותקנת.';

  @override
  String get settingsUpdateError => 'לא ניתן היה לבדוק אם יש עדכונים.';

  @override
  String get settingsClearDataTitle => 'ניקוי כל הנתונים';

  @override
  String get settingsClearDataContent =>
      'כל הנתונים השמורים במטמון המקומי יוסרו. הנתונים שלך בשרת לא יושפעו.';

  @override
  String get settingsClearData => 'ניקוי נתונים';

  @override
  String get settingsClearDataSuccess => 'הנתונים המקומיים נוקו';

  @override
  String get settingsDeleteAccountTitle => 'מחיקת חשבון';

  @override
  String get settingsDeleteAccount => 'מחיקת חשבון';

  @override
  String get settingsSignOutTitle => 'יציאה';

  @override
  String get settingsSignOutContent => 'לצאת מהחשבון?';

  @override
  String get settingsSignOut => 'יציאה';

  @override
  String get settingsDebugLogs => 'יומני ניפוי שגיאות';

  @override
  String get ssoOnboardingTitle => 'חיבור החשבון שלך';

  @override
  String get ssoOnboardingTabLink => 'חשבון קיים';

  @override
  String get ssoOnboardingTabCreate => 'חשבון חדש';

  @override
  String get ssoOnboardingFirstNameLabel => 'שם פרטי';

  @override
  String get ssoOnboardingLastNameLabel => 'שם משפחה';

  @override
  String get ssoOnboardingLinkButton => 'חיבור חשבון';

  @override
  String get ssoOnboardingCreateButton => 'יצירת חשבון';

  @override
  String get ssoOnboardingAcceptInvitation => 'אישור ההזמנה';

  @override
  String get calendarTitle => 'לוח שנה לחשבון';

  @override
  String get calendarAccountTypeSection => 'סוג חשבון';

  @override
  String get calendarSegmentAssets => 'נכסים';

  @override
  String get calendarSegmentLiabilities => 'התחייבויות';

  @override
  String get calendarSelectAccount => 'בחירת חשבון';

  @override
  String get calendarMonthlyChange => 'שינוי חודשי';

  @override
  String get calendarNoTransactions => 'אין תנועות ביום הזה';

  @override
  String get moreCalendar => 'לוח שנה לחשבון';

  @override
  String get moreCalendarSubtitle => 'שינויים חודשיים ביתרה לפי חשבון';

  @override
  String get moreRecentTransactions => 'תנועות אחרונות';

  @override
  String get moreRecentTransactionsSubtitle => 'התנועות האחרונות מכל החשבונות';

  @override
  String get biometricTitle => 'האפליקציה נעולה';

  @override
  String get biometricSubtitle => 'נדרש אימות כדי להמשיך';

  @override
  String get biometricUnlock => 'ביטול נעילה';

  @override
  String get biometricAuthenticating => 'מאמת…';

  @override
  String get biometricLogOut => 'יציאה';

  @override
  String get backendConfigTitle => 'תצורה';

  @override
  String get backendConfigSubtitle => 'עדכון כתובת שרת Sure';

  @override
  String get backendConfigExampleUrlsLabel => 'כתובות לדוגמה';

  @override
  String get backendConfigUrlLabel => 'כתובת שרת Sure';

  @override
  String get backendConfigUrlHint => 'https://app.sure.am';

  @override
  String get backendConfigProxyHeadersLabel => 'כותרות פרוקסי מותאמות אישית';

  @override
  String get backendConfigProxyHeadersSubtitle =>
      'כותרות אופציונליות לפרוקסי הפוך או לשער אימות';

  @override
  String backendConfigProxyHeadersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count כותרות הוגדרו',
      two: 'שתי כותרות הוגדרו',
      one: 'כותרת אחת הוגדרה',
    );
    return '$_temp0';
  }

  @override
  String get backendConfigTesting => 'בודק…';

  @override
  String get backendConfigTestButton => 'בדיקת חיבור';

  @override
  String get backendConfigContinueButton => 'המשך';

  @override
  String get backendConfigChangeHint => 'אפשר לשנות זאת בהמשך בהגדרות.';

  @override
  String get recentTransactionsTitle => 'תנועות אחרונות';

  @override
  String get recentTransactionsEmpty => 'אין תנועות';

  @override
  String get recentTransactionsDisplayLimit => 'כמות להצגה';

  @override
  String recentTransactionsShowN(int count) {
    return 'הצגת $count';
  }

  @override
  String get recentTransactionsPullToRefresh => 'משיכה למטה לרענון';

  @override
  String get logViewerTitle => 'יומני ניפוי שגיאות';

  @override
  String get logViewerFilterAll => 'הכול';

  @override
  String get logViewerFilterInfo => 'מידע';

  @override
  String get logViewerFilterWarning => 'אזהרה';

  @override
  String get logViewerFilterError => 'שגיאה';

  @override
  String get logViewerFilterDebug => 'ניפוי';

  @override
  String get logViewerAutoScrollEnable => 'הפעלת גלילה אוטומטית';

  @override
  String get logViewerAutoScrollDisable => 'כיבוי גלילה אוטומטית';

  @override
  String get logViewerCopyLogs => 'העתקת היומנים';

  @override
  String get logViewerClearLogs => 'ניקוי היומנים';

  @override
  String get logViewerLogsCopied => 'היומנים הועתקו ללוח';

  @override
  String get logViewerEmpty => 'אין עדיין רשומות ביומן';

  @override
  String get connectivityOffline => 'אין חיבור לאינטרנט';

  @override
  String connectivityPendingSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תנועות ממתינות לסנכרון',
      two: 'שתי תנועות ממתינות לסנכרון',
      one: 'תנועה אחת ממתינה לסנכרון',
    );
    return '$_temp0';
  }

  @override
  String get connectivitySyncNow => 'סנכרון עכשיו';

  @override
  String get proxyHeadersAddHeader => 'הוספת כותרת';

  @override
  String get proxyHeadersNameLabel => 'שם הכותרת';

  @override
  String get proxyHeadersNameHint => 'X-Auth-Token';

  @override
  String get proxyHeadersValueLabel => 'ערך הכותרת';

  @override
  String get proxyHeadersRemove => 'הסרת כותרת';

  @override
  String get accountDetailRefreshTooltip => 'רענון פרטי החשבון';

  @override
  String get accountDetailRecentBalanceHistory => 'היסטוריית היתרה לאחרונה';

  @override
  String get accountDetailTopHoldings => 'אחזקות מובילות';

  @override
  String get accountDetailHoldingFallback => 'אחזקה';

  @override
  String accountDetailCashChip(String amount) {
    return 'מזומן: $amount';
  }

  @override
  String get biometricLockFailedRetry =>
      'האימות נכשל. לניסיון נוסף יש להקיש על \"ביטול נעילה\".';

  @override
  String get settingsBiometricVerifyReason =>
      'נדרש אימות ביומטרי כדי להפעיל את נעילת האפליקציה';

  @override
  String get settingsBiometricFailed => 'האימות הביומטרי נכשל.';

  @override
  String get settingsUpdateOpenStoreError => 'לא ניתן לפתוח את הקישור לחנות';

  @override
  String get settingsClearDataFailed => 'ניקוי הנתונים המקומיים נכשל.';

  @override
  String get settingsClearDataSuccessDetailed =>
      'הנתונים המקומיים נוקו בהצלחה. לסנכרון מהשרת יש למשוך למטה לרענון.';

  @override
  String get settingsContactOpenLinkError => 'לא ניתן לפתוח את הקישור';

  @override
  String get settingsResetAccountContent =>
      'איפוס החשבון ימחק את כל החשבונות, הקטגוריות, בתי העסק, התגיות ושאר הנתונים שלך, אבל חשבון המשתמש עצמו יישאר.\n\nאי אפשר לבטל את הפעולה. להמשיך?';

  @override
  String get settingsResetAccount => 'איפוס חשבון';

  @override
  String get settingsResetAccountInitiated =>
      'איפוס החשבון התחיל. זה עשוי לקחת רגע.';

  @override
  String get settingsResetAccountFailed => 'איפוס החשבון נכשל';

  @override
  String get settingsDeleteAccountConfirmContent =>
      'מחיקת החשבון תסיר לצמיתות את כל הנתונים שלך, ואי אפשר לבטל אותה.\n\nלמחוק את החשבון?';

  @override
  String get settingsDeleteAccountFailed => 'מחיקת החשבון נכשלה';

  @override
  String get settingsProxyHeadersNote =>
      'האפליקציה שולחת את הכותרות עם בקשות ה-API. ייתכן שדפי SSO בדפדפן חיצוני לא יקבלו אותן.';

  @override
  String get settingsProxyHeadersSaved => 'כותרות הפרוקסי נשמרו';

  @override
  String get settingsProxyHeadersSaveFailed => 'שמירת כותרות הפרוקסי נכשלה.';

  @override
  String settingsAppVersion(String version) {
    return 'גרסת האפליקציה: $version';
  }

  @override
  String get settingsCheckForUpdatesSubtitle => 'בדיקה אם קיימת גרסה חדשה יותר';

  @override
  String get settingsContactUs => 'יצירת קשר';

  @override
  String get settingsDebugLogsSemantics => 'פתיחת יומני ניפוי השגיאות';

  @override
  String get settingsDebugLogsSubtitle => 'צפייה ביומני האבחון של האפליקציה';

  @override
  String get settingsGroupByAccountType => 'קיבוץ לפי סוג חשבון';

  @override
  String get settingsGroupByAccountTypeSubtitle =>
      'קיבוץ החשבונות לפי סוג (קריפטו, בנק וכו׳)';

  @override
  String get settingsProxyHeadersTileTitle => 'כותרות פרוקסי מותאמות אישית';

  @override
  String get settingsProxyHeadersTileSubtitleEmpty =>
      'כותרות אופציונליות לפרוקסי הפוך או לשער אימות';

  @override
  String settingsProxyHeadersTileSubtitleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count כותרות הוגדרו',
      two: 'שתי כותרות הוגדרו',
      one: 'כותרת אחת הוגדרה',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearDataTileSubtitle =>
      'הסרת כל התנועות והחשבונות השמורים במטמון';

  @override
  String get settingsResetAccountTileSubtitle =>
      'מחיקת כל החשבונות, הקטגוריות, בתי העסק והתגיות, בלי למחוק את חשבון המשתמש';

  @override
  String get settingsDeleteAccountTileSubtitle =>
      'הסרה לצמיתות של כל הנתונים שלך. אי אפשר לבטל את הפעולה.';

  @override
  String get settingsUserFallback => 'משתמש';

  @override
  String chatListDeleteMultiContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'למחוק $count צ׳אטים? אי אפשר לבטל את הפעולה.',
      two: 'למחוק שני צ׳אטים? אי אפשר לבטל את הפעולה.',
      one: 'למחוק צ׳אט אחד? אי אפשר לבטל את הפעולה.',
    );
    return '$_temp0';
  }

  @override
  String get chatListDeletedSuccess => 'הצ׳אטים נמחקו';

  @override
  String get chatListDeleteFailed => 'מחיקת הצ׳אטים נכשלה';

  @override
  String get chatListIncomplete =>
      'ייתכן שחסרים צ׳אטים. טעינת הרשימה לא הושלמה.';

  @override
  String get chatListError => 'לא ניתן היה לטעון את הצ׳אטים';

  @override
  String get chatListJustNow => 'ממש עכשיו';

  @override
  String chatListDeleteSingleContent(String title) {
    return 'למחוק את \"$title\"?';
  }

  @override
  String get loginSignUpOpenError => 'לא ניתן לפתוח את דף ההרשמה';

  @override
  String get loginApiKeyDialogTitle => 'כניסה עם מפתח API';

  @override
  String get loginApiKeyDialogBody => 'נא להזין מפתח API כדי להיכנס.';

  @override
  String get loginApiKeyInvalid => 'מפתח API לא תקין';

  @override
  String get loginApiKeySignIn => 'כניסה';

  @override
  String get loginDemoOrSignUpPrefix => 'חשבון הדגמה או ';

  @override
  String get loginSignUpLink => 'הרשמה';

  @override
  String get loginSignUpSuffix => '!';

  @override
  String get loginMfaInfo => 'אימות דו-שלבי פעיל. נא להזין את הקוד.';

  @override
  String get loginMfaCodeRequired => 'נא להזין קוד אימות';

  @override
  String get loginOrDivider => 'או';

  @override
  String get loginServerUrlHeading => 'כתובת שרת Sure:';

  @override
  String get loginApiKeyLoginButton => 'כניסה עם מפתח API';

  @override
  String get loginBackendSettingsTooltip => 'הגדרות שרת';

  @override
  String get transactionEditSessionExpired =>
      'תוקף ההתחברות פג. יש להיכנס שוב.';

  @override
  String get transactionEditUpdated => 'התנועה עודכנה';

  @override
  String get transactionEditUpdateFailed => 'עדכון התנועה נכשל';

  @override
  String transactionEditNameMaxLength(int max) {
    return 'השם יכול להכיל עד $max תווים';
  }

  @override
  String get transactionEditNameInvalidChars => 'השם כולל תווים שאינם נתמכים';

  @override
  String transactionEditNotesMaxLength(int max) {
    return 'ההערות יכולות להכיל עד $max תווים';
  }

  @override
  String get transactionEditNotesInvalidChars =>
      'ההערות כוללות תווים שאינם נתמכים';

  @override
  String get transactionEditNoCategory => 'ללא קטגוריה';

  @override
  String get transactionEditCurrentCategory => 'הקטגוריה הנוכחית';

  @override
  String get transactionEditNoMerchant => 'ללא בית עסק';

  @override
  String get transactionEditCurrentMerchant => 'בית העסק הנוכחי';

  @override
  String get transactionEditNoTags => 'אין תגיות זמינות';

  @override
  String get transactionEditUnknownTag => 'תגית לא מוכרת';

  @override
  String get transactionEditSyncedOnly =>
      'בנייד אפשר לערוך רק תנועות שסונכרנו.';

  @override
  String get transactionEditCategoryHelper => 'בחירת קטגוריה חלופית';

  @override
  String get transactionEditMerchantHelper => 'בחירת בית עסק חלופי';

  @override
  String get transactionFormSessionExpired =>
      'תוקף ההתחברות פג. יש להיכנס שוב.';

  @override
  String get transactionFormAmountRequiredPrompt => 'נא להזין סכום';

  @override
  String get transactionFormAmountInvalidNumber => 'נא להזין מספר תקין';

  @override
  String get transactionFormAmountTooSmall => 'הסכום חייב להיות גדול מ-0';

  @override
  String get transactionFormCreateSuccessOnline => 'התנועה נוצרה בהצלחה';

  @override
  String get transactionFormCreateSuccessOffline =>
      'התנועה נשמרה (תסונכרן כשיהיה חיבור)';

  @override
  String get transactionFormCreateFailed => 'יצירת התנועה נכשלה';

  @override
  String transactionFormGenericError(String error) {
    return 'שגיאה: $error';
  }

  @override
  String get transactionFormLess => 'פחות';

  @override
  String get transactionFormMore => 'עוד';

  @override
  String get transactionFormDateHelper => 'לא חובה (ברירת מחדל: היום)';

  @override
  String get transactionFormNameHelper => 'לא חובה (ברירת מחדל: SureApp)';

  @override
  String get transactionFormCategoryLoading => 'טוען קטגוריות…';

  @override
  String get transactionFormCategoryHelper => 'לא חובה';

  @override
  String get transactionFormNoCategory => 'ללא קטגוריה';

  @override
  String get transactionFormCreateButton => 'יצירת תנועה';

  @override
  String get transactionFormAmountHelper => 'חובה';

  @override
  String get logViewerClearConfirm => 'לנקות את כל היומנים?';

  @override
  String get logViewerClear => 'ניקוי';

  @override
  String get chatConversationEditTitle => 'עריכת כותרת';

  @override
  String get chatConversationTitleLabel => 'כותרת הצ׳אט';

  @override
  String get chatConversationRefreshTooltip => 'רענון';

  @override
  String get chatConversationLoadError => 'לא ניתן היה לטעון את הצ׳אט';

  @override
  String get navEnableAiChatTitle => 'להפעיל צ׳אט AI?';

  @override
  String get navEnableAiChatContent =>
      'צ׳אט ה-AI כבוי כרגע בהגדרות החשבון שלך. להפעיל אותו עכשיו?';

  @override
  String get navEnableAiChatNotNow => 'לא עכשיו';

  @override
  String get navEnableAiChatConfirm => 'הפעלת AI';

  @override
  String get navEnableAiChatFailed => 'לא ניתן להפעיל את ה-AI כרגע.';

  @override
  String get transactionsListEditTooltip => 'עריכת תנועה';

  @override
  String get connectivitySignInToSync => 'כדי לסנכרן תנועות יש להיכנס לחשבון';

  @override
  String get connectivitySyncSuccess => 'התנועות סונכרנו בהצלחה';

  @override
  String get connectivitySyncFailed => 'סנכרון התנועות נכשל. נא לנסות שוב.';

  @override
  String get connectivityAuthFailed => 'לא ניתן לבצע אימות. נא לנסות שוב.';

  @override
  String ssoOnboardingSignedInAs(String email) {
    return 'החשבון המחובר: $email';
  }

  @override
  String get ssoOnboardingGoogleVerified => 'חשבון Google אומת';

  @override
  String get ssoOnboardingLinkCredentialsNote =>
      'נא להזין את פרטי החשבון הקיים כדי לחבר אותו לכניסה עם Google.';

  @override
  String get ssoOnboardingPendingInvitationNote =>
      'יש לך הזמנה ממתינה. אישור ההזמנה יצרף אותך למשק בית קיים.';

  @override
  String get ssoOnboardingCreateIdentityNote =>
      'יצירת חשבון חדש באמצעות זהות Google שלך.';

  @override
  String get ssoOnboardingFirstNameRequired => 'יש להזין שם פרטי';

  @override
  String get ssoOnboardingLastNameRequired => 'יש להזין שם משפחה';

  @override
  String get backendConfigTimeout =>
      'החיבור ארך זמן רב מדי. נא לבדוק את הכתובת ולנסות שוב.';

  @override
  String get backendConfigSuccess => 'החיבור הצליח!';

  @override
  String backendConfigServerError(int code) {
    return 'השרת החזיר את הסטטוס $code. נא לוודא שזהו שרת Sure.';
  }

  @override
  String backendConfigConnectionFailed(String error) {
    return 'החיבור נכשל: $error';
  }

  @override
  String backendConfigSaveFailed(String error) {
    return 'שמירת הכתובת נכשלה: $error';
  }

  @override
  String get backendConfigUrlRequired => 'נא להזין כתובת שרת';

  @override
  String get backendConfigUrlScheme =>
      'הכתובת חייבת להתחיל ב-http://\u200E או ב-https://\u200E';

  @override
  String get backendConfigUrlInvalid => 'נא להזין כתובת תקינה';

  @override
  String get backendConfigHeadersHelp =>
      'האפליקציה שולחת את הכותרות עם בקשות ה-API. ייתכן שדפי SSO בדפדפן חיצוני לא יקבלו אותן.';

  @override
  String get recentTransactionsUnknownAccount => 'חשבון לא מוכר';

  @override
  String get accountDetailUnavailable => 'פרטי החשבון אינם זמינים כרגע';

  @override
  String chatListMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'לפני $minutes דק׳',
      two: 'לפני שתי דקות',
      one: 'לפני דקה',
    );
    return '$_temp0';
  }

  @override
  String chatListHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'לפני $hours שעות',
      two: 'לפני שעתיים',
      one: 'לפני שעה',
    );
    return '$_temp0';
  }

  @override
  String chatListDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'לפני $days ימים',
      two: 'לפני יומיים',
      one: 'לפני יום',
    );
    return '$_temp0';
  }

  @override
  String get chatConversationStartFailed =>
      'לא ניתן היה להתחיל שיחה. נא לנסות שוב.';

  @override
  String get moreBudgets => 'תקציבים';

  @override
  String get moreBudgetsSubtitle => 'תקציב מול הוצאות בפועל לפי קטגוריה';

  @override
  String get budgetsTitle => 'תקציבים';

  @override
  String get budgetsPreviousMonth => 'החודש הקודם';

  @override
  String get budgetsNextMonth => 'החודש הבא';

  @override
  String get budgetsBudgeted => 'מתוקצב';

  @override
  String get budgetsActual => 'בפועל';

  @override
  String get budgetsRemaining => 'נותר';

  @override
  String get budgetsIncome => 'הכנסות';

  @override
  String budgetsExpectedIncome(String amount) {
    return 'צפוי: $amount';
  }

  @override
  String budgetsOfAmount(String amount) {
    return 'מתוך $amount';
  }

  @override
  String budgetsAmountLeft(String amount) {
    return 'נותרו $amount';
  }

  @override
  String budgetsOverBy(String amount) {
    return 'חריגה של $amount';
  }

  @override
  String budgetsRolledOver(String amount) {
    return 'בתוספת $amount מהחודש הקודם';
  }

  @override
  String get budgetsSharedBudget => 'תקציב משותף';

  @override
  String get budgetsNoLimit => 'ללא תקציב';

  @override
  String get budgetsCategoriesTitle => 'קטגוריות';

  @override
  String budgetsFilterOverBudget(int count) {
    return 'חריגה מהתקציב ($count)';
  }

  @override
  String get budgetsOverBudget => 'חריגה מהתקציב';

  @override
  String get budgetsNearLimit => 'קרוב לתקרה';

  @override
  String budgetsBudgetNumber(int number) {
    return 'תקציב $number';
  }

  @override
  String budgetsNoBudgetTitle(String month) {
    return 'אין תקציב עבור $month';
  }

  @override
  String get budgetsNoBudgetMessage =>
      'תקציבים נוצרים ב-Sure בדפדפן. כדי להגדיר תקציב לחודש הזה, יש לפתוח שם את \"תקציבים\".';

  @override
  String get budgetsNotSetUpMessage =>
      'עדיין לא הוגדרו תקרות הוצאה לחודש הזה. אפשר להגדיר אותן ב-Sure בדפדפן.';

  @override
  String get budgetsNoCategories => 'אין החודש קטגוריות מתוקצבות או הוצאות.';

  @override
  String get budgetsOfflineTitle => 'אין חיבור לאינטרנט';

  @override
  String get budgetsOfflineMessage =>
      'כדי לטעון את תקציב החודש יש להתחבר לאינטרנט.';

  @override
  String get budgetsOfflineCached => 'אין חיבור. מוצגים הנתונים שנטענו קודם.';

  @override
  String get budgetsRefreshFailed => 'הרענון נכשל. מוצגים הנתונים שנטענו קודם.';

  @override
  String get budgetsLoadFailed => 'לא ניתן היה לטעון את התקציבים';

  @override
  String get budgetsSessionExpired => 'תוקף ההתחברות פג. יש להיכנס שוב.';

  @override
  String budgetCategoryTransactionsEmpty(String month) {
    return 'אין תנועות בקטגוריה הזו עבור $month.';
  }

  @override
  String get budgetCategoryTransactionsLoadMore => 'טעינת עוד';

  @override
  String get budgetCategoryTransactionsLoadFailed =>
      'לא ניתן היה לטעון את התנועות';

  @override
  String get moreCashFlow => 'תזרים מזומנים';

  @override
  String get moreCashFlowSubtitle => 'הכנסות, הוצאות וחיסכון לפי קטגוריה';

  @override
  String get cashFlowTitle => 'תזרים מזומנים';

  @override
  String get cashFlowPeriodCurrentMonth => 'החודש';

  @override
  String get cashFlowPeriodLastMonth => 'החודש שעבר';

  @override
  String get cashFlowPeriodLast30Days => '30 הימים האחרונים';

  @override
  String get cashFlowPeriodLast90Days => '90 הימים האחרונים';

  @override
  String get cashFlowPeriodCurrentYear => 'מתחילת השנה';

  @override
  String get cashFlowPeriodLast365Days => '365 הימים האחרונים';

  @override
  String get cashFlowIncome => 'הכנסות';

  @override
  String get cashFlowExpenses => 'הוצאות';

  @override
  String get cashFlowNetSavings => 'חיסכון נטו';

  @override
  String cashFlowSavingsRate(String rate) {
    return 'שיעור חיסכון: $rate';
  }

  @override
  String get cashFlowExpensesByCategory => 'הוצאות לפי קטגוריה';

  @override
  String get cashFlowIncomeByCategory => 'הכנסות לפי קטגוריה';

  @override
  String cashFlowShareOfExpenses(String percent) {
    return '$percent מההוצאות';
  }

  @override
  String cashFlowShareOfIncome(String percent) {
    return '$percent מההכנסות';
  }

  @override
  String get cashFlowEmpty => 'אין הכנסות או הוצאות בתקופה הזו';

  @override
  String get cashFlowEmptySubtitle =>
      'אפשר לבחור תקופה אחרת או למשוך למטה לרענון.';

  @override
  String get cashFlowNoExpenses => 'אין הוצאות בתקופה הזו';

  @override
  String get cashFlowNoIncome => 'אין הכנסות בתקופה הזו';

  @override
  String get cashFlowLoadFailed => 'לא ניתן היה לטעון את תזרים המזומנים';

  @override
  String get cashFlowOffline =>
      'אין חיבור לאינטרנט. תזרים המזומנים מחושב בשרת Sure שלך, ולכן נדרש חיבור.';

  @override
  String get cashFlowOutdated => 'לא עדכני';

  @override
  String get cashFlowTransactionsEmpty => 'אין תנועות בתקופה הזו';

  @override
  String get cashFlowTransactionsLoadFailed => 'לא ניתן היה לטעון את התנועות';

  @override
  String get splitBadge => 'מפוצלת';

  @override
  String get splitSectionTitle => 'רשומות הפיצול';

  @override
  String get splitSectionDescription => 'התנועה פוצלה לרשומות הבאות.';

  @override
  String get splitChildTitle => 'חלק מפיצול';

  @override
  String get splitChildDescription =>
      'הרשומה הזאת היא חלק מתנועה מפוצלת. כדי לשנות אותה יש לערוך את הפיצול.';

  @override
  String get splitChildEditLocked =>
      'אי אפשר לערוך רשומות פיצול ישירות. יש להשתמש ב\"עריכת פיצול\" שלמטה.';

  @override
  String get splitStatusUnknownLocked =>
      'בודק אם התנועה מפוצלת. השדות יישארו נעולים עד לסיום הבדיקה.';

  @override
  String get splitUncategorized => '(ללא קטגוריה)';

  @override
  String get splitTransactionButton => 'פיצול תנועה';

  @override
  String get splitTransactionDescription =>
      'פיצול התנועה לכמה רשומות עם קטגוריות וסכומים שונים.';

  @override
  String get splitEditButton => 'עריכת פיצול';

  @override
  String get splitUnsplitButton => 'ביטול פיצול';

  @override
  String get splitUnsplitTitle => 'ביטול פיצול התנועה';

  @override
  String get splitUnsplitConfirm =>
      'כל רשומות הפיצול יוסרו והתנועה המקורית תשוחזר.';

  @override
  String get splitUnsplitSuccess => 'פיצול התנועה בוטל בהצלחה';

  @override
  String get splitUnsplitFailed => 'ביטול הפיצול נכשל';

  @override
  String get splitOfflineNotice =>
      'כדי לטעון או לערוך את פרטי הפיצול יש להתחבר לאינטרנט.';

  @override
  String get splitLoadFailed => 'לא ניתן היה לטעון את פרטי הפיצול.';

  @override
  String get splitEditorNewTitle => 'פיצול תנועה';

  @override
  String get splitEditorEditTitle => 'עריכת פיצול';

  @override
  String get splitEditorOriginalAmount => 'סכום מקורי';

  @override
  String splitEditorRowLabel(int number) {
    return 'פיצול מס׳ $number';
  }

  @override
  String get splitEditorNameLabel => 'שם';

  @override
  String get splitEditorNamePlaceholder => 'שם הפיצול';

  @override
  String get splitEditorNameRequired => 'יש להזין שם';

  @override
  String get splitEditorAmountLabel => 'סכום';

  @override
  String get splitEditorAmountHelper =>
      'יש להזין סכומים באותו כיוון כמו בתנועה המקורית. לחלק שבכיוון ההפוך מוסיפים סימן מינוס.';

  @override
  String get splitEditorAmountRequired => 'יש להזין סכום';

  @override
  String get splitEditorAmountInvalid => 'נא להזין סכום תקין';

  @override
  String get splitEditorAmountZero => 'הסכום לא יכול להיות אפס';

  @override
  String splitEditorAmountTooPrecise(int decimals) {
    return 'אפשר להזין עד $decimals ספרות אחרי הנקודה';
  }

  @override
  String get splitEditorCategoryLabel => 'קטגוריה';

  @override
  String get splitEditorAddRow => 'הוספת פיצול';

  @override
  String get splitEditorRemoveRow => 'הסרת פיצול';

  @override
  String get splitEditorRemaining => 'נותר';

  @override
  String get splitEditorAmountsMustMatch =>
      'סכום הפיצולים חייב להיות שווה לסכום התנועה המקורית.';

  @override
  String get splitEditorSubmitNew => 'פיצול תנועה';

  @override
  String get splitEditorSubmitEdit => 'עדכון פיצול';

  @override
  String get splitEditorSaved => 'התנועה פוצלה בהצלחה';

  @override
  String get splitEditorUpdated => 'הפיצול עודכן בהצלחה';

  @override
  String get splitEditorSaveFailed => 'שמירת הפיצול נכשלה';

  @override
  String get splitEditorOffline =>
      'אין חיבור לאינטרנט. אפשר לשמור פיצולים רק כשיש חיבור.';

  @override
  String get transactionsListSplitDeleteBlocked =>
      'לפני מחיקת התנועה יש לבטל את הפיצול.';

  @override
  String get transactionsListSplitStatusUnknown =>
      'לא ניתן היה לבדוק אם התנועה מפוצלת. נא לנסות שוב.';
}
