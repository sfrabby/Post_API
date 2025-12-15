import 'package:e_commarce_2/controller/regController.dart';
import 'package:flutter/material.dart';

import '../../../Models/InformationModel.dart';
import '../../../Utils/widget/Textfiled.dart';
import 'package:get/get.dart';

class registrationScreen extends StatefulWidget {
  const registrationScreen({super.key});

  @override
  State<registrationScreen> createState() => _registrationScreenState();
}

class _registrationScreenState extends State<registrationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController Name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController address = TextEditingController();


  RegController regController = Get.put(RegController());

  @override
  void dispose() {
    Name.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    address.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.teal, title: Text("RegScreen")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFiled(
                    lebelText: 'Name',
                    Controller: Name,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter Name";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFiled(
                    lebelText: 'Email',
                    Controller: email,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter Email";
                      }
                      final RegExp emailRegExp = RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                      );

                      if (!emailRegExp.hasMatch(value)) {
                        return "Inter valid Email Address";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFiled(
                    lebelText: 'Phone',
                    Controller: phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter Phone Number";
                      }
                      String cleanedValue = value.replaceAll(
                        RegExp(r'[^\d]'),
                        '',
                      );
                      final RegExp digitRegExp = RegExp(r'^[0-9]+$');
                      if (!digitRegExp.hasMatch(cleanedValue)) {
                        return "Enter Digit only";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),

                  TextFiled(
                    lebelText: 'password',
                    Controller: password,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter Name";
                      }
                      if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value)) {
                        return "Minimum add a symbol";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),

                  TextFiled(
                    lebelText: 'Address',
                    Controller: address,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter address";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Obx(() => regController.isLoading.value? CircularProgressIndicator():ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final infoModel = InformationModel(
                          name: Name.text.trim(),
                          email: email.text.trim(),
                          phone: phone.text.trim(),
                          password: password.text.trim(),
                          address: address.text.trim(),
                        );

                        regController.userRegister(bodyModel: infoModel);
                      }

                    },
                    child: Text("Registration"),
                  ),),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
