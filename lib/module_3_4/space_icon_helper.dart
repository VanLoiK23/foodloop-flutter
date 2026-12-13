import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// Resolves the storage space icon from its `template` value, falling back to
/// `fallbackName` when `template` is empty or uses a legacy/custom label.
IconData getIconForSpaceTemplate(
  String template, {
  String fallbackName = '',
}) {
  final matched = _matchSpaceIcon(template);
  if (matched != null) return matched;

  if (fallbackName.trim().isNotEmpty) {
    final fallbackMatched = _matchSpaceIcon(fallbackName);
    if (fallbackMatched != null) return fallbackMatched;
  }

  return FontAwesomeIcons.locationDot;
}

IconData? _matchSpaceIcon(String raw) {
  final value = raw.trim().toLowerCase();
  if (value.isEmpty) return null;

  if (value.contains('đông')) {
    return FontAwesomeIcons.snowflake;
  }
  if (value.contains('mát') || value.contains('lạnh')) {
    return Icons.kitchen;
  }
  if (value.contains('bếp')) {
    return FontAwesomeIcons.kitchenSet;
  }
  if (value.contains('vị trí khác') || value.contains('kho khác') || value.contains('gia vị')) {
    return FontAwesomeIcons.locationDot;
  }
  return null;
}

/// Returns the display order priority for storage spaces:
/// Ngăn mát (0) -> Ngăn đông (1) -> Tủ bếp (2) -> Vị trí khác / others (3).
int getSpaceOrderPriority(String name, [String template = '']) {
  final combined = '${name.trim().toLowerCase()} ${template.trim().toLowerCase()}';
  if (combined.contains('ngăn mát') || combined.contains('tủ lạnh')) return 0;
  if (combined.contains('ngăn đông') || combined.contains('tủ đông')) return 1;
  if (combined.contains('tủ bếp') || combined.contains('kệ bếp')) return 2;
  return 3;
}

List<Map<String, dynamic>> sortSpacesByStandardOrder(
  List<Map<String, dynamic>> spaces,
) {
  final sorted = List<Map<String, dynamic>>.from(spaces);
  sorted.sort((a, b) {
    final pA = getSpaceOrderPriority(
      a['name']?.toString() ?? '',
      a['template']?.toString() ?? '',
    );
    final pB = getSpaceOrderPriority(
      b['name']?.toString() ?? '',
      b['template']?.toString() ?? '',
    );
    return pA.compareTo(pB);
  });
  return sorted;
}

class SpaceStatusDisplay {
  final String text;
  final bool isWarning;

  const SpaceStatusDisplay({
    required this.text,
    required this.isWarning,
  });
}

/// Builds a status text formatted as `[số lượng món] + [trạng thái]`,
/// e.g. `5 món sắp hết hạn` or `4 món bảo quản tốt`.
SpaceStatusDisplay resolveSpaceStatusBadge({
  required String spaceName,
  required String template,
  required String rawStatus,
  required int itemCount,
  required List<Map<String, dynamic>> products,
}) {
  final normalizedSpace = spaceName.trim().toLowerCase();
  final spaceProducts = products.where((p) {
    return (p['space']?.toString().trim().toLowerCase() ?? '') == normalizedSpace;
  }).toList();

  final expiringCount = spaceProducts.where((p) {
    final days = p['daysLeft'];
    return days is num && days <= 3;
  }).length;

  final effectiveCount = itemCount > 0 ? itemCount : spaceProducts.length;
  final trimmedStatus = rawStatus.trim();
  final lowerStatus = trimmedStatus.toLowerCase();

  if (expiringCount > 0) {
    return SpaceStatusDisplay(
      text: '$expiringCount món sắp hết hạn',
      isWarning: true,
    );
  }

  if (lowerStatus.contains('hết hạn')) {
    final warnCount = effectiveCount > 0 ? effectiveCount : 1;
    return SpaceStatusDisplay(
      text: '$warnCount món sắp hết hạn',
      isWarning: true,
    );
  }

  final String safeLabel;
  if (trimmedStatus.isNotEmpty && lowerStatus != 'đang sử dụng') {
    safeLabel = lowerStatus;
  } else {
    final key = '$normalizedSpace ${template.trim().toLowerCase()}';
    if (key.contains('bếp')) {
      safeLabel = 'khô ráo';
    } else if (key.contains('vị trí khác') || key.contains('gia vị')) {
      safeLabel = 'đầy đủ';
    } else {
      safeLabel = 'bảo quản tốt';
    }
  }

  if (effectiveCount <= 0) {
    return const SpaceStatusDisplay(
      text: 'Chưa có món',
      isWarning: false,
    );
  }

  return SpaceStatusDisplay(
    text: '$effectiveCount món $safeLabel',
    isWarning: false,
  );
}
