import 'dart:convert';
import 'dart:developer';
import 'package:e_commarce_2/Models/InformationModel.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:http/http.dart' as http;

import '../Models/regModel.dart';

class RegController extends GetxController {
  RegistrationModel? registrationModel;
  InformationModel? informationModel;
  RxBool isLoading = false.obs;
  Future<void>userRegister({
    required InformationModel bodyModel
}) async {
    isLoading(true);
    var url = Uri.parse('https://b4.coderangon.com/api/register');
    var response = await http.post(url,
    headers: {
      "Accept" : "application/json",
      "Content-Type" : "application/json"
    },
    body: jsonEncode(bodyModel.toJson()));
    try {
      if (response.statusCode == 201) {
        registrationModel = RegistrationModel.fromJson(
          jsonDecode(response.body),);

        Get.snackbar("Success", "Registration Successful");

      } else {
        Get.snackbar("Error", "Registration Failed");
      }
    } catch (error) {
      log("error is ${error}");
    }
    finally{
      isLoading(false);
    }
  }
}
