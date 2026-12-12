# FoodLoop – Báo cáo Audit Màu Sắc Giao Diện Mobile (60–30–10 & Moodboard)

- **Dự án:** FoodLoop Flutter (`d:\Learning\foodloop-flutter`)
- **Phạm vi kiểm tra:** Toàn bộ source code UI mobile trong `lib/` (2 file theme/tokens, 23 reusable components trong `lib/components/`, 2 widgets bản đồ trong `lib/module_5_map/widgets/`, và 57 file màn hình / bottom sheet thuộc `splash_screen.dart` và 5 module `module_1_2`, `module_3_4`, `module_5_map`, `module_6_7`, `module_8_9`) đối chiếu với bảng màu Moodboard chính thức (`Moodboard.png` & tài liệu chuẩn).
- **Phương pháp đánh giá tỷ lệ 60–30–10:** Dự án hiện **không có ảnh chụp màn hình (screenshot) thực tế** của các màn hình ứng dụng trong repository (chỉ có `Moodboard.png`, `assets/images/Logo.png`, `onboarding_1..3.png`). Do đó, toàn bộ đánh giá tỷ lệ trong mục 2 là **đánh giá định tính (ước tính)** dựa trên cấu trúc widget tree, thuộc tính nền (`Scaffold`, `LinearGradient`, `Container`), phân bổ vùng card/CTA/badge trong source code — **không đếm số lần xuất hiện HEX và không suy diễn tỷ lệ phần trăm giả định**.

---

## Tài liệu chuẩn đối chiếu (Official FoodLoop Moodboard)

| Vai trò (Role) | Tên màu | HEX chuẩn | Tỷ lệ mục tiêu | Mô tả sử dụng |
|---|---|---|---|---|
| **Background / Dominant** | Cream | `#FFF8E7` | **60%** | Nền chính ứng dụng, tạo cảm giác thân thiện, nhẹ nhàng, sạch sẽ |
| **Primary / Secondary** | Green | `#2E7D32` | **30%** | Nút hành động chính (Main buttons), active tabs, yếu tố an toàn & bền vững |
| **Accent** | Yellow | `#F4B942` | **10%** | Điểm nhấn CTA phụ/FAB, nhãn giảm giá (discount tags), cảnh báo hạn dùng, highlights |

**Màu bổ trợ chính thức ghi nhận trên `Moodboard.png` & Typography:**
- **Surface:** `#FFFFFF` (Food cards, bottom nav)
- **Text Primary:** `#2B3A35` (Headings, main text)
- **Text Secondary:** `#6B7280` (Subtitles, minor details)
- **Danger (Feedback):** `#D64545` (Expired alerts, delete actions)
- **Success (Feedback):** `#3E9B6A` (Completed sharing, safety checks)
- **Font:** Primary `Inter` · Fallback `San Francisco` (iOS), `Roboto` (Android)

---

### 1. Overall Assessment

1. **Mức độ tuân thủ Moodboard: Trung bình – Khá (Có sự phân mảnh Design System giữa các module)**
   - **Điểm đạt:** Nhóm màu chủ đạo Green (`#2E7D32`) được giữ khá đồng nhất cho các CTA chính ở hầu hết các màn hình, kết hợp với bề mặt thẻ trắng (`#FFFFFF`) và chữ tối (`#2B3A35` / `#1F2937`). Module 5 (`module_5_map`) bám sát mã màu `#FFF8E7` nhất; Module 6–7 và 8–9 có hệ thống component tái sử dụng tương đối quy củ (`AppTokens`).
   - **Điểm lệch trọng tâm:** Hệ thống tồn tại **3–4 nguồn định nghĩa màu song song không khớp nhau**:
     1. `lib/app_theme.dart` (`AppColors`) dùng đúng `#FFF8E7`, `#2B3A35`, `#D64545`, nhưng `AppTheme.data.scaffoldBackgroundColor` lại đặt là `Colors.white` (`#FFFFFF`), và `AppTheme.pageGradient` chuyển từ `#FFF8E7` sang `#FFFFFF`.
     2. `lib/theme/app_tokens.dart` (`AppTokens`) định nghĩa sai lệch các token gốc: `cream = #FCF9F2` (lệch khỏi `#FFF8E7`), `title = #1F2937` (lệch khỏi `#2B3A35`), `danger = #DC2626` (lệch khỏi `#D64545`), `navBlue = #26427C`, và thiếu token `Success` (`#3E9B6A`).
     3. `lib/module_3_4/add_product_manual.dart` tự tạo class riêng `FigmaColors` (`background = #FBF9F1`, `danger = #EF4444`).
     4. `lib/module_1_2/*` hardcode màu trực tiếp, thậm chí sai lệch nhẹ mã brand (`#2D7C31` thay vì `#2E7D32` ở `home_dashboard_redesign.dart` và `screen17_thong_bao.dart`), dùng `fontFamily: 'Roboto'` cứng ở `home_dashboard_redesign.dart` thay vì `Inter`, và `pubspec.yaml` chưa khai báo asset font `Inter`.

2. **Mức độ phù hợp với nguyên tắc 60–30–10: Đạt một phần, mất cân đối ở cả hai thái cực**
   - **Nền Cream 60% bị thu hẹp thành trắng:** Trong `module_1_2` và `module_3_4`, phần lớn màn hình dùng gradient từ `#FFF8E7` xuống `#FFFFFF` (`stops: [0.0, 0.3]` hoặc `[0.0, 0.4]` trên `home_dashboard_redesign.dart`, `onboarding_1..3.dart`, `screen17_thong_bao.dart`). Kết quả là **phần lớn diện tích nền thực tế trở thành `#FFFFFF`**, làm mờ ranh giới giữa Background (`#FFF8E7`) và Surface card (`#FFFFFF`).
   - **Accent Yellow 10% bị thiếu hụt nghiêm trọng hoặc thay thế bởi màu khác:** Rất nhiều luồng màn hình (đặc biệt toàn bộ `module_1_2` auth/onboarding/setup, đa số màn hình `module_6_7` kể cả `RescueMarketScreen` nơi Moodboard quy định dùng Yellow cho *Discount tags, highlights*, và phần lớn `module_8_9`) có **0% màu Accent Yellow (`#F4B942`)**, thay vào đó dùng bảng màu Tailwind Amber (`#FEF3C7`, `#FDE68A`, `#D97706`) hoặc hoàn toàn không có điểm nhấn Accent.
   - **Màu ngoài Moodboard chiếm vai trò Primary/Nav:** Thanh điều hướng chính (`FoodLoopBottomNav` và `FoodLoopBottomNavComponent`) dùng màu xanh dương đậm **`#3B4A6B` / `#26427C`** (`navBlue`) cho nút tab đang chọn nổi bật ở **tất cả các màn hình chính**, và `virtual_refrigerator_overview.dart` còn dùng `navBlue` cho FAB và toàn bộ icon khu vực lưu trữ (`#EEF2FF` + `#3B4A6B`). Đây là sai lệch vai trò lớn nhất vì Moodboard quy định rõ Primary Green `#2E7D32` dùng cho *"Main buttons, active tabs"*.

