
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gitapiapp/app_snackbar.dart';
import 'package:gitapiapp/models/profile_model.dart';
import 'package:gitapiapp/models/repos_model.dart';
import 'package:gitapiapp/repositories/profile_repo.dart';

final profileControllerProvider = AsyncNotifierProvider<ProfileController, ProfileModel?>(() => ProfileController());

// final getProfileProvider = FutureProvider.autoDispose.family<ProfileModel?, String>((ref, username) async {
//   final profileController = ref.read(profileControllerProvider.notifier);
//   return profileController.getProfile(username);
// });

class ProfileController extends AsyncNotifier<ProfileModel?> {

  Future<ProfileModel?> getProfile(String username) async {

    final profileRepo = ref.read(profileRepoProvider);
    final result = await profileRepo.getProfile(username);


    return result.fold(
      (failure) {
        AppSnackbar.show('Error fetching profile: ${failure.message}');
        return null;
      },
      (profile) => profile,
    );
  }

 
  @override
  FutureOr<ProfileModel?> build() {
   return null;
  }
}
