import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tyagi_homeo_clinic/modals/booking_model.dart';
import 'package:tyagi_homeo_clinic/modals/contact_model.dart';


class FirebaseService {
  final CollectionReference bookingsRef = FirebaseFirestore.instance.collection(
      "bookings");
  final CollectionReference contactQueriesRef = FirebaseFirestore.instance
      .collection("contact_queries");

  Stream<List<BookingModel>> getBookingsStream() {
    return bookingsRef
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((query) {
      return query.docs.map((doc) {
        return BookingModel.fromFirestore(
            doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  Stream<List<ContactModel>> getContactQueriesStream() {
    return contactQueriesRef
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((query) {
      return query.docs.map((doc) {
        return ContactModel.fromFirestore(
            doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }


  Future<void> updateBookingStatus(String id, String newStatus) {
    return FirebaseFirestore.instance
        .collection('bookings')
        .doc(id)
        .update({'status': newStatus});
  }
}