3. **Các vấn đề nổi bật**
   - Vi phạm tương phản WCAG (Level AA) xảy ra phổ biến trên các **badge cảnh báo/hạn dùng nền vàng nhạt chữ cam vàng** (`#F57F17` trên `#FFF8E1`/`#FFF3E0` = `2.41–2.49:1`), chữ/icon trắng trên `#F4B942` (`1.77:1`), chữ `#F4B942` trên nền trắng hoặc kem (`1.58–1.77:1`), và tag trắng trên nền mờ 20–30% đè lên nền vàng nhạt (`1.96–2.56:1`).
   - Xuất hiện các màu lạc quẻ không có trong Moodboard: viền đỏ sẫm `#831212` quanh logo ở `mn05_login_1.dart` & `mn06_dang_ky.dart`; nền `#03202A` & `#3A4A1E` ở `splash_screen.dart`; bảng màu cầu vồng (`blueAccent`, `orangeAccent`, `purpleAccent`, `teal`) trong bottom sheet `virtual_refrigerator_overview.dart` và `invite_family_bottom_sheet.dart`.
   - Lạm dụng màu Danger (`#D64545`) cho chữ tiêu đề phụ bình thường ở `screen15_quick_actions.dart` (`"Bạn muốn làm gì?"`).

---

### 2. Color Usage Analysis

> **Lưu ý phương pháp:** Tất cả phân tích dưới đây là **ước tính định tính** dựa trên cấu trúc widget tree và token màu trong source code (do thiếu screenshot thực tế).

#### A. Tổng hợp Tokens & Shared Components

| Nguồn / Component | Background / Surface | Green | Yellow / Amber | Màu ngoài Moodboard / Ghi chú |
|---|---|---|---|---|
| `lib/app_theme.dart` (`AppColors`, `AppTheme`) | `cream: #FFF8E7`, `surface: #FFFFFF`, `scaffoldBackgroundColor: Colors.white` | `brand: #2E7D32`, `greenSoft: #3E9B6A`, `greenBg: #E8F5E9` | `accent: #F4B942` | `navBlue: #3B4A6B` (active tab), `dangerStrong: #DC2626`, `border: #E2E8F0` |
| `lib/theme/app_tokens.dart` (`AppTokens`) | `cream: #FCF9F2` (lệch), `surface: #FFFFFF` | `brand: #2E7D32`, `brandLight: #E8F5E9` (thiếu `#3E9B6A`) | `accent: #F4B942`, `warningBg: #FEF9C3`, `warningBorder: #FDE68A`, `warning: #D97706`, `warningText: #92400E` | `navBlue: #26427C` (khác `#3B4A6B`), `title: #1F2937` (lệch `#2B3A35`), `danger: #DC2626` (lệch `#D64545`), `info: #2563EB` |
| `lib/components/bottom_nav.dart` & `FoodLoopBottomNav` | Nền thanh nav `#FFFFFF`, viền `#E5E7EB` / `#E2E8F0` | Không dùng (0%) | Không dùng (0%) | Active tab dùng vòng tròn nổi `navBlue` (`#26427C` hoặc `#3B4A6B`) + shadow xanh dương |
| `lib/components/primary_button.dart` | Nền trắng khi `isOutlined` | Nút chính `#2E7D32` (`AppTokens.brand`) | Không dùng | Disabled dùng `#2E7D32` alpha 50% |
| `lib/components/honor_poster_card.dart` & `profile_header_card.dart` | Mặc định `#E8F5E9`, thẻ con `#FFFFFF` | Avatar nền `#283E1E` (xanh rêu tối ngoài Moodboard), số liệu `#2E7D32` | Không dùng | `#283E1E` không thuộc bảng màu chuẩn |
| `lib/components/achievement_badge_card.dart` | Card `#FFFFFF`, icon unlocked `#DCFCE7`, locked `#F1F5F9` | Thanh tiến độ & icon `#2E7D32` | Không dùng | `#DCFCE7` & `#F1F5F9` chưa đồng bộ với `#E8F5E9` & `#F3F4F6` |

#### B. Phân tích theo từng màn hình (Ước tính định tính từ source code)

