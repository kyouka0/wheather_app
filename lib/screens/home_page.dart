import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wheather_app/providers/wheather_provider.dart';
import 'package:wheather_app/widgets/listTileWidget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
      ),
      body: Consumer<WheatherProvider>(
        builder: (context, provider, child) {
          final contries = provider.model?.countries;
          if (contries == null) {
            provider.getWheather();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: contries.length,
              itemBuilder: (context, index) {
                return Listtilewidget(wheather: contries[index]);
              },
            );
          }
        },
      ),
    );
  }
}
