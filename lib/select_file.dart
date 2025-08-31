import 'select_file_platform_interface.dart';

class SelectFile {
  Future<String?> select() {
    return SelectFilePlatform.instance.select();
  }
}
