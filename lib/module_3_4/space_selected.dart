import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../app_theme.dart';
import '../theme/app_tokens.dart';
import 'space_icon_helper.dart';
// import 'product_selected_bottom_sheet.dart';
import 'space_selected_action_bottom_sheet.dart';
// import 'virtual_refrigerator_bottom_sheet.dart';

class SpaceSelected extends StatefulWidget {
  const SpaceSelected({super.key});

  @override
  State<SpaceSelected> createState() => _SpaceSelectedState();
}

class _SpaceSelectedState extends State<SpaceSelected> {
  String filter = 'Tất cả';
  String sortOption = 'Gần hết hạn nhất';
  TextEditingController searchController = TextEditingController();

  static const List<Map<String, dynamic>> _defaultSpaceChips = [
    {'id': 'space_fridge', 'name': 'Ngăn mát'},
    {'id': 'space_freezer', 'name': 'Ngăn đông'},
    {'id': 'space_dry', 'name': 'Tủ bếp'},
    {'id': 'space_other', 'name': 'Vị trí khác'},
  ];

  static const List<Map<String, dynamic>> _defaultSpaceProducts = [
    {
      'id': 'prod_sample_1',
      'name': 'Sữa tươi TH True Milk 1L',
      'space': 'Ngăn mát',
      'quantity': '4',
      'unit': 'hộp',
      'daysLeft': 2,
      'createdAt': null,
      'noExpiry': false,
      'imageUrl': 'https://images.unsplash.com/photo-1550583724-b2692b85b150?auto=format&fit=crop&w=400&q=80',
    },
    {
      'id': 'prod_sample_2',
      'name': 'Rau muống',
      'space': 'Ngăn mát',
      'quantity': '1',
      'unit': 'bó',
      'daysLeft': 1,
      'createdAt': null,
      'noExpiry': false,
      'imageUrl': 'https://images.unsplash.com/photo-1540420773420-3366772f4999?auto=format&fit=crop&w=400&q=80',
    },
    {
      'id': 'prod_sample_3',
      'name': 'Sữa chua Vinamilk',
      'space': 'Ngăn mát',
      'quantity': '1',
      'unit': 'lốc',
      'daysLeft': 5,
      'createdAt': null,
      'noExpiry': false,
      'imageUrl': 'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=400&q=80',
    },
    {
      'id': 'prod_sample_4',
      'name': 'Ức gà tươi CP',
      'space': 'Ngăn đông',
      'quantity': '2',
      'unit': 'khay',
      'daysLeft': 3,
      'createdAt': null,
      'noExpiry': false,
      'imageUrl': 'https://images.unsplash.com/photo-1604503468506-a8da13d82791?auto=format&fit=crop&w=400&q=80',
    },
    {
      'id': 'prod_sample_5',
      'name': 'Cá hồi fillet',
      'space': 'Ngăn đông',
      'quantity': '500',
      'unit': 'g',
      'daysLeft': 7,
      'createdAt': null,
      'noExpiry': false,
      'imageUrl': 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?auto=format&fit=crop&w=400&q=80',
    },
    {
      'id': 'prod_sample_6',
      'name': 'Gạo ST25',
      'space': 'Tủ bếp',
      'quantity': '5',
      'unit': 'kg',
      'daysLeft': 60,
      'createdAt': null,
      'noExpiry': false,
      'imageUrl': 'https://images.unsplash.com/photo-1586201375761-83865001e31c?auto=format&fit=crop&w=400&q=80',
    },
    {
      'id': 'prod_sample_7',
      'name': 'Nước mắm Phú Quốc',
      'space': 'Gia vị',
      'quantity': '1',
      'unit': 'chai',
      'daysLeft': 90,
      'createdAt': null,
      'noExpiry': false,
      'imageUrl': 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=400&q=80',
    },
  ];

