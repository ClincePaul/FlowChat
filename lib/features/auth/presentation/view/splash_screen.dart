import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/pop_up_fade.dart';
import 'package:flowchat/features/auth/domain/usecase/app_startup_usecase.dart';
import 'package:flowchat/features/auth/presentation/viewmodel/splash/splash_viewmodel.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final SplashViewModel _viewModel;

  @override
  void initState() {
    super.initState();

    _viewModel = SplashViewModel(AppStartupUseCase());

     _start();
  }

  Future<void> _start() async {
    final route = await _viewModel.decideRoute();

    if (!mounted) return;

    switch (route) {
      case StartupRoute.dashboard:
        context.go(RoutePaths.dashboard);
        break;

      case StartupRoute.onboarding:
        context.go(RoutePaths.onboarding);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemeColors.screenBgColor(context),
      body: Column(
        children: [
          Expanded(
            child: PopUpFade(
              child: Image.asset(
                AppAssets.appIcon,
                width: 130,
                cacheWidth: 800,
              ),
            ),
          ),

          PopUpFade(
            child: Text(
              tr(context, 'app_name_cap'),
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 20.5,
                letterSpacing: 1.2,
                color: AppThemeColors.splashScreenTxtColor(context),
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.sm),
          const LinearProgressIndicator(
            minHeight: 4,
            backgroundColor: Colors.transparent,
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1E88E5)),
          ),
        ],
      ),
    );
  }
}
