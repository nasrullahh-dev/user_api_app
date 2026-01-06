import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:user_api_app/user_model.dart';

class UserListScreen extends StatefulWidget {
  @override
  State<UserListScreen> createState() => _UserListScreenState();
}


class _UserListScreenState extends State<UserListScreen> {
  bool isLoading = true;
  String errorMassage = "";
  List<User> users = [];

  @override
  void initState() {
    super.initState();

  }
  // API CALL
  Future<void> fetchUsers() async {
    try {
      final response = await http.get(
        Uri.parse("http://jasonplaceholder.typicode.com/users"),
      );
      if (response.statusCode==200){
        final List data = jsonDecode(response.body);
        users = data.map((e) => User.fromJson(e)).toList();
      }
      else {
        errorMassage = "Failed to load data";
      }
       }
      catch (e) {
      errorMassage = "Something went wrong";
      }
      setState(() {
        isLoading = false;
      });
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( title: Text("Users")
      ),
      body: isLoading ? Center (child: CircularProgressIndicator()):
          errorMassage.isNotEmpty ?
              Center(child: Text(errorMassage),) :
              ListView.builder(itemCount:users.length, itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  title: Text(user.name),
                  subtitle: Text(user.email),
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_) => UserListScreen(),)
                    );
                  },
                );
                },
              ),
    );
  }
}