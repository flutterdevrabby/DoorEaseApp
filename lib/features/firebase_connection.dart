/* 
import 'package:flutter/material.dart';

class FirebaseCheckScreen extends StatelessWidget {
  const FirebaseCheckScreen({super.key});

  /// এখানে Firebase.app() দিয়ে চেক করছি
  Future<String> checkFirebaseConnection() async {
    try {
      final app = Firebase.app(); // যদি Firebase initialize থাকে> তাহলে কাজ করবে
      return "✅ Firebase Connected: ${app.name}";
    } catch (e) {
      return "❌ Firebase Not Connected: $e";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Firebase App Connection Check")),
      body: Center(
        child: FutureBuilder(
          future: checkFirebaseConnection(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text("Error: ${snapshot.error}");
            } else {
              return Text(snapshot.data.toString(),
                  style: const TextStyle(fontSize: 18));
            }
          },
        ),
      ),
    );
  }
}
 */