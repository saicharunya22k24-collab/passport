import 'package:material_ui/material_ui.dart';

import '../providers/language_controller.dart';

enum AppLanguage {
  english('en', 'English', 'English', 'EN'),
  tamil('ta', 'தமிழ்', 'Tamil', 'த'),
  hindi('hi', 'हिन्दी', 'Hindi', 'हि'),
  telugu('te', 'తెలుగు', 'Telugu', 'తె'),
  malayalam('ml', 'മലയാളം', 'Malayalam', 'മ'),
  spanish('es', 'Español', 'Spanish', 'ES');

  const AppLanguage(
    this.code,
    this.nativeName,
    this.englishName,
    this.badge,
  );

  final String code;
  final String nativeName;
  final String englishName;
  final String badge;

  static AppLanguage fromCode(String? code) {
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code,
      orElse: () => AppLanguage.english,
    );
  }
}

class AppStrings {
  const AppStrings._(this.language);

  final AppLanguage language;

  static AppStrings of(BuildContext context) {
    final controller = LanguageScope.maybeOf(context);
    return AppStrings._(controller?.language ?? AppLanguage.english);
  }

  String _t(Map<AppLanguage, String> values) =>
      values[language] ?? values[AppLanguage.english]!;

  // App identity & navigation
  String get appTitle => _t({
        AppLanguage.english: 'RainWater Calculator',
        AppLanguage.tamil: 'மழைநீர் கணக்கிப்பான்',
        AppLanguage.hindi: 'वर्षा जल कैलकुलेटर',
        AppLanguage.telugu: 'వర్షపు నీటి కాలిక్యులేటర్',
        AppLanguage.malayalam: 'മഴവെള്ള കാൽക്കുലേറ്റർ',
        AppLanguage.spanish: 'Calculadora de Agua de Lluvia',
      });

  String get brandName => _t({
        AppLanguage.english: 'RainWater',
        AppLanguage.tamil: 'மழைநீர்',
        AppLanguage.hindi: 'वर्षाजल',
        AppLanguage.telugu: 'వర్షపునీరు',
        AppLanguage.malayalam: 'മഴവെള്ളം',
        AppLanguage.spanish: 'RainWater',
      });

  String get navHome => _t({
        AppLanguage.english: 'Home',
        AppLanguage.tamil: 'முகப்பு',
        AppLanguage.hindi: 'होम',
        AppLanguage.telugu: 'హోమ్',
        AppLanguage.malayalam: 'ഹോം',
        AppLanguage.spanish: 'Inicio',
      });

  String get navCalculate => _t({
        AppLanguage.english: 'Calculate',
        AppLanguage.tamil: 'கணக்கிடு',
        AppLanguage.hindi: 'गणना',
        AppLanguage.telugu: 'లెక్కించు',
        AppLanguage.malayalam: 'കണക്കാക്കുക',
        AppLanguage.spanish: 'Calcular',
      });

  String get navHistory => _t({
        AppLanguage.english: 'History',
        AppLanguage.tamil: 'வரலாறு',
        AppLanguage.hindi: 'इतिहास',
        AppLanguage.telugu: 'చరిత్ర',
        AppLanguage.malayalam: 'ചരിത്രം',
        AppLanguage.spanish: 'Historial',
      });

  String get navGuide => _t({
        AppLanguage.english: 'Guide',
        AppLanguage.tamil: 'வழிகாட்டி',
        AppLanguage.hindi: 'गाइड',
        AppLanguage.telugu: 'గైడ్',
        AppLanguage.malayalam: 'ഗൈഡ്',
        AppLanguage.spanish: 'Guía',
      });

  // Language picker
  String get chooseLanguage => _t({
        AppLanguage.english: 'Choose Language',
        AppLanguage.tamil: 'மொழியைத் தேர்ந்தெடுக்கவும்',
        AppLanguage.hindi: 'भाषा चुनें',
        AppLanguage.telugu: 'భాషను ఎంచుకోండి',
        AppLanguage.malayalam: 'ഭാഷ തിരഞ്ഞെടുക്കുക',
        AppLanguage.spanish: 'Elegir idioma',
      });

  String get languageSubtitle => _t({
        AppLanguage.english: 'Select your preferred display language',
        AppLanguage.tamil: 'உங்கள் விருப்பமான மொழியைத் தேர்வு செய்க',
        AppLanguage.hindi: 'अपनी पसंदीदा भाषा चुनें',
        AppLanguage.telugu: 'మీకు ఇష్టమైన భాషను ఎంచుకోండి',
        AppLanguage.malayalam: 'നിങ്ങൾക്കിഷ്ടമുള്ള ഭാഷ തിരഞ്ഞെടുക്കുക',
        AppLanguage.spanish: 'Selecciona tu idioma preferido',
      });

  // Onboarding buttons
  String get skip => _t({
        AppLanguage.english: 'Skip',
        AppLanguage.tamil: 'தவிர்',
        AppLanguage.hindi: 'छोड़ें',
        AppLanguage.telugu: 'దాటవేయి',
        AppLanguage.malayalam: 'ഒഴിവാക്കുക',
        AppLanguage.spanish: 'Omitir',
      });

  String get next => _t({
        AppLanguage.english: 'Next',
        AppLanguage.tamil: 'அடுத்து',
        AppLanguage.hindi: 'अगला',
        AppLanguage.telugu: 'తదుపరి',
        AppLanguage.malayalam: 'അടുത്തത്',
        AppLanguage.spanish: 'Siguiente',
      });