| Screen | Background | Green | Yellow | Assessment |
|---|---|---|---|---|
| `splash_screen.dart` | Nền đặc `#F7F4E8` (lệch `#FFF8E7`) | Logo nền `#3A4A1E` (xanh rêu tối, không phải `#2E7D32`) | Không có (0%) | **Ước tính:** Nền lệch tông kem chuẩn, dùng thêm ellipse `#03202A` và logo `#3A4A1E` lạc bảng màu Moodboard. |
| `onboarding_1.dart`, `onboarding_2.dart`, `onboarding_3.dart` | Gradient `#FFF8E7` → `#FFFFFF` (`stops: [0.0, 0.4]`) | Nút "Tiếp tục" `#2E7D32`, dot active `#2E7D32` | Không có (0%) | **Ước tính:** Phần nền dưới (60% chiều cao) chuyển trắng sớm; cân bằng Green tốt, thiếu điểm nhấn Yellow trong minh họa/UI. |
| `mn05_login_1.dart`, `mn06_dang_ky.dart` | Gradient `#FFF8E7` → `#FFFFFF`, input trắng 50% alpha | Nút submit `#2E7D32`, link & viền focus `#2E7D32` | Không có (0%) | **Ước tính:** Khá gọn; lỗi viền logo `#831212` (đỏ nâu) và `Colors.red`/`Colors.redAccent` chưa chuẩn Moodboard. |
| `personal_household_screen.dart`, `profile_setup_screen.dart` | Gradient `#FFF8E7` → `#FFFFFF`, card `#FFFFFF` / `#E8F5E9` | Nút chính `#2E7D32`, active card `#E8F5E9` + viền `#2E7D32` | Không có (0%) | **Ước tính:** Đạt tốt vai trò Background/Surface/Primary, thiếu Accent Yellow nhẹ cho chi tiết phụ. |
| `system_permissions_screen.dart` | Gradient `#FFF8E7` → `#FFFFFF`, card `#FFFFFF` / `#E8F5E9` | Nút chính `#2E7D32`, card chọn dùng Success `#3E9B6A` | Không có (0%) | **Ước tính:** Hợp lý khi dùng `#3E9B6A` cho trạng thái chọn/hoàn tất quyền; radio chưa chọn `#D1D5DB` hơi nhạt. |
| `home_dashboard_redesign.dart` | Gradient `#FFF8E7` → `#FFFFFF` (`stops: [0.0, 0.3]`), card `#FFFFFF` chiếm đa số | Hardcode `#2D7C31` (lệch `#2E7D32`) cho nút, icon, 1 cột chart, card Tác động xanh `#E8F5E9` | `#F4B942` cho badge "Còn X ngày" và 1 cột chart `T7` | **Ước tính:** Trắng `#FFFFFF` lấn át `#FFF8E7` (chỉ 30% trên cùng có gradient kem); tỷ lệ Green/Yellow hợp lý nhưng sai mã `#2D7C31`, font `Roboto` cứng, Bottom Nav dùng `#3B4A6B`. |
| `screen15_quick_actions.dart` | Gradient `#FFF8E7` → `#FFFFFF`, card `#FFFFFF`, icon box `#F1F5F2` | 4 nút hành động trên card `#2E7D32` | FAB dấu `+` nền `#F4B942` | **Ước tính:** Tốt về bố cục 60–30–10 với FAB Yellow; lỗi ngữ nghĩa dùng `#D64545` (Danger) cho phụ đề `"Bạn muốn làm gì?"`. |
| `screen17_thong_bao.dart` | Gradient `#FFF8E7` → `#FFFFFF` (`stops: [0.0, 0.3]`), card `#FFFFFF` | Hardcode `#2D7C31` cho icon/link | FAB `#F4B942`, badge cảnh báo | **Ước tính:** Gradient dừng ở 0.3 làm nền dưới trắng hoàn toàn; dùng lệch mã `#2D7C31`. |
| `virtual_refrigerator_overview.dart` | `AppTheme.pageGradient` (`#FFF8E7` → `#FFFFFF`), card `#FFFFFF` | Badge an toàn, link, chấm đồng bộ `#2E7D32` | Avatar `+` badge & badge cận hạn `#F4B942` | **Ước tính:** Bị phân tán màu mạnh do `navBlue` (`#3B4A6B`) dùng cho cả FAB, icon 4 khu vực lưu trữ (`#EEF2FF`), và Bottom Nav; bottom sheet dùng thêm `blueAccent`, `orangeAccent`, `purpleAccent`, `teal`. |
| `space_selected.dart` | `AppTheme.pageGradient` (`#FFF8E7` → `#FFFFFF`), card `#FFFFFF` | Filter/tab active `#2E7D32`, badge `#E8F5E9` | FAB `#F4B942`, badge sắp hết hạn `#F4B942` | **Ước tính:** Phân bổ 60–30–10 tốt hơn màn tổng quan, FAB `#F4B942` nổi bật, vẫn giữ Bottom Nav `navBlue`. |
| `space_add.dart`, `space_edit.dart` | `AppTheme.pageGradient`, card `#FFFFFF` | Nút Lưu `#2E7D32`, chip chọn `#E8F5E9` + `#2E7D32` | Card nhắc hạn dùng `#F4B942` (alpha 20% + text `#F4B942`) | **Ước tính:** Ổn về cấu trúc, nhưng text/icon `#F4B942` trên nền trắng/vàng nhạt mất tương phản nghiêm trọng. |
| `family_list.dart`, `invite_family.dart`, `invite_family_bottom_sheet.dart` | `AppTheme.pageGradient`, card `#FFFFFF`, sheet `#FFFFFF` | Nút mời `#2E7D32`, chip `#E8F5E9` | Icon sao/nhóm/badge `#F4B942` | **Ước tính:** `invite_family.dart` đặt icon trắng trên nền `#F4B942` và chữ `#F4B942` trên nền 20% `#F4B942` gây lỗi contrast; sheet dùng màu app ngoài (`Colors.blue`, `purpleAccent`, `red`, `green`). |
| `storage_space_selection.dart`, `realtime_sync.dart`, `import_product.dart`, bottom sheets `module_3_4` | `AppTheme.pageGradient` hoặc `#FFF8E7` | Nút & badge `#2E7D32` / `#E8F5E9` | Điểm nhấn phụ `#F4B942` (ở `import_product`, `product_selected_bottom_sheet`) | **Ước tính:** Tương đối ổn, nền gradient vẫn thiên trắng ở nửa dưới. |
| `add_product_manual.dart`, `import_success_screen.dart` | Nền đặc `#FBF9F1` (`FigmaColors.background`), card `#FFFFFF` | Nút & icon `#2E7D32` (`FigmaColors.brand`) | `import_success_screen` dùng `#F59E0B` cho text "Còn X ngày"; `add_product_manual` 0% Yellow | **Ước tính:** Nền `#FBF9F1` gần `#FFF8E7` nhưng lệch token; `#F59E0B` trên trắng thiếu tương phản. |
| `screen_55_map_radar.dart` (+ `radar_map_widget.dart`), `screen_55_permission_request.dart`, `screen_55_permission_denied.dart` | `AppColors.cream` (`#FFF8E7`) ở header/scaffold; vùng bản đồ nền `#EFF5ED` + đường `#FFFFFF` | Nút, chip chọn, tâm radar, pin "Đang cho" `#2E7D32` | FAB `+` trên bản đồ, pin & legend "Cần xin", icon `permission_denied` `#F4B942` | **Ước tính:** Tuân thủ Moodboard tốt nhất ứng dụng (Cream `#FFF8E7`, Green `#2E7D32`, Yellow `#F4B942` đúng vai trò phân loại và FAB); trừ Bottom Nav `navBlue`. |
| `screen_56_food_list.dart`, `screen_56_empty_state.dart`, `screen_57_food_detail.dart`, `screen_55_quick_view_bottom_sheet.dart` | `AppColors.cream` (`#FFF8E7`), card `#FFFFFF` | Toggle, chip, CTA "Đặt giữ/Yêu cầu" `#2E7D32` | FAB `#F4B942`; banner ảnh `#F6E7B0`; badge `#FFF8E1`/`#FFF3E0` + `#F57F17`/`#E65100`; sao `Colors.amber` | **Ước tính:** Phân bổ 60–30–10 hợp lý, nhưng dùng quá nhiều sắc độ vàng/cam tự do ngoài `#F4B942` khiến nhiều badge và overlay fail WCAG. |
| `screen_58_request_food.dart`, `screen_58_request_success.dart`, `screen_58_my_request_progress.dart`, `screen_58_my_request.dart` | `AppColors.cream` (`#FFF8E7`), card `#FFFFFF` | CTA chính, bước hoàn tất `#2E7D32` | Status badge & active timeline `#FFF8E1`/`#FFF3E0` + `#F57F17` | **Ước tính:** Bố cục màu sạch sẽ theo `#FFF8E7`, chỉ cần chuẩn hóa màu status badge để đạt tương phản. |
| `rescue_market_screen.dart`, `market_filter_screen.dart`, `market_filter_results_screen.dart` | `AppTokens.cream` (`#FCF9F2`), card `#FFFFFF` | Nút Lọc/Áp dụng, chip active `#E8F5E9` + `#2E7D32` | **Không có (0%)** | **Ước tính:** Nền kem lệch (`#FCF9F2`). Đáng chú ý là **Chợ giải cứu** thiếu hoàn toàn Accent Yellow `#F4B942` cho discount tags/highlights như Moodboard chỉ định. |
| `rescue_detail_screen.dart`, `rescue_booking_screen.dart`, `rescue_pickup_time_screen.dart` | `AppTokens.cream` (`#FCF9F2`), card `#FFFFFF` | CTA "Đặt mua/Xác nhận", giá giảm `#2E7D32` | `rescue_detail`: banner `#F1B434` (lệch `#F4B942`) + chữ `#452200`; `booking`/`pickup`: banner cảnh báo `#FEF3C7`/`#D97706`/`#92400E`/`#B45309` | **Ước tính:** Hài hòa, chữ `#452200` trên `#F1B434` đọc rất rõ, nhưng nên thống nhất về `#F4B942`. |
| `rescue_payment_screen.dart`, `rescue_bank_card_screen.dart`, `rescue_qr_payment_screen.dart`, `rescue_order_history_screen.dart` | `AppTokens.cream` (`#FCF9F2`), card `#FFFFFF` | CTA `#2E7D32`, icon nền `#E8F5E9`/`#F7F4E8` | Không có (0%) | **Ước tính:** Xuất hiện cụm Info Blue (`#EFF6FF` / `#2563EB` / `#1E40AF`) cho trạng thái chờ thanh toán/hoàn tiền; có `#1E293B` vẽ QR và `#F7F4E8` lệch token. |
| `settings_screen.dart`, `achievements_screen.dart`, `impact_trends_screen.dart`, `received_thanks_screen.dart`, `decision_review_screen.dart`, `account_support_screen.dart`, `appeal_and_support_screen.dart`, `report_appeal_screen.dart` | `AppTokens.cream` (`#FCF9F2`), card `#FFFFFF` | CTA, switch, progress bar, chart `#2E7D32` | Không có (0%) | **Ước tính:** Đồng bộ cao về cấu trúc, nền hơi nhạt (`#FCF9F2`), thiếu điểm nhấn Yellow nhẹ (0%) ở các màn thành tựu/vinh danh; Bottom Nav dùng `#26427C`. |
| `community_profile_screen.dart`, `food_safety_check_screen.dart`, `my_reports_screen.dart`, `honor_card_screen.dart` | `AppTokens.cream` (`#FCF9F2`), card `#FFFFFF`; `honor_card` cho phép chọn nền `#E8F5E9` / `#FFFFFF` / `#F7F4E8` | CTA, progress, avatar `#283E1E`, số liệu `#2E7D32` | Badge `#FDE68A` + chữ `#92400E` (`community_profile`, `food_safety_check`, `my_reports`); `my_reports` có warning `#FEF9C3`/`#D97706` | **Ước tính:** Tương phản badge `#92400E` trên `#FDE68A` đạt chuẩn tốt; `honor_card` vẫn dùng `#F7F4E8` và `#283E1E` thay vì `#FFF8E7` và `#2E7D32`. |

