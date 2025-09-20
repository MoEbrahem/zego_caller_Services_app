import 'package:flutter/material.dart';
import 'package:zego_app/call_Services.dart';
import 'package:zego_app/login.dart';
import 'package:zego_app/main.dart';

import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController id = TextEditingController();
  final TextEditingController username = TextEditingController();
  CallServices callServices = CallServices();
  @override
  void initState() {
    super.initState();
    callServices.onUserLogin(
      sharedPreferences.getString("id")!,
      sharedPreferences.getString("username")!,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
      ),
      body: Container(
        child: Column(
          children: [
            TextFormField(
              controller: username,
              decoration: const InputDecoration(
                hintText: "username",
              ),
            ),
            TextFormField(
              controller: id,
              decoration: const InputDecoration(
                hintText: "id",
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            MaterialButton(
              color: Colors.blue,
              textColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 15,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              onPressed: () {
                ZegoUIKitPrebuiltCallInvitationService().send(
                  resourceID: "Mohamed_Zego",
                  invitees: [ZegoCallUser(id.text, username.text)],
                  isVideoCall: false,
                );
              },
              child: const Text("call"),
            ),
            const SizedBox(
              height: 15,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                textStyle: const TextStyle(
                  color: Colors.white,
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              onPressed: () {
                CallServices callServices = CallServices();
                sharedPreferences.clear();
                callServices.onUserLogout();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => Login()),
                  (route) => false,
                );
              },
              child: const Text("Sign Out"),
            ),
          ],
        ),
      ),
    );
  }
}