  // Helper method to format time if needed, though not strictly required here based on design
  // ignore: unused_element
  String _formatTime(Timestamp? timestamp) {
      if (timestamp == null) return 'Vừa xong';
      return '...'; // Placeholder if needed later
  }

  // Define Badge Colors based on daysLeft
  Map<String, Color> _getBadgeColors(int daysLeft) {
    if (daysLeft < 0) {
      return {'bg': AppColors.dangerStrong, 'text': Colors.white};
    } else if (daysLeft <= 3) {
      return {'bg': AppTokens.accent, 'text': AppTokens.textPrimary};
    } else {
      return {'bg': AppColors.greenBg, 'text': AppColors.brand};
    }
  }

  void _showProductActionBottomSheet(BuildContext context, String productId, String productName, String spaceName, int daysLeft, String qty, String imageUrl) {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (context) {
          final badgeColors = _getBadgeColors(daysLeft);
          final badgeText = daysLeft < 0 ? 'Quá hạn ${daysLeft.abs()} ngày' : 'Còn $daysLeft ngày';

          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                ListTile(
                    leading: imageUrl.startsWith('data:image') 
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.memory(
                            Uri.parse(imageUrl).data!.contentAsBytes(),
                            width: 48, height: 48, fit: BoxFit.cover,
                          ),
                        )
                      : AppNetworkImage(size: 48, seed: productName.hashCode.abs() % 80 + 10),
                    title: Text(productName, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.title)),
                    subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            Text('$qty - $spaceName', style: const TextStyle(color: AppColors.gray, fontSize: 12)),
                            const SizedBox(height: 4),
                            Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                    color: badgeColors['bg'],
                                    borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                    badgeText,
                                    style: TextStyle(color: badgeColors['text'], fontSize: 10, fontWeight: FontWeight.bold),
                                ),
                            )
                        ]
                    )
                ),
                const Divider(),
                _bottomSheetAction(Icons.share_outlined, AppColors.brand, 'Chia sẻ 1 chạm', false, () {
                    Navigator.pop(context);
                    Navigator.pushNamed(
                        context,
                        '/food-safety-check',
                        arguments: {
                            'id': productId,
                            'name': productName,
                            'subtitle': '$qty - $spaceName',
                            'expiry': badgeText,
                            'image': imageUrl,
                        },
                    );
                }),
                const Divider(height: 1, color: AppTokens.divider, indent: 48, endIndent: 20),
                _bottomSheetAction(Icons.check_circle_outline, AppColors.title, 'Đã dùng hết', false, () {
                    _deleteProduct(productId, spaceName, productName, 'Đã đánh dấu dùng hết $productName');
                }),
                const Divider(height: 1, color: AppTokens.divider, indent: 48, endIndent: 20),
                _bottomSheetAction(Icons.delete_outline, AppColors.dangerStrong, 'Bỏ đi', true, () {
                    _showDeleteConfirmationDialog(context, productId, spaceName, productName);
                }),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      );
  }

  // Sửa: IconData -> IconData (vì truyền vào là Icons.*)
  Widget _bottomSheetAction(IconData icon, Color iconColor, String title, bool isDanger, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: iconColor, size: 24),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          color: isDanger ? AppColors.dangerStrong : AppColors.title,
          fontWeight: isDanger ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      onTap: () {
          Navigator.pop(context); // Close Bottom Sheet first
          onTap();
      },
    );
  }

  Future<void> _deleteProduct(String productId, String spaceName, String productName, String activityText) async {
       try {
            await FirebaseFirestore.instance.collection('products').doc(productId).delete();
            
            // Decrease itemCount in spaces
            final spaceQuery = await FirebaseFirestore.instance
                .collection('spaces')
                .where('name', isEqualTo: spaceName)
                .limit(1)
                .get();

            if (spaceQuery.docs.isNotEmpty) {
                final spaceDocId = spaceQuery.docs.first.id;
                await FirebaseFirestore.instance.collection('spaces').doc(spaceDocId).update({
                    'itemCount': FieldValue.increment(-1),
                });
            }

            // Log activity
            await FirebaseFirestore.instance.collection('activities').add({
                'text': activityText,
                'createdAt': FieldValue.serverTimestamp(),
            });

            if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Đã cập nhật $productName'), backgroundColor: AppColors.brand),
                );
            }
       } catch (e) {
           if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Lỗi: $e'), backgroundColor: AppColors.dangerStrong),
                );
            }
       }
  }

  void _showDeleteConfirmationDialog(BuildContext context, String productId, String spaceName, String productName) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Xác nhận xóa'),
            content: Text('Bạn có chắc chắn muốn bỏ đi $productName?'),
            actions: <Widget>[
              TextButton(
                child: const Text('Hủy', style: TextStyle(color: AppColors.gray)),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                child: const Text('Bỏ đi', style: TextStyle(color: AppColors.dangerStrong)),
                onPressed: () {
                  Navigator.of(context).pop();
                  _deleteProduct(productId, spaceName, productName, 'Đã bỏ đi $productName');
                },
              ),
            ],
          );
        },
      );
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final spaceId = args?['spaceId']?.toString();
    final spaceName = args?['spaceName']?.toString() ?? 'Ngăn mát';

    // Sửa: generic đầy đủ cho Stream
    final Stream<QuerySnapshot<Map<String, dynamic>>> stream = !firebaseReady
        ? const Stream<QuerySnapshot<Map<String, dynamic>>>.empty()
        : FirebaseFirestore.instance
            .collection('products')
            .where('space', isEqualTo: spaceName) // Filter by space name
            .snapshots();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.pageGradient),
        child: SafeArea(
          // Sửa: StreamBuilder có generic đầy đủ
          child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: stream,
            builder: (context, snapshot) {
              final rawDocs = snapshot.data?.docs ?? [];
              final List<Map<String, dynamic>> rawList = rawDocs.isNotEmpty
                  ? rawDocs.map((d) => {'id': d.id, ...d.data()}).toList()
                  : _defaultSpaceProducts
                      .where((p) => p['space'] == spaceName)
                      .toList();

              // Fallback nếu không gian hiện tại chưa có món mặc định riêng
              final List<Map<String, dynamic>> baseList = rawList.isNotEmpty
                  ? rawList
                  : (rawDocs.isEmpty ? _defaultSpaceProducts.take(3).toList() : <Map<String, dynamic>>[]);

              var products = List<Map<String, dynamic>>.from(baseList);
              
              // Search filtering
              if (searchController.text.isNotEmpty) {
                  products = products.where((item) => (item['name']?.toString() ?? '').toLowerCase().contains(searchController.text.toLowerCase())).toList();
              }

              // Status filtering based on 'daysLeft'
              if (filter == 'Sắp hết hạn') {
                  products = products.where((item) {
                      final days = item['daysLeft'];
                      return days is num && days >= 0 && days <= 3;
                  }).toList();
              } else if (filter == 'Đã quá hạn') {
                   products = products.where((item) {
                      final days = item['daysLeft'];
                      return days is num && days < 0;
                  }).toList();
              } else if (filter == 'Chưa có hạn') {
                  products = products.where((item) => item['noExpiry'] == true).toList();
              }

              // Sorting
              if (sortOption == 'Gần hết hạn nhất') {
                  products.sort((a, b) {
                      final aDays = a['daysLeft'] as num? ?? double.infinity;
                      final bDays = b['daysLeft'] as num? ?? double.infinity;
                      return aDays.compareTo(bDays);
                  });
              } else if (sortOption == 'Mới thêm') {
                   products.sort((a, b) {
                      final aTime = a['createdAt'] as Timestamp? ?? Timestamp(0,0);
                      final bTime = b['createdAt'] as Timestamp? ?? Timestamp(0,0);
                      return bTime.compareTo(aTime); // Descending
                  });
              }

              final expiringCount = products.where((item) {
                  final days = item['daysLeft'];
                  return days is num && days >= 0 && days <= 3;
              }).length;

              return ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back, color: AppColors.title),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              spaceName,
                              style: const TextStyle(
                                color: AppColors.title,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Row(
                                children: [
                                    Text(
                                    '${products.length} món đang lưu trữ',
                                    style: const TextStyle(color: AppColors.gray, fontSize: 13),
                                    ),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.check_circle, size: 12, color: AppColors.brand),
                                    const SizedBox(width: 4),
                                    const Text('Đã đồng bộ', style: TextStyle(color: AppColors.brand, fontSize: 12, fontWeight: FontWeight.bold))
                                ]
                            )
                            
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => showAppSheet(
                          context,
                          SpaceSelectedActionBottomSheet(spaceId: spaceId, spaceName: spaceName),
                        ),
                        icon: const Icon(Icons.more_horiz, color: AppColors.title),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 40,
                    // Sửa: generic đầy đủ cho StreamBuilder của danh sách spaces
                    child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>( // Fetch all spaces for the top scroller
                        stream: FirebaseFirestore.instance.collection('spaces').snapshots(),
                        builder: (context, spaceSnapshot) {
                             final spaceDocs = spaceSnapshot.data?.docs ?? [];
                             final List<Map<String, dynamic>> spaceList = sortSpacesByStandardOrder(
                               spaceDocs.isNotEmpty
                                   ? spaceDocs.map((d) => {'id': d.id, ...d.data()}).toList()
                                   : _defaultSpaceChips,
                             );

                             return ListView(
                                scrollDirection: Axis.horizontal,
                                children: spaceList.map((item) {
                                    final name = item['name']?.toString() ?? '';
                                    final id = item['id']?.toString() ?? '';
                                    return Padding(
                                      padding: const EdgeInsets.only(right: 8),
                                      child: ChoiceChip(
                                        label: Text(name),
                                        selected: name == spaceName,
                                        selectedColor: AppColors.brand,
                                        labelStyle: TextStyle(color: name == spaceName ? Colors.white : AppColors.title),
                                        onSelected: (_) => Navigator.pushReplacementNamed(
                                          context,
                                          '/space-selected',
                                          arguments: {'spaceId': id, 'spaceName': name},
                                        ),
                                      ),
                                    );
                                }).toList()
                             );
                        }
                    )
                  ),
                  const SizedBox(height: 12),
                  if (expiringCount > 0)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.dangerBg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                            children: [
                                Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                        color: AppColors.dangerStrong.withOpacity(0.1),
                                        shape: BoxShape.circle
                                    ),
                                    child: const Icon(Icons.history, color: AppColors.dangerStrong)
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('$expiringCount món sắp hết hạn', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.title)),
                                        const Text('Kiểm tra ngay để tránh lãng phí', style: TextStyle(color: AppColors.gray, fontSize: 12)),
                                      ],
                                    ),
                                ),
                                const Text('Xem đồ sắp hết hạn', style: TextStyle(color: AppColors.brand, fontWeight: FontWeight.bold, fontSize: 12)),
                                const Icon(Icons.arrow_forward_ios, size: 10, color: AppColors.brand)
                            ]
                        )
                      ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: searchController,
                    onChanged: (_) => setState((){}),
                    decoration: InputDecoration(
                      hintText: 'Tìm thực phẩm trong $spaceName',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Wrap(
                        spacing: 8,
                        children: ['Tất cả', 'Sắp hết hạn', 'Đã quá hạn', 'Chưa có hạn']
                            .map(
                              (item) => ChoiceChip(
                                label: Text(item),
                                selected: filter == item,
                                selectedColor: AppColors.brand,
                                labelStyle: TextStyle(color: filter == item ? Colors.white : AppColors.title),
                                onSelected: (_) => setState(() => filter = item),
                              ),
                            )
                            .toList(),
                      ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                          Text(
                            '${products.length} mặt hàng',
                            style: const TextStyle(color: AppColors.title, fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          DropdownButton<String>(
                              value: sortOption,
                              icon: const Icon(Icons.keyboard_arrow_down, size: 16),
                              elevation: 16,
                              style: const TextStyle(color: AppColors.gray, fontSize: 13),
                              underline: Container(),
                              onChanged: (String? newValue) {
                                setState(() {
                                  sortOption = newValue!;
                                });
                              },
                              items: <String>['Gần hết hạn nhất', 'Mới thêm']
                                  .map<DropdownMenuItem<String>>((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                            )
                      ]
                  ),
                  
                  const SizedBox(height: 8),
                  if (snapshot.connectionState == ConnectionState.waiting)
                      const Center(child: CircularProgressIndicator())
                  else if (products.isEmpty)
                     const Padding(
                        padding: EdgeInsets.all(32.0),
                        child: Center(child: Text('Không có thực phẩm nào phù hợp', style: TextStyle(color: AppColors.gray))),
                     )
                  else
                    ...products.map((item) {
                      final daysLeft = (item['daysLeft'] as num?)?.toInt() ?? 0;
                      return _item(
                        context,
                        item['id']?.toString(),
                        item['name']?.toString() ?? 'Sản phẩm',
                        '${item['quantity'] ?? ''} ${item['unit'] ?? ''}'.trim(),
                        daysLeft,
                        item['imageUrl']?.toString() ?? '',
                        spaceName
                      );
                    }),
                ],
              );
            },
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: SizedBox(
          width: 48,
          height: 48,
          child: FloatingActionButton(
            shape: const CircleBorder(),
            backgroundColor: AppTokens.accent,
            elevation: 0,
            focusElevation: 0,
            hoverElevation: 0,
            highlightElevation: 0,
            disabledElevation: 0,
            onPressed: () => Navigator.pushNamed(context, '/import-product'), // Navigate to add product
            child: const Icon(Icons.add, color: AppTokens.textPrimary, size: 28),
          ),
        ),
      ),
      bottomNavigationBar: const FoodLoopBottomNav(currentIndex: 1),
    );
  }

  Widget _item(BuildContext context, String? id, String name, String qty, int daysLeft, String imageUrl, String spaceName) {
    final badgeColors = _getBadgeColors(daysLeft);
    final badgeText = daysLeft < 0 ? 'Quá hạn ${daysLeft.abs()} ngày' : 'Còn $daysLeft ngày';

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: () {
            // Placeholder for viewing product details if needed, currently opens action sheet based on design
        },
        leading: imageUrl.isNotEmpty && imageUrl.startsWith('data:image') 
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    Uri.parse(imageUrl).data!.contentAsBytes(),
                    width: 48, height: 48, fit: BoxFit.cover,
                  ),
                )
              : AppNetworkImage(size: 48, seed: name.hashCode.abs() % 80 + 10),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.title)),
        subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                Text(qty, style: const TextStyle(color: AppColors.gray)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: badgeColors['bg'],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                           if(daysLeft < 0)
                                const Padding(
                                    padding: EdgeInsets.only(right: 4),
                                    child: Icon(Icons.warning_amber_rounded, size: 10, color: Colors.white)
                                )
                            else
                                Padding(
                                    padding: const EdgeInsets.only(right: 4),
                                    child: Icon(Icons.schedule, size: 10, color: badgeColors['text'])
                                ),
                          Text(
                            badgeText,
                            style: TextStyle(
                              color: badgeColors['text'],
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                      ]
                  )
                  
                ),
            ]
        ),
        trailing: IconButton(
            icon: const Icon(Icons.more_horiz, color: AppColors.gray),
            onPressed: () => _showProductActionBottomSheet(context, id!, name, spaceName, daysLeft, qty, imageUrl)
        ),
      ),
    );
  }
}