---

### 3. Issues Found

| Severity | File / Component | Current Color | Problem | Recommendation |
|---|---|---|---|---|
| **Critical** | `lib/app_theme.dart` (`FoodLoopBottomNav`, L26, L190) & `lib/components/bottom_nav.dart` (`AppTokens.navBlue`, L38, L88) | `#3B4A6B` & `#26427C` (Navy Blue) | Thanh điều hướng dùng trên gần như toàn bộ ứng dụng sử dụng màu xanh dương đậm cho tab đang chọn, trái trực tiếp với Moodboard quy định Primary Green `#2E7D32` cho *"Main buttons, active tabs"* và làm lệch tỷ lệ 30% Green. | Thay `navBlue` bằng `#2E7D32` (hoặc active pill `#E8F5E9` + icon/chữ `#2E7D32`) để thống nhất nhận diện thương hiệu. |
| **Critical** | `lib/theme/app_tokens.dart` (L11, L14, L22, L38) vs `lib/app_theme.dart` (L9–26) | `AppTokens.cream: #FCF9F2`, `title: #1F2937`, `danger: #DC2626`, `navBlue: #26427C` | Tồn tại 2 bảng token xung đột nhau giữa `module_1_2..5` (`AppColors`) và `module_6_7..8_9` (`AppTokens`), khiến màu nền, chữ tiêu đề, màu báo lỗi và màu nav không khớp giữa các màn hình. | Hợp nhất thành 1 Design System duy nhất với `cream = #FFF8E7`, `title = #2B3A35`, giữ `#D64545` (hoặc chuẩn hóa `#DC2626` có ghi chú WCAG). |
| **High** | `lib/module_1_2/home_dashboard_redesign.dart` (L41–49), `onboarding_1..3.dart`, `mn05_login_1.dart`, `mn06_dang_ky.dart`, `personal_household_screen.dart`, `profile_setup_screen.dart`, `system_permissions_screen.dart`, `screen15_quick_actions.dart`, `screen17_thong_bao.dart`, `lib/app_theme.dart` (L34, L37–41) | `LinearGradient([#FFF8E7, #FFFFFF])` (nhiều màn `stops: [0.0, 0.3]` / `[0.0, 0.4]`), `scaffoldBackgroundColor: Colors.white` | Nền chuyển sang trắng `#FFFFFF` quá sớm làm phần lớn màn hình có nền trắng trùng màu với các Card (`#FFFFFF`), triệt tiêu vai trò 60% Cream `#FFF8E7` và giảm phân cấp Surface. | Đặt `scaffoldBackgroundColor` mặc định là `#FFF8E7`, hoặc chỉ dùng gradient nhẹ ở cuối màn hình (`stops: [0.65, 1.0]`) để giữ vùng Dominant `#FFF8E7`. |
| **High** | `lib/module_3_4/virtual_refrigerator_overview.dart` (L184–206, L450, L525–526) | `FAB: #3B4A6B`, space icon bg `#EEF2FF` + `#3B4A6B`, sheet dùng `blueAccent`, `orangeAccent`, `purpleAccent`, `teal` | Màn hình trung tâm Tủ lạnh ảo dùng Navy Blue cho FAB và tất cả thẻ không gian lưu trữ, kèm 4 màu Material rực rỡ trong bottom sheet, phá vỡ hoàn toàn bảng màu 60–30–10 của Moodboard. | Đổi FAB sang `#F4B942` (giống `space_selected.dart`) hoặc `#2E7D32`, icon space sang `#E8F5E9` + `#2E7D32`, và gom icon bottom sheet về `#2E7D32` / `#2B3A35` / `#D64545`. |
| **High** | `lib/module_6_7/rescue_market_screen.dart` & `market_filter_results_screen.dart` | 0% Yellow (`#F4B942`) | Moodboard chỉ định Accent `#F4B942` cho *"Discount tags, highlights"*, nhưng toàn bộ màn Chợ giải cứu & Kết quả lọc hoàn toàn thiếu thẻ giảm giá/điểm nhấn vàng, khiến giao diện đơn điệu và không đạt tỷ lệ ~10% Accent. | Bổ sung badge `% giảm giá` hoặc nhãn `"Sắp hết giờ"` sử dụng nền `#F4B942` + chữ `#2B3A35` trên `RescueMarketCard`. |
| **High** | `lib/module_3_4/invite_family.dart` (L332–333, L367, L370), `space_add.dart` (L464–467, L492–503), `space_edit.dart` (L472–483), `import_success_screen.dart` (L201, L245–249) | `#FFFFFF` trên `#F4B942`; `#F4B942` text trên `#FFFFFF`/20% `#F4B942`; `#F59E0B` text trên `#FFFFFF` | Kết hợp chữ/icon sáng trên nền vàng hoặc chữ vàng trên nền trắng/kem tạo độ tương phản từ `1.58:1` đến `2.15:1`, không đọc được trên màn hình di động ngoài trời. | Đổi icon trên `#F4B942` sang `#2B3A35`; đổi text vàng trên nền trắng/vàng nhạt sang `#92400E` hoặc `#2B3A35` trên nền `#FEF3C7` / `#F4B942`. |
| **High** | `lib/module_5_map/screen_56_food_list.dart` (L435–444), `screen_57_food_detail.dart` (L105–138, L205–214), `screen_55_quick_view_bottom_sheet.dart` (L119–133), `food_preview_bottom_sheet.dart` (L106–120), `screen_58_my_request_progress.dart` (L163–174, L330–331), `screen_58_request_success.dart` (L118–127) | `#F57F17` trên `#FFF8E1`/`#FFF3E0`; `#FFFFFF` trên `black` 20–30% đè `#F6E7B0` | Hàng loạt badge trạng thái và tag đè ảnh trong Module 5 có độ tương phản chỉ `1.96:1` – `2.56:1`, không đạt chuẩn WCAG AA (`4.5:1` cho chữ nhỏ 10–11px). | Thay text/icon `#F57F17` bằng `#92400E` (hoặc `#452200`); tăng lớp phủ tag ảnh lên `black` alpha `0.60` (`#000000` 60%) hoặc nền `#2B3A35`. |
| **Medium** | `lib/module_1_2/home_dashboard_redesign.dart` (L209, L259, L343, L414, L533, L674, L707, L784, L996) & `screen17_thong_bao.dart` (L32) | `#2D7C31`, `#2B3935`, `#6B7180`, `#D32F2F`, `fontFamily: 'Roboto'` | Hardcode lệch 1–2 đơn vị HEX so với Moodboard (`#2E7D32`, `#2B3A35`, `#6B7280`, `#D64545`) và ép dùng font `Roboto` thay vì `Inter`. | Refactor sang dùng token chuẩn từ theme (`#2E7D32`, `#2B3A35`, `#6B7280`, `#D64545`) và bỏ hardcode `fontFamily: 'Roboto'`. |
| **Medium** | `lib/module_1_2/mn05_login_1.dart` (L143) & `mn06_dang_ky.dart` (L371) | `Border.all(color: Color(0xFF831212))` | Viền đỏ rượu sẫm `#831212` bao quanh logo hình tròn không nằm trong Moodboard và không mang ngữ nghĩa lỗi. | Đổi màu viền khung logo sang `#2E7D32` (hoặc `#E2E8F0` / bỏ viền). |
| **Medium** | `lib/splash_screen.dart` (L22–25) | `_bg: #F7F4E8`, `_ellipseColor: #03202A`, `_logoColor: #3A4A1E` | Màn chào đầu tiên của app không dùng `#FFF8E7` và `#2E7D32`, tạo cảm giác lệch tông ngay khi mở app. | Chỉnh `_bg` sang `#FFF8E7` và `_logoColor` sang `#2E7D32` (giữ `_textColor: #2B3A35`). |
| **Medium** | `lib/module_1_2/screen15_quick_actions.dart` (L115) | `Color(0xFFD64545)` cho text `"Bạn muốn làm gì?"` | Dùng màu Danger (chỉ dành cho cảnh báo hết hạn / hành động xóa) cho một câu gợi ý điều hướng bình thường. | Đổi màu text sang `#2B3A35` hoặc `#6B7280` (hoặc `#2E7D32` nếu muốn nhấn mạnh nhẹ). |
| **Medium** | `lib/module_3_4/add_product_manual.dart` (L11–20) & `import_success_screen.dart` | `FigmaColors` (`#FBF9F1`, `#1F2937`, `#EF4444`) | Định nghĩa class màu cục bộ riêng, tách rời khỏi Design System của dự án. | Thay thế `FigmaColors` bằng Design Tokens thống nhất của dự án. |
| **Medium** | `lib/module_6_7/rescue_detail_screen.dart` (L233) & `lib/module_8_9/honor_card_screen.dart` (L27, L33) & `rescue_order_history_screen.dart` (L403) | `#F1B434` (gần `#F4B942`), `#F7F4E8` (gần `#FFF8E7`), `#283E1E` (`honor_poster_card.dart` L70 & `profile_header_card.dart` L33) | Các sắc độ "gần giống" gây phân mảnh token: `#F1B434` thay cho `#F4B942`, `#F7F4E8` thay cho `#FFF8E7`, `#283E1E` thay cho `#2E7D32`. | Chuẩn hóa `#F1B434` → `#F4B942`, `#F7F4E8` → `#FFF8E7`; giữ hoặc chuẩn hóa `#283E1E` thành token riêng nếu là màu logo cố định. |
| **Medium** | `lib/module_3_4/invite_family_bottom_sheet.dart` (L132–145) | `Colors.blue`, `Colors.blueAccent`, `Colors.red`, `Colors.green`, `Colors.purpleAccent` | Chấp nhận màu thương hiệu bên thứ 3 cho icon Zalo/Messenger/Gmail/Instagram, nhưng các icon chức năng hệ thống (`Bluetooth`, `Tin nhắn`, `Nearby`, `Thêm`) dùng màu Material rực thiếu đồng bộ. | Giữ màu brand app ngoài nếu cần nhận diện, nhưng đưa icon hệ thống (`Bluetooth`, `Tin nhắn`, `Nearby`, `Thêm`) về `#2E7D32` / `#2B3A35` trên nền `#E8F5E9` / `#F3F4F6`. |
| **Low** | `pubspec.yaml` & `lib/app_theme.dart` (L32) | `fontFamily: 'Inter'` khai báo trong theme nhưng chưa bundle font `Inter` | Chưa có thư mục font `Inter` trong `pubspec.yaml`; trên Android sẽ tự fallback sang `Roboto`, trên iOS sang San Francisco (đúng cơ chế fallback nhưng chưa đạt Primary `Inter`). | Thêm package `google_fonts` hoặc bundle file font `Inter` vào `assets/fonts/` và khai báo trong `pubspec.yaml`. |
| **Low** | `lib/module_6_7/rescue_payment_screen.dart` (L430–464) & `rescue_order_history_screen.dart` (L342–373) | `#EFF6FF`, `#DBEAFE`, `#2563EB`, `#1E40AF`, `#1E3A8A` | Nhóm màu Info Blue cho trạng thái "Đang chờ thanh toán / Đang hoàn tiền" là màu ngữ nghĩa hợp lý, nhưng chưa có trong Moodboard gốc; đồng thời viết hardcode thay vì dùng `AppTokens.info*`. | Đưa nhóm màu `Info` vào Design Token chính thức và thay thế các giá trị hardcode bằng token. |

