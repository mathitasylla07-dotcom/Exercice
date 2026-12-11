import 'package:firstapp/Pages/loginpages.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  void initState(){
    super.initState();
    Future.delayed(Duration(seconds: 10),(){
      if(!mounted) return;
       Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) => const Loginpages(),
    ),
  );

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: LoadingAnimationWidget.fourRotatingDots(
          color: const Color(0xFFEA3799),
          
          size: 200,
        ),
      ),
    );
  }
}