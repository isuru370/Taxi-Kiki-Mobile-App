import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PopularPlacesScreen extends StatefulWidget {
  const PopularPlacesScreen({super.key});

  @override
  State<PopularPlacesScreen> createState() => _PopularPlacesScreenState();
}

class _PopularPlacesScreenState extends State<PopularPlacesScreen> {
  final List<Map<String, String>> places = [
    {
      'title': 'kuwaitTowers',
      'description': 'kuwaitTowersDesc',
      'image': 'assets/images/PopularPlaces1.jpg'
    },
    {
      'title': 'grandMosque',
      'description': 'grandMosqueDesc',
      'image': 'assets/images/PopularPlaces2.png'
    },
    {
      'title': 'alHamra',
      'description': 'alHamraDesc',
      'image': 'assets/images/PopularPlaces3.jpg'
    }
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.popularPlaces,
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.yellow.shade700,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];

          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 6,
            // ignore: deprecated_member_use
            shadowColor: Colors.black.withOpacity(0.3),
            margin: EdgeInsets.only(bottom: 16),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    place['image']!,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16)),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.6),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Text(
                    _getLocalizedTitle(localizations, place['title']!),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 220),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      _getLocalizedDescription(
                          localizations, place['description']!),
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _getLocalizedTitle(AppLocalizations localizations, String key) {
    switch (key) {
      case 'kuwaitTowers':
        return localizations.kuwaitTowers;
      case 'grandMosque':
        return localizations.grandMosque;
      case 'alHamra':
        return localizations.alHamra;
      default:
        return '';
    }
  }

  String _getLocalizedDescription(AppLocalizations localizations, String key) {
    switch (key) {
      case 'kuwaitTowersDesc':
        return localizations.kuwaitTowersDesc;
      case 'grandMosqueDesc':
        return localizations.grandMosqueDesc;
      case 'alHamraDesc':
        return localizations.alHamraDesc;
      default:
        return '';
    }
  }
}
