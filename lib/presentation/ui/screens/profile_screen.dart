import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/auth/logout.dart';
import 'package:japanise_language/presentation/state_holders/theme/theme_controller.dart';
import 'package:japanise_language/presentation/ui/screens/update_profile_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  User? get user => FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: Get.back,
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
              ),
              CircleAvatar(
                radius: 64,
                backgroundImage: user?.photoURL != null
                    ? NetworkImage(user!.photoURL!)
                    : const AssetImage('assets/images/logo.png'),
              ),

              const SizedBox(height: 12),

              Text(
                user?.displayName ?? 'User',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                user?.email ?? '',
                style: TextStyle(color: Colors.grey.shade600),
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Free Plan',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),

              const SizedBox(height: 24),

              Card(
                child: Column(
                  children: [
                    _menuTile(
                      icon: Icons.person_outline,
                      title: 'Update Profile',
                      onTap: () async {
                        final result = await Get.to(
                          () => const UpdateProfileScreen(),
                        );

                        if (result == true) {
                          await FirebaseAuth.instance.currentUser?.reload();

                          Get.offAllNamed('/mainBottomNavBar');
                        }
                      },
                    ),

                    const Divider(height: 1),

                    _menuTile(
                      icon: Icons.dark_mode_outlined,
                      title: 'Theme',
                      onTap: () {
                        _showThemeDialog();
                      },
                    ),

                    const Divider(height: 1),

                    _menuTile(
                      icon: Icons.workspace_premium_outlined,
                      title: 'Purchase Premium',
                      onTap: () {},
                    ),

                    const Divider(height: 1),

                    _menuTile(
                      icon: Icons.bar_chart_outlined,
                      title: 'Learning Progress',
                      onTap: () {},
                    ),

                    const Divider(height: 1),

                    _menuTile(
                      icon: Icons.info_outline,
                      title: 'About App',
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    final shouldLogout = await showDialog<bool>(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text('Logout'),
                          content: const Text(
                            'Are you sure you want to logout?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context, false);
                              },
                              child: const Text('Cancel'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context, true);
                              },
                              child: const Text('Logout'),
                            ),
                          ],
                        );
                      },
                    );

                    if (shouldLogout ?? false) {
                      Logout.onTapSignOut();
                    }
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showThemeDialog() {
    final ThemeController controller = Get.find<ThemeController>();

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Get.theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.phone_android),
              title: const Text('System Default'),
              onTap: () {
                controller.changeTheme(ThemeMode.system);
                Get.back();
              },
            ),

            ListTile(
              leading: const Icon(Icons.light_mode),
              title: const Text('Light'),
              onTap: () {
                controller.changeTheme(ThemeMode.light);
                Get.back();
              },
            ),

            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text('Dark'),
              onTap: () {
                controller.changeTheme(ThemeMode.dark);
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
