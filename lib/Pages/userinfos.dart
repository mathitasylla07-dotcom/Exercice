import 'package:flutter/material.dart';

class Userinfos extends StatefulWidget {
  const Userinfos({super.key});

  @override
  State<Userinfos> createState() => _UserinfosState();
}

class _UserinfosState extends State<Userinfos> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text("Mathita Sylla"),
      ),
    );
  }
}