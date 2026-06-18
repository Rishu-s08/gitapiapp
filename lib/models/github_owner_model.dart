// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class GithubOwnerModel {
  final String username;
  final String avatarUrl;
  GithubOwnerModel({
    required this.username,
    required this.avatarUrl,
  });
  

  GithubOwnerModel copyWith({
    String? username,
    String? avatarUrl,
  }) {
    return GithubOwnerModel(
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
      'avatarUrl': avatarUrl,
    };
  }

  factory GithubOwnerModel.fromMap(Map<String, dynamic> map) {
    return GithubOwnerModel(
      username: map['login'] as String,
      avatarUrl: map['avatar_url'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory GithubOwnerModel.fromJson(String source) => GithubOwnerModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'GithubOwnerModel(username: $username, avatarUrl: $avatarUrl)';

  @override
  bool operator ==(covariant GithubOwnerModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.username == username &&
      other.avatarUrl == avatarUrl;
  }

  @override
  int get hashCode => username.hashCode ^ avatarUrl.hashCode;
}
