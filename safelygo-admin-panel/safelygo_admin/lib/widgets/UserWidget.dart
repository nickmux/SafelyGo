import 'package:flutter/material.dart';
import 'package:safelygo_admin/Models/ReportModel.dart';
import 'package:safelygo_admin/Models/UserModel.dart';
import 'package:safelygo_admin/firebase.dart';

class UserWidget extends StatefulWidget {
  UserWidget({super.key, required this.model});

  UserModel model;
  @override
  State<UserWidget> createState() => _UserWidgetGui();
}

class _UserWidgetGui extends State<UserWidget> {
  DropdownMenuItem<String> buildOptions(String item) =>
      DropdownMenuItem(value: item, child: Text(item));
  final type = ["Pending", "On Going", "Resolved"];
  String? value = "Pending";

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .center,
      children: [
        ListTile(
          leading: const Icon(Icons.person),
          title: Text(widget.model.name),
        ),
        Row(
          crossAxisAlignment: .center,
          children: [
            SizedBox(width: 32),

            OutlinedButton(
              onPressed: () {
                setState(() {
                  FirebaseTools.deleteUser(widget.model.uid);
                });
              },
              child: Row(children: [Text("Delete Report"), Icon(Icons.delete)]),
            ),
          ],
        ),
      ],
    );
  }
}
