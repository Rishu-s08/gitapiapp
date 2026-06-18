

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gitapiapp/app_snackbar.dart';
import 'package:gitapiapp/controllers/profile_controller.dart';
import 'package:gitapiapp/controllers/repos_controller.dart';
import 'package:gitapiapp/models/profile_model.dart';
import 'package:gitapiapp/models/repos_model.dart';
import 'package:gitapiapp/screens/followers_following_screen.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  final ProfileModel profile;
  const ProfileScreen({super.key, required this.profile});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  
  List<ReposModel>? repos = [];

  @override
  void initState() {
    super.initState();
  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("ProfileScreen"),),
      body: Padding(padding: const EdgeInsets.all(0.0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(0.0),
            child: Container(
              color: Colors.grey[200],
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          child: Image.network(widget.profile.avatarUrl ?? ""),
                        ),
                        SizedBox(width: 10,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(widget.profile.username , style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                            Text(widget.profile.name ?? "", style: TextStyle(fontSize: 16),),
                          ],
                        ),
                        Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Followers: ${widget.profile.followers}"),
                            Text("Following: ${widget.profile.following}"),
                          ],
                        )
                      ],
                    
                    ),
                    Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                ElevatedButton(onPressed: () => Navigator.of(context).push( MaterialPageRoute(builder: (context) => FollowersFollowingScreen(isFollowers: true, url: widget.profile.followersUrl))), child: Text("See Followers")),
                SizedBox(width: 10,),
                ElevatedButton(onPressed: () => Navigator.of(context).push( MaterialPageRoute(builder: (context) => FollowersFollowingScreen(isFollowers: false, url: widget.profile.followingUrl))), child: Text("See Following")),
                            ],
                          ),
                      SizedBox(height: 20,),
                          Text("Bio : ${widget.profile.bio ?? "No bio available"}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                      SizedBox(height: 20,),
                          Text("Public Repositories : ${widget.profile.publicRepos}"),  
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20,),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.refresh(getAllReposProvider(widget.profile.reposUrl).future),
              child: ref.watch(getAllReposProvider(widget.profile.reposUrl)).when(
                data: (data){
                  return ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(height: 10,),
                    itemBuilder: (context, index){
                    return ListTile(
                      title: Text("Repo - ${data?[index].name ?? ""}"),
                      subtitle: Text("Description - ${data?[index].description ?? "No description available"}"),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.grey, width: 1)
                      ),
                      style: ListTileStyle.list ,
              
              
                    );
                  }, itemCount: data?.length ?? 0,);
                }
              
              
              , error: (err, _) =>  Text("Error fetching repositories"), loading: () => Center(child: CircularProgressIndicator())          
              
                    ),
            ))],)
      ),
    );
  }
}

