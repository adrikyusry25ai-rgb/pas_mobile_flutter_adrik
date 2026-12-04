import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:project_pas/controller/feat_page_controller.dart';

class PasFeatPage extends StatelessWidget {
  PasFeatPage({super.key});

  final controller = Get.put(PasFeatController());

@override
Widget build(BuildContext context) {
  return Scaffold(
      backgroundColor: Color.fromARGB(255, 158, 181, 239),
    appBar: AppBar(title: const Text("Premier League"),
    backgroundColor: Color.fromARGB(255, 158, 181, 239),
    ),
    body: Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      final list = controller.premierLeagueModel.value?.teams ?? [];
      return ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          final team = list[index];
           return Card(
    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    child: ListTile(
      leading: Image.network(team.strBadge, width: 50),
      title: Text(team.strTeam),
      subtitle: Text(team.strStadium),
      ),
      );
        },
      );
    }),
  );
}
}