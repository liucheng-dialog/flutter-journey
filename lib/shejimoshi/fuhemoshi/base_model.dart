
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../main.dart';

/// 复合模式 也叫组合模式 特别适用于处理树形结构的数据


abstract class IFile{

  int getSize();

  Widget render(BuildContext context);
}

class File extends StatelessWidget implements IFile{
  const File({super.key, required this.name, required this.icon,required this.size});
  final String name;
  final IconData icon;
  final int size;

  @override
  int getSize() => size;

  @override
  Widget render(BuildContext context) {
   return Padding(
     padding: EdgeInsets.only(left: KPadding ),
     child: ListTile(
       title: Text(name,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),
       leading: Icon(icon),
       trailing: Text('${FileSizeConverter.bytesToString(size)}'),
     ),
   );
  }


  @override
  Widget build(BuildContext context) => render(context);
}


class TextFile extends File{
  TextFile({required super.name, required super.size}) : super(icon: Icons.text_fields);
}

class AudioFile extends File{
  AudioFile({required super.name, required super.size}) : super(icon: Icons.audiotrack);
}

class VideoFile extends File{
  VideoFile({required super.name, required super.size}) : super(icon: Icons.videocam);
}


class ImageFile extends File{
  ImageFile({required super.name, required super.size}) : super(icon: Icons.image);
}

class Directory extends StatelessWidget implements IFile{
  Directory({super.key, required this.title,required this.isExpanded});
  final String title;
  final List<IFile> files = [];
  bool isExpanded;

  int?  size;

  void add(IFile file) => files.add(file);
  void addAll(List<IFile> files) => this.files.addAll(files);


  @override
  int getSize() {
     return files.fold(0, (previousValue, element) => previousValue + element.getSize());
  }

  @override
  Widget render(BuildContext context) {
    return Theme(
      data: ThemeData(
        colorScheme: ColorScheme.fromSwatch().copyWith(primary: Colors.black),
      ),
      child: Padding(
        padding: EdgeInsets.only(left: KPadding ),
        child: ExpansionTile(
          leading: const Icon(Icons.folder),
          title: Text('$title (${FileSizeConverter.bytesToString(getSize())})'),
          initiallyExpanded: isExpanded,
          children: files.map((IFile file) => file.render(context)).toList(),
        ),
      )
    );

  }


  @override
  Widget build(BuildContext context) {
    return render(context);
  }
}




class FileSizeConverter {
  const FileSizeConverter._();

  static String bytesToString(int bytes) {
    final sizes = ['B', 'KB', 'MB', 'GB', 'TB'];
    var len = bytes.toDouble();
    var order = 0;

    while (len >= 1024 && order++ < sizes.length - 1) {
      len /= 1024;
    }

    return '${len.toStringAsFixed(2)} ${sizes[order]}';
  }
}