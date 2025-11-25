import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tyagi_homeo_clinic/modals/contact_model.dart';
import 'package:tyagi_homeo_clinic/utils/status_enum.dart';
import 'package:tyagi_homeo_clinic/utils/text_style.dart';

import '../services/firebase_service.dart';

class ContactDetailScreen extends StatefulWidget {
  final ContactModel query;

  const ContactDetailScreen({super.key, required this.query});

  @override
  State<ContactDetailScreen> createState() => _ContactDetailScreenState();
}

class _ContactDetailScreenState extends State<ContactDetailScreen> {
  final FirebaseService service = FirebaseService();
  late StatusNum status;

  @override
  void initState() {
    super.initState();
    status = _getStatus(widget.query.status);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Query Details", style: context.titleBoldStyle),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.6,
        foregroundColor: Colors.black,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(18.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle(context, "Contact Information"),
            cardBox(context, [
              infoRow(context, "Name", widget.query.name),
              infoRow(context, "Phone", widget.query.phone),
              infoRow(context, "Email", widget.query.email),
              infoRow(context, "Created At", widget.query.createdAt.toString()),
            ]),
            SizedBox(height: 20.h),

            sectionTitle(context, "Preferred Details"),
            cardBox(context, [
              infoRow(context, "Preferred Time", widget.query.time),
            ]),

            SizedBox(height: 20.h),

            sectionTitle(context, "Message"),
            cardBox(context, [
              Text(
                widget.query.message,
                style: context.bodyStyle.copyWith(
                  height: 1.4,
                  color: Colors.grey[800],
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  // ---------------------------
  // UI Helpers
  // ---------------------------
  Widget sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(title, style: context.titleBoldStyle),
    );
  }

  Widget cardBox(BuildContext context, List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children.expand((w) => [w, SizedBox(height: 14.h)]).toList()
          ..removeLast(),
      ),
    );
  }

  Widget infoRow(BuildContext context, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$label:", style: context.subtitleMediumStyle),
        SizedBox(height: 4.h),
        Text(
          value.isEmpty ? "-" : value,
          style: context.bodyStyle.copyWith(color: Colors.grey[800]),
        ),
      ],
    );
  }

  // ---------------------------
  // Status helpers
  // ---------------------------
  StatusNum _getStatus(String raw) {
    final s = (raw).toLowerCase();
    for (var st in StatusNum.values) {
      if (st.name.toLowerCase() == s || st.label.toLowerCase() == s) return st;
    }
    return StatusNum.raised;
  }
}
