import 'package:asset/src/core/constant/app_color.dart';
import 'package:flutter/material.dart';

enum AssetStatus { underMaintenance, underRepair, repair, pending }

extension AssetStatusX on AssetStatus {
  String get label {
    switch (this) {
      case AssetStatus.underMaintenance:
        return 'Maintenance';
      case AssetStatus.underRepair:
        return 'Under Repair';
      case AssetStatus.repair:
        return 'Repair';
      case AssetStatus.pending:
        return 'Pending';
    }
  }

  static AssetStatus? fromLabel(String value) {
    final String normalized = value.trim().toLowerCase();
    for (final status in AssetStatus.values) {
      if (status.label.toLowerCase() == normalized) {
        return status;
      }
    }
    return null;
  }

  static AssetStatus? fromName(String value) {
    final String normalized = value.trim().toLowerCase();
    for (final status in AssetStatus.values) {
      if (status.name.toLowerCase() == normalized) {
        return status;
      }
    }
    return null;
  }

  static AssetStatus? fromValue(String value) {
    return fromName(value) ?? fromLabel(value);
  }

  Color get color {
    switch (this) {
      case AssetStatus.underMaintenance:
        return Colors.orange;
      case AssetStatus.underRepair:
        return const Color(0xFFC10007);
      case AssetStatus.repair:
        return const Color(0xFF8200DB);
      case AssetStatus.pending:
        return Colors.green;
    }
  }
}

enum MovementStatus { pending, rejected, completed }

extension MovementStatusX on MovementStatus {
  String get label {
    switch (this) {
      case MovementStatus.pending:
        return 'Pending';
      case MovementStatus.rejected:
        return 'Rejected';
      case MovementStatus.completed:
        return 'Completed';
    }
  }

  static MovementStatus? fromLabel(String value) {
    for (final status in MovementStatus.values) {
      if (status.label == value) {
        return status;
      }
    }
    return null;
  }

  Color get color {
    switch (this) {
      case MovementStatus.pending:
        return AppColor.primary;
      case MovementStatus.rejected:
        return const Color(0xFFC10007);
      case MovementStatus.completed:
        return Colors.green;
    }
  }
}
