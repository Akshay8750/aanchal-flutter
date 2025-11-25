import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tyagi_homeo_clinic/utils/status_enum.dart';
import 'package:tyagi_homeo_clinic/utils/text_style.dart';

import '../modals/booking_model.dart';
import '../services/firebase_service.dart';

class BookingDetailScreen extends StatefulWidget {
  final BookingModel booking;

  const BookingDetailScreen({super.key, required this.booking});

  @override
  State<BookingDetailScreen> createState() => _BookingDetailScreenState();
}

class _BookingDetailScreenState extends State<BookingDetailScreen> {
  final FirebaseService service = FirebaseService();

  late StatusNum status;

  @override
  void initState() {
    super.initState();
    status = _getStatus(widget.booking.status); // initial status
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: Text("Booking Details", style: context.titleBoldStyle),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.6,
        foregroundColor: Colors.black,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: _statusChipSmall(context, status),
          ),
        ],
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(18.w),
        child: SizedBox(
          height: 52.h,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            onPressed: () => _openStatusSheet(context),
            child: Text(
              "Update Status",
              style: context.titleBoldStyle.copyWith(color: Colors.white),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(18.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle(context, "Booking Information"),
            cardBox(context, [
              infoRow(context, "Username", widget.booking.name),
              infoRow(context, "Phone", widget.booking.phone),
              infoRow(context, "Email", widget.booking.email),
              infoRow(
                context,
                "Created At",
                widget.booking.createdAt.toString(),
              ),
            ]),
            SizedBox(height: 20.h),

            sectionTitle(context, "Preferred Details"),
            cardBox(context, [
              infoRow(context, "Preferred Date", widget.booking.date),
              infoRow(context, "Preferred Time", widget.booking.time),
            ]),

            SizedBox(height: 20.h),

            sectionTitle(context, "User Message"),
            cardBox(context, [
              Text(
                widget.booking.message,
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

  // ------------------------------------------------------------
  // SECTION TITLE
  // ------------------------------------------------------------
  Widget sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(title, style: context.titleBoldStyle),
    );
  }

  // ------------------------------------------------------------
  // CARD BOX
  // ------------------------------------------------------------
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

  // ------------------------------------------------------------
  // INFO ROW
  // ------------------------------------------------------------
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

  // ------------------------------------------------------------
  // STATUS PARSER
  // ------------------------------------------------------------
  StatusNum _getStatus(String raw) {
    final s = raw.toLowerCase();
    for (var st in StatusNum.values) {
      if (st.name.toLowerCase() == s || st.label.toLowerCase() == s) {
        return st;
      }
    }
    return StatusNum.raised;
  }

  // ------------------------------------------------------------
  // STATUS BOTTOM SHEET
  // ------------------------------------------------------------
  void _openStatusSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Select Status", style: context.titleBoldStyle),
              SizedBox(height: 14.h),

              ...StatusNum.values.map((st) {
                return ListTile(
                  leading: CircleAvatar(radius: 6.r, backgroundColor: st.color),
                  title: Text(st.label, style: context.subtitleStyle),
                  onTap: () async {
                    // Update Firestore
                    await service.updateBookingStatus(
                      widget.booking.id,
                      st.name,
                    );

                    // Update UI immediately
                    setState(() {
                      status = st;
                    });

                    Navigator.pop(context);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Status updated to ${st.label}",
                          style: context.bodyMediumStyle.copyWith(
                            color: Colors.black,
                          ),
                        ),
                        backgroundColor: Colors.white,
                        behavior: SnackBarBehavior.floating,
                        margin: EdgeInsets.all(16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  // ------------------------------------------------------------
  // STATUS CHIP (APP BAR)
  // ------------------------------------------------------------
  Widget _statusChipSmall(BuildContext context, StatusNum status) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: status.background,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: status.color.withOpacity(0.45)),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 5.r, backgroundColor: status.color),
          SizedBox(width: 6.w),
          Text(
            status.label,
            style: context.labelBoldStyle.copyWith(color: status.color),
          ),
        ],
      ),
    );
  }
}
