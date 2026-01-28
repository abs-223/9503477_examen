import 'package:flutter/material.dart';
import 'package:_9503477_examen_flutter/login.dart';
import 'package:lottie/lottie.dart';






class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  void initState() {
    super.initState();
  // faire un cherry preference pour les tel !!!!! important faire des recherches dessus
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(
            builder: (context) => Login(),
    ),
  );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Lottie.network('https://lottie.host/e10283e7-0d85-4bc3-bbb3-334d5fcbaf24/5sVTQlrv0j.json'),),
    );
  }
}