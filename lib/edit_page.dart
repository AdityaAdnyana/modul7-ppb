import 'package:flutter/material.dart';
import 'package:jurnal_modul_7/tech_model.dart';

class EditPage extends StatefulWidget {
  final TechModel techModel;
  final void Function(TechModel) onSave;
  new({super.key, required this.techModel, required this.onSave});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  final nameController = TextEditingController();
  final platformController = TextEditingController();
  final langController = TextEditingController();

  DateTime? selectedDate = null;
  int? selectedColors = null;

  List<Color> _listWarna = [
    Colors.red,
    Colors.deepPurple,
    Colors.blue,
    Colors.green,
    Colors.greenAccent,
    Colors.black,
    Colors.white,
    Colors.indigo,
  ];

  @override
  void initState() {
    super.initState();

    nameController.text = widget.techModel.name ?? "";
    platformController.text = widget.techModel.platform ?? "";
    langController.text = widget.techModel.lang ?? "";

    selectedDate = widget.techModel.date;
    selectedColors = widget.techModel.color;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Edit ${widget.techModel.name}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(hintText: "Tech Name"),
            ),
            TextField(
              controller: platformController,
              decoration: InputDecoration(hintText: "Platform"),
            ),
            TextField(
              controller: langController,
              decoration: InputDecoration(hintText: "Lang"),
            ),

            Row(
              children: [
                Text(
                  selectedDate == null
                      ? "No date Selected"
                      : "${selectedDate?.day}/${selectedDate?.month}/${selectedDate?.year}",
                ),
                OutlinedButton(
                  onPressed: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(9999),
                    );

                    if (picked != null) {
                      setState(() {
                        selectedDate = picked;
                      });
                    }
                  },
                  child: Text("Select Date"),
                ),
              ],
            ),

            DropdownButtonFormField<Color>(
              items: _listWarna.map((Color color) {
                return DropdownMenuItem<Color>(
                  value: color,
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(color: color),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (color) {
                setState(() {
                  selectedColors = color?.value;
                });
              },
            ),

            Row(
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("cancel"),
                ),

                FilledButton(
                  onPressed: () {
                    if (nameController.text.isEmpty) {
                      return;
                    }
                    if (langController.text.isEmpty) {
                      return;
                    }
                    if (platformController.text.isEmpty) {
                      return;
                    }
                    if (selectedColors == null) {
                      return;
                    }
                    if (selectedDate == null) {
                      return;
                    }

                    widget.onSave(
                      TechModel(
                        name: nameController.text,
                        platform: platformController.text,
                        lang: langController.text,
                        date: selectedDate,
                        color: selectedColors,
                      ),
                    );

                    Navigator.pop(context);
                  },
                  child: Text("Save"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
