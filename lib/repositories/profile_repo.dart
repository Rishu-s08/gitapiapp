import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:gitapiapp/failure.dart';
import 'package:gitapiapp/models/github_owner_model.dart';
import 'package:gitapiapp/models/profile_model.dart';
import 'package:gitapiapp/models/repos_model.dart';
import 'package:gitapiapp/typedefs.dart';

final profileRepoProvider = Provider<ProfileRepo>((ref) {
  return ProfileRepo();
});

class ProfileRepo {
  final String baseUrl = 'https://api.github.com/users/';
  
  final dio = Dio();


  FutureEither<ProfileModel> getProfile(String username) async {

    final url = baseUrl + username;


    try {
      final res = await dio.get(url);

      if (res.statusCode == 200) {
        final profile = ProfileModel.fromMap(res.data);
        debugPrint("Profile fetched successfully: ${profile.toMap()}");
        return Right(profile);
      } else {
        return Left(Failure('Failed to fetch profile'));
      }

    } catch (e) {
      return Left(Failure('An error occurred while fetching the profile details: $e'));
    }
  }

  FutureEither<List<ReposModel>> getRepos(String url) async{

    try {
      final res = await dio.get(url);

      if(res.statusCode == 200){

        final List<ReposModel> repos = (res.data as List).map((repo) => ReposModel.fromMap(repo)).toList();

        return Right(repos);
      }else{
        return Left(Failure('Failed to fetch repositories'));
      }
    } catch (e) {
      return Left(Failure('An error occurred while fetching the repositories: $e'));
    }

  }


  FutureEither<List<GithubOwnerModel>> getFollowers(String url) async{

    try {
      final res = await dio.get(url);

      if(res.statusCode == 200){

        final List<GithubOwnerModel> followers = (res.data as List).map((follower) => GithubOwnerModel.fromMap(follower)).toList();

        return Right(followers);
      }else{
        return Left(Failure('Failed to fetch followers'));
      }
    } catch (e) {
      return Left(Failure('An error occurred while fetching the followers: $e'));
    }

  }

    FutureEither<List<GithubOwnerModel>> getFollowing(String url) async{

    try {
      final res = await dio.get(url);

      if(res.statusCode == 200){

        final List<GithubOwnerModel> following = (res.data as List).map((follow) => GithubOwnerModel.fromMap(follow)).toList();

        return Right(following);
      }else{
        return Left(Failure('Failed to fetch following'));
      }
    } catch (e) {
      return Left(Failure('An error occurred while fetching the following: $e'));
    }

  }

}