  String get getStarted => _t({
        AppLanguage.english: 'Get Started',
        AppLanguage.tamil: 'தொடங்கவும்',
        AppLanguage.hindi: 'शुरू करें',
        AppLanguage.telugu: 'ప్రారంభించండి',
        AppLanguage.malayalam: 'ആരംഭിക്കുക',
        AppLanguage.spanish: 'Comenzar',
      });

  String stepOf(int current, int total) => _t({
        AppLanguage.english: '$current of $total',
        AppLanguage.tamil: '$total இல் $current',
        AppLanguage.hindi: '$total में से $current',
        AppLanguage.telugu: '$total లో $current',
        AppLanguage.malayalam: '$total ൽ $current',
        AppLanguage.spanish: '$current de $total',
      });

  // Onboarding slides
  String get slide1Badge => _t({
        AppLanguage.english: 'SMART HARVESTING',
        AppLanguage.tamil: 'புத்திசாலி சேகரிப்பு',
        AppLanguage.hindi: 'स्मार्ट जल संचयन',
        AppLanguage.telugu: 'స్మార్ట్ నీటి సంరక్షణ',
        AppLanguage.malayalam: 'സ്മാർട്ട് ജലസംഭരണം',
        AppLanguage.spanish: 'CAPTACIÓN INTELIGENTE',
      });

  String get slide1Title => _t({
        AppLanguage.english: 'Capture Every Drop',
        AppLanguage.tamil: 'ஒவ்வொரு துளியையும் சேகரியுங்கள்',
        AppLanguage.hindi: 'हर बूँद को सहेजें',
        AppLanguage.telugu: 'ప్రతి చుక్కను సేకరించండి',
        AppLanguage.malayalam: 'ഓരോ തുള്ളിയും സംരക്ഷിക്കൂ',
        AppLanguage.spanish: 'Captura Cada Gota',
      });

  String get slide1Desc => _t({
        AppLanguage.english:
            'Measure your rooftop area and local rainfall to discover how much clean rainwater you can collect throughout the year.',
        AppLanguage.tamil:
            'உங்கள் கூரைப் பரப்பளவையும் உள்ளூர் மழையளவையும் கொண்டு ஆண்டுதோறும் சேகரிக்கக்கூடிய தூய மழைநீரை அறிந்திடுங்கள்.',
        AppLanguage.hindi:
            'अपनी छत के क्षेत्रफल और स्थानीय बारिश से जानें कि आप पूरे साल में कितना स्वच्छ वर्षा जल जमा कर सकते हैं।',
        AppLanguage.telugu:
            'మీ పైకప్పు విస్తీర్ణం మరియు స్థానిక వర్షపాతం ఆధారంగా ఏడాది పొడవునా సేకరించగల స్వచ్ఛమైన వర్షపు నీటిని తెలుసుకోండి.',
        AppLanguage.malayalam:
            'നിങ്ങളുടെ മേൽക്കൂരയുടെ വിസ്തീർണ്ണവും പ്രാദേശിക മഴയുടെ അളവും ഉപയോഗിച്ച് വർഷം മുഴുവൻ ശേഖരിക്കാവുന്ന മഴവെള്ളം കണ്ടെത്തൂ.',
        AppLanguage.spanish:
            'Mide el área de tu techo y la lluvia local para descubrir cuánta agua limpia puedes recolectar durante el año.',
      });

  String get slide1StatLabel => _t({
        AppLanguage.english: 'Est. Yield',
        AppLanguage.tamil: 'மதிப்பு',
        AppLanguage.hindi: 'अनुमानित',
        AppLanguage.telugu: 'అంచనా',
        AppLanguage.malayalam: 'കണക്ക്',
        AppLanguage.spanish: 'Rendimiento',
      });

  String get slide2Badge => _t({
        AppLanguage.english: 'PLAN WITH EASE',
        AppLanguage.tamil: 'எளிதான திட்டமிடல்',
        AppLanguage.hindi: 'आसान योजना',
        AppLanguage.telugu: 'సులభమైన ప్రణాళిక',
        AppLanguage.malayalam: 'എളുപ്പമുള്ള ആസൂത്രണം',
        AppLanguage.spanish: 'PLANIFICA FÁCIL',
      });

  String get slide2Title => _t({
        AppLanguage.english: 'Size Your Tank Right',
        AppLanguage.tamil: 'சரியான தொட்டி அளவு',
        AppLanguage.hindi: 'सही टैंक का आकार चुनें',
        AppLanguage.telugu: 'సరైన ట్యాంక్ పరిమాణం',
        AppLanguage.malayalam: 'ശരിയായ ടാങ്ക് വലിപ്പം',
        AppLanguage.spanish: 'Dimensiona Tu Tanque',
      });

  String get slide2Desc => _t({
        AppLanguage.english:
            'Compare roof materials, runoff coefficients, and tank capacities so your rainwater system fits your home and budget.',
        AppLanguage.tamil:
            'கூரை வகைகள், ஓட்ட விகிதங்கள் மற்றும் தொட்டி கொள்ளளவுகளை ஒப்பிட்டு உங்கள் வீட்டிற்கும் பட்ஜெட்டிற்கும் ஏற்ப அமைப்பைத் தேர்வு செய்க.',
        AppLanguage.hindi:
            'छत की सामग्री, अपवाह गुणांक और टैंक की क्षमता की तुलना करें ताकि सिस्टम आपके घर और बजट के अनुकूल हो।',
        AppLanguage.telugu:
            'పైకప్పు రకాలు, రన్‌ఆఫ్ గుణకాలు మరియు ట్యాంక్ సామర్థ్యాలను పోల్చి మీ ఇంటికి సరిపోయే వ్యవస్థను ఎంచుకోండి.',
        AppLanguage.malayalam:
            'മേൽക്കൂര സാമഗ്രികൾ, ഒഴുക്ക് കാര്യക്ഷമത, ടാങ്ക് ശേഷി എന്നിവ താരതമ്യം ചെയ്ത് വീടിനും ബജറ്റിനും അനുയോജ്യമായ സംവിധാനം തിരഞ്ഞെടുക്കൂ.',
        AppLanguage.spanish:
            'Compara materiales de techo, coeficientes de escorrentía y capacidades para ajustar el sistema a tu hogar y presupuesto.',
      });

