import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../services/foodloop_firestore_service.dart';
import '../services/user_session.dart';
import '../theme/app_tokens.dart';

class HomeDashboardRedesign extends StatefulWidget {
  const HomeDashboardRedesign({super.key});

  @override
  State<HomeDashboardRedesign> createState() => _HomeDashboardRedesignState();
}

class _HomeDashboardRedesignState extends State<HomeDashboardRedesign> {
  String? _userId;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final sessionUid = await UserSession.getUserId();
    final authUid = FirebaseAuth.instance.currentUser?.uid;
    if (mounted) {
      setState(() {
        _userId = (sessionUid != null && sessionUid.isNotEmpty)
            ? sessionUid
            : authUid;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.pageGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppTokens.border,
                            ),
                          ),
                          child: const Icon(
                            Icons.home_outlined,
                            size: 20,
                            color: AppTokens.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Trang chủ',
                          style: TextStyle(
                            color: AppTokens.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),

                    // Nút thông báo
                    Stack(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/notify',
                            );
                          },
                          padding: const EdgeInsets.all(8),
                          icon: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppTokens.border,
                              ),
                            ),
                            child: const Icon(
                              Icons.notifications_none,
                              size: 20,
                              color: AppTokens.textPrimary,
                            ),
                          ),
                        ),

                        // Chấm đỏ thông báo mới
                        Positioned(
                          right: 8,
                          top: 8,
                          child: IgnorePointer(
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppTokens.danger,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // 2. Lời chào (Ưu tiên Firebase, fallback mặc định Figma)
                StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                  stream: FoodLoopFirestoreService.streamUserProfile(_userId),
                  builder: (context, snapshot) {
                    final data = snapshot.data?.data();
                    final String fullName = data?['fullName'] ??
                        data?['name'] ??
                        data?['displayName'] ??
                        'Hà';
                    final String displayName =
                        fullName.trim().split(' ').last;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Chào buổi sáng, $displayName!',
                          style: const TextStyle(
                            color: AppTokens.textPrimary,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Đây là tình trạng thực phẩm của bạn hôm nay',
                          style: TextStyle(
                            color: AppTokens.textSecondary,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 20),

                // 3. Thẻ thống kê (Ưu tiên Firebase, fallback mặc định Figma)
                StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: FoodLoopFirestoreService.streamFridgeItems(),
                  builder: (context, snapshot) {
                    final docs = snapshot.data?.docs ?? [];
                    final bool hasData = docs.isNotEmpty;

                    final int totalCount = hasData ? docs.length : 24;
                    final int expiringCount = hasData
                        ? docs.where((d) {
                            final m = d.data();
                            final days = m['daysLeft'] ?? m['remainingDays'];
                            return m['isExpiring'] == true ||
                                (days != null && days <= 3);
                          }).length
                        : 5;

                    return Row(
                      children: [
                        Expanded(
                          child: _buildStatisticCard(
                            number: '$totalCount',
                            title: 'Thực phẩm',
                            icon: Icons.kitchen,
                            numberColor: AppTokens.brand,
                            buttonText: 'Xem tủ',
                            onTapButton: () {
                              Navigator.pushNamed(
                                  context, '/virtual-fridge');
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatisticCard(
                            number: '$expiringCount',
                            title: 'Sắp hết hạn',
                            icon: Icons.warning_amber_rounded,
                            numberColor: AppTokens.danger,
                            buttonText: 'Xem',
                            onTapButton: () {
                              Navigator.pushNamed(
                                  context, '/virtual-fridge');
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 28),

                // 4. Cần xử lý hôm nay
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        'Cần xử lý hôm nay',
                        style: TextStyle(
                          color: AppTokens.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Sắp xếp: Sớm nhất',
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                          color: AppTokens.brand,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Danh sách thực phẩm cần xử lý (Ưu tiên Firebase, fallback mặc định Figma)
                StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: FoodLoopFirestoreService.streamFridgeItems(),
                  builder: (context, snapshot) {
                    final docs = snapshot.data?.docs ?? [];
                    final expiringDocs = docs.where((d) {
                      final m = d.data();
                      final days = m['daysLeft'] ?? m['remainingDays'];
                      return m['isExpiring'] == true ||
                          (days != null && days <= 3);
                    }).toList();

                    if (expiringDocs.isNotEmpty) {
                      return Column(
                        children: expiringDocs.take(2).map((d) {
                          final data = d.data();
                          final name = data['name']?.toString() ??
                              data['title']?.toString() ??
                              'Thực phẩm';
                          final desc = data['space']?.toString() ??
                              data['location']?.toString() ??
                              data['category']?.toString() ??
                              'Ngăn mát';
                          final days = data['daysLeft'] ?? data['remainingDays'] ?? 1;
                          final img = data['imageUrl']?.toString() ??
                              'https://placehold.co/56x56';

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _buildFoodItem(
                              name: name,
                              description: desc,
                              expiry: 'Còn $days ngày',
                              imageUrl: img,
                            ),
                          );
                        }).toList(),
                      );
                    }

                    // Fallback các item mặc định Figma
                    return Column(
                      children: [
                        _buildFoodItem(
                          name: 'Sữa tươi TH True Milk',
                          description: '4 hộp - Ngăn mát',
                          expiry: 'Còn 1 ngày',
                          imageUrl: 'https://placehold.co/56x56',
                        ),
                        const SizedBox(height: 12),
                        _buildFoodItem(
                          name: 'Sữa chua VinaMilk',
                          description: '1 lốc - Ngăn mát',
                          expiry: 'Còn 2 ngày',
                          imageUrl: 'https://placehold.co/56x56',
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 12),

                // Nút xem tất cả
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/virtual-fridge');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTokens.brand,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'Xem tất cả',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(
                          Icons.arrow_forward,
                          size: 18,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // 5. Tiêu thụ tuần này (Ưu tiên Firebase, fallback mặc định Figma)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tiêu thụ tuần này',
                            style: TextStyle(
                              color: AppTokens.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            '24/10 - 30/10',
                            style: TextStyle(
                              color: AppTokens.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/impact-trends');
                        },
                        child: const Text(
                          'Xem báo cáo chi tiết',
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            color: AppTokens.brand,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Biểu đồ tiêu thụ
                StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                  stream: FoodLoopFirestoreService.streamImpactTrends(),
                  builder: (context, snapshot) {
                    final data = snapshot.data?.data();
                    final String consumedText = data?['consumedSummary'] ??
                        (data?['consumedItems'] != null
                            ? '${data!['consumedItems']} món'
                            : '12 món');
                    final String wastedText = data?['wastedSummary'] ??
                        (data?['wastedWeight'] != null
                            ? '${data!['wastedWeight']} kg'
                            : '2.4 kg');

                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: _cardDecoration(),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'ĐÃ TIÊU THỤ',
                                      style: TextStyle(
                                        color: AppTokens.textSecondary,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      consumedText,
                                      style: const TextStyle(
                                        color: AppTokens.textPrimary,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 1,
                                height: 30,
                                color: AppTokens.border,
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'LÃNG PHÍ',
                                      style: TextStyle(
                                        color: AppTokens.textSecondary,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      wastedText,
                                      style: const TextStyle(
                                        color: AppTokens.danger,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 120,
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                _buildBarItem(
                                  'T2',
                                  0.4,
                                  AppTokens.border,
                                ),
                                _buildBarItem(
                                  'T3',
                                  0.6,
                                  AppTokens.border,
                                ),
                                _buildBarItem(
                                  'T4',
                                  0.3,
                                  AppTokens.border,
                                ),
                                _buildBarItem(
                                  'T5',
                                  0.8,
                                  AppTokens.brand,
                                ),
                                _buildBarItem(
                                  'T6',
                                  0.5,
                                  AppTokens.border,
                                ),
                                _buildBarItem(
                                  'T7',
                                  1.0,
                                  AppTokens.brand,
                                ),
                                _buildBarItem(
                                  'CN',
                                  0.6,
                                  AppTokens.border,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 28),

                // 6. Thao tác nhanh
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Thao tác nhanh',
                      style: TextStyle(
                        color: AppTokens.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/quick_action',
                        );
                      },
                      icon: const Icon(
                        Icons.arrow_forward,
                        size: 18,
                        color: AppTokens.textPrimary,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Các nút thao tác nhanh
                Row(
                  children: [
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.qr_code_scanner,
                        label: 'Quét hóa đơn',
                        onTap: () {
                          Navigator.pushNamed(
                              context, '/import-product');
                        },
                      ),
                    ),
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.add,
                        label: 'Thêm thủ công',
                        onTap: () {
                          Navigator.pushNamed(
                              context, '/add-product');
                        },
                      ),
                    ),
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.search,
                        label: 'Công thức',
                        onTap: () {
                          Navigator.pushNamed(
                              context, '/invite-family');
                        },
                      ),
                    ),
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.share,
                        label: 'Chia sẻ',
                        onTap: () {
                          Navigator.pushNamed(
                              context, '/shopping');
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // 7. Tác động xanh
                StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                  stream: FoodLoopFirestoreService.streamHonorCardData(),
                  builder: (context, snapshot) {
                    final data = snapshot.data?.data();
                    final String impactValue =
                        data?['foodSaved']?.toString() ?? '2.4 kg';

                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/honor-card');
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: ShapeDecoration(
                          color: AppTokens.brandLight,
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(
                              width: 1,
                              color: AppTokens.brandLight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: const [
                                Icon(
                                  Icons.eco,
                                  color: AppTokens.brand,
                                  size: 24,
                                ),
                                Icon(
                                  Icons.arrow_forward,
                                  size: 18,
                                  color: AppTokens.textPrimary,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              impactValue,
                              style: const TextStyle(
                                color: AppTokens.textPrimary,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Lượng thực phẩm bạn đã giảm lãng phí trong tháng này.',
                              style: TextStyle(
                                color: AppTokens.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Cùng bảo vệ hành tinh',
                              style: TextStyle(
                                color: AppTokens.brand,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),

      // 8. Nút thêm sản phẩm (mở Kho gia đình + tab Thêm thực phẩm)
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: SizedBox(
          width: 48,
          height: 48,
          child: FloatingActionButton(
            heroTag: 'home_add_fab',
            shape: const CircleBorder(),
            backgroundColor: AppTokens.accent,
            elevation: 0,
            focusElevation: 0,
            hoverElevation: 0,
            highlightElevation: 0,
            disabledElevation: 0,
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/virtual-fridge',
                arguments: {'openAddSheet': true},
              );
            },
            child: const Icon(Icons.add, color: AppTokens.textPrimary, size: 28),
          ),
        ),
      ),

      // 9. Bottom Navigation
      bottomNavigationBar: const FoodLoopBottomNav(
        currentIndex: 0,
      ),
    );
  }

  // Thẻ thống kê
  static Widget _buildStatisticCard({
    required String number,
    required String title,
    required IconData icon,
    required Color numberColor,
    required String buttonText,
    VoidCallback? onTapButton,
  }) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                number,
                style: TextStyle(
                  color: numberColor,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Icon(
                icon,
                color: numberColor,
                size: 22,
              ),
            ],
          ),
          Text(
            title,
            style: const TextStyle(
              color: AppTokens.textSecondary,
              fontSize: 14,
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 32,
            child: ElevatedButton(
              onPressed: onTapButton ?? () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTokens.brand,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9999),
                ),
                padding: EdgeInsets.zero,
              ),
              child: Text(
                buttonText,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Thẻ thực phẩm
  static Widget _buildFoodItem({
    required String name,
    required String description,
    required String expiry,
    required String imageUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppTokens.divider,
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppTokens.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: AppTokens.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 6,
              ),
              decoration: ShapeDecoration(
                color: AppTokens.accent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.access_time,
                    size: 12,
                    color: AppTokens.textPrimary,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      expiry,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTokens.textPrimary,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Style chung cho các thẻ
  static ShapeDecoration _cardDecoration() {
    return ShapeDecoration(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        side: const BorderSide(
          width: 1,
          color: AppTokens.border,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      shadows: const [
        BoxShadow(
          color: Color(0x0C000000),
          blurRadius: 2,
          offset: Offset(0, 1),
        ),
      ],
    );
  }

  // Cột biểu đồ
  static Widget _buildBarItem(
    String day,
    double heightFactor,
    Color color,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 24,
          height: 80 * heightFactor,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: const TextStyle(
            color: AppTokens.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// Nút thao tác nhanh
class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                side: const BorderSide(
                  width: 1,
                  color: AppTokens.border,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              shadows: const [
                BoxShadow(
                  color: Color(0x0C000000),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: AppTokens.brand,
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppTokens.textPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
