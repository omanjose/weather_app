import 'package:flutter/material.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        Text('Loading...',style: TextStyle(
          fontSize: 16,fontWeight: FontWeight.w600,
        ),),
        SizedBox(height: 20),
        CircularProgressIndicator(),
      ],
    );
  }
}
