import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:taxi_kiki/component/build_drawer_widght.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../bloc/language/language_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var _currentIndex = 0;

  final List<String> imagePaths = [
    'assets/images/taxi1.jpg',
    'assets/images/taxi2.jpg',
    'assets/images/taxi3.jpg',
    'assets/images/taxi4.jpg',
    'assets/images/taxi5.jpg',
    'assets/images/taxi6.jpg',
  ];

  void _launchWhatsApp(String phoneNumber) async {
    final Uri whatsappUri = Uri.parse("https://wa.me/$phoneNumber");
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } else {
      log("Could not launch $whatsappUri");
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(localizations.title,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.yellow[700],
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.location_on, color: Colors.black),
            tooltip: localizations.location,
            onPressed: () {
              Navigator.pushNamed(context, '/location_screen');
            },
          ),
          IconButton(
            icon: Row(
              children: [
                Text(locale.languageCode.toUpperCase(),
                    style: const TextStyle(color: Colors.black, fontSize: 16)),
                const SizedBox(width: 5),
                const Icon(Icons.language, color: Colors.black),
              ],
            ),
            tooltip: localizations.changeLanguage,
            onPressed: () {
              final languageCubit = context.read<LanguageCubit>();
              String newLanguage = (locale.languageCode == 'en') ? 'ar' : 'en';
              languageCubit.changeLanguage(newLanguage);
            },
          ),
        ],
      ),
      drawer: _buildDrawer(context, localizations),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildImageSlider(),
            //_buildQuickActions(context, localizations),
            _buildAboutSection(localizations, theme),
            const SizedBox(height: 80), // Space for floating buttons
          ],
        ),
      ),
      floatingActionButton: _buildFloatingButtons(localizations),
    );
  }

  Widget _buildDrawer(BuildContext context, AppLocalizations localizations) {
    return BuildDrawerWidght(
        logoImage: "assets/logo/logo.png",
        welcomeText: "Kuwait",
        userEmail: "taxikiki@gmail.com",
        drawerItem: [
          _buildDrawerItem(Icons.home, "home", localizations.home),
          _buildDrawerItem(Icons.web, "website", localizations.website),
          const Divider(thickness: 1, color: Colors.grey),
          _buildDrawerItem(
              Icons.location_on, "popular places", localizations.popularPlaces),
        ]);
  }

  Widget _buildDrawerItem(IconData icon, String key, String locali,
      [Color? color]) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.orange[500]),
      title: Text(locali, style: const TextStyle(fontSize: 16)),
      onTap: () {
        if (key == "home") {
          Navigator.pop(context);
        } else if (key == "website") {
          launchUrl(Uri.parse("https://taxikiki.com"));
        } else if (key == "my rides") {
          //Navigator.pushNamed(context, '/my_rides_screen');
        } else if (key == "popular places") {
          Navigator.pushNamed(context, '/popular_places_screen');
        } else if (key == "logout") {
          // Handle logout logic
        }
      },
    );
  }

  Widget _buildImageSlider() {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            CarouselSlider(
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
                enlargeCenterPage: true,
                viewportFraction: 0.9,
                onPageChanged: (index, reason) =>
                    setState(() => _currentIndex = index),
              ),
              items: imagePaths.map((image) {
                return Image.asset(
                  image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                );
              }).toList(),
            ),
            Positioned(
              bottom: 10,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: imagePaths.asMap().entries.map((entry) {
                  return Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == entry.key
                          ? Colors.yellow[700]
                          : Colors.white.withValues(alpha: 0.7),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection(AppLocalizations localizations, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 2,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                localizations.aboutTitle,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                localizations.aboutDescription,
                style: TextStyle(
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                localizations.whyChoose,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              _buildFeatureItem(
                  Icons.check_circle, localizations.reliableRides),
              _buildFeatureItem(
                  Icons.check_circle, localizations.affordableFares),
              _buildFeatureItem(
                  Icons.check_circle, localizations.convenientBooking),
              _buildFeatureItem(Icons.star, localizations.experiencedDrivers),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.green, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[800],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingButtons(AppLocalizations localizations) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton(
                heroTag: "whatsapp_fab",
                onPressed: () => _launchWhatsApp("%2B96555430177"),
                backgroundColor: Colors.white,
                tooltip: localizations.contactViaWhatsapp,
                elevation: 4,
                child: FaIcon(
                  FontAwesomeIcons.whatsapp,
                  color: Colors.green,
                  size: 27,
                ),
              ),
              const SizedBox(height: 12),
              FloatingActionButton(
                heroTag: "call_fab",
                onPressed: () => launchUrl(Uri.parse("tel:+96555430177")),
                backgroundColor: Colors.white,
                tooltip: localizations.callUs,
                elevation: 4,
                child: Icon(
                  Icons.phone,
                  color: Colors.blue,
                  size: 27,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