---

### 4. Accessibility (Kiểm tra độ tương phản WCAG 2.1)

Ngưỡng chuẩn đối chiếu:
- **Normal text (< 18pt regular hoặc < 14pt bold):** `>= 4.5:1`
- **Large text (>= 18pt regular hoặc >= 14pt bold):** `>= 3.0:1`
- **UI Components & Graphical Objects (icon thông tin, viền input, sao đánh giá):** `>= 3.0:1`

#### A. Các cặp màu KHÔNG ĐẠT chuẩn WCAG (Fail)

| Foreground / Element | Background | Contrast Ratio đo được | Ngưỡng yêu cầu | Vị trí xuất hiện (Bằng chứng) | Nguyên nhân |
|---|---|---|---|---|---|
| `#F4B942` (Text & Icon) | `#FDF1D9` (nền `Accent` 20% trên trắng) | **1.58 : 1** | 4.5:1 (Text) / 3.0:1 (Icon) | `lib/module_3_4/invite_family.dart` (L367, L370); `space_add.dart` (L464, L467, L492, L495, L503); `space_edit.dart` (L472, L475, L483) | Dùng màu Accent vàng sáng làm chữ và icon nhỏ trên nền vàng nhạt/trắng. |
| `#FFC107` (`Colors.amber` star icon) | `#FFFFFF` | **1.63 : 1** | 3.0:1 (UI icon) | `lib/module_5_map/screen_57_food_detail.dart` (L272); `screen_55_quick_view_bottom_sheet.dart` (L210); `food_preview_bottom_sheet.dart` (L188) | Vàng amber chuẩn Material quá sáng khi đặt trực tiếp trên nền thẻ trắng. |
| `#FFFFFF` (Icon nhóm) | `#F4B942` (`AppColors.accent`) | **1.77 : 1** | 3.0:1 (UI icon) | `lib/module_3_4/invite_family.dart` (L332–333) | Chữ/icon trắng đặt trên nền vàng có độ sáng (luminance) cao. |
| `#FFFFFF` (Text `"Ảnh thực tế"` 11px) | `#C5B98D` (`black` 20% phủ trên `#F6E7B0`) | **1.96 : 1** | 4.5:1 (Normal text) | `lib/module_5_map/screen_57_food_detail.dart` (L87, L106–116) | Lớp phủ đen alpha 20% quá mỏng khi nằm trên nền ảnh minh họa vàng kem `#F6E7B0`. |
| `#94A3B8` (Disabled button text) | `#E2E8F0` | **2.08 : 1** | (Tham khảo đọc được; WCAG miễn cho nút disabled) | `lib/module_8_9/food_safety_check_screen.dart` (L339–341) | Chữ xám nhạt trên nền xám nhạt làm khó đọc nhãn nút khi chưa check hết điều kiện. |
| `#F59E0B` (Text `"Còn X ngày"` 12px) | `#FFFFFF` | **2.15 : 1** | 4.5:1 (Normal text) | `lib/module_3_4/import_success_screen.dart` (L201, L245–249) | Chữ màu vàng hổ phách sáng đặt trực tiếp trên nền thẻ trắng. |
| `#F57F17` (Text & Icon 10–11px) | `#FFF3E0` / `#FFF8E1` | **2.41 : 1** / **2.49 : 1** | 4.5:1 (Normal text) | `screen_56_food_list.dart` (L435–444); `screen_57_food_detail.dart` (L205–214); `screen_55_quick_view_bottom_sheet.dart` (L119–133); `food_preview_bottom_sheet.dart` (L106–120); `screen_58_request_success.dart` (L118–127); `screen_58_my_request_progress.dart` (L163–174, L330–331) | Dùng màu cam vàng độ sáng trung bình trên nền kem vàng rất nhạt. |
| `#9CA3AF` (`AppColors.muted` text/icon) | `#FFFFFF` | **2.54 : 1** | 4.5:1 (Text) / 3.0:1 (Icon) | `space_add.dart` (L329, L361, L409, L432); `space_edit.dart` (L309, L341, L389, L412); `invite_family.dart` (L216); `screen_58_request_food.dart` (L345) | Dùng màu `#9CA3AF` làm placeholder / icon trường nhập liệu trên nền trắng. |
| `#FFFFFF` (Text `"1/2"` 11px) | `#ACA27B` (`black` 30% phủ trên `#F6E7B0`) | **2.56 : 1** | 4.5:1 (Normal text) | `lib/module_5_map/screen_57_food_detail.dart` (L87, L130–135) | Lớp phủ đen alpha 30% vẫn chưa đủ tối trên nền `#F6E7B0`. |
| `#D97706` (`AppTokens.warning` icon) | `#FEF9C3` (`AppTokens.warningBg`) | **2.97 : 1** | 3.0:1 (UI icon) | `lib/module_8_9/my_reports_screen.dart` (L256–258); `lib/components/alert_banner.dart` | Sát ngưỡng 3.0:1 nhưng vẫn thiếu nhẹ (2.97:1) cho icon cảnh báo. |
| `#E65100` (Badge `"Cần xin"` 10–11px) | `#FFF3E0` | **3.46 : 1** | 4.5:1 (Small text 10–11px) | `screen_56_food_list.dart` (L419–428); `screen_57_food_detail.dart` (L189–198); `screen_55_quick_view_bottom_sheet.dart` (L102–111); `food_preview_bottom_sheet.dart` (L89–98) | Đạt 3.0:1 nếu là Large text, nhưng fail 4.5:1 với kích thước badge 10–11px. |
| `#D1D5DB` (Radio unchecked icon) | `#FFFFFF` | **1.47 : 1** | 3.0:1 (UI control boundary) | `lib/module_1_2/system_permissions_screen.dart` (L459) | Viền vòng tròn chọn màu xám quá nhạt trên nền trắng. |
| `#FFFFFF` (Text 14–16px) | `#D64545` (Moodboard Danger) | **4.38 : 1** | 4.5:1 (Normal text) / 3.0:1 (Large text ≥ 14pt bold) | `lib/module_3_4/space_add.dart` (L39, L50, L95); `screen_58_my_request_progress.dart` (L49–50) | Màu Danger chuẩn Moodboard (`#D64545`) đạt `4.38:1` với chữ trắng: **đạt** nếu là chữ nút `>= 14pt bold` (18.67px bold hoặc 16px bold ở nút `PrimaryButton`), nhưng **thiếu nhẹ** nếu dùng làm text `13–14px regular` (như SnackBar mặc định). |
| `#FFFFFF` (Text) | `#3E9B6A` (Moodboard Success) | **3.44 : 1** | 4.5:1 (Normal text) | `Moodboard.png` (`Success #3E9B6A`) | Trong code hiện chưa đặt text trắng trực tiếp lên `#3E9B6A` (chỉ dùng `#3E9B6A` cho icon/border ở `system_permissions_screen.dart`), tuy nhiên cần lưu ý không đặt chữ nhỏ màu trắng lên nền `#3E9B6A`. |

