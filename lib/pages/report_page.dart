import 'dart:io';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

import '../database/database_helper.dart';
import 'history_page.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  File? imageFile;

  String latitude = "-";
  String longitude = "-";

  Future<void> takePhoto() async {
    final picker = ImagePicker();

    final XFile? photo = await picker.pickImage(
      source: ImageSource.camera,
    );

    if (photo != null) {
      setState(() {
        imageFile = File(photo.path);
      });
    }
  }

  Future<void> getLocation() async {
    bool serviceEnabled =
        await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return;
    }

    LocationPermission permission =
        await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission =
          await Geolocator.requestPermission();
    }

    Position position =
        await Geolocator.getCurrentPosition();

    setState(() {
      latitude = position.latitude.toString();
      longitude = position.longitude.toString();
    });
  }

  Future<void> saveReport() async {
    if (titleController.text.isEmpty ||
        descController.text.isEmpty ||
        imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Lengkapi seluruh data!",
          ),
        ),
      );
      return;
    }

    await DatabaseHelper.insertReport({
      'title': titleController.text,
      'description': descController.text,
      'imagePath': imageFile!.path,
      'latitude': latitude,
      'longitude': longitude,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Laporan berhasil disimpan",
        ),
      ),
    );

    titleController.clear();
    descController.clear();

    setState(() {
      imageFile = null;
      latitude = "-";
      longitude = "-";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Pelaporan Lapangan",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Judul Laporan",
                prefixIcon:
                    const Icon(Icons.assignment),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: descController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: "Deskripsi Kejadian",
                prefixIcon:
                    const Icon(Icons.description),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              onPressed: takePhoto,
              icon: const Icon(Icons.camera_alt),
              label: const Text("Ambil Foto"),
            ),

            const SizedBox(height: 15),

            if (imageFile != null)
              ClipRRect(
                borderRadius:
                    BorderRadius.circular(15),
                child: Image.file(
                  imageFile!,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: getLocation,
              icon: const Icon(Icons.location_on),
              label: const Text("Ambil Lokasi"),
            ),

            const SizedBox(height: 15),

            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text(
                      "Latitude : $latitude",
                    ),
                    Text(
                      "Longitude : $longitude",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveReport,
              child: const Text(
                "Simpan Laporan",
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const HistoryPage(),
                  ),
                );
              },
              child: const Text(
                "Lihat Riwayat",
              ),
            ),
          ],
        ),
      ),
    );
  }
}