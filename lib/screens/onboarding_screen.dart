import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;
  String currentLanguage = "en"; // Default language

  final List<Map<String, Map<String, String>>> pages = [
    {
      "en": {
        "animation": "assets/animations/taxi3.json",
        "title": "Fast and Reliable Rides",
        "description":
            "Get to your destination quickly and safely with our professional drivers."
      },
      "ar": {
        "animation": "assets/animations/taxi3.json",
        "title": "رحلات سريعة وموثوقة",
        "description": "وصل إلى وجهتك بسرعة وأمان مع سائقينا المحترفين."
      }
    },
    {
      "en": {
        "animation": "assets/animations/taxi1.json",
        "title": "Easy Calling",
        "description":
            "Click the call icon in the app and have a ride delivered to you."
      },
      "ar": {
        "animation": "assets/animations/taxi1.json",
        "title": "اتصال سهل",
        "description": "اضغط على أيقونة الاتصال في التطبيق وسيصلك السائق."
      }
    },
    {
      "en": {
        "animation": "assets/animations/taxi2.json",
        "title": "Website Access",
        "description": "Easily view all service details through our website."
      },
      "ar": {
        "animation": "assets/animations/taxi2.json",
        "title": "الوصول إلى الموقع الإلكتروني",
        "description":
            "يمكنك بسهولة عرض جميع تفاصيل الخدمة من خلال موقعنا الإلكتروني."
      }
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadLanguagePreference();
  }

  /// Load the saved language preference
  /// Load the saved language preference
  Future<void> _loadLanguagePreference() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      currentLanguage =
          prefs.getString('language') ?? "en"; // Default to English
    });
  }

  /// Change language and persist the selection
  void _changeLanguage(String lang) {
    setState(() {
      currentLanguage = lang;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: () {
        // Toggle between English and Arabic
        String newLanguage = currentLanguage == "en" ? "ar" : "en";
        _changeLanguage(newLanguage);
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.yellow.shade700, Colors.orange.shade800],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Lottie.asset(
                            pages[index][currentLanguage]!["animation"]!,
                            width: 300,
                            height: 300,
                          ),
                          SizedBox(height: 20),
                          Text(
                            pages[index][currentLanguage]!["title"]!,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 10),
                          Text(
                            pages[index][currentLanguage]!["description"]!,
                            style:
                                TextStyle(fontSize: 16, color: Colors.white70),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30),
                        ],
                      ),
                    );
                  },
                ),
              ),
              // Page Indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  pages.length,
                  (index) => AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 5),
                    height: 8,
                    width: currentIndex == index ? 20 : 8,
                    decoration: BoxDecoration(
                      color:
                          currentIndex == index ? Colors.white : Colors.white54,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              // Button
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: ElevatedButton(
                  onPressed: () async {
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    await prefs.setBool('isFirstTime', false);
                    Navigator.of(context).pushNamedAndRemoveUntil(
                        '/home', (Route<dynamic> route) => false);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 5,
                  ),
                  child: Center(
                    child: Text(
                      currentIndex == pages.length - 1
                          ? (currentLanguage == "en" ? "Get Started" : "ابدأ")
                          : (currentLanguage == "en" ? "Next" : "التالي"),
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.blue.shade900,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
