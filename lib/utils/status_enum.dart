import 'package:flutter/material.dart';

enum StatusNum { raised, rejected, cancelled, approved, complete, inProgress }

extension StatusNumX on StatusNum {
  String get label {
    switch (this) {
      case StatusNum.raised:
        return 'Raised';
      case StatusNum.rejected:
        return 'Rejected';
      case StatusNum.cancelled:
        return 'Cancelled';
      case StatusNum.approved:
        return 'Approved';
      case StatusNum.complete:
        return 'Complete';
      case StatusNum.inProgress:
        return 'In Progress';
    }
  }

  Color get color {
    switch (this) {
      case StatusNum.raised:
        return Colors.orange;
      case StatusNum.rejected:
        return Colors.red;
      case StatusNum.cancelled:
        return Colors.grey;
      case StatusNum.approved:
        return Colors.green;
      case StatusNum.complete:
        return Colors.blueGrey;
      case StatusNum.inProgress:
        return Colors.indigo;
    }
  }

  // light color for chip background
  Color get background {
    return color.withOpacity(0.12);
  }
}