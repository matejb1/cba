import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite/sqflite.dart';

class InitService {
  static final InitService instance = InitService._constructor();
  InitService._constructor();

  Future<void> init() async {
    if (Platform.isWindows || Platform.isLinux || Platform.isAndroid) {
      sqfliteFfiInit();
    }
    databaseFactory = databaseFactoryFfi;
  }
}
