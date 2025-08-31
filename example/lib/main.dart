import 'dart:io';

import 'package:flutter/material.dart';

import 'package:select_file/select_file.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _text = ValueNotifier('Unknown');
  set text(String newValue) {
    if (newValue == text) {
      return;
    }
    _text.value = newValue;
  }

  String get text => _text.value;

  final _selectFilePlugin = SelectFile();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        floatingActionButton: ElevatedButton(
          onPressed: () async {
            final t = await _selectFilePlugin.select();
            if (t != null) {
              final file = File.fromUri(Uri.parse(t));
              text = file.path;
            }
          },
          child: const Icon(Icons.mouse),
        ),
        appBar: AppBar(
          title: const Text('Plugin example app'),
        ),
        body: Center(
          child: ValueListenableBuilder(
            valueListenable: _text,
            builder: (context, t, _) {
              return Text('Selected: $t\n');
            },
          ),
        ),
      ),
    );
  }
}