  String get slide2StatLabel => _t({
        AppLanguage.english: 'Accuracy',
        AppLanguage.tamil: 'துல்லியம்',
        AppLanguage.hindi: 'सटीकता',
        AppLanguage.telugu: 'ఖచ్చితత్వం',
        AppLanguage.malayalam: 'കൃത്യത',
        AppLanguage.spanish: 'Precisión',
      });

  String get slide2StatValue => _t({
        AppLanguage.english: 'Custom',
        AppLanguage.tamil: 'தனிப்பயன்',
        AppLanguage.hindi: 'कस्टम',
        AppLanguage.telugu: 'కస్టమ్',
        AppLanguage.malayalam: 'കസ്റ്റം',
        AppLanguage.spanish: 'Ajustada',
      });

  String get slide3Badge => _t({
        AppLanguage.english: 'OFFLINE READY',
        AppLanguage.tamil: 'ஆஃப்லைன் தயார்',
        AppLanguage.hindi: 'ऑफ़लाइन तैयार',
        AppLanguage.telugu: 'ఆఫ్‌లైన్ సిద్ధం',
        AppLanguage.malayalam: 'ഓഫ്‌ലൈൻ തയ്യാർ',
        AppLanguage.spanish: 'LISTO SIN CONEXIÓN',
      });

  String get slide3Title => _t({
        AppLanguage.english: 'Track & Learn Anywhere',
        AppLanguage.tamil: 'எங்கும் கண்காணித்து அறிக',
        AppLanguage.hindi: 'कहीं भी ट्रैक करें और सीखें',
        AppLanguage.telugu: 'ఎక్కడైనా ట్రాక్ చేసి నేర్చుకోండి',
        AppLanguage.malayalam: 'എവിടെയും ട്രാക്ക് ചെയ്ത് പഠിക്കൂ',
        AppLanguage.spanish: 'Registra y Aprende',
      });

  String get slide3Desc => _t({
        AppLanguage.english:
            'Keep a history of your calculations and browse practical filtration and storage guides anytime—no internet needed.',
        AppLanguage.tamil:
            'உங்கள் கணக்கீடுகளின் வரலாற்றைச் சேமித்து, வடிகட்டல் மற்றும் சேமிப்பு வழிகாட்டிகளை இணையமின்றி எப்போது வேண்டுமானாலும் பாருங்கள்.',
        AppLanguage.hindi:
            'अपनी गणनाओं का इतिहास सहेजें और बिना इंटरनेट के कभी भी फ़िल्ट्रेशन व भंडारण गाइड पढ़ें।',
        AppLanguage.telugu:
            'మీ లెక్కింపుల చరిత్రను భద్రపరిచి, ఇంటర్నెట్ లేకుండా ఎప్పుడైనా ఫిల్ట్రేషన్ మరియు నిల్వ గైడ్‌లను చదవండి.',
        AppLanguage.malayalam:
            'നിങ്ങളുടെ കണക്കുകൂട്ടലുകളുടെ ചരിത്രം സൂക്ഷിച്ച്, ഇന്റർനെറ്റ് ഇല്ലാതെ എപ്പോൾ വേണമെങ്കിലും ഫിൽട്രേഷൻ, സംഭരണ ഗൈഡുകൾ കാണൂ.',
        AppLanguage.spanish:
            'Guarda el historial de tus cálculos y consulta guías prácticas de filtración y almacenamiento sin internet.',
      });

  String get slide3StatLabel => _t({
        AppLanguage.english: 'Access',
        AppLanguage.tamil: 'அணுகல்',
        AppLanguage.hindi: 'पहुँच',
        AppLanguage.telugu: 'యాక్సెస్',
        AppLanguage.malayalam: 'ലഭ്യത',
        AppLanguage.spanish: 'Acceso',
      });

  String get slide3StatValue => _t({
        AppLanguage.english: 'Offline',
        AppLanguage.tamil: 'ஆஃப்லைன்',
        AppLanguage.hindi: 'ऑफ़लाइन',
        AppLanguage.telugu: 'ఆఫ్‌లైన్',
        AppLanguage.malayalam: 'ഓഫ്‌ലൈൻ',
        AppLanguage.spanish: 'Offline',
      });

  // Dashboard
  String get collectionPlanner => _t({
        AppLanguage.english: 'Collection planner',
        AppLanguage.tamil: 'சேகரிப்புத் திட்டமிடுபவர்',
        AppLanguage.hindi: 'जल संचयन योजनाकार',
        AppLanguage.telugu: 'సేకరణ ప్రణాళికదారు',
        AppLanguage.malayalam: 'ജലസംഭരണ പ്ലാനർ',
        AppLanguage.spanish: 'Planificador de captación',
      });

  String get readyToPlan => _t({
        AppLanguage.english: 'READY TO PLAN?',
        AppLanguage.tamil: 'திட்டமிடத் தயாரா?',
        AppLanguage.hindi: 'योजना के लिए तैयार?',
        AppLanguage.telugu: 'ప్రణాళికకు సిద్ధమా?',
        AppLanguage.malayalam: 'ആസൂത്രണത്തിന് തയ്യാറാണോ?',
        AppLanguage.spanish: '¿LISTO PARA PLANIFICAR?',
      });

