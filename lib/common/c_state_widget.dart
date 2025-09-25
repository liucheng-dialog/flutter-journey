

import 'package:flutter/cupertino.dart';

class CText extends StatelessWidget {
  const CText({super.key, this.text});


  final String? text;


  @override
  Widget build(BuildContext context) {
    return Text(text ?? '');
  }
}
