import 'dart:io';

import 'package:divido/features/setup_profile/data/model/profile_setup_data.dart';

class ProfileSetupDataManager {
  static final ProfileSetupDataManager _instance =
      ProfileSetupDataManager._internal();
  factory ProfileSetupDataManager() => _instance;
  ProfileSetupDataManager._internal();

  final ProfileSetupData _data = ProfileSetupData();

  ProfileSetupData get data => _data;

  void updateDateOfBirth(String date) {
    _data.updateDateOfBirth(date);
  }

  void updateJobStatus(String status) {
    _data.updateJobStatus(status);
  }

  void updatePersonImage(File image) {
    _data.updatePersonImage(image);
  }

  void updateIdFront(File image) {
    _data.updateIdFront(image);
  }

  void updateIdBack(File image) {
    _data.updateIdBack(image);
  }

  void updatePassport(File image) {
    _data.updatePassport(image);
  }

  void clearData() {
    _data.dateOfBirth = null;
    _data.jobStatus = null;
    _data.personImage = null;
    _data.idFront = null;
    _data.idBack = null;
    _data.passport = null;
  }
}