  String get estimatePotential => _t({
        AppLanguage.english: 'Estimate your rainwater potential',
        AppLanguage.tamil: 'உங்கள் மழைநீர் திறனைக் கணக்கிடுங்கள்',
        AppLanguage.hindi: 'अपनी वर्षा जल क्षमता का अनुमान लगाएँ',
        AppLanguage.telugu: 'మీ వర్షపు నీటి సామర్థ్యాన్ని అంచనా వేయండి',
        AppLanguage.malayalam: 'നിങ്ങളുടെ മഴവെള്ള സാധ്യത കണക്കാക്കൂ',
        AppLanguage.spanish: 'Estima tu potencial de agua de lluvia',
      });

  String get startCalculation => _t({
        AppLanguage.english: 'Start calculation',
        AppLanguage.tamil: 'கணக்கீட்டைத் தொடங்கு',
        AppLanguage.hindi: 'गणना शुरू करें',
        AppLanguage.telugu: 'లెక్కింపు ప్రారంభించండి',
        AppLanguage.malayalam: 'കണക്കുകൂട്ടൽ ആരംഭിക്കുക',
        AppLanguage.spanish: 'Iniciar cálculo',
      });

  // Placeholder screen labels
  String get calculatorTitle => _t({
        AppLanguage.english: 'Rainwater calculator',
        AppLanguage.tamil: 'மழைநீர் கணக்கிப்பான்',
        AppLanguage.hindi: 'वर्षा जल कैलकुलेटर',
        AppLanguage.telugu: 'వర్షపు నీటి కాలిక్యులేటర్',
        AppLanguage.malayalam: 'മഴവെള്ള കാൽക്കുലേറ്റർ',
        AppLanguage.spanish: 'Calculadora de agua de lluvia',
      });

  String get calculatorBody => _t({
        AppLanguage.english: 'Calculator',
        AppLanguage.tamil: 'கணக்கிப்பான்',
        AppLanguage.hindi: 'कैलकुलेटर',
        AppLanguage.telugu: 'కాలిక్యులేటర్',
        AppLanguage.malayalam: 'കാൽക്കുലേറ്റർ',
        AppLanguage.spanish: 'Calculadora',
      });

  String get noSavedCalculations => _t({
        AppLanguage.english: 'No saved calculations',
        AppLanguage.tamil: 'சேமித்த கணக்கீடுகள் இல்லை',
        AppLanguage.hindi: 'कोई सहेजी गई गणना नहीं',
        AppLanguage.telugu: 'సేవ్ చేసిన లెక్కింపులు లేవు',
        AppLanguage.malayalam: 'സേവ് ചെയ്ത കണക്കുകളൊന്നുമില്ല',
        AppLanguage.spanish: 'No hay cálculos guardados',
      });

  String get waterGuideTitle => _t({
        AppLanguage.english: 'Water guide',
        AppLanguage.tamil: 'நீர் வழிகாட்டி',
        AppLanguage.hindi: 'जल गाइड',
        AppLanguage.telugu: 'నీటి గైడ్',
        AppLanguage.malayalam: 'ജല ഗൈഡ്',
        AppLanguage.spanish: 'Guía del agua',
      });

  String get harvestingTips => _t({
        AppLanguage.english: 'Harvesting tips',
        AppLanguage.tamil: 'சேகரிப்பு குறிப்புகள்',
        AppLanguage.hindi: 'जल संचयन सुझाव',
        AppLanguage.telugu: 'సేకరణ సూచనలు',
        AppLanguage.malayalam: 'സംഭരണ നിർദ്ദേശങ്ങൾ',
        AppLanguage.spanish: 'Consejos de captación',
      });

  // Premium subscription
  String get proBadge => _t({
        AppLanguage.english: 'PRO',
        AppLanguage.tamil: 'PRO',
        AppLanguage.hindi: 'PRO',
        AppLanguage.telugu: 'PRO',
        AppLanguage.malayalam: 'PRO',
        AppLanguage.spanish: 'PRO',
      });

  String get premiumTitle => _t({
        AppLanguage.english: 'RainWater Pro',
        AppLanguage.tamil: 'மழைநீர் Pro',
        AppLanguage.hindi: 'वर्षाजल Pro',
        AppLanguage.telugu: 'వర్షపునీరు Pro',
        AppLanguage.malayalam: 'മഴവെള്ളം Pro',
        AppLanguage.spanish: 'RainWater Pro',
      });

  String get upgradeBannerTitle => _t({
        AppLanguage.english: 'Upgrade to Pro',
        AppLanguage.tamil: 'Pro-வுக்கு மேம்படுத்து',
        AppLanguage.hindi: 'Pro में अपग्रेड करें',
        AppLanguage.telugu: 'Pro కి అప్‌గ్రేడ్ చేయండి',
        AppLanguage.malayalam: 'Pro ലേക്ക് അപ്‌ഗ്രേഡ് ചെയ്യൂ',
        AppLanguage.spanish: 'Mejora a Pro',
      });

  String get upgradeBannerSubtitle => _t({
        AppLanguage.english: 'Unlock unlimited history, reports & insights',
        AppLanguage.tamil: 'வரம்பற்ற வரலாறு, அறிக்கைகள் & குறிப்புகள்',
        AppLanguage.hindi: 'असीमित इतिहास, रिपोर्ट और विश्लेषण पाएँ',
        AppLanguage.telugu: 'అపరిమిత చరిత్ర, నివేదికలు & విశ్లేషణ',
        AppLanguage.malayalam: 'പരിധിയില്ലാത്ത ചരിത്രവും റിപ്പോർട്ടുകളും',
        AppLanguage.spanish: 'Desbloquea historial ilimitado e informes',
      });

