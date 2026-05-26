import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:username_app/Provider/user_provider.dart';

class SettingPage extends StatelessWidget {
  SettingPage({super.key});
  final TextEditingController userNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                const Text(
                  'Username: ',
                  style: TextStyle(
                    fontSize: 20,
                  ),
                ),
                Text(
                  context.watch<UserProvider>().userName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                )
              ],
            ),
            const SizedBox(height: 10.0),
            TextField(
              controller: userNameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10.0),
            ElevatedButton(
              onPressed: () {
                final newName = userNameController.text.trim();
                if (newName.isNotEmpty) {
                  context.read<UserProvider>().changeUserName(newUserName: newName);
                }
                FocusManager.instance.primaryFocus?.unfocus();
                userNameController.clear();
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}