import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:safelygo_admin/Models/ReportModel.dart';
import 'package:safelygo_admin/Models/UserModel.dart';
import 'package:safelygo_admin/firebase.dart';
import 'package:safelygo_admin/widgets/ReportWidget.dart';
import 'package:safelygo_admin/widgets/UserWidget.dart';

class UserSectionWidget extends StatelessWidget {
  const UserSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: StreamBuilder(
        stream: FirebaseTools.user
            .where(FieldPath.documentId, isNotEqualTo: "placeholder")
            .snapshots(),
        builder: ((context, snapshot) {
          if (!snapshot.hasData) {
            return Text("Loading");
          }
          if (snapshot.hasError) {
            print(snapshot.error);
            return Text("Failed to retrieve SafelyGo's users.");
          }

          return Card(
            child: ListView.builder(
              itemCount: snapshot.data!.docs.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                DocumentSnapshot doc = snapshot.data!.docs[index];
                UserModel user = UserModel.fromDocument(doc);

                return UserWidget(model: user);
              },
            ),
          );
        }),
      ),
    );
  }
}
