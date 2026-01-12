import 'package:flutter/material.dart';
import '../../database/user_db.dart';

class RegisterScreen extends StatelessWidget {
  final user = TextEditingController();
  final pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Akun")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(controller: user, decoration: const InputDecoration(labelText: "Username")),
            const SizedBox(height: 16),
            TextField(controller: pass, decoration: const InputDecoration(labelText: "Password")),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                await UserDB.register(user.text, pass.text);
                Navigator.pop(context);
              },
              child: const Text("Daftar"),
            )
          ],
        ),
      ),
    );
  }
}
