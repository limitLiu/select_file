import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'select_file_platform_interface.dart';

class MethodChannelSelectFile extends SelectFilePlatform {
  @visibleForTesting
  final methodChannel = const MethodChannel('select_file');

  @override
  Future<String?> select() async {
    final pathStr = await methodChannel.invokeMethod<String>('select');
    return pathStr;
  }
}
