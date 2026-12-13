import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../app_theme.dart';
import '../theme/app_tokens.dart';

class InviteFamilyBottomSheet extends StatefulWidget {
  const InviteFamilyBottomSheet({super.key});

  @override
  State<InviteFamilyBottomSheet> createState() => _InviteFamilyBottomSheetState();
}

class _InviteFamilyBottomSheetState extends State<InviteFamilyBottomSheet> {
  Future<void> _copyLink(BuildContext context) async {
    const link = 'https://foodloop.app/invite/family/kho-gia-dinh-123';
    await Clipboard.setData(const ClipboardData(text: link));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã sao chép liên kết mời thành công'), backgroundColor: AppColors.brand),
      );
      Navigator.pop(context);
    }
  }

  Future<void> _downloadQR(BuildContext context) async {
    // Giả lập delay tải ảnh xuống
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator(color: AppColors.brand)),
    );
    
    await Future.delayed(const Duration(seconds: 1));
    
    if (context.mounted) {
        Navigator.pop(context); // Tắt dialog loading
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Đã lưu mã QR vào thiết bị (Thư viện ảnh)'), backgroundColor: AppColors.brand),
        );
        Navigator.pop(context); // Tắt bottom sheet
    }
  }

  Widget _buildShareAppIcon({
    required Widget icon,
    required String label,
    Color? bgColor,
    Gradient? gradient,
    BoxBorder? border,
  }) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: gradient == null ? bgColor : null,
              gradient: gradient,
              shape: BoxShape.circle,
              border: border,
            ),
            child: Center(child: icon),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: AppTokens.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 34),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD1D5DB),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Mã QR Kho gia đình Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppTokens.border),
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAFAFA),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTokens.border),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(
                        Icons.qr_code_2,
                        color: Color(0xFFD1D5DB),
                        size: 46,
                      ),
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: AppTokens.accent,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(
                          Icons.groups,
                          color: Colors.white,
                          size: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mã QR Kho gia đình',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppTokens.textPrimary,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Quét mã để tham gia quản lý kho chung',
                        style: TextStyle(
                          color: AppTokens.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Chia sẻ qua
          const Text(
            'Chia sẻ qua',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: AppTokens.textPrimary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildShareAppIcon(
                bgColor: const Color(0xFF0068FF),
                label: 'Zalo',
                icon: const Text(
                  'Z',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
              ),
              _buildShareAppIcon(
                bgColor: const Color(0xFF0084FF),
                label: 'Messenger',
                icon: const FaIcon(
                  FontAwesomeIcons.facebookMessenger,
                  color: Colors.white,
                  size: 23,
                ),
              ),
              _buildShareAppIcon(
                bgColor: Colors.white,
                border: Border.all(color: AppTokens.border),
                label: 'Gmail',
                icon: const CustomPaint(
                  size: Size(24, 18),
                  painter: _GmailLogoPainter(),
                ),
              ),
              _buildShareAppIcon(
                bgColor: const Color(0xFF007AFF),
                label: 'Bluetooth',
                icon: const Icon(
                  Icons.bluetooth,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildShareAppIcon(
                bgColor: Colors.white,
                border: Border.all(color: AppTokens.border),
                label: 'Nearby',
                icon: const Icon(
                  Icons.share,
                  color: AppTokens.textPrimary,
                  size: 21,
                ),
              ),
              _buildShareAppIcon(
                bgColor: const Color(0xFF25D366),
                label: 'Tin nhắn',
                icon: const Icon(
                  Icons.sms_rounded,
                  color: Colors.white,
                  size: 23,
                ),
              ),
              _buildShareAppIcon(
                gradient: const LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [
                    Color(0xFFFEDA75),
                    Color(0xFFFA7E1E),
                    Color(0xFFD62976),
                    Color(0xFF962FBF),
                    Color(0xFF4F5BD5),
                  ],
                ),
                label: 'Instagram',
                icon: const FaIcon(
                  FontAwesomeIcons.instagram,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              _buildShareAppIcon(
                bgColor: AppTokens.divider,
                label: 'Thêm',
                icon: const Icon(
                  Icons.more_horiz,
                  color: AppTokens.textSecondary,
                  size: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Các hành động
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppTokens.border),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Container(
                    width: 34,
                    height: 34,
                    decoration: const BoxDecoration(
                      color: AppTokens.brandLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.link,
                      color: AppTokens.brand,
                      size: 18,
                    ),
                  ),
                  title: const Text(
                    'Sao chép liên kết mời',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppTokens.textPrimary,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.content_copy_rounded,
                    size: 18,
                    color: AppTokens.muted,
                  ),
                  onTap: () => _copyLink(context),
                ),
                const Divider(
                  height: 1,
                  color: AppTokens.border,
                  indent: 16,
                  endIndent: 16,
                ),
                ListTile(
                  leading: Container(
                    width: 34,
                    height: 34,
                    decoration: const BoxDecoration(
                      color: AppTokens.divider,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.file_download_outlined,
                      color: AppTokens.body,
                      size: 18,
                    ),
                  ),
                  title: const Text(
                    'Lưu mã QR vào thiết bị',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppTokens.textPrimary,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: Color(0xFFD1D5DB),
                  ),
                  onTap: () => _downloadQR(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: 15,
                color: AppTokens.brand,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Chỉ chia sẻ mã QR với người bạn muốn mời vào kho gia đình để bảo mật thông tin thực phẩm.',
                  style: TextStyle(
                    color: AppTokens.textSecondary,
                    fontSize: 11,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GmailLogoPainter extends CustomPainter {
  const _GmailLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.2;
    final leftX = stroke * 0.52;
    final rightX = size.width - stroke * 0.52;
    final topY = stroke * 0.72;
    final bottomY = size.height - stroke * 0.52;
    final centerX = size.width / 2;
    final centerY = size.height * 0.62;

    Paint makePaint(Color color) => Paint()
      ..color = color
      ..strokeWidth = stroke
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Cạnh trái (xanh dương)
    canvas.drawLine(
      Offset(leftX, bottomY),
      Offset(leftX, topY + stroke * 0.35),
      makePaint(const Color(0xFF4285F4)),
    );

    // Cạnh phải (xanh lá)
    canvas.drawLine(
      Offset(rightX, bottomY),
      Offset(rightX, topY + stroke * 0.35),
      makePaint(const Color(0xFF34A853)),
    );

    // Nét chéo phải (vàng)
    canvas.drawLine(
      Offset(centerX + (rightX - centerX) * 0.45, centerY - (centerY - topY) * 0.45),
      Offset(rightX, topY),
      makePaint(const Color(0xFFFBBC05)),
    );

    // Chữ V trung tâm và cánh trái (đỏ)
    final redPath = Path()
      ..moveTo(leftX, topY)
      ..lineTo(centerX, centerY)
      ..lineTo(
        centerX + (rightX - centerX) * 0.5,
        centerY - (centerY - topY) * 0.5,
      );
    canvas.drawPath(redPath, makePaint(const Color(0xFFEA4335)));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}