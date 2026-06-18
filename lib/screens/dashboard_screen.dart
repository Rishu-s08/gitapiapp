import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gitapiapp/app_snackbar.dart';
import 'package:gitapiapp/controllers/profile_controller.dart';
import 'package:gitapiapp/screens/profile_screen.dart';
import 'package:gitapiapp/screens/searches_screen.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {

  late TextEditingController _controller;

  @override
  void initState() {
    _controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("DashboardScreen"),),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onTapOutside: (event) {
                        
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8)
                        ),
                        
                        label: Text("search here"),
                        suffix: GestureDetector(
                          onTap: () => _controller.clear(),
                          child: Icon(Icons.clear))
                      ),
                      
                    ),
                  ),
                  SizedBox(width: 10,),
                  ElevatedButton.icon(icon: Icon(Icons.search), onPressed: ()async  {
                    final profile = await ref.read(profileControllerProvider.notifier).getProfile(_controller.text);

                    if(profile != null){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(profile: profile)));
                    }
                  }, label: SizedBox(),),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}