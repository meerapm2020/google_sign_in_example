import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final user = FirebaseAuth.instance.currentUser;
  String? idToken;

  @override
  void initState() {
    super.initState();
    _loadIdToken();
  }

  Future<void> _loadIdToken() async {
    if (user != null) {
      final token = await user!.getIdToken();
      setState(() {
        idToken = token;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
        actions: [
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: user == null
            ? const Text("No user signed in")
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(user!.photoURL ?? ""),
                  ),
                  const SizedBox(height: 20),
                  Text("Name: ${user!.displayName ?? 'N/A'}"),
                  Text("Email: ${user!.email ?? 'N/A'}"),
                ],
              ),
      ),
    );
  }
}
