import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseTools {
  //Reference to report collection
  static CollectionReference reports = FirebaseFirestore.instance.collection(
    "reports",
  );

  static CollectionReference user = FirebaseFirestore.instance.collection(
    "users",
  );
  //updates the report based off the ID
  static Future<void> updateReportStatus(String id, String newStatus) async {
    await FirebaseFirestore.instance
        .collection("reports")
        .doc(id) // Replaced the redundant .where query lookup
        .update({"status": newStatus});
  }

  //Deletes the report based off the ID
  static Future<void> deleteReport(String id) async {
    await FirebaseFirestore.instance.collection("reports").doc(id).delete();
  }

  //Deletes the user based off the ID
  static Future<void> deleteUser(String id) async {
    await FirebaseFirestore.instance.collection("users").doc(id).delete();
  }
}
