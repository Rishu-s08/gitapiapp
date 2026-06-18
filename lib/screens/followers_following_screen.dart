

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gitapiapp/controllers/following_follower_controller.dart';
import 'package:gitapiapp/controllers/profile_controller.dart';
import 'package:gitapiapp/screens/profile_screen.dart';

class FollowersFollowingScreen extends ConsumerStatefulWidget {
  final bool isFollowers;
  final String url;
  const FollowersFollowingScreen({super.key, required this.isFollowers, required this.url});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _FollowersFollowingScreenState();
}

class _FollowersFollowingScreenState extends ConsumerState<FollowersFollowingScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.isFollowers ? "Followers" : "Following"),),
      body: widget.isFollowers ? ref.watch(getAllFollowersProvider(widget.url)).when(data: 
      (data) {
        if(data == null || data.isEmpty){
          return const Center(child: Text("No followers found"),);
        }
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final follower = data[index];
            return GestureDetector(child: followTiles(follower.username, follower.avatarUrl), 
            onTap: () async {
              
              final profile = await ref.read(profileControllerProvider.notifier).getProfile(follower.username);

              if(profile != null){
                // Navigate to the profile screen of the selected follower
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => ProfileScreen(profile: profile),
                ));

              }
            },);
          },
        );
      }
      , error: (error, _) {
        return Center(child: Text("Error: $error"),);
      }, loading: loading) 

      : ref.watch(getAllFollowingProvider(widget.url)).when(data: 
      (data){
        if(data == null || data.isEmpty){
          return const Center(child: Text("No following found"),);
        }
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final following = data[index];
            return GestureDetector(
              child: followTiles(following.username, following.avatarUrl),
              onTap: () async {
                final profile = await ref.read(profileControllerProvider.notifier).getProfile(following.username);

                if(profile != null){
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) => ProfileScreen(profile: profile),
                  ));
                }
              },
            );
          },
        );
      }, error: (e, _) => Text("Error: $e"), loading: loading) 
    ); 
  }

  Widget loading() => const Center(child: CircularProgressIndicator(),);
  
  Widget followTiles(String username, String avatarUrl) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(avatarUrl),
      ),
      title: Text(username),
    );
  }
}

