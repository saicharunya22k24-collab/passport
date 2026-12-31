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
}