  String get statusFree => _t({
        AppLanguage.english: 'FREE PLAN',
        AppLanguage.tamil: 'இலவச திட்டம்',
        AppLanguage.hindi: 'मुफ़्त प्लान',
        AppLanguage.telugu: 'ఉచిత ప్లాన్',
        AppLanguage.malayalam: 'സൗജന്യ പ്ലാൻ',
        AppLanguage.spanish: 'PLAN GRATIS',
      });

  String get statusActive => _t({
        AppLanguage.english: 'ACTIVE',
        AppLanguage.tamil: 'செயலில்',
        AppLanguage.hindi: 'सक्रिय',
        AppLanguage.telugu: 'సక్రియం',
        AppLanguage.malayalam: 'സജീവം',
        AppLanguage.spanish: 'ACTIVO',
      });

  String get unlockProTitle => _t({
        AppLanguage.english: 'Plan smarter with RainWater Pro',
        AppLanguage.tamil: 'மழைநீர் Pro உடன் சிறப்பாக திட்டமிடுங்கள்',
        AppLanguage.hindi: 'वर्षाजल Pro के साथ बेहतर योजना बनाएँ',
        AppLanguage.telugu: 'వర్షపునీరు Pro తో తెలివిగా ప్లాన్ చేయండి',
        AppLanguage.malayalam: 'മഴവെള്ളം Pro ഉപയോഗിച്ച് മികച്ച ആസൂത്രണം',
        AppLanguage.spanish: 'Planifica mejor con RainWater Pro',
      });

  String get unlockProSubtitle => _t({
        AppLanguage.english:
            'Save unlimited rooftop plans, export clean reports, and unlock advanced seasonal guidance.',
        AppLanguage.tamil:
            'வரம்பற்ற கூரைத் திட்டங்களைச் சேமித்து, அறிக்கைகளைப் பதிவிறக்கி மேம்பட்ட வழிகாட்டுதலைப் பெறுங்கள்.',
        AppLanguage.hindi:
            'असीमित छत योजनाएँ सहेजें, रिपोर्ट निर्यात करें और उन्नत मौसमी मार्गदर्शन पाएँ।',
        AppLanguage.telugu:
            'అపరిమిత పైకప్పు ప్రణాళికలను సేవ్ చేసి, నివేదికలను ఎగుమతి చేయండి.',
        AppLanguage.malayalam:
            'പരിധിയില്ലാത്ത മേൽക്കൂര പദ്ധതികൾ സൂക്ഷിക്കാനും റിപ്പോർട്ടുകൾ എക്‌സ്‌പോർട്ട് ചെയ്യാനും സാധിക്കും.',
        AppLanguage.spanish:
            'Guarda planes ilimitados, exporta informes y desbloquea guías estacionales avanzadas.',
      });

  String get choosePlan => _t({
        AppLanguage.english: 'Choose your plan',
        AppLanguage.tamil: 'உங்கள் திட்டத்தைத் தேர்ந்தெடுக்கவும்',
        AppLanguage.hindi: 'अपना प्लान चुनें',
        AppLanguage.telugu: 'మీ ప్లాన్‌ను ఎంచుకోండి',
        AppLanguage.malayalam: 'നിങ്ങളുടെ പ്ലാൻ തിരഞ്ഞെടുക്കൂ',
        AppLanguage.spanish: 'Elige tu plan',
      });

  String get yearlyPlan => _t({
        AppLanguage.english: 'Yearly',
        AppLanguage.tamil: 'ஆண்டு திட்டம்',
        AppLanguage.hindi: 'वार्षिक',
        AppLanguage.telugu: 'వార్షికం',
        AppLanguage.malayalam: 'വാർഷികം',
        AppLanguage.spanish: 'Anual',
      });

  String get monthlyPlan => _t({
        AppLanguage.english: 'Monthly',
        AppLanguage.tamil: 'மாத திட்டம்',
        AppLanguage.hindi: 'मासिक',
        AppLanguage.telugu: 'నెలవారీ',
        AppLanguage.malayalam: 'പ്രതിമാസം',
        AppLanguage.spanish: 'Mensual',
      });

  String get yearlySubtitle => _t({
        AppLanguage.english: 'Billed once per year · Best value',
        AppLanguage.tamil: 'ஆண்டுக்கு ஒருமுறை · சிறந்த மதிப்பு',
        AppLanguage.hindi: 'वर्ष में एक बार · सर्वोत्तम मूल्य',
        AppLanguage.telugu: 'సంవత్సరానికి ఒకసారి · ఉత్తమ విలువ',
        AppLanguage.malayalam: 'വർഷത്തിലൊരിക്കൽ · മികച്ച മൂല്യം',
        AppLanguage.spanish: 'Cobro anual · Mejor valor',
      });

  String get monthlySubtitle => _t({
        AppLanguage.english: 'Flexible month-to-month access',
        AppLanguage.tamil: 'மாதந்தோறும் எளிதான அணுகல்',
        AppLanguage.hindi: 'लचीला मासिक एक्सेस',
        AppLanguage.telugu: 'నెలవారీ సులభమైన యాక్సెస్',
        AppLanguage.malayalam: 'എളുപ്പമുള്ള പ്രതിമാസ ആക്‌സസ്',
        AppLanguage.spanish: 'Acceso mensual flexible',
      });

  String get perYear => _t({
        AppLanguage.english: '/yr',
        AppLanguage.tamil: '/ஆண்டு',
        AppLanguage.hindi: '/वर्ष',
        AppLanguage.telugu: '/సం.',
        AppLanguage.malayalam: '/വർഷം',
        AppLanguage.spanish: '/año',
      });

