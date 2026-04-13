import 'dart:io';

import 'package:class_2026_2_3/features/profile/b_layer/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart'; 

class ProfilePage extends StatefulWidget {
  ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
          File? selectedImage; // 👈 لتخزين الصورة المختارة

  final UserController userController = Get.put(UserController());
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;
  void textController() {
    nameController = TextEditingController(
      text: userController.user.value?.name,
    );
    phoneController = TextEditingController(
      text: userController.user.value?.phone,
    );
    emailController = TextEditingController(
      text: userController.user.value?.email,
    );
  }

  @override
  void initState() {
    
    textController();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (userController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (userController.user.value == null) {
          return const Center(child: Text("No user data"));
        }

        final user = userController.user.value!;



        Future<void> _pickImage() async {
          final picker = ImagePicker();
          final pickedFile = await picker.pickImage(
            source: ImageSource.gallery,
          );

          if (pickedFile != null) {
            setState(() {
              selectedImage = File(pickedFile.path);
            });
          }
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // CircleAvatar(
                //   radius: 60,
                //   backgroundImage: user.img!.isNotEmpty
                //       ? NetworkImage(user.img!)
                //       : null,
                //   child: user.img!.isEmpty
                //       ? const Icon(Icons.person, size: 60)
                //       : null,
                // ),
                
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: selectedImage != null
                          ? FileImage(selectedImage!) // 👈 صورة مختارة
                          : (user.img!.isNotEmpty
                                ? NetworkImage(user.img!)
                                : null),
                      child: user.img!.isEmpty && selectedImage == null
                          ? const Icon(Icons.person, size: 60)
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: const Color.fromARGB(255, 102, 102, 102),
                        child: IconButton(
                          icon: Icon(
                            Icons.camera_alt,
                            size: 15,
                            color: Colors.white,
                          ),
                          onPressed: _pickImage,
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 20),

                TextFormField(
                  controller: nameController,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(border: InputBorder.none),
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  // initialValue: user.name,
                  // initialValue: nameController.text,
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    border: InputBorder.none,
                  ),
                  // initialValue: user.email,
                ),

                TextFormField(
                  controller: phoneController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.phone),
                    border: InputBorder.none,
                  ),
                  // initialValue: user.phone,
                ),

                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      userController.updateUser(
                        phone: phoneController.text,
                        email: emailController.text,
                        name: nameController.text,
                        image: selectedImage, 
                        onError: (e) {
                          Get.snackbar("message", e);
                        },
                        onSuccess: () {
                          Get.snackbar("success", "update done");
                        },
                      );
                    }
                  },
                  child: Text("Save"),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
