import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../app_theme.dart';
import 'space_icon_helper.dart';
import 'space_selected_action_bottom_sheet.dart';

class StorageSpaceSelection extends StatelessWidget {
  const StorageSpaceSelection({super.key});

  static const List<Map<String, dynamic>> _defaultSpaces = [
    {
      'id': 'space_fridge',
      'name': 'Ngăn mát',
      'template': 'Ngăn mát',
      'note': 'Nhiệt độ 4°C, bảo quản rau củ và sữa',
      'itemCount': 12,
      'status': 'Có món sắp hết hạn',
    },
    {
      'id': 'space_freezer',
      'name': 'Ngăn đông',
      'template': 'Ngăn đông',
      'note': 'Nhiệt độ -18°C, bảo quản thịt cá',
      'itemCount': 3,
      'status': 'Bảo quản tốt',
    },
    {
      'id': 'space_dry',
      'name': 'Tủ bếp',
      'template': 'Tủ bếp',
      'note': 'Nhiệt độ phòng, bảo quản đồ khô',
      'itemCount': 5,
      'status': 'Khô ráo',
    },
    {
      'id': 'space_other',
      'name': 'Vị trí khác',
      'template': 'Vị trí khác',
      'note': 'Kệ gia vị và các vật dụng khác',
      'itemCount': 4,
      'status': 'Đầy đủ',
    },
  ];

  // Sửa: thêm generic đầy đủ để doc.data() là Map<String, dynamic> (không còn Object?)
  Stream<QuerySnapshot<Map<String, dynamic>>> _spaces() {
    if (!firebaseReady) return const Stream.empty();
    return FirebaseFirestore.instance.collection('spaces').snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> _products() {
    if (!firebaseReady) return const Stream.empty();
    return FirebaseFirestore.instance.collection('products').snapshots();
  }
  
  // Hàm chuyển đổi String template thành Icon tương ứng
  IconData _getIconForTemplate(String template, {String fallbackName = ''}) {
    return getIconForSpaceTemplate(template, fallbackName: fallbackName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.pageGradient),
        child: SafeArea(
          // Sửa: StreamBuilder dùng generic đầy đủ khớp với _spaces()
          child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: _products(),
            builder: (context, productSnap) {
              final productDocs = productSnap.data?.docs ?? [];
              final List<Map<String, dynamic>> productItems = productDocs
                  .map((doc) => {'id': doc.id, ...doc.data()})
                  .toList();

              return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: _spaces(),
                builder: (context, snapshot) {
                  final spaces = snapshot.data?.docs ?? [];
                  return ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pushNamed(context, '/virtual-fridge'),
                        icon: const Icon(Icons.arrow_back, color: AppColors.title),
                      ),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Không gian lưu trữ',
                              style: TextStyle(
                                color: AppColors.title,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'Chọn nơi bạn muốn xem thực phẩm',
                              style: TextStyle(color: AppColors.gray, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Thông tin kho tổng
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.greenBg,
                          child: FaIcon(FontAwesomeIcons.house, size: 16, color: AppColors.brand),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Kho gia đình', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.title)),
                              Text('Được chia sẻ với 3 thành viên', style: TextStyle(color: AppColors.gray, fontSize: 12)),
                            ],
                          ),
                        ),
                        Text('Đã đồng bộ', style: TextStyle(color: AppColors.brand, fontSize: 12, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Các khu vực của bạn',
                    style: TextStyle(color: AppColors.title, fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  
                  // Ưu tiên dữ liệu từ Firebase, fallback về danh sách mẫu chuẩn
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20.0),
                        child: CircularProgressIndicator(color: AppColors.brand),
                      ),
                    )
                  else ...() {
                    final List<Map<String, dynamic>> spacesList = sortSpacesByStandardOrder(
                      spaces.isNotEmpty
                          ? spaces.map((doc) => {'id': doc.id, ...doc.data()}).toList()
                          : _defaultSpaces,
                    );

                    return spacesList.map((data) {
                      final id = data['id']?.toString() ?? 'space_item';
                      final spaceName = data['name']?.toString() ?? 'Không gian';
                      final template = data['template']?.toString() ?? '';
                      // Lấy icon tương ứng dựa trên template
                      final iconTemplate = _getIconForTemplate(
                        template,
                        fallbackName: spaceName,
                      );
                      // Lấy note (ghi chú) để hiển thị làm mô tả nhỏ
                      final note = data['note']?.toString() ?? '';
                      final itemCount = (data['itemCount'] is num)
                          ? (data['itemCount'] as num).toInt()
                          : 0;
                      final statusDisplay = resolveSpaceStatusBadge(
                        spaceName: spaceName,
                        template: template,
                        rawStatus: data['status']?.toString() ?? '',
                        itemCount: itemCount,
                        products: productItems,
                      );

                      return _space(
                        context,
                        id,
                        spaceName,
                        note, // Truyền Note vào làm description
                        '$itemCount món đang lưu trữ',
                        statusDisplay.text,
                        iconTemplate,
                        statusDisplay.isWarning,
                      );
                    });
                  }(),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, '/space-add'),
                    icon: const Icon(Icons.add, color: AppColors.brand),
                    label: const Text('+ Tạo không gian mới', style: TextStyle(color: AppColors.brand)),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      side: const BorderSide(color: AppColors.brand),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tạo thêm khu vực để quản lý thực phẩm riêng biệt',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.gray, fontSize: 12),
                  ),
                ],
              );
                },
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: const FoodLoopBottomNav(currentIndex: 1),
    );
  }

  Widget _space(
    BuildContext context,
    String? id,
    String name,
    String description, // Thêm mô tả nhỏ
    String itemCountText,
    String badge,
    IconData icon,
    bool warning,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        onTap: () => Navigator.pushNamed(context, '/space-selected', arguments: {
          'spaceId': id,
          'spaceName': name,
        }),
        onLongPress: () => showAppSheet(
          context,
          SpaceSelectedActionBottomSheet(spaceId: id, spaceName: name),
        ),
        leading: CircleAvatar(
          backgroundColor: AppColors.cream,
          child: FaIcon(icon, size: 16, color: AppColors.title),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.title)),
            // Hiển thị phần mô tả nhỏ (nếu có nhập ghi chú)
            if (description.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 2, bottom: 4),
                child: Text(
                  description,
                  style: const TextStyle(fontSize: 11, color: AppColors.gray, fontStyle: FontStyle.italic),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            Text(itemCountText, style: const TextStyle(color: AppColors.gray, fontSize: 12)),
            if (badge.isNotEmpty)
              Text(
                badge,
                style: TextStyle(
                  color: warning ? AppColors.dangerStrong : AppColors.brand,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.more_vert, color: AppColors.gray),
          onPressed: () => showAppSheet(
            context,
            SpaceSelectedActionBottomSheet(spaceId: id, spaceName: name),
          ),
        ),
      ),
    );
  }
}