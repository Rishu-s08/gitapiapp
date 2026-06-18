// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ProfileModel {
  final String? name;
  final String username;
  final String? avatarUrl;
  final String? bio;
  final int? publicRepos;
  final int followers;
  final int following;
  final String reposUrl;
  final String followersUrl;
  final String followingUrl;
  ProfileModel({
    this.name,
    required this.username,
    this.avatarUrl,
    this.bio,
    this.publicRepos,
    required this.followers,
    required this.following,
    required this.reposUrl,
    required this.followersUrl,
    required this.followingUrl,
  });


  ProfileModel copyWith({
    String? name,
    String? username,
    String? avatarUrl,
    String? bio,
    int? publicRepos,
    int? followers,
    int? following,
    String? reposUrl,
    String? followersUrl,
    String? followingUrl,
  }) {
    return ProfileModel(
      name: name ?? this.name,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      publicRepos: publicRepos ?? this.publicRepos,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      reposUrl: reposUrl ?? this.reposUrl,
      followersUrl: followersUrl ?? this.followersUrl,
      followingUrl: followingUrl ?? this.followingUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'username': username,
      'avatarUrl': avatarUrl,
      'bio': bio,
      'publicRepos': publicRepos,
      'followers': followers,
      'following': following,
      'reposUrl': reposUrl,
      'followersUrl': followersUrl,
      'followingUrl': followingUrl,
    };
  }

  factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel(
      name: map['name'] as String?,
      username: map['login'] as String,
      avatarUrl: map['avatar_url'] != null ? map['avatar_url'] as String : null,
      bio: map['bio'] != null ? map['bio'] as String : null,
      publicRepos: map['public_repos'] != null ? map['public_repos'] as int : null,
      followers: map['followers'] as int,
      following: map['following'] as int,
      reposUrl: map['repos_url'] as String,
      followersUrl: map['followers_url'] as String,
      followingUrl: map['following_url'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProfileModel.fromJson(String source) => ProfileModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ProfileModel(name: $name, username: $username, avatarUrl: $avatarUrl, bio: $bio, publicRepos: $publicRepos, followers: $followers, following: $following, reposUrl: $reposUrl, followersUrl: $followersUrl, followingUrl: $followingUrl)';
  }

  @override
  bool operator ==(covariant ProfileModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.name == name &&
      other.username == username &&
      other.avatarUrl == avatarUrl &&
      other.bio == bio &&
      other.publicRepos == publicRepos &&
      other.followers == followers &&
      other.following == following &&
      other.reposUrl == reposUrl &&
      other.followersUrl == followersUrl &&
      other.followingUrl == followingUrl;
  }

  @override
  int get hashCode {
    return name.hashCode ^
      username.hashCode ^
      avatarUrl.hashCode ^
      bio.hashCode ^
      publicRepos.hashCode ^
      followers.hashCode ^
      following.hashCode ^
      reposUrl.hashCode ^
      followersUrl.hashCode ^
      followingUrl.hashCode;
  }
}
