import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gitapiapp/app_snackbar.dart';
import 'package:gitapiapp/models/github_owner_model.dart';
import 'package:gitapiapp/repositories/profile_repo.dart';


final getAllFollowersProvider = FutureProvider.autoDispose.family< List<GithubOwnerModel>?, String>((ref, url) async {
  final controller = ref.read(followingFollowerControllerProvider);
  return await controller.getFollowers(url);
});


final followingFollowerControllerProvider = Provider((ref) {
  return FollowingFollowerController(ref);
});

final getAllFollowingProvider = FutureProvider.autoDispose.family< List<GithubOwnerModel>?, String>((ref, url) async {
  final controller = ref.read(followingFollowerControllerProvider);
  return await controller.getFollowing(url);
});


class FollowingFollowerController {
  final Ref ref;
  FollowingFollowerController(this.ref);

  Future<List<GithubOwnerModel>?> getFollowers(String url) async {

    final followers = await ref.read(profileRepoProvider).getFollowers(url);
    return followers.fold((f) {
      AppSnackbar.show(f.message);
      return null;
    }, (right)=>
       right
    );

  }


  Future<List<GithubOwnerModel>?> getFollowing(String url) async {

    final urlFix = url.replaceAll("{/other_user}", "");
    print(urlFix);

    final following = await ref.read(profileRepoProvider).getFollowing(urlFix);
    return following.fold((f) {
      AppSnackbar.show(f.message);
      return null;
    }, (right)=>
       right
    );

  }

}