  String get perMonth => _t({
        AppLanguage.english: '/mo',
        AppLanguage.tamil: '/மாதம்',
        AppLanguage.hindi: '/माह',
        AppLanguage.telugu: '/నెల',
        AppLanguage.malayalam: '/മാസം',
        AppLanguage.spanish: '/mes',
      });

  String get saveBadge => _t({
        AppLanguage.english: 'SAVE 33%',
        AppLanguage.tamil: '33% சேமிப்பு',
        AppLanguage.hindi: '33% बचाएँ',
        AppLanguage.telugu: '33% ఆదా',
        AppLanguage.malayalam: '33% ലാഭം',
        AppLanguage.spanish: 'AHORRA 33%',
      });

  String get subscribeNow => _t({
        AppLanguage.english: 'Subscribe Now',
        AppLanguage.tamil: 'இப்போது குழுசேரவும்',
        AppLanguage.hindi: 'अभी सब्सक्राइब करें',
        AppLanguage.telugu: 'ఇప్పుడే సబ్‌స్క్రైబ్ చేయండి',
        AppLanguage.malayalam: 'ഇപ്പോൾ സബ്‌സ്‌ക്രൈബ് ചെയ്യൂ',
        AppLanguage.spanish: 'Suscribirse ahora',
      });

  String get switchPlan => _t({
        AppLanguage.english: 'Switch Plan',
        AppLanguage.tamil: 'திட்டத்தை மாற்றவும்',
        AppLanguage.hindi: 'प्लान बदलें',
        AppLanguage.telugu: 'ప్లాన్ మార్చండి',
        AppLanguage.malayalam: 'പ്ലാൻ മാറ്റുക',
        AppLanguage.spanish: 'Cambiar plan',
      });

  String get currentPlanActive => _t({
        AppLanguage.english: 'Current Plan Active',
        AppLanguage.tamil: 'தற்போதைய திட்டம் செயலில்',
        AppLanguage.hindi: 'वर्तमान प्लान सक्रिय है',
        AppLanguage.telugu: 'ప్రస్తుత ప్లాన్ సక్రియంగా ఉంది',
        AppLanguage.malayalam: 'നിലവിലെ പ്ലാൻ സജീവമാണ്',
        AppLanguage.spanish: 'Plan actual activo',
      });

  String get currentPlan => _t({
        AppLanguage.english: 'Current plan',
        AppLanguage.tamil: 'தற்போதைய திட்டம்',
        AppLanguage.hindi: 'वर्तमान प्लान',
        AppLanguage.telugu: 'ప్రస్తుత ప్లాన్',
        AppLanguage.malayalam: 'നിലവിലെ പ്ലാൻ',
        AppLanguage.spanish: 'Plan actual',
      });

  String get validUntil => _t({
        AppLanguage.english: 'Valid until',
        AppLanguage.tamil: 'செல்லுபடியாகும் தேதி',
        AppLanguage.hindi: 'वैधता तक',
        AppLanguage.telugu: 'చెల్లుబాటు తేదీ',
        AppLanguage.malayalam: 'കാലാവധി',
        AppLanguage.spanish: 'Válido hasta',
      });

  String get restorePurchase => _t({
        AppLanguage.english: 'Restore Purchase',
        AppLanguage.tamil: 'கொள்முதலை மீட்டெடுக்கவும்',
        AppLanguage.hindi: 'खरीद पुनर्स्थापित करें',
        AppLanguage.telugu: 'కొనుగోలును పునరుద్ధరించండి',
        AppLanguage.malayalam: 'പർച്ചേസ് പുനഃസ്ഥാപിക്കുക',
        AppLanguage.spanish: 'Restaurar compra',
      });

  String get includedBenefits => _t({
        AppLanguage.english: 'What’s included',
        AppLanguage.tamil: 'உள்ளடக்கப்பட்டவை',
        AppLanguage.hindi: 'क्या शामिल है',
        AppLanguage.telugu: 'ఇందులో ఉన్నవి',
        AppLanguage.malayalam: 'ഉൾപ്പെടുത്തിയിരിക്കുന്നവ',
        AppLanguage.spanish: 'Qué incluye',
      });

  String get featureUnlimited => _t({
        AppLanguage.english: 'Unlimited saved calculations & projects',
        AppLanguage.tamil: 'வரம்பற்ற கணக்கீடுகள் & திட்டங்கள்',
        AppLanguage.hindi: 'असीमित गणनाएँ और प्रोजेक्ट सहेजें',
        AppLanguage.telugu: 'అపరిమిత లెక్కింపులు & ప్రాజెక్టులు',
        AppLanguage.malayalam: 'പരിധിയില്ലാത്ത കണക്കുകളും പ്രോജക്ടുകളും',
        AppLanguage.spanish: 'Cálculos y proyectos guardados ilimitados',
      });

  String get featureInsights => _t({
        AppLanguage.english: 'Seasonal yield & tank sizing insights',
        AppLanguage.tamil: 'பருவமழை & தொட்டி அளவு பகுப்பாய்வு',
        AppLanguage.hindi: 'मौसमी उपज और टैंक आकार विश्लेषण',
        AppLanguage.telugu: 'సీజనల్ దిగుబడి & ట్యాంక్ విశ్లేషణ',
        AppLanguage.malayalam: 'സീസണൽ വിളവും ടാങ്ക് വലിപ്പ വിശകലനവും',
        AppLanguage.spanish: 'Análisis estacional y tamaño de tanque',
      });

