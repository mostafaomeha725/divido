import 'dart:io';

import 'package:dio/dio.dart';

class SetupProfileRequest {
  final String dateOfBirth;
  final String jobStatus;
  final File? personImage;
  final File? idFront;
  final File? idBack;
  final File? passport;

  SetupProfileRequest({
    required this.dateOfBirth,
    required this.jobStatus,
    this.personImage,
    this.idFront,
    this.idBack,
    this.passport,
  });

  Map<String, dynamic> toFormData() {
    final Map<String, dynamic> formData = {
      'date_of_birth': dateOfBirth,
      'job_status': jobStatus,
    };

    if (personImage != null) {
      formData['person'] = MultipartFile.fromFileSync(
        personImage!.path,
      );
    }
    if (idFront != null) {
      formData['id_front'] = MultipartFile.fromFileSync(
        idFront!.path,
      );
    }
    if (idBack != null) {
      formData['id_back'] = MultipartFile.fromFileSync(idBack!.path);
    }
    if (passport != null) {
      formData['passport'] = MultipartFile.fromFileSync(
        passport!.path,
      );
    }

    return formData;
  }
}
