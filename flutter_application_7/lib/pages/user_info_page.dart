import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class UserInfoPage extends StatelessWidget {

  final String name;
  final String email;
  final String phone;

  const UserInfoPage({super.key, 
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("user_info".tr()),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: $name"),
            Text("Email: $email"),
            Text("Phone: $phone"),
          ],
        ),
      ),
    );
  }
}