import 'dart:io';
import 'package:country_picker/country_picker.dart';
import 'package:flowchat/core/constants/media/media_limits.dart';
import 'package:flowchat/core/models/media/media_result.dart';
import 'package:flowchat/core/services/media/media_compression_service.dart';
import 'package:flowchat/core/services/media/media_validation_service.dart';
import 'package:flowchat/core/state/media/media_compression_provider.dart';
import 'package:flowchat/core/state/media/media_validation_provider.dart';
import 'package:flowchat/core/utils/search_utils.dart';
import 'package:flowchat/core/utils/validators.dart';
import 'package:flowchat/features/auth/presentation/viewmodel/authentication/profile/profile_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileViewModel extends Notifier<ProfileState> {
  late final MediaValidationService validationService;
  late final MediaCompressionService compressionService;

  late List<Country> allCountries;

  @override
  ProfileState build() {
    validationService = ref.read(mediaValidationServiceProvider);
    compressionService = ref.read(mediaCompressionServiceProvider);
    return const ProfileState();
  }

  /// 🌍 Set country list
  void setCountries(List<Country> list) {
    allCountries = list;
    state = state.copyWith(countries: list);
  }

  /// 🔍 Search country
  void searchCountry(String value) {
    final result = SearchUtils.search(
      items: allCountries,
      query: value,
      name: (c) => c.name,
      code: (c) => c.phoneCode,
    );

    state = state.copyWith(countries: result);
  }

void updateName(String value) {
  final error = Validators.validateName(value);

  state = state.copyWith(
    name: value,
    nameError: error,
    clearNameError: error == null,
  );
}

void updateLastName(String value) {
  final error = Validators.validateName(value);

  state = state.copyWith(
    lastName: value,
    lastNameError: error,
    clearLastNameError: error == null,
  );
}

  /// 🌐 Update Country Code
  void updateCountryCode(String value) {
    state = state.copyWith(countryCode: value);
  }

  /// 📱 Update Phone
  void updatePhone(String value) {
    state = state.copyWith(phone: value);
  }

  void clear() {
    state = const ProfileState();
  }

  Future<MediaResult> handlePickedFile(File file) async {
    state = state.copyWith(isImageProcessing: true);
    try {
      final result = validationService.validate(
        file: file,
        softLimit: MediaLimits.profileSoftLimit,
        hardLimit: MediaLimits.profileHardLimit,
      );

      if (!result.isValid) {
        return const MediaResult(
          status: MediaStatus.tooLarge,
          errorKey: "image_too_large",
        );
      }

      File finalFile = file;

      if (result.needsCompression) {
        finalFile = await compressionService.compress(file);
      }
      return MediaResult(status: MediaStatus.success, file: finalFile);
    } catch (e) {
      return const MediaResult(
        status: MediaStatus.error,
        errorKey: "image_pick_failed",
      );
    } finally {
      state = state.copyWith(isImageProcessing: false);
    }
  }

  void setProfileImage(File? file) {
    if (file == null) {
      state = state.copyWith(removeImage: true); // ✅ remove properly
    } else {
      state = state.copyWith(profileImage: file); // ✅ set properly
    }
  }

  void clearImageError() {
    state = state.copyWith(imageErrorKey: null);
  }

bool validate() {
  final nameError = Validators.validateName(state.name);
  final lastNameError = Validators.validateName(state.lastName);

  state = state.copyWith(
    nameError: nameError,
    lastNameError: lastNameError,
    clearNameError: nameError == null,
    clearLastNameError: lastNameError == null,
  );

  return nameError == null && lastNameError == null;
}
}
