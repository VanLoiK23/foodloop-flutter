import 'package:flutter/material.dart';

/// Hệ thống Design Tokens của FoodLoop App
/// Được trích xuất chuẩn xác từ Figma Design

class AppTokens {
  // --- COLORS (Màu sắc chuẩn FoodLoop: 60% Cream - 30% Surface - 10% Primary Green) ---
  static const Color brand = Color(0xFF2E7D32);          // 10% Primary Green: #2E7D32
  static const Color brandLight = Color(0xFFE8F5E9);     // Light Green Tint: #E8F5E9
  static const Color accent = Color(0xFFF4B942);         // Semantic / Map Highlight Yellow: #F4B942
  static const Color cream = Color(0xFFFFF8E7);          // 60% Dominant Background Cream: #FFF8E7
  static const Color surface = Color(0xFFFFFFFF);        // 30% White Card Surface: #FFFFFF

  static const Color title = Color(0xFF2B3A35);          // Text Primary Dark: #2B3A35
  static const Color textPrimary = Color(0xFF2B3A35);    // Text Primary: #2B3A35
  static const Color body = Color(0xFF374151);           // Text Body: #374151
  static const Color textSecondary = Color(0xFF6B7280);  // Text Subtitle / Gray: #6B7280
  static const Color muted = Color(0xFF9CA3AF);          // Subtle Muted (chỉ dùng cho decor/divider không mang text chính)
  static const Color border = Color(0xFFE2E8F0);         // Border Gray: #E2E8F0
  static const Color divider = Color(0xFFF3F4F6);        // Subtle Divider: #F3F4F6
  static const Color shadow = Color(0x0C000000);         // Subtle Shadow

  // Success Colors (Trạng thái thành công)
  static const Color success = Color(0xFF3E9B6A);        // Moodboard Success: #3E9B6A
  static const Color successBg = Color(0xFFE8F5E9);      // Soft Green Background: #E8F5E9
  static const Color successText = Color(0xFF2E7D32);    // High-contrast Green Text: #2E7D32

  // Alert & Danger Colors (Khối thông báo đỏ)
  static const Color danger = Color(0xFFD64545);         // Moodboard Danger: #D64545
  static const Color dangerStrong = Color(0xFFDC2626);   // High-contrast Red (>= 4.5:1 với chữ trắng): #DC2626
  static const Color dangerBg = Color(0xFFFEF2F2);       // Light Pink/Red Background: #FEF2F2
  static const Color dangerBorder = Color(0xFFFEE2E2);   // Soft Red Border: #FEE2E2

  // Info Colors (Khối thông báo xanh dương)
  static const Color info = Color(0xFF2563EB);           // Blue Icon / Text: #2563EB
  static const Color infoText = Color(0xFF1E40AF);       // High-contrast Blue Text: #1E40AF
  static const Color infoBg = Color(0xFFEFF6FF);         // Light Blue Background: #EFF6FF
  static const Color infoBorder = Color(0xFFDBEAFE);     // Soft Blue Border: #DBEAFE

  // Warning Colors (Khối cảnh báo vàng / hổ phách - đạt WCAG AA)
  static const Color warning = Color(0xFFB45309);        // Amber Icon (>= 4.5:1 trên #FEF3C7): #B45309
  static const Color warningBg = Color(0xFFFEF3C7);      // Light Amber Background: #FEF3C7
  static const Color warningBorder = Color(0xFFFDE68A);  // Soft Amber Border: #FDE68A
  static const Color warningText = Color(0xFF92400E);    // Dark Amber Text: #92400E

  // Navigation Bar Colors (Tuân thủ Primary Green Moodboard)
  static const Color navActive = brand;                  // Active Tab Circle Green: #2E7D32
  static const Color navActiveBg = brandLight;           // Soft Active Green Bg: #E8F5E9
  static const Color navActiveShadow = Color(0x4D2E7D32); // Soft Shadow for Active Nav Item
  static const Color navUnselected = textSecondary;      // Unselected Icon Color: #6B7280

  // --- SPACING (Khoảng cách) ---
  static const double space2 = 2.0;
  static const double space4 = 4.0;
  static const double space6 = 6.0;
  static const double space8 = 8.0;
  static const double space10 = 10.0;
  static const double space12 = 12.0;
  static const double space14 = 14.0;
  static const double space16 = 16.0;
  static const double space20 = 20.0;
  static const double space24 = 24.0;
  static const double space32 = 32.0;

  // --- BORDER RADIUS (Độ bo góc) ---
  static const BorderRadius radiusSm = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius radiusMd = BorderRadius.all(Radius.circular(12.0));
  static const BorderRadius radiusLg = BorderRadius.all(Radius.circular(16.0));
  static const BorderRadius radiusXl = BorderRadius.all(Radius.circular(20.0));
  static const BorderRadius radiusFull = BorderRadius.all(Radius.circular(999.0));

  // --- TYPOGRAPHY (Kiểu chữ) ---
  static const TextStyle headingLarge = TextStyle(
    fontSize: 20.0,
    fontWeight: FontWeight.w700,
    color: title,
    letterSpacing: -0.2,
  );

  static const TextStyle headingMedium = TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.w700,
    color: title,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14.0,
    fontWeight: FontWeight.w500,
    color: body,
  );

  static const TextStyle bodyRegular = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    color: body,
    height: 1.4,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 13.0,
    fontWeight: FontWeight.w400,
    color: textSecondary,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12.0,
    fontWeight: FontWeight.w400,
    color: textSecondary,
  );

  static const TextStyle link = TextStyle(
    fontSize: 14.0,
    fontWeight: FontWeight.w600,
    color: brand,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.w600,
    color: surface,
    letterSpacing: 0.1,
  );

  // --- SHADOWS ---
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x08000000),
      blurRadius: 10.0,
      offset: Offset(0, 2),
    ),
  ];
}
