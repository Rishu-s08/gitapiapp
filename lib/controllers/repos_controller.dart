


import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gitapiapp/app_snackbar.dart';
import 'package:gitapiapp/models/repos_model.dart';
import 'package:gitapiapp/repositories/profile_repo.dart';


final reposControllerProvider = AsyncNotifierProvider.autoDispose<ReposController, List<ReposModel>?>(() => ReposController());

final getAllReposProvider = FutureProvider.autoDispose.family<List<ReposModel>?, String>((ref, url) async {
  final reposController = ref.read(reposControllerProvider.notifier);
  return reposController.getRepos(url);
});

class ReposController extends AsyncNotifier<List<ReposModel>?> {
  List<ReposModel> repos = [];
  int currentPage = 1;
  bool hasMore = true;
  bool isLoadingMore = false;
  @override
  FutureOr<List<ReposModel>?> build() {
    return null;
  }

   Future<List<ReposModel>?> getRepos(String url) async {
    final profileRepo = ref.read(profileRepoProvider);
    final result = await profileRepo.getRepos(url);

    return result.fold(
      (failure) {
        AppSnackbar.show('Error fetching repositories: ${failure.message}');
        return null;
      },
      (repos) => repos,
    );
  }

}

