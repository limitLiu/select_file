import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'select_file_method_channel.dart';

abstract class SelectFilePlatform extends PlatformInterface {
  SelectFilePlatform() : super(token: _token);

  static final Object _token = Object();

  static SelectFilePlatform _instance = MethodChannelSelectFile();

  static SelectFilePlatform get instance => _instance;

  static set instance(SelectFilePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> select() {
    throw UnimplementedError('select() has not been implemented.');
  }
}
