import 'dart:io';

import 'package:accendia/extensions/navigations.dart';
import 'package:accendia/models/get_batch_models.dart';
import 'package:accendia/models/get_training_models.dart';
import 'package:accendia/models/regist_user_model.dart';
import 'package:accendia/services/api/batches_api.dart';
import 'package:accendia/services/api/training_api.dart';
import 'package:accendia/services/api/user_api.dart';
import 'package:accendia/services/local/shared_prefs.dart';
import 'package:accendia/utils/app_color.dart';
import 'package:accendia/utils/app_image.dart';
import 'package:accendia/views/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const id = "/register_screen";

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool isLoading = false;
  String? errorMessage;
  RegisterUserModel? user;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  // String? training;
  // String? batch;
  String? gender;
  bool isVisibility = false;
  File? profileImage;
  List<Datum> trainings = [];
  Datum? selectedTrainings;
  List<BatchDatum> batches = [];
  BatchDatum? selectedBatches;

  @override
  void initState() {
    super.initState();
    fetchTrainings();
    fetchBatches();
  }

  Future<void> fetchBatches() async {
    try {
      final results = await AuthenticationApiBatches.getBatches();
      setState(() {
        batches = results.data;
      });
    } catch (e) {
      print("Error fetch batches: $e");
    }
  }

  Future<void> fetchTrainings() async {
    try {
      final results = await AuthenticationApiTraining.getTrainings();
      setState(() {
        trainings = results.data;
      });
    } catch (e) {
      print("Error fetch trainings: $e");
    }
  }

  Future<void> pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        profileImage = File(pickedFile.path);
      });
    }
  }

  void registUser() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final name = nameController.text;
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final jenisKelamin = gender;
    final batchId = selectedBatches?.id;
    final trainingId = selectedTrainings?.id;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        jenisKelamin == null ||
        batchId == null ||
        trainingId == null ||
        profileImage == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Semua field wajib diisi")));
      setState(() {
        isLoading = false;
      });
      return;
    }

    try {
      final results = await AuthenticationAPIUser.registerUser(
        email: email,
        password: password,
        name: name,
        jenisKelamin: gender ?? "",
        profilePhoto: profileImage!,
        batchId: batchId ?? 0,
        trainingId: trainingId ?? 0,
      );
      setState(() {
        user = results;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Registrasi berhasil")));

      PreferenceHandler.saveToken(user?.data?.token.toString() ?? "");
      context.pop(LoginScreen());

      print(user?.toJson());
    } catch (e) {
      print(e);
      setState(() {
        errorMessage = e.toString();
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errorMessage.toString())));
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundSplash,
      body: SafeArea(
        child: Column(
          children: [
            Image.asset(AppImage.logoText, height: 200),
            Text(
              "Daftar Akun",
              style: TextStyle(
                fontFamily: "Montserrat",
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColor.textAuth,
              ),
            ),
            height(10),
            Text(
              "Silahkan daftar untuk melanjutkan",
              style: TextStyle(
                fontFamily: "Montserrat",
                fontWeight: FontWeight.w500,
                color: AppColor.textAuth2,
              ),
            ),
            height(20),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: pickImage,
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.grey.shade200,
                              backgroundImage: profileImage != null
                                  ? FileImage(profileImage!)
                                  : null,
                              child: profileImage == null
                                  ? const Icon(
                                      Icons.person_add,
                                      size: 50,
                                      color: Colors.grey,
                                    )
                                  : null,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: ClipOval(
                                child: Container(
                                  color: AppColor.barHome,
                                  padding: const EdgeInsets.all(6),
                                  child: const Icon(
                                    Icons.camera_alt,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      height(20),
                      buildTextField(
                        controller: nameController,
                        labelText: "Nama Lengkap",
                        hintText: "Masukkan nama lengkap",
                        icon: Icons.person,
                      ),
                      height(16),
                      buildTextField(
                        controller: emailController,
                        labelText: "Email",
                        hintText: "Masukkan email",
                        icon: Icons.email,
                      ),
                      height(16),
                      buildTextField(
                        controller: passwordController,
                        labelText: "Password",
                        hintText: "Masukkan password",
                        isPassword: true,
                        icon: Icons.lock,
                      ),
                      height(16),
                      DropdownButtonFormField<Datum>(
                        initialValue: selectedTrainings,
                        decoration: InputDecoration(
                          labelText: "Pilih Pelatihan",
                          prefixIcon: Icon(Icons.work),
                          border: OutlineInputBorder(),
                        ),
                        items: trainings.map((t) {
                          return DropdownMenuItem<Datum>(
                            value: t,

                            child: Text(t.title),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedTrainings = value;
                          });
                        },
                      ),

                      height(16),
                      DropdownButtonFormField<BatchDatum>(
                        initialValue: selectedBatches,
                        decoration: const InputDecoration(
                          labelText: "Pilih Batch",
                          prefixIcon: Icon(Icons.layers),
                          border: OutlineInputBorder(),
                        ),
                        items: batches.map((b) {
                          return DropdownMenuItem(
                            value: b,
                            child: Text(
                              "Batch ${b.batchKe} (${b.startDate} - ${b.endDate})",
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedBatches = value;
                          });
                        },
                      ),
                      height(16),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Jenis Kelamin",
                          style: TextStyle(
                            fontFamily: "Montserrat",
                            color: AppColor.textAuth,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: RadioListTile<String>(
                              value: "L",
                              groupValue: gender,
                              title: const Text("Laki-laki"),
                              onChanged: (value) {
                                setState(() => gender = value);
                              },
                            ),
                          ),
                          Expanded(
                            child: RadioListTile<String>(
                              value: "P",
                              groupValue: gender,
                              title: const Text("Perempuan"),
                              onChanged: (value) {
                                setState(() => gender = value);
                              },
                            ),
                          ),
                        ],
                      ),
                      height(20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.barHome,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: isLoading ? null : registUser,
                          child: isLoading
                              ? CircularProgressIndicator()
                              : Text(
                                  "Daftar",
                                  style: TextStyle(
                                    fontFamily: "Montserrat",
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  SizedBox height(double height) => SizedBox(height: height);
  SizedBox width(double width) => SizedBox(width: width);

  TextField buildTextField({
    String? hintText,
    String? labelText,
    bool isPassword = false,
    TextEditingController? controller,
    IconData? icon,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? !isVisibility : false,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: AppColor.formAuth,
        labelText: labelText,
        labelStyle: TextStyle(
          color: AppColor.textAuth,
          fontFamily: "Montserrat",
          fontWeight: FontWeight.w500,
        ),
        hintText: hintText,
        hintStyle: TextStyle(
          fontFamily: "Montserrat",
          fontWeight: FontWeight.w500,
          color: AppColor.textAuth2,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey),
        ),
        suffixIcon: isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isVisibility = !isVisibility;
                  });
                },
                icon: Icon(
                  isVisibility ? Icons.visibility : Icons.visibility_off,
                  color: isVisibility ? AppColor.textAuth : AppColor.textAuth2,
                ),
              )
            : null,
      ),
    );
  }
}
