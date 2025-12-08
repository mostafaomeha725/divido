import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';

import '/core/updateApp/update_app_dialog.dart';
import 'update_app_model.dart';

void checkIsUpdateAvailable() async {
  //   showLoading();

  //   final response = await MyDio.getData(endPoint: EndPoints.updateApp);

  //   hideLoading();

  //   response.fold((l) {}, (json) {
  //     final UpdateAppModelData data = UpdateAppModel.fromJson(json).data;

  // _checkOS(data);
  //   });
}

// ignore: unused_element
void _checkOS(UpdateAppModelData data) {
  if (Platform.isIOS) {
    _handleIPhoneUpdate(data);
  } else if (Platform.isAndroid) {
    _handleAndroidUpdate(data);
  }
}

Future<void> _handleAndroidUpdate(UpdateAppModelData data) async {
  final buildNumber = await _getBuildNumber();

  if (data.androidNumericCode <= buildNumber) {
    return;
  }

  final isRequiredUpdate = buildNumber < data.androidMinimumVersion;

  final isForceUpdate = data.isForcedAndroid || isRequiredUpdate;

  showUpdateAvailableDialog(
    message: data.message,
    isForceUpdate: isForceUpdate,
  );
}

Future<void> _handleIPhoneUpdate(UpdateAppModelData data) async {
  final buildNumber = await _getBuildNumber();

  if (data.iosNumericCode <= buildNumber) {
    return;
  }

  final isRequiredUpdate = buildNumber < data.iosMinimumVersion;

  final isForceUpdate = data.isForcedIos || isRequiredUpdate;

  showUpdateAvailableDialog(
    message: data.message,
    isForceUpdate: isForceUpdate,
  );
}

Future<int> _getBuildNumber() async {
  PackageInfo packageInfo = await PackageInfo.fromPlatform();
  return int.parse(packageInfo.buildNumber);
}
