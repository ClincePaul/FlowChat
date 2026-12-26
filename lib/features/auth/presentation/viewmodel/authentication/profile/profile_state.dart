import 'dart:io';
import 'package:country_picker/country_picker.dart';

class ProfileState {
  final File? profileImage;
  final String name;
  final String lastName;
  final String phone;
  final String countryCode;

  final List<Country> countries;
  final String? imageErrorKey;
  final int errorTrigger;
  final bool isImageProcessing;

  final String? nameError;
  final String? lastNameError;

  const ProfileState({
    this.profileImage,
    this.name = '',
    this.lastName = '',
    this.phone = '',
    this.countryCode = '+91',
    this.countries = const [],
    this.imageErrorKey,
    this.errorTrigger = 0,
    this.isImageProcessing = false,
    this.nameError,
    this.lastNameError,
  });

 ProfileState copyWith({
  File? profileImage,
  bool removeImage = false,
  String? name,
  String? lastName,
  String? phone,
  String? countryCode,
  List<Country>? countries,
  String? imageErrorKey,
  int? errorTrigger,
  bool? isImageProcessing,
  String? nameError,
  String? lastNameError,
  bool clearNameError = false,
  bool clearLastNameError = false,
}) {
  return ProfileState(
    profileImage: removeImage
        ? null
        : profileImage ?? this.profileImage,
    name: name ?? this.name,
    lastName: lastName ?? this.lastName,
    phone: phone ?? this.phone,
    countryCode: countryCode ?? this.countryCode,
    countries: countries ?? this.countries,
    imageErrorKey: imageErrorKey ?? this.imageErrorKey,
    errorTrigger: errorTrigger ?? this.errorTrigger,
    isImageProcessing: isImageProcessing ?? this.isImageProcessing,
    nameError: clearNameError ? null : nameError ?? this.nameError,
    lastNameError: clearLastNameError
        ? null
        : lastNameError ?? this.lastNameError,
  );
}
}