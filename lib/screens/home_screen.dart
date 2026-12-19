import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/language/language_cubit.dart';
import '../config/app_config.dart';
import '../l10n/app_localizations.dart';
import '../services/contact_service.dart';
import '../theme/app_theme.dart';
import '../widgets/contact_buttons.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  static const _images = [
    'assets/images/taxi1.jpg',
    'assets/images/taxi2.jpg',
    'assets/images/taxi3.jpg',
    'assets/images/taxi4.jpg',
    'assets/images/taxi5.jpg',
    'assets/images/taxi6.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isEn = Localizations.localeOf(context).languageCode == 'en';

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _Hero(isEn: isEn, l: l)),
          SliverToBoxAdapter(child: _gallery()),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            sliver: SliverList.list(children: [
              _sectionTitle(l.whyChoose),
              const SizedBox(height: 12),
              _feature(Icons.verified_rounded, l.reliableRides),
              _feature(Icons.payments_rounded, l.affordableFares),
              _feature(Icons.public_rounded, l.convenientBooking),
              _feature(Icons.star_rounded, l.experiencedDrivers),
              const SizedBox(height: 20),
              _navTile(
                icon: Icons.map_rounded,
                title: l.mapTitle,
                subtitle: l.pickupHint,
                onTap: () => Navigator.pushNamed(context, '/location_screen'),
              ),
              const SizedBox(height: 12),
              _navTile(
                icon: Icons.place_rounded,
                title: l.popularPlaces,
                subtitle: l.kuwaitTowers,
                onTap: () =>
                    Navigator.pushNamed(context, '/popular_places_screen'),
              ),
              const SizedBox(height: 12),
              _navTile(
                icon: Icons.language_rounded,
                title: l.openWebsite,
                subtitle: 'taxikiki.com',
                onTap: () =>
                    runOrWarn(context, () => const ContactService().website()),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _gallery() {
    return Column(children: [
      CarouselSlider(
        options: CarouselOptions(
          height: 190,
          autoPlay: true,
          autoPlayInterval: const Duration(seconds: 5),
          enlargeCenterPage: true,
          viewportFraction: 0.82,
          onPageChanged: (i, _) => setState(() => _index = i),
        ),
        items: _images
            .map((p) => ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Image.asset(p,
                      fit: BoxFit.cover, width: double.infinity),
                ))
            .toList(),
      ),
      const SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          _images.length,
          (i) => AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == _index ? 20 : 7,
            height: 7,
            decoration: BoxDecoration(
              color: i == _index ? AppColors.goldDeep : Colors.black12,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      const SizedBox(height: 20),
    ]);
  }

  Widget _sectionTitle(String t) => Text(t,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800));

  Widget _feature(IconData icon, String text) {
    // strip the emoji prefix that is baked into the translation strings
    final clean = text.replaceFirst(RegExp(r'^[^\p{L}\p{N}]+', unicode: true), '');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.gold.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: AppColors.ink),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(clean, style: const TextStyle(fontSize: 15, height: 1.4)),
          ),
        ),
      ]),
    );
  }

  Widget _navTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            CircleAvatar(
              backgroundColor: AppColors.ink,
              child: Icon(icon, color: AppColors.gold),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.black54)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ]),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final bool isEn;
  final AppLocalizations l;
  const _Hero({required this.isEn, required this.l});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.ink, AppColors.inkSoft],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
      ),
      padding: EdgeInsets.fromLTRB(
          20, MediaQuery.paddingOf(context).top + 12, 20, 28),
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset('assets/logo/logo.png', width: 48, height: 48),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(l.title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800)),
          ),
          TextButton.icon(
            style: TextButton.styleFrom(
              foregroundColor: AppColors.gold,
              backgroundColor: Colors.white12,
            ),
            onPressed: () => context.read<LanguageCubit>().toggle(),
            icon: const Icon(Icons.translate_rounded, size: 18),
            label: Text(isEn ? 'عربي' : 'English'),
          ),
        ]),
        const SizedBox(height: 28),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.gold.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.access_time_filled_rounded,
                size: 16, color: AppColors.gold),
            const SizedBox(width: 6),
            Text(l.available247,
                style: const TextStyle(
                    color: AppColors.gold, fontWeight: FontWeight.w700)),
          ]),
        ),
        const SizedBox(height: 14),
        Text(l.heroTitle,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                height: 1.2,
                fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        Text(l.heroSubtitle,
            style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.4)),
        const SizedBox(height: 24),
        const CallButton(),
        const SizedBox(height: 12),
        WhatsAppButton(label: l.getQuote),
        const SizedBox(height: 10),
        Center(
          child: Text(AppConfig.phoneDisplay,
              textDirection: TextDirection.ltr,
              style: const TextStyle(color: Colors.white54, letterSpacing: 1)),
        ),
      ]),
    );
  }
}