#### B. Các cặp màu ĐẠT chuẩn tốt (Pass Reference)
- `#2B3A35` trên `#FFF8E7`: **11.27:1** (Pass AAA)
- `#1F2937` trên `#FCF9F2`: **13.96:1** (Pass AAA)
- `#6B7280` trên `#FFF8E7`: **4.57:1** · trên `#FFFFFF`: **4.83:1** (Pass AA Normal text)
- `#2E7D32` trên `#FFF8E7`: **4.84:1** · trên `#FFFFFF`: **5.13:1** · trên `#E8F5E9`: **4.56:1** (Pass AA Normal text)
- `#FFFFFF` trên `#2E7D32`: **5.13:1** (Pass AA Normal text)
- `#2B3A35` trên `#F4B942`: **6.74:1** (Pass AA/AAA cho badge `home_dashboard_redesign.dart`, `space_selected.dart`)
- `#92400E` trên `#FDE68A`: **5.69:1** (Pass AA cho badge `food_safety_check_screen.dart`, `community_profile_screen.dart`, `my_reports_screen.dart`)
- `#B45309` trên `#FEF3C7`: **4.51:1** (Pass AA cho `rescue_booking_screen.dart`, `rescue_pickup_time_screen.dart`)

---

### 5. Improvement Recommendations

