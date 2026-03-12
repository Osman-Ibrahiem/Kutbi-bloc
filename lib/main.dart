import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'di_provider.dart';
import 'features/books/data/models/book_hive_adapter.dart';
import 'features/books/data/models/book_model.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  final sharedPrefs = await SharedPreferences.getInstance();

  await Hive.initFlutter();
  Hive.registerAdapter(BookHiveAdapter());
  final bookmarksBox = await Hive.openBox<BookModel>('bookmarks_box');

  runApp(
    DiProvider(
      sharedPreferences: sharedPrefs,
      bookmarksBox: bookmarksBox,
      child: const App(),
    ),
  );
}
