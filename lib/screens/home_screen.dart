import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cat_provider.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    // WATCH → listens & rebuilds UI
    final catName = context.watch<CatProvider>().name;

    return Scaffold(
      appBar: AppBar(title: Text("Provider Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              catName,
            ),
      ElevatedButton(
              onPressed: () {

                // READ → update data
                context.read<CatProvider>().changeName("Kitty");

              },
              child: Text("Change Name"),
            ),
          ],
        ),
      ),
    );
  }
}