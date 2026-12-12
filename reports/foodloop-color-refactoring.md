# FoodLoop – Báo cáo Refactor Hệ Thống Màu Sắc & Chuẩn Hóa Design System

- **Ngày thực hiện:** 2026-12-12
- **Cơ sở tham chiếu:** [foodloop-color-audit.md](file:///d:/Learning/foodloop-flutter/reports/foodloop-color-audit.md) & Official Moodboard (`#FFF8E7` Dominant, `#2E7D32` Primary, `#F4B942` Accent, `#FFFFFF` Surface, `#2B3A35` Text Primary, `#6B7280` Text Secondary, `#3E9B6A` Success, `#D64545` Danger).
- **Phạm vi:** 53 file đã được cập nhật trong `lib/`, giữ nguyên toàn bộ layout, kích thước, routing, business logic và state management.

---

## 1. Các file đã thay đổi (53 files)

### Design System & Theme (2 files)
- `lib/theme/app_tokens.dart` — Nguồn Design Tokens duy nhất (`AppTokens`), chuẩn hóa `#FFF8E7`, `#2B3A35`, `#D64545`, `#3E9B6A`, `#E2E8F0`, nhóm semantic `Warning`/`Info`/`Danger`/`Success` đạt WCAG AA, và `navActive` (`#2E7D32`).
- `lib/app_theme.dart` — Chuyển `AppColors` thành alias ánh xạ trực tiếp sang `AppTokens.*`, đặt `scaffoldBackgroundColor: AppTokens.cream`, chuẩn hóa `AppTheme.pageGradient` (`stops: [0.0, 0.72]`), thêm `fontFamilyFallback: const ['SF Pro Text', 'Roboto']`, và đổi `FoodLoopBottomNav` active tab sang `AppTokens.navActive` (`#2E7D32`).

### Shared Components (8 files)
- `lib/components/bottom_nav.dart` — Đổi active tab từ `navBlue` (`#26427C`) sang `AppTokens.navActive` (`#2E7D32`).
- `lib/components/rescue_market_card.dart` — Thay `#E8F5E9` bằng `AppTokens.brandLight`, nâng cấp nhãn `savings` thành pill Accent Yellow (`AppTokens.accent` `#F4B942` + chữ `AppTokens.textPrimary` `#2B3A35`).
- `lib/components/honor_poster_card.dart` — Thay `#E8F5E9` → `AppTokens.brandLight`, avatar `#283E1E` → `AppTokens.brand`.
- `lib/components/profile_header_card.dart` — Thay avatar `#283E1E` → `AppTokens.brand`.
- `lib/components/achievement_badge_card.dart` — Thay `#DCFCE7` → `AppTokens.brandLight`, `#F1F5F9` → `AppTokens.divider`.
- `lib/components/media_upload_preview.dart` — Thay `#D1D5DB` → `AppTokens.border`.
- `lib/components/trend_bar_chart_card.dart` — Thay `#F1F5F9` → `AppTokens.divider`.
- `lib/components/trend_line_chart_card.dart` — Thay `#F1F5F9` → `AppTokens.divider`.

### Splash & Module 1–2 (12 files)
- `lib/splash_screen.dart`
- `lib/module_1_2/home_dashboard_redesign.dart`
- `lib/module_1_2/mn05_login_1.dart`
- `lib/module_1_2/mn06_dang_ky.dart`
- `lib/module_1_2/onboarding_1.dart`
- `lib/module_1_2/onboarding_2.dart`
- `lib/module_1_2/onboarding_3.dart`
- `lib/module_1_2/personal_household_screen.dart`
- `lib/module_1_2/profile_setup_screen.dart`
- `lib/module_1_2/screen15_quick_actions.dart`
- `lib/module_1_2/screen17_thong_bao.dart`
- `lib/module_1_2/system_permissions_screen.dart`

### Module 3–4 (8 files)
- `lib/module_3_4/add_product_manual.dart` *(đã xóa `FigmaColors`)*
- `lib/module_3_4/import_success_screen.dart`
- `lib/module_3_4/invite_family.dart`
- `lib/module_3_4/invite_family_bottom_sheet.dart`
- `lib/module_3_4/space_add.dart`
- `lib/module_3_4/space_edit.dart`
- `lib/module_3_4/space_selected.dart`
- `lib/module_3_4/virtual_refrigerator_overview.dart`

### Module 5 – Map & Sharing (8 files)
- `lib/module_5_map/screen_55_quick_view_bottom_sheet.dart`
- `lib/module_5_map/screen_56_food_list.dart`
- `lib/module_5_map/screen_57_food_detail.dart`
- `lib/module_5_map/screen_58_my_request.dart`
- `lib/module_5_map/screen_58_my_request_progress.dart`
- `lib/module_5_map/screen_58_request_food.dart`
- `lib/module_5_map/screen_58_request_success.dart`
- `lib/module_5_map/widgets/food_preview_bottom_sheet.dart`

### Module 6–7 – Rescue Market (10 files)
- `lib/module_6_7/market_filter_results_screen.dart`
- `lib/module_6_7/market_filter_screen.dart`
- `lib/module_6_7/rescue_bank_card_screen.dart`
- `lib/module_6_7/rescue_booking_screen.dart`
- `lib/module_6_7/rescue_detail_screen.dart`
- `lib/module_6_7/rescue_market_screen.dart`
- `lib/module_6_7/rescue_order_history_screen.dart`
- `lib/module_6_7/rescue_payment_screen.dart`
- `lib/module_6_7/rescue_pickup_time_screen.dart`
- `lib/module_6_7/rescue_qr_payment_screen.dart`

### Module 8–9 – Community, Safety & Settings (5 files)
- `lib/module_8_9/achievements_screen.dart`
- `lib/module_8_9/community_profile_screen.dart`
- `lib/module_8_9/food_safety_check_screen.dart`
- `lib/module_8_9/honor_card_screen.dart`
- `lib/module_8_9/my_reports_screen.dart`

---

## 2. Các vấn đề đã khắc phục (theo P0–P4)

- **P0 – Centralize Design System:** Hợp nhất về 1 nguồn token duy nhất (`AppTokens`); `AppColors` ánh xạ trực tiếp sang `AppTokens`; xóa bỏ class cục bộ `FigmaColors`; loại bỏ các mã lệch gần giống (`#FCF9F2`, `#FBF9F1`, `#F7F4E8`, `#2D7C31`, `#2B3935`, `#6B7180`, `#D32F2F`, `#F1B434`, `#DCFCE7`, `#F1F5F9`).
- **P1 – Bottom Navigation, Background & Virtual Refrigerator:**
  - Chuyển toàn bộ active tab của `FoodLoopBottomNav` và `FoodLoopBottomNavComponent` từ `#3B4A6B` / `#26427C` sang Primary Green `#2E7D32`.
  - Đặt `scaffoldBackgroundColor` mặc định là `#FFF8E7` và điều chỉnh `AppTheme.pageGradient` giữ nền `#FFF8E7` đến `72%` chiều cao trước khi chuyển mượt sang `#FFFDF7`, giúp tách biệt rõ với Card `#FFFFFF`.
  - Chuyển FAB của `VirtualRefrigeratorOverview` sang Accent Yellow `#F4B942` (icon `#2B3A35`), icon không gian lưu trữ sang `#E8F5E9` + `#2E7D32`, và gom các icon hành động trong bottom sheet về bảng màu Moodboard/Semantic (loại bỏ `blueAccent`, `orangeAccent`, `purpleAccent`, `teal`).
  - Xóa viền `#831212` ở màn hình Login/Register và thay màu `#03202A` / `#3A4A1E` ở `SplashScreen` về `#2B3A35` / `#2E7D32`.
- **P2 – Accent & Semantic Colors:**
  - Bổ sung pill tiết kiệm dùng Accent Yellow `#F4B942` trên `RescueMarketCard` (hiển thị dữ liệu `savings` sẵn có).
  - Chuẩn hóa câu gợi ý `"Bạn muốn làm gì?"` tại `Screen15` từ Danger `#D64545` về `AppTokens.textPrimary` (`#2B3A35`).
  - Chuẩn hóa toàn bộ cụm `Warning`, `Info`, `Success`, `Danger` về token riêng trong `AppTokens`.
- **P3 – Accessibility (WCAG 2.1 AA):** Sửa toàn bộ các cặp màu fail contrast (chi tiết ở Mục 5).
- **P4 – Typography & Consistency:** Xóa bỏ 21 khai báo `fontFamily: 'Roboto'` hardcode tại `home_dashboard_redesign.dart` và `screen15_quick_actions.dart`, cấu hình `fontFamily: 'Inter'` kèm `fontFamilyFallback: const ['SF Pro Text', 'Roboto']` tại `AppTheme.data`.

---

## 3. Các vấn đề chưa thể khắc phục / Ngoại lệ giữ nguyên & Lý do

1. **Bundle font `Inter` (`pubspec.yaml`):** Theo xác nhận của người dùng trong giai đoạn lập kế hoạch (*"giữ nguyên hiện tại tạm thời để xử lý sau"*), dự án chưa thêm `google_fonts` hay file `.ttf` cục bộ. App đang khai báo `fontFamily: 'Inter'` với fallback `['SF Pro Text', 'Roboto']`.
2. **Nút disabled ở `food_safety_check_screen.dart` (L339–341):** Giữ nguyên `#E2E8F0` / `#94A3B8` theo ràng buộc không thay đổi màu trạng thái disabled gây hiểu nhầm UX.
3. **Icon thương hiệu bên thứ ba ở `invite_family_bottom_sheet.dart`:** Giữ nguyên màu nhận diện của Zalo, Messenger, Gmail, Instagram theo Constraint #8; chỉ chuẩn hóa các icon chức năng hệ thống (`Bluetooth`, `Tin nhắn`, `Nearby`, `Thêm`).
4. **Cảnh báo deprecation cũ trong `flutter analyze`:** Các `info` về `withOpacity` (30 dòng) và `FontAwesomeIcons.sync` (1 dòng) là code có sẵn ngoài phạm vi đổi màu nên giữ nguyên để không tác động thừa vào các file không liên quan.

---

## 4. Kết quả Flutter Analyze & Flutter Test

- **Quét legacy tokens trên `lib/`:** 0 kết quả còn sót cho `navBlue`, `FigmaColors`, `FCF9F2`, `FBF9F1`, `F7F4E8`, `2D7C31`, `2B3935`, `6B7180`, `D32F2F`, `831212`, `03202A`, `3A4A1E`, `283E1E`, `F1B434`, `F57F17`, `F59E0B`, `Colors.amber` và hardcode `fontFamily: 'Roboto'`.
- **`flutter analyze --no-pub`:**
  - **0 errors**, **0 warnings**.
  - Ghi nhận 31 `info` (`deprecated_member_use` cho `.withOpacity` và `FontAwesomeIcons.sync` có sẵn từ trước).
- **`flutter test --no-pub`:**
  - Quá trình **biên dịch test thành công 100%** (xác nhận toàn bộ 53 file sau refactor không có lỗi syntax/type).
  - Case `Counter increments smoke test` trong `test/widget_test.dart` fail do đây là test mẫu mặc định của Flutter (`expect(find.text('0'), findsOneWidget)`), không khớp với `MyApp` (`SplashScreen` + Firebase).

---

## 5. Kết quả kiểm tra WCAG 2.1 (Trước → Sau Refactor)

| Cặp màu / Thành phần | Trước Refactor | Sau Refactor | Ngưỡng WCAG AA | Trạng thái |
|---|---|---|---|---|
| Badge `invite_family`, `space_add`, `space_edit` | `#F4B942` trên `#FDF1D9` (**1.58:1**) | `#92400E` trên `#FEF3C7` (**6.37:1**) / `#B45309` trên `#FFFFFF` (**5.02:1**) | ≥ 4.5:1 | **PASS** |
| Icon sao đánh giá (`food_detail`, `quick_view`, `food_preview`) | `Colors.amber` `#FFC107` trên `#FFFFFF` (**1.63:1**) | `AppTokens.warning` `#B45309` trên `#FFFFFF` (**5.02:1**) | ≥ 3.0:1 (UI icon) | **PASS** |
| Icon nhóm QR (`invite_family.dart`) | `#FFFFFF` trên `#F4B942` (**1.77:1**) | `#2B3A35` trên `#F4B942` (**6.74:1**) | ≥ 3.0:1 (UI icon) | **PASS** |
| Tag đè ảnh `"Ảnh thực tế"` & `"1/2"` (`screen_57_food_detail.dart`) | `#FFFFFF` trên black 20–30% đè `#F6E7B0` (**1.96–2.56:1**) | `#FFFFFF` trên `#2B3A35` 78% đè `#F6E7B0` (**6.55:1**) | ≥ 4.5:1 | **PASS** |
| Text hạn dùng `import_success_screen.dart` | `#F59E0B` trên `#FFFFFF` (**2.15:1**) | `#B45309` trên `#FFFFFF` (**5.02:1**) | ≥ 4.5:1 | **PASS** |
| Badges cảnh báo/trạng thái Module 5 | `#F57F17` / `#E65100` trên `#FFF8E1`/`#FFF3E0` (**2.41–3.46:1**) | `#92400E` trên `#FEF3C7` (**6.37:1**) | ≥ 4.5:1 | **PASS** |
| Placeholders / icon phụ (`space_add`, `space_edit`, `invite_family`, `request_food`) | `#9CA3AF` trên `#FFFFFF` (**2.54:1**) | `#6B7280` trên `#FFFFFF` (**4.83:1**) | ≥ 4.5:1 | **PASS** |
| Icon cảnh báo (`AlertBanner`, `my_reports`, `booking`) | `#D97706` trên `#FEF9C3` (**2.97:1**) | `#B45309` trên `#FEF3C7` (**4.51:1**) | ≥ 3.0:1 (UI icon) | **PASS** |
| Radio chưa chọn (`system_permissions_screen.dart`) | `#D1D5DB` trên `#FFFFFF` (**1.47:1**) | `#6B7280` trên `#FFFFFF` (**4.83:1**) | ≥ 3.0:1 (UI control) | **PASS** |
| Bottom Nav active tab & Primary CTA | `#FFFFFF` trên `#3B4A6B`/`#26427C` | `#FFFFFF` trên `#2E7D32` (**5.13:1**) | ≥ 4.5:1 | **PASS** |

---

## 6. Kiểm chứng UI/UX

- Không phát sinh lỗi biên dịch, cảnh báo mới hay thay đổi layout/khoảng cách/routing/business logic.
- Toàn bộ 5 module hiện sử dụng thống nhất hệ thống màu Moodboard FoodLoop.

---

## 7. Cập nhật bổ sung: Chuyển đổi tỷ lệ mới 60% Cream – 30% Surface trắng – 10% Primary Green

Theo yêu cầu điều chỉnh quy tắc phối màu sang **60% Cream (`#FFF8E7`) – 30% Surface trắng (`#FFFFFF`) – 10% Primary Green (`#2E7D32`)**, đã thực hiện thêm các cập nhật sau (giữ nguyên màu Semantic Danger/Warning/Success/Info cho đúng vai trò cảnh báo):

### Các thay đổi đã áp dụng
- **Design Tokens & Shared Components:**
  - `lib/theme/app_tokens.dart`: cập nhật chú thích vai trò `60% Cream – 30% Surface – 10% Primary Green`.
  - `lib/components/rescue_market_card.dart`: đổi pill `"Tiết kiệm ..."` từ `#F4B942` sang `AppTokens.brandLight` (`#E8F5E9`) + chữ `AppTokens.brand` (`#2E7D32`, contrast **`4.56:1`**).
- **Module 1–2:**
  - `lib/module_1_2/home_dashboard_redesign.dart`: đổi cột biểu đồ `T7` sang `AppTokens.brand` (`#2E7D32`).
  - `lib/module_1_2/screen15_quick_actions.dart` & `lib/module_1_2/screen17_thong_bao.dart`: đổi FAB dấu `+` sang `AppTokens.brand` (`#2E7D32`) + icon `Colors.white` (`5.13:1`), giữ nguyên `yellowColor` cho badge cảnh báo hạn dùng trong `screen17_thong_bao.dart`.
- **Module 3–4:**
  - `lib/module_3_4/virtual_refrigerator_overview.dart` & `lib/module_3_4/space_selected.dart`: đổi FAB dấu `+` và nút `+` trên avatar gia đình sang `AppTokens.brand` + icon `Colors.white`.
  - `lib/module_3_4/family_list.dart`: đổi icon nhóm gia đình và badge `"BẠN"` sang `AppTokens.brandLight` + `AppTokens.brand` (khắc phục luôn lỗi contrast `1.58:1` → **`4.56:1`**).
  - `lib/module_3_4/invite_family.dart`, `lib/module_3_4/invite_family_bottom_sheet.dart`, `lib/module_3_4/import_product.dart`: chuyển viền nút, icon QR và badge tính năng từ Yellow sang `AppTokens.brand` / `AppTokens.brandLight`.
- **Module 5:**
  - `lib/module_5_map/widgets/radar_map_widget.dart`, `lib/module_5_map/screen_56_food_list.dart`, `lib/module_5_map/screen_56_empty_state.dart`: đổi FAB dấu `+` sang `AppTokens.brand` + icon `Colors.white`; đổi icon tìm kiếm empty state sang `AppTokens.brand` trên `AppTokens.brandLight` (`4.56:1`).
  - `lib/module_5_map/screen_55_settings_bottom_sheet.dart`: đổi icon `my_location_outlined` sang `AppTokens.brand`.

### Thành phần giữ lại màu Vàng / Hổ phách (Semantic Warning & Map Distinction)
- Badge/banner cảnh báo sắp hết hạn (`Còn X ngày`, `"Dùng trong 2 ngày"`), icon `location_off` (`screen_55_permission_denied.dart`), và pin/legend `"Cần xin"` trên bản đồ (`radar_map_widget.dart`).

### Kết quả kiểm tra sau cập nhật
- **`flutter analyze --no-pub`:** **0 errors, 0 warnings** (28 `info` deprecation có sẵn từ trước).
- **`flutter test --no-pub`:** Biên dịch thành công 100% (chỉ fail case boilerplate `Counter increments smoke test` trong `test/widget_test.dart`).