#### 1. Màu cần giữ (Core Moodboard & Semantic đạt chuẩn)
- **Cream `#FFF8E7`:** Giữ làm màu nền chính (`Scaffold.backgroundColor`) trên toàn bộ màn hình để đảm bảo tỷ lệ 60%.
- **Green `#2E7D32`:** Giữ cho tất cả Primary CTA, nút active, link, icon chủ đạo và **active tab của Bottom Navigation**.
- **Yellow `#F4B942`:** Giữ cho FAB (`screen15_quick_actions`, `space_selected`, `radar_map_widget`, `screen_56_food_list`), badge hạn dùng gần (phải đi kèm text `#2B3A35`), và discount tags trên Chợ giải cứu.
- **Surface `#FFFFFF`, Text Primary `#2B3A35`, Text Secondary `#6B7280`:** Giữ nguyên để phân tách rõ Card Surface (`#FFFFFF`) trên nền Background (`#FFF8E7`).

#### 2. Màu cần thay thế

| Màu hiện tại | Thay thế đề xuất (HEX) | Lý do |
|---|---|---|
| `#3B4A6B` / `#26427C` (`navBlue`) | `#2E7D32` (hoặc nền `#E8F5E9` + icon `#2E7D32`) | Đưa Bottom Nav active tab và FAB/icon Tủ lạnh về đúng Primary Green của Moodboard. |
| `#FCF9F2` (`AppTokens.cream`), `#FBF9F1` (`FigmaColors.background`), `#F7F4E8` (`splash_screen`, `honor_card`, `rescue_order_history`) | `#FFF8E7` | Thống nhất toàn app về 1 màu Background Cream duy nhất theo Moodboard. |
| `#2D7C31`, `#2B3935`, `#6B7180`, `#D32F2F` (hardcoded trong `home_dashboard_redesign.dart`, `screen17_thong_bao.dart`) | `#2E7D32`, `#2B3A35`, `#6B7280`, `#D64545` | Loại bỏ sai số hardcode 1–2 đơn vị HEX. |
| `#831212` (`mn05_login_1.dart`, `mn06_dang_ky.dart`) & `#03202A`, `#3A4A1E` (`splash_screen.dart`) | `#2E7D32` (hoặc `#E5E7EB` cho viền nhẹ) | Loại bỏ màu ngoại lai khỏi luồng mở app & đăng nhập. |
| `#F57F17` / `#F59E0B` / `#E65100` trên nền sáng (`#FFF8E1` / `#FFF3E0` / `#FFFFFF`) | Text/Icon **`#92400E`** hoặc **`#78350F`** trên nền `#FEF3C7` / `#FDE68A` | Tăng contrast từ `2.15–3.46:1` lên `> 5.5:1` mà vẫn giữ sắc vàng/hổ phách hòa hợp với `#F4B942`. |
| `#F4B942` text/icon trên nền trắng hoặc nền `#F4B942` 20%; `#FFFFFF` trên `#F4B942` | Text `#92400E` hoặc `#2B3A35` (khi nền là `#F4B942` hoặc `#FEF3C7`) | Đạt chuẩn WCAG AA (`>= 4.5:1`), khắc phục cặp `1.58–1.77:1`. |
| `#9CA3AF` (placeholder/icon nhập liệu) & `#D1D5DB` (unchecked radio) | `#6B7280` (text/icon gợi ý, `4.83:1`) & `#9CA3AF` hoặc `#6B7280` (viền control chưa chọn) | Đảm bảo khả năng nhận diện icon/viền form trên nền trắng (`#6B7280` trên `#FFFFFF` đạt `4.83:1`; `#94A3B8` chỉ đạt `2.56:1`). |
| `#FFC107` (`Colors.amber` star icon) | `#D97706` (hoặc `#B45309` cho sao nhỏ trên nền trắng) | `#B45309` trên `#FFFFFF` đạt `5.02:1` (vượt 3.0:1 cho UI icon). |

