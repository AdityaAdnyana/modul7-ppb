import 'package:flutter/material.dart';
import 'package:jurnal_modul_7/detail_page.dart';
import 'package:jurnal_modul_7/edit_page.dart';
import 'package:jurnal_modul_7/tech_model.dart';

class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<TechModel> dataTech = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: dataTech.isEmpty
          ? Container()
          : ListView.builder(
              itemCount: dataTech.length,
              itemBuilder: (context, index) {
                TechModel item = dataTech[index];
                return InkWell(
                  onDoubleTap: () {
                    setState(() {
                      dataTech.remove(item);
                    });
                  },
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: Color(item.color!)),
                    title: Text("${item.name}"),
                    subtitle: Text("Platform ${item.platform}"),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(techModel: item),
                        ),
                      );
                    },
                    onLongPress: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditPage(
                            techModel: item,
                            onSave: (updatedItem) {
                              setState(() {
                                dataTech.removeAt(index);
                                dataTech.insert(index, updatedItem);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("FAB Clicked"),
              action: SnackBarAction(
                label: "Add",
                onPressed: () {
                  _showAddFormDialog(context);
                },
              ),
              duration: Duration(seconds: 3),
            ),
          );
        },
      ),
    );
  }

  void _showAddFormDialog(BuildContext context) {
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

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text("Add New Tech"),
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
                              setDialogState(() {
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
                        setDialogState(() {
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

                            setState(() {
                              dataTech.add(
                                TechModel(
                                  name: nameController.text,
                                  platform: platformController.text,
                                  lang: langController.text,
                                  date: selectedDate,
                                  color: selectedColors,
                                ),
                              );
                              Navigator.pop(context);
                            });
                          },
                          child: Text("Save"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
