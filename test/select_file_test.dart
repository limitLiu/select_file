import 'package:flutter_test/flutter_test.dart';
import 'package:select_file/select_file.dart';
import 'package:select_file/select_file_platform_interface.dart';
import 'package:select_file/select_file_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSelectFilePlatform
    with MockPlatformInterfaceMixin
    implements SelectFilePlatform {
  @override
  Future<String?> select() => Future.value('42');
}

void main() {
  final SelectFilePlatform initialPlatform = SelectFilePlatform.instance;

  test('$MethodChannelSelectFile is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSelectFile>());
  });

  test('getPlatformVersion', () async {
    SelectFile selectFilePlugin = SelectFile();
    MockSelectFilePlatform fakePlatform = MockSelectFilePlatform();
    SelectFilePlatform.instance = fakePlatform;

    expect(await selectFilePlugin.select(), '42');
  });
}