  String get featureExport => _t({
        AppLanguage.english: 'Export summary reports offline',
        AppLanguage.tamil: 'சுருக்க அறிக்கைகளை ஆஃப்லைனில் பதிவிறக்கவும்',
        AppLanguage.hindi: 'ऑफ़लाइन सारांश रिपोर्ट निर्यात करें',
        AppLanguage.telugu: 'సారాంశ నివేదికలను ఆఫ్‌లైన్‌లో ఎగుమతి చేయండి',
        AppLanguage.malayalam: 'ഓഫ്‌ലൈനായി റിപ്പോർട്ടുകൾ എക്‌സ്‌പോർട്ട് ചെയ്യാം',
        AppLanguage.spanish: 'Exporta informes resumidos sin conexión',
      });

  String get featureGuides => _t({
        AppLanguage.english: 'Full offline filtration & maintenance guides',
        AppLanguage.tamil: 'முழு ஆஃப்லைன் வடிகட்டல் & பராமரிப்பு வழிகாட்டி',
        AppLanguage.hindi: 'पूर्ण ऑफ़लाइन फ़िल्ट्रेशन और रखरखाव गाइड',
        AppLanguage.telugu: 'పూర్తి ఆఫ్‌లైన్ ఫిల్ట్రేషన్ & నిర్వహణ గైడ్‌లు',
        AppLanguage.malayalam: 'പൂർണ്ണ ഓഫ്‌ലൈൻ ഫിൽട്രേഷൻ ഗൈഡുകൾ',
        AppLanguage.spanish: 'Guías completas de filtración sin conexión',
      });

  String get featureAdFree => _t({
        AppLanguage.english: 'Clean, distraction-free planning experience',
        AppLanguage.tamil: 'கவனச்சிதறலற்ற சுத்தமான அனுபவம்',
        AppLanguage.hindi: 'स्वच्छ और बिना विज्ञापन अनुभव',
        AppLanguage.telugu: 'అంతరాయం లేని శుభ్రమైన అనుభవం',
        AppLanguage.malayalam: 'ശുദ്ധമായ പരസ്യരഹിത അനുഭവം',
        AppLanguage.spanish: 'Experiencia limpia y sin distracciones',
      });

  String get confirmPurchase => _t({
        AppLanguage.english: 'Confirm Subscription',
        AppLanguage.tamil: 'குழுசேரலை உறுதிசெய்க',
        AppLanguage.hindi: 'सदस्यता की पुष्टि करें',
        AppLanguage.telugu: 'సబ్‌స్క్రిప్షన్ నిర్ధారించండి',
        AppLanguage.malayalam: 'സബ്‌സ്‌ക്രിപ്ഷൻ സ്ഥിരീകരിക്കുക',
        AppLanguage.spanish: 'Confirmar suscripción',
      });

  String get demoCheckoutNote => _t({
        AppLanguage.english: 'Demo checkout · No real money charged',
        AppLanguage.tamil: 'மாதிரி கொள்முதல் · பணம் வசூலிக்கப்படாது',
        AppLanguage.hindi: 'डेमो चेकआउट · कोई वास्तविक शुल्क नहीं',
        AppLanguage.telugu: 'డెమో చెక్‌అవుట్ · డబ్బు వసూలు చేయబడదు',
        AppLanguage.malayalam: 'ഡെമോ ചെക്കൗട്ട് · പണം ഈടാക്കില്ല',
        AppLanguage.spanish: 'Pago de prueba · Sin cobro real',
      });

  String get completeDemoPurchase => _t({
        AppLanguage.english: 'Confirm & Activate Pro',
        AppLanguage.tamil: 'உறுதிசெய்து Pro-வை செயல்படுத்து',
        AppLanguage.hindi: 'पुष्टि करें और Pro सक्रिय करें',
        AppLanguage.telugu: 'నిర్ధారించి Pro ప్రారంభించండి',
        AppLanguage.malayalam: 'സ്ഥിരീകരിച്ച് Pro സജീവമാക്കുക',
        AppLanguage.spanish: 'Confirmar y activar Pro',
      });

  String get cancel => _t({
        AppLanguage.english: 'Cancel',
        AppLanguage.tamil: 'ரத்துசெய்',
        AppLanguage.hindi: 'रद्द करें',
        AppLanguage.telugu: 'రద్దు',
        AppLanguage.malayalam: 'റദ്ദാക്കുക',
        AppLanguage.spanish: 'Cancelar',
      });

  String get purchaseSuccess => _t({
        AppLanguage.english: 'RainWater Pro activated! (Demo purchase)',
        AppLanguage.tamil: 'மழைநீர் Pro செயல்படுத்தப்பட்டது! (மாதிரி)',
        AppLanguage.hindi: 'वर्षाजल Pro सक्रिय हो गया! (डेमो)',
        AppLanguage.telugu: 'వర్షపునీరు Pro ప్రారంభించబడింది! (డెమో)',
        AppLanguage.malayalam: 'മഴവെള്ളം Pro സജീവമായി! (ഡെമോ)',
        AppLanguage.spanish: '¡RainWater Pro activado! (Compra de prueba)',
      });

  String get purchaseFailed => _t({
        AppLanguage.english: 'Could not activate subscription. Please try again.',
        AppLanguage.tamil: 'குழுசேரலை செயல்படுத்த முடியவில்லை.',
        AppLanguage.hindi: 'सदस्यता सक्रिय नहीं हो सकी। पुनः प्रयास करें।',
        AppLanguage.telugu: 'సబ్‌స్క్రిప్షన్ ప్రారంభించలేకపోయాము.',
        AppLanguage.malayalam: 'സബ്‌സ്‌ക്രിപ്ഷൻ സജീവമാക്കാനായില്ല.',
        AppLanguage.spanish: 'No se pudo activar la suscripción.',
      });

