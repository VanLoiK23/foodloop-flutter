import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'theme/app_tokens.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';

bool get firebaseReady => Firebase.apps.isNotEmpty;

/// Alias ánh xạ trực tiếp từ [AppTokens] để giữ tương thích cho các module cũ
/// mà vẫn đảm bảo 1 nguồn Design Tokens duy nhất.
class AppColors {
  static const brand = AppTokens.brand;
  static const accent = AppTokens.accent;
  static const cream = AppTokens.cream;
  static const surface = AppTokens.surface;
  static const title = AppTokens.title;
  static const gray = AppTokens.textSecondary;
  static const danger = AppTokens.danger;
  static const greenSoft = AppTokens.success;

  static const dangerStrong = AppTokens.dangerStrong;
  static const border = AppTokens.border;
  static const greenBg = AppTokens.brandLight;
  static const muted = AppTokens.muted;
  static const dangerBg = AppTokens.dangerBg;
  static const dangerBorder = AppTokens.dangerBorder;
  static const shadow = AppTokens.shadow;
  static const navActive = AppTokens.navActive;
}

class AppTheme {
  static ThemeData get data => ThemeData(
        useMaterial3: true,
        fontFamily: 'Inter',
        fontFamilyFallback: const ['SF Pro Text', 'Roboto'],
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppTokens.brand,
          surface: AppTokens.surface,
        ),
        scaffoldBackgroundColor: AppTokens.cream,
      );

  static const pageGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppTokens.cream, Color(0xFFFFFDF7)],
    stops: [0.0, 0.72],
  );
}

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    this.size = 48,
    this.radius = 12,
    this.seed = 1,
  });

  final double size;
  final double radius;
  final int seed;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.network(
        'https://picsum.photos/seed/$seed/200',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: size,
          height: size,
          color: AppColors.greenBg,
          child: const Icon(Icons.image_outlined, color: AppColors.brand),
        ),
      ),
    );
  }
}

class FoodLoopBottomNav extends StatelessWidget {
  const FoodLoopBottomNav({
    super.key,
    required this.currentIndex,
  });

  final int currentIndex;

  void _go(BuildContext context, String route) {
    if (ModalRoute.of(context)?.settings.name == route) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      route,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.border,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 8,
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // 1. Trang chủ
            _item(
              context,
              0,
              Icons.home_outlined,
              '/home',
            ),

            // 2. Tủ lạnh
            _item(
              context,
              1,
              Icons.kitchen_outlined,
              '/virtual-fridge',
            ),

            // 3. Bản đồ
            _item(
              context,
              2,
              Icons.map_outlined,
              '/map',
            ),

            // 4. Mua sắm
            _item(
              context,
              3,
              Icons.shopping_bag_outlined,
              '/shopping',
            ),

            // 5. Hồ sơ
            _item(
              context,
              4,
              Icons.person_outline,
              '/profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(
    BuildContext context,
    int index,
    IconData icon,
    String route,
  ) {
    // Xác định icon đang được chọn
    final selected = index == currentIndex;

    const double circleSize = 52.0;

    // Icon bình thường hoặc icon đang được chọn
    Widget iconWidget = Icon(
      icon,
      size: 24,
      color: selected
          ? Colors.white
          : AppColors.gray,
    );

    // Nếu icon đang được chọn
    if (selected) {
      Widget activeItem = GestureDetector(
        onTap: () {
          _go(context, route);
        },
        child: Container(
          width: circleSize,
          height: circleSize,
          decoration: BoxDecoration(
            color: AppColors.navActive,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.navActive.withValues(alpha: 0.35),
                blurRadius: 15,
                spreadRadius: 4,
              ),
            ],
          ),
          child: Center(
            child: iconWidget,
          ),
        ),
      );

      return Transform.translate(
        offset: const Offset(0, -12),
        child: activeItem,
      );
    }

    // Icon chưa được chọn
    return IconButton(
      onPressed: () {
        _go(context, route);
      },
      icon: iconWidget,
    );
  }
}

void showAppSheet(BuildContext context, Widget child) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => child,
  );
}