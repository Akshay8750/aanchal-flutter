import 'package:flutter/material.dart';
import 'package:tyagi_homeo_clinic/utils/status_enum.dart';
import 'package:tyagi_homeo_clinic/utils/text_style.dart';

import '../modals/booking_model.dart';
import '../services/firebase_service.dart';
import 'booking_detail_screen.dart';

class BookingListScreen extends StatelessWidget {
  final FirebaseService service = FirebaseService();

  BookingListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Bookings"),
        titleTextStyle: context.titleBoldStyle.copyWith(color: Colors.white),
        backgroundColor: Colors.green.shade700,
        elevation: 1,
        centerTitle: true,
      ),
      body: StreamBuilder<List<BookingModel>>(
        stream: service.getBookingsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No bookings yet."));
          }

          final bookings = snapshot.data!;

          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            itemCount: bookings.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final b = bookings[index];

              StatusNum status;
              final s = (b.status).toLowerCase();
              status = StatusNum.raised; // fallback
              for (var st in StatusNum.values) {
                if (st.name.toLowerCase() == s || st.label.toLowerCase() == s) {
                  status = st;
                  break;
                }
              }

              // Create initials for avatar
              String initials = '';
              if (b.name.isNotEmpty) {
                final parts = b.name.trim().split(' ');
                if (parts.length == 1) {
                  initials = parts[0].substring(0, 1).toUpperCase();
                } else {
                  initials =
                      (parts[0].substring(0, 1) + parts.last.substring(0, 1))
                          .toUpperCase();
                }
              }

              return Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                elevation: 2,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BookingDetailScreen(booking: b),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 12,
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: status.background,
                          child: Text(
                            initials,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Top row: name + phone
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      b.name,
                                      style: context.bodyBoldStyle,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              // Middle: date & time
                              Row(
                                children: [
                                  const Icon(Icons.calendar_today, size: 14),
                                  const SizedBox(width: 6),
                                  Text(
                                    b.date,
                                    style: context.labelStyle.copyWith(
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Icon(Icons.access_time, size: 14),
                                  const SizedBox(width: 6),
                                  Text(
                                    b.time,
                                    style: context.labelStyle.copyWith(
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              // Bottom row: status chip + small note (if any)
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: status.background,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: BoxDecoration(
                                            color: status.color,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          status.label,
                                          style: context.labelStyle.copyWith(
                                            color: status.color,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  if ((b.message).isNotEmpty)
                                    Expanded(
                                      child: Text(
                                        b.phone,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: context.labelStyle.copyWith(
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Icon(Icons.chevron_right, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
