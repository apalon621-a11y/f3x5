import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lessons3month/view/detail/detail_page.dart';
import 'package:lessons3month/route/auto_router.dart';

@RoutePage()
class ProfilePage extends StatefulWidget {
  const new({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("init state");
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    print("did change dependensies");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    print("dispose");
  }

  String title = "Это планшет";
  int count = 0;

  @override
  Widget build(BuildContext context) {
    print("build");
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$title", style: TextStyle(fontSize: width >= 600 ? 40 : 16)),

            width >= 600
                ? Column(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            title = "$count";
                            print("set state");
                          });
                        },
                        child: Text("Подтвердить"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          count++;
                        },
                        child: Text("Сделать плюс 1"),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            title = "$count";
                            print("set state");
                          });
                        },
                        child: Text("Подтвердить"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          count++;
                        },
                        child: Text("Сделать плюс 1"),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