#### 3. Component đang dùng sai màu hoặc sai vai trò
1. **`FoodLoopBottomNav` (`app_theme.dart`) & `FoodLoopBottomNavComponent` (`components/bottom_nav.dart`):** Đang dùng `navBlue` (`#3B4A6B` / `#26427C`) cho tab active → cần chuyển về `#2E7D32`.
2. **`RescueMarketCard` (`components/rescue_market_card.dart`) & `RescueMarketScreen`:** Thiếu hoàn toàn màu Accent `#F4B942` cho badge tiết kiệm / giảm giá / giờ chót.
3. **`Screen15` (`screen15_quick_actions.dart`):** Dùng màu Danger `#D64545` cho dòng text gợi ý bình thường `"Bạn muốn làm gì?"`.
4. **`VirtualRefrigeratorOverview` (`virtual_refrigerator_overview.dart`):** Dùng `navBlue` cho FAB và icon không gian lưu trữ; dùng 4 màu cầu vồng Material trong bottom sheet.
5. **`Screen57FoodDetail` (`screen_57_food_detail.dart`):** Dùng overlay đen 20–30% trên nền `#F6E7B0` với chữ trắng.

#### 4. Chuẩn hóa Design Tokens đề xuất
Hợp nhất `lib/app_theme.dart` (`AppColors`) và `lib/theme/app_tokens.dart` (`AppTokens`) thành một bộ token chuẩn duy nhất:
- **Brand & Foundation (Moodboard):**
  - `brand = #2E7D32`, `brandLight = #E8F5E9`
  - `accent = #F4B942`, `accentSoft = #FEF3C7`, `onAccent = #2B3A35`
  - `cream = #FFF8E7` (làm `scaffoldBackgroundColor` mặc định)
  - `surface = #FFFFFF`
- **Typography & Neutrals:**
  - `textPrimary = #2B3A35`
  - `textSecondary = #6B7280`
  - `border = #E5E7EB` (hoặc `#E2E8F0` thống nhất 1 mã)
  - `divider = #F3F4F6`
- **Semantic (Giữ vai trò Feedback rõ ràng, đảm bảo WCAG):**
  - `success = #3E9B6A`, `successText = #2E7D32`, `successBg = #E8F5E9` (không dùng chữ trắng nhỏ trên `#3E9B6A`)
  - `danger = #D64545` (chữ trắng chỉ dùng cỡ Large/Bold `>= 14pt bold`; nếu cần chữ nhỏ `<= 13px` trên nền đỏ, dùng `dangerStrong = #DC2626` đạt `4.83:1`), `dangerBg = #FEF2F2`, `dangerBorder = #FEE2E2`
  - `warningText = #92400E`, `warningIcon = #B45309`, `warningBg = #FEF3C7`, `warningBorder = #FDE68A` (thay `#D97706` để vượt ngưỡng 3.0:1 trên nền vàng nhạt)
  - `info = #2563EB`, `infoText = #1E40AF`, `infoBg = #EFF6FF`, `infoBorder = #DBEAFE`
- **Typography:** Khai báo và bundle font `Inter` trong `pubspec.yaml`, xóa bỏ các `fontFamily: 'Roboto'` hardcode trong `home_dashboard_redesign.dart`.

---

### 6. Final Verdict

## **PARTIAL PASS**

**Lý do kết luận:**
- Ứng dụng **không bị sai lệch hoàn toàn** về định hướng Moodboard: Primary Green `#2E7D32`, Surface `#FFFFFF` và bố cục thẻ hiện đại được duy trì xuyên suốt phần lớn 57 file màn hình/sheet; đặc biệt Module 5 (`module_5_map`) thể hiện tương đối đúng tinh thần Cream `#FFF8E7` – Green `#2E7D32` – Yellow `#F4B942`.
- Tuy nhiên, dự án **chưa thể PASS** do tồn tại các vấn đề cấu trúc và khả năng tiếp cận nghiêm trọng:
  1. **Xung đột hệ thống Design Tokens** (`AppColors` vs `AppTokens` vs `FigmaColors` vs hardcode) làm lệch màu nền Cream (`#FFF8E7` vs `#FCF9F2` vs `#FBF9F1` vs `#F7F4E8`) và thu hẹp vùng nền Cream bởi gradient chuyển trắng sớm (`stops: 0.3`).
  2. **Sai vai trò màu cốt lõi** ở thanh điều hướng toàn ứng dụng (`navBlue` `#3B4A6B`/`#26427C` thay cho `#2E7D32`) và thiếu Accent Yellow `#F4B942` tại Chợ giải cứu (`module_6_7`).
  3. **Nhiều cặp màu vi phạm WCAG 2.1 AA** (tỷ lệ `1.58:1` – `2.56:1`) trên các badge vàng/cam, icon `#F4B942`, và tag đè ảnh.

Cần hợp nhất Design Tokens, đưa `BottomNav` về Primary Green `#2E7D32`, khôi phục nền `#FFF8E7` thực chất (60%) và nâng tương phản các badge vàng/cam trước khi phát hành chính thức.
