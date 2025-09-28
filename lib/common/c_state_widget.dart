

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../generated/assets.dart';



/// -----Text--------
/// Text 等组件出现双层黄色下划线的问题
/// 页面不是 Material 风格的组件，所以样式是默认的
class CText extends StatelessWidget {
  const CText({
    super.key,
    required this.text,
    this.style = const TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.normal,
      // color: Colors.black,
    ),
  });


  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      style: style,

    );
  }
}


/// -----头像--------
class CAvatar extends StatelessWidget {
  const CAvatar({super.key});


  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundImage: AssetImage(Assets.imagesDefault),
    );
  }
}

/// ----图片--------
class CImage extends StatelessWidget {
  CImage({super.key, required this.path});

  String path;
  BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    if(!validatePath(path))
    {
      return Image.asset( path, fit: fit ?? BoxFit.cover,);
    }

    return Image.network(path, fit: fit ?? BoxFit.cover,);
  }

  bool validatePath(String path) {
    return path.startsWith('http',1);
  }
}

