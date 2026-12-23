import 'package:flutter/material.dart';
import 'package:jurnal_modul_7/tech_model.dart';

class DetailPage extends StatelessWidget {
  final TechModel techModel;
  const new({super.key, required this.techModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(techModel.name ?? ""),
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                techModel.name ?? "",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),

              SizedBox(height: 20.0),
              Text(
                techModel.platform ?? "",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),

              Text(techModel.lang ?? "", textAlign: TextAlign.justify),
              Spacer(),

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "KEMBALI",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
