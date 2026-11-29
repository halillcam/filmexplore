import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/di/injection.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/routes/app_routes.dart';
import 'package:filmexplore/features/onboarding/presentation/widgets/onboarding_slide.dart';
import 'package:filmexplore/features/onboarding/presentation/widgets/page_dots.dart';
import 'package:filmexplore/features/settings/data/settings_repository.dart';
import 'package:flutter/material.dart';

/// Uygulamanın özelliklerini tanıtan kaydırmalı ekran.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, this.mode = OnboardingMode.firstRun});

  final OnboardingMode mode;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (widget.mode == OnboardingMode.replay) {
      Navigator.of(context).pop();
      return;
    }
    await sl<SettingsRepository>().setHasSeenOnboarding();
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(
      AppRoutes.genreSelection,
      arguments: GenreSelectionMode.onboarding,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final slides = [
      OnboardingSlide(
        icon: Icons.explore_rounded,
        title: l10n.onboardingExploreTitle,
        description: l10n.onboardingExploreDesc,
      ),
      OnboardingSlide(
        icon: Icons.event_available_rounded,
        title: l10n.onboardingScheduleTitle,
        description: l10n.onboardingScheduleDesc,
      ),
      OnboardingSlide(
        icon: Icons.people_alt_rounded,
        title: l10n.onboardingActorsTitle,
        description: l10n.onboardingActorsDesc,
      ),
      OnboardingSlide(
        icon: Icons.live_tv_rounded,
        title: l10n.onboardingWatchTitle,
        description: l10n.onboardingWatchDesc,
      ),
    ];
    final isLast = _page == slides.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Visibility(
                visible: !isLast,
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                child: TextButton(onPressed: _finish, child: Text(l10n.skip)),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (page) => setState(() => _page = page),
                children: slides,
              ),
            ),
            PageDots(count: slides.length, index: _page),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: FilledButton(
                onPressed: isLast
                    ? _finish
                    : () => _controller.nextPage(
                          duration: const Duration(milliseconds: 320),
                          curve: Curves.easeOutCubic,
                        ),
                child: Text(isLast ? l10n.getStarted : l10n.next),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
