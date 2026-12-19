import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

class PopularPlacesScreen extends StatelessWidget {
  const PopularPlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final places = [
      (l.kuwaitTowers, l.kuwaitTowersDesc, 'assets/images/PopularPlaces1.jpg'),
      (l.grandMosque, l.grandMosqueDesc, 'assets/images/PopularPlaces2.png'),
      (l.alHamra, l.alHamraDesc, 'assets/images/PopularPlaces3.jpg'),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l.popularPlaces)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: places.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (_, i) {
          final (title, desc, image) = places[i];
          return Card(
            clipBehavior: Clip.antiAlias,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Stack(children: [
                Image.asset(image,
                    height: 210, width: double.infinity, fit: BoxFit.cover),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.center,
                        colors: [
                          Colors.black.withValues(alpha: 0.65),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 18,
                  right: 18,
                  bottom: 14,
                  child: Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800)),
                ),
              ]),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(desc,
                    style: const TextStyle(fontSize: 15, height: 1.5)),
              ),
            ]),
          );
        },
      ),
    );
  }
}
