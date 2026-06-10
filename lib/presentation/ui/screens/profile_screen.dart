import 'package:flutter/material.dart';
import 'package:japanise_language/presentation/state_holders/logout.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40,horizontal: 16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 48,
              backgroundImage:AssetImage('assets/images/logo.png'),
            ),
            const SizedBox(height: 16),
            Text('Name'),
            Divider(),
            ListTile(
              onTap: (){},
              leading: Icon(Icons.person),
              title: Text('Profile'),
              trailing: Icon(Icons.navigate_next),
            ),
            ListTile(
              onTap: (){},
              leading: Icon(Icons.person),
              title: Text('Profile'),
              trailing: Icon(Icons.navigate_next),
            ),
            ListTile(
              onTap: (){},
              leading: Icon(Icons.person),
              title: Text('Profile'),
              trailing: Icon(Icons.navigate_next),
            ),
            ListTile(
              onTap: (){
                Logout.onTapSignOut();
              },
              leading: Icon(Icons.logout),
              title: Text('Logout'),
            ),

          ],
        ),
      ),
    );
  }
}
