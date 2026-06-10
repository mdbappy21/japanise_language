import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            const DrawerHeader(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage(
                      'assets/images/logo.png',
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Japanese Language BD',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Home'),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('My Profile'),
              onTap: () {},
            ),

            const Divider(),

            _buildJlptTile(
              title: 'N5',
              lessons: const [
                'Vocabulary',
                'Grammar',
                'Kanji',
                'Group Verb',
                'Lesson Mock Test',
                'Reading',
                'Listening',
                'Listening Test',
                'Full Mock Test',
              ],
            ),

            _buildJlptTile(
              title: 'N4',
              lessons: const [
                'Vocabulary',
                'Grammar',
                'Kanji',
                'Lesson Mock Test',
                'Reading',
                'Listening Test',
                'Full Mock Test',
              ],
            ),

            _buildJlptTile(
              title: 'N3',
              lessons: const [
                'Vocabulary',
                'Grammar',
                'Kanji',
                'Lesson Mock Test',
                'Reading',
                'Listening Test',
                'Full Mock Test',
              ],
            ),

            _buildJlptTile(
              title: 'N2',
              lessons: const [
                'Vocabulary',
                'Grammar',
                'Kanji',
                'Lesson Mock Test',
                'Reading',
                'Listening Test',
                'Full Mock Test',
              ],
            ),

            _buildJlptTile(
              title: 'N1',
              lessons: const [
                'Vocabulary',
                'Grammar',
                'Kanji',
                'Lesson Mock Test',
                'Reading',
                'Listening Test',
                'Full Mock Test',
              ],
            ),

            const Divider(),

            ExpansionTile(
              leading: const Icon(Icons.link),
              title: const Text('Quick Links'),
              children: [

                ListTile(
                  title: const Text('About Us'),
                  onTap: () {},
                ),

                ListTile(
                  title: const Text('Contact Us'),
                  onTap: () {},
                ),

                ListTile(
                  title: const Text('Terms & Conditions'),
                  onTap: () {},
                ),

                ListTile(
                  title: const Text('Privacy Policy'),
                  onTap: () {},
                ),

                ListTile(
                  title: const Text('Disclaimer'),
                  onTap: () {},
                ),

                ListTile(
                  title: const Text('Help'),
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJlptTile({
    required String title,
    required List<String> lessons,
  }) {
    return ExpansionTile(
      title: Text(title),
      children: lessons.map((lesson) {
        return ListTile(
          dense: true,
          contentPadding: const EdgeInsets.only(
            left: 32,
            right: 16,
          ),
          title: Text(lesson),
          onTap: () {},
        );
      }).toList(),
    );
  }
}