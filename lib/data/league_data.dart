/// إعدادات مصدر البيانات: الجداول بتتحمّل وقت التشغيل من ملف JSON بعيد،
/// وفي نسخة محلية مدمجة جوه التطبيق بتشتغل لو النت قطع.
library;

/// رابط الـJSON البعيد. أي تعديل في الجداول أو النتايج يتم هنا من غير
/// إعادة بناء التطبيق.
const String feedUrl =
    'https://raw.githubusercontent.com/mohamedfawzy307/volleyball-league/main/data/league.json';

/// نسخة مدمجة (fallback) بتتقرأ من غير نت.
const String bundledFeedAsset = 'assets/data/league.json';

const String fixturesSourceUrl = 'https://www.facebook.com/cairoareavolleyball';
const String fixturesSourceNote =
    'جداول منطقة القاهرة للكرة الطائرة — ٦ و٨ و٩ ديسمبر ٢٠٢٦';
