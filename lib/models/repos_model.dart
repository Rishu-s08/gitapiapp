// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:gitapiapp/models/github_owner_model.dart';
import 'package:gitapiapp/models/profile_model.dart';

class ReposModel {
  final String name;
  final String? description;
  final String? language;
  final int stargazersCount;
  final int forksCount;
  final GithubOwnerModel owner;
  final DateTime createdAt;
  final DateTime updatedAt;
  ReposModel({
    required this.name,
    required this.description,
    required this.language,
    required this.stargazersCount,
    required this.forksCount,
    required this.owner,
    required this.createdAt,
    required this.updatedAt,
  });

  ReposModel copyWith({
    String? name,
    String? description,
    String? language,
    int? stargazersCount,
    int? forksCount,
    GithubOwnerModel? owner,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ReposModel(
      name: name ?? this.name,
      description: description ?? this.description,
      language: language ?? this.language,
      stargazersCount: stargazersCount ?? this.stargazersCount,
      forksCount: forksCount ?? this.forksCount,
      owner: owner ?? this.owner,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'description': description,
      'language': language,
      'stargazersCount': stargazersCount,
      'forksCount': forksCount,
      'owner': owner.toMap(),
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory ReposModel.fromMap(Map<String, dynamic> map) {
    return ReposModel(
      name: map['name'] as String,
      description: map['description'] as String?,
      language: map['language'] as String? ,
      stargazersCount: map['stargazers_count'] as int,
      forksCount: map['forks_count'] as int,
      owner: GithubOwnerModel.fromMap(map['owner'] as Map<String,dynamic>),
      createdAt: DateTime.parse(map['created_at']),
      updatedAt: DateTime.parse(map['updated_at']),
    );
  }

  String toJson() => json.encode(toMap());

  factory ReposModel.fromJson(String source) => ReposModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ReposModel(name: $name, description: $description, language: $language, stargazersCount: $stargazersCount, forksCount: $forksCount, owner: $owner, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant ReposModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.name == name &&
      other.description == description &&
      other.language == language &&
      other.stargazersCount == stargazersCount &&
      other.forksCount == forksCount &&
      other.owner == owner &&
      other.createdAt == createdAt &&
      other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return name.hashCode ^
      description.hashCode ^
      language.hashCode ^
      stargazersCount.hashCode ^
      forksCount.hashCode ^
      owner.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;
  }
}