  String get restoreSuccess => _t({
        AppLanguage.english: 'Active subscription restored.',
        AppLanguage.tamil: 'செயலில் உள்ள திட்டம் மீட்டெடுக்கப்பட்டது.',
        AppLanguage.hindi: 'सक्रिय सदस्यता पुनर्स्थापित हो गई।',
        AppLanguage.telugu: 'సక్రియ ప్లాన్ పునరుద్ధరించబడింది.',
        AppLanguage.malayalam: 'സജീവ പ്ലാൻ പുനഃസ്ഥാപിച്ചു.',
        AppLanguage.spanish: 'Suscripción activa restaurada.',
      });

  String get restoreNone => _t({
        AppLanguage.english: 'No active subscription found on this device.',
        AppLanguage.tamil: 'இந்தச் சாதனத்தில் செயலில் உள்ள திட்டம் இல்லை.',
        AppLanguage.hindi: 'इस डिवाइस पर कोई सक्रिय सदस्यता नहीं मिली।',
        AppLanguage.telugu: 'ఈ పరికరంలో సక్రియ ప్లాన్ కనిపించలేదు.',
        AppLanguage.malayalam: 'ഈ ഉപകരണത്തിൽ സജീവ പ്ലാൻ കണ്ടെത്തിയില്ല.',
        AppLanguage.spanish: 'No se encontró una suscripción activa.',
      });

  String get cancelSubscriptionTitle => _t({
        AppLanguage.english: 'Cancel subscription?',
        AppLanguage.tamil: 'குழுசேரலை ரத்துசெய்யவா?',
        AppLanguage.hindi: 'सदस्यता रद्द करें?',
        AppLanguage.telugu: 'సబ్‌స్క్రిప్షన్ రద్దు చేయాలా?',
        AppLanguage.malayalam: 'സബ്‌സ്‌ക്രിപ്ഷൻ റദ്ദാക്കണോ?',
        AppLanguage.spanish: '¿Cancelar suscripción?',
      });

  String get cancelSubscriptionBody => _t({
        AppLanguage.english:
            'Your local Pro status will revert to the Free plan immediately.',
        AppLanguage.tamil:
            'உங்கள் Pro நிலை உடனடியாக இலவச திட்டத்திற்கு மாறும்.',
        AppLanguage.hindi:
            'आपकी स्थानीय Pro स्थिति तुरंत मुफ़्त प्लान पर वापस आ जाएगी।',
        AppLanguage.telugu:
            'మీ Pro స్థితి వెంటనే ఉచిత ప్లాన్‌కు మారుతుంది.',
        AppLanguage.malayalam:
            'നിങ്ങളുടെ Pro നില ഉടൻ സൗജന്യ പ്ലാനിലേക്ക് മാറും.',
        AppLanguage.spanish:
            'Tu estado Pro local volverá al plan gratuito de inmediato.',
      });

  String get keepPlan => _t({
        AppLanguage.english: 'Keep Plan',
        AppLanguage.tamil: 'திட்டத்தை வைத்திரு',
        AppLanguage.hindi: 'प्लान रखें',
        AppLanguage.telugu: 'ప్లాన్ ఉంచండి',
        AppLanguage.malayalam: 'പ്ലാൻ തുടരുക',
        AppLanguage.spanish: 'Mantener plan',
      });

  String get cancelPlan => _t({
        AppLanguage.english: 'Cancel Plan',
        AppLanguage.tamil: 'திட்டத்தை ரத்துசெய்க',
        AppLanguage.hindi: 'प्लान रद्द करें',
        AppLanguage.telugu: 'ప్లాన్ రద్దు',
        AppLanguage.malayalam: 'പ്ലാൻ റദ്ദാക്കുക',
        AppLanguage.spanish: 'Cancelar plan',
      });

  String get subscriptionCanceled => _t({
        AppLanguage.english: 'Subscription canceled.',
        AppLanguage.tamil: 'குழுசேரல் ரத்து செய்யப்பட்டது.',
        AppLanguage.hindi: 'सदस्यता रद्द कर दी गई।',
        AppLanguage.telugu: 'సబ్‌స్క్రిప్షన్ రద్దు చేయబడింది.',
        AppLanguage.malayalam: 'സബ്‌സ്‌ക്രിപ്ഷൻ റദ്ദാക്കി.',
        AppLanguage.spanish: 'Suscripción cancelada.',
      });

  String get demoDisclaimer => _t({
        AppLanguage.english:
            'This is a local simulated checkout stored on your device for testing. Connect Google Play Billing before publishing.',
        AppLanguage.tamil:
            'இது சோதனைக்காக சாதனத்தில் சேமிக்கப்படும் மாதிரி கொள்முதல் ஆகும். வெளியிடும் முன் Google Play Billing இணைக்கவும்.',
        AppLanguage.hindi:
            'यह परीक्षण के लिए डिवाइस पर सहेजा गया डेमो चेकआउट है। प्रकाशन से पहले Google Play Billing जोड़ें।',
        AppLanguage.telugu:
            'ఇది పరీక్ష కోసం పరికరంలో సేవ్ చేయబడే డెమో చెక్‌అవుట్. ప్రచురించే ముందు Google Play Billing జోడించండి.',
        AppLanguage.malayalam:
            'ഇത് പരീക്ഷണത്തിനായുള്ള ലോക്കൽ ഡെമോ ചെക്കൗട്ടാണ്. പ്രസിദ്ധീകരിക്കുന്നതിന് മുമ്പ് Google Play Billing ചേർക്കുക.',
        AppLanguage.spanish:
            'Esta es una compra simulada local para pruebas. Conecta Google Play Billing antes de publicar.',
      });
}
