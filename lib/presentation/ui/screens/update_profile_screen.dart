import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/profile/profile_controller.dart';

class UpdateProfileScreen extends StatelessWidget {
  const UpdateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    return GetBuilder<ProfileController>(
      init: ProfileController(),
      builder: (controller) {
        if (controller.nameTEController.text.isEmpty) {
          controller.nameTEController.text =
              user?.displayName ?? '';
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Update Profile'),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                const SizedBox(height: 20),

                Stack(
                  alignment: Alignment.bottomRight,
                  children: [

                    CircleAvatar(
                      radius: 60,
                      backgroundImage:
                      controller.selectedImage != null
                          ? FileImage(
                        controller.selectedImage!,
                      )
                          : user?.photoURL != null
                          ? NetworkImage(
                        user!.photoURL!,
                      )
                          : const AssetImage(
                        'assets/images/logo.png',
                      )
                      as ImageProvider,
                    ),

                    CircleAvatar(
                      radius: 20,
                      child: IconButton(
                        onPressed: controller.pickImage,
                        icon: const Icon(
                          Icons.camera_alt,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                TextFormField(
                  controller:
                  controller.nameTEController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () async {

                      await controller.updateProfile();

                      Get.back(
                        result: true,
                      );
                    },
                    child: const Text(
                      'Update Profile',
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}