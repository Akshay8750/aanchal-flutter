import 'package:flutter/material.dart';
import 'package:tyagi_homeo_clinic/modals/contact_model.dart';
import 'package:tyagi_homeo_clinic/screens/contact_detail_screen.dart';
import 'package:tyagi_homeo_clinic/utils/status_enum.dart';
import 'package:tyagi_homeo_clinic/utils/text_style.dart';

import '../services/firebase_service.dart';

class ContactListScreen extends StatelessWidget {
  final FirebaseService service = FirebaseService();

  ContactListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Queries"),
        titleTextStyle: context.titleBoldStyle.copyWith(color: Colors.white),
        backgroundColor: Colors.green.shade700,
        elevation: 1,
        centerTitle: true,
      ),
      body: StreamBuilder<List<ContactModel>>(
        stream: service.getContactQueriesStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No queries yet."));
          }

          final queries = snapshot.data!;

          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            itemCount: queries.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final query = queries[index];

              StatusNum status;
              final s = (query.status).toLowerCase();
              status = StatusNum.raised; // fallback
              for (var st in StatusNum.values) {
                if (st.name.toLowerCase() == s || st.label.toLowerCase() == s) {
                  status = st;
                  break;
                }
              }

              // Create initials for avatar
              String initials = '';
              if (query.name.isNotEmpty) {
                final parts = query.name.trim().split(' ');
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
                        builder: (_) => ContactDetailScreen(query: query),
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
                                      query.name,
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
                                  Text(
                                    query.phone,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.labelStyle.copyWith(
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(width: 16),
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
