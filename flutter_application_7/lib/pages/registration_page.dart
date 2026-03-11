import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'user_info_page.dart';

class RegistrationPage extends StatefulWidget {
  @override
  _RegistrationPageState createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {

  final _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("title".tr()),
        actions: [
          IconButton(
              icon: Icon(Icons.language),
              onPressed: () {
                if (context.locale.languageCode == 'en') {
                  context.setLocale(Locale('ru'));
                } else {
                  context.setLocale(Locale('en'));
                }
              })
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: "name".tr()),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter name";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: emailController,
                decoration: InputDecoration(labelText: "email".tr()),
                validator: (value) {
                  if (value == null || !value.contains("@")) {
                    return "Invalid email";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: phoneController,
                decoration: InputDecoration(labelText: "phone".tr()),
                keyboardType: TextInputType.number,
              ),

              TextFormField(
                controller: passwordController,
                obscureText: hidePassword,
                decoration: InputDecoration(
                  labelText: "password".tr(),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.visibility),
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value!.length < 6) {
                    return "Password too short";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: confirmController,
                obscureText: true,
                decoration: InputDecoration(labelText: "confirm_password".tr()),
                validator: (value) {
                  if (value != passwordController.text) {
                    return "Passwords do not match";
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              ElevatedButton(
                child: Text("submit".tr()),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UserInfoPage(
                          name: nameController.text,
                          email: emailController.text,
                          phone: phoneController.text,
                        ),
                      ),
                    );
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}