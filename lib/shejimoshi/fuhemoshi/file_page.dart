import 'package:flutter/material.dart';

import 'base_model.dart';

class FilePage extends StatefulWidget {
  const FilePage({Key? key}) : super(key: key);

  @override
  _FilePageState createState() => _FilePageState();
}

class _FilePageState extends State<FilePage> {
  List<Directory> directoryList = [];

  @override
  void initState() {
    super.initState();
    final dir = Directory(title: 'Directory3', isExpanded: true);
    final dir1 = Directory(title: 'Directory4', isExpanded: true);
    final dir2 = Directory(title: 'Directory5', isExpanded: true);
    dir2.addAll(
        [
          TextFile(name: 'TextFile', size: 100),
          TextFile(name: 'TextFile', size: 200),
          AudioFile(name: 'AudioFile', size: 11940),
          VideoFile(name: 'VideoFile', size: 11940),
          ImageFile(name: 'ImageFile', size: 321312312)
        ]
    );
    dir1.addAll(
        [
          TextFile(name: 'TextFile', size: 100),
          TextFile(name: 'TextFile', size: 200),
          AudioFile(name: 'AudioFile', size: 11940),
          VideoFile(name: 'VideoFile', size: 11940),
          ImageFile(name: 'ImageFile', size: 321312312),
          dir2
        ]
    );
    dir.addAll([
      TextFile(name: 'TextFile', size: 100),
      TextFile(name: 'TextFile', size: 200),
      AudioFile(name: 'AudioFile', size: 11940),
      VideoFile(name: 'VideoFile', size: 11940),
      ImageFile(name: 'ImageFile', size: 321312312),
      dir1
    ]);

    files.add(dir);

    directoryList.add(Directory(title: 'Directory', isExpanded: true));
    directoryList.add(Directory(title: 'Directory2', isExpanded: false));
    directoryList[0].addAll(files);
    directoryList[1].addAll(files2);
  }
  final List<IFile> files = [
    TextFile(name: 'TextFile', size: 100),
    TextFile(name: 'TextFile', size: 200),
    AudioFile(name: 'AudioFile', size: 11940),
    VideoFile(name: 'VideoFile', size: 11940),
    ImageFile(name: 'ImageFile', size: 321312312)
  ];
  final List<IFile> files2 = [
    TextFile(name: 'TextFile2', size: 10320),
    TextFile(name: 'TextFile2', size: 321200),
    AudioFile(name: 'AudioFile2', size: 11940),
    VideoFile(name: 'VideoFile2', size: 11940),
    ImageFile(name: 'ImageFile2', size: 322312),
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: directoryList.length,
        itemBuilder: (context, index){
          final file = directoryList[index];
          return file.render(context);
        }
    );
  }
}
