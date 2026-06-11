import 'dart:io';

import 'package:flutter/material.dart';

import '../database/database_helper.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() =>
      _HistoryPageState();
}

class _HistoryPageState
    extends State<HistoryPage> {

  List<Map<String, dynamic>> reports = [];

  Future<void> loadReports() async {
    reports =
        await DatabaseHelper.getReports();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadReports();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text("Riwayat")),
      body: ListView.builder(
        itemCount: reports.length,
        itemBuilder: (context, index) {
          final item = reports[index];

          return Card(
            margin:
                const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(15),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Image.file(
                    File(item['imagePath']),
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item['title'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  Text(item['description']),
                  const SizedBox(height: 5),
                  Text(
                    "Lat : ${item['latitude']}",
                  ),
                  Text(
                    "Long : ${item['longitude']}",
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}