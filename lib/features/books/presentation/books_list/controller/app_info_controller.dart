import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppInfoController extends Cubit<PackageInfo?> {
  AppInfoController() : super(null) {
    Future.microtask(() => _loadVersion());
  }

  Future<void> _loadVersion() async {
    final info = await PackageInfo.fromPlatform();

    emit(info);
  }
}
