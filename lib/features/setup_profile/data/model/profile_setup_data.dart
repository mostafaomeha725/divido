import 'dart:io';

class ProfileSetupData {
  String? dateOfBirth;
  String? jobStatus;
  File? personImage;
  File? idFront;
  File? idBack;
  File? passport;

  ProfileSetupData({
    this.dateOfBirth,
    this.jobStatus,
    this.personImage,
    this.idFront,
    this.idBack,
    this.passport,
  });

  bool get isComplete {
    return dateOfBirth != null &&
        jobStatus != null &&
        personImage != null &&
        idFront != null &&
        idBack != null;
  }

  void updateDateOfBirth(String date) {
    dateOfBirth = date;
  }

  void updateJobStatus(String status) {
    jobStatus = status;
  }

  void updatePersonImage(File image) {
    personImage = image;
  }

  void updateIdFront(File image) {
    idFront = image;
  }

  void updateIdBack(File image) {
    idBack = image;
  }

  void updatePassport(File image) {
    passport = image;
  }
}
