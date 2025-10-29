import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class DetectionReport extends StatefulWidget {
  const DetectionReport({super.key});

  @override
  State<DetectionReport> createState() => _DetectionReportState();
}

class _DetectionReportState extends State<DetectionReport> {
  bool isLoading = true;
  bool hasError = false;
  List<dynamic> detections = [];
  Map<String, int> animalCount = {};

  @override
  void initState() {
    super.initState();
    fetchDetectionReport();
  }

  Future<void> fetchDetectionReport() async {
    const String apiUrl = "https://backend-1-rrhp.onrender.com/api/get_detections";

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data is List) {
          // Count detections per animal
          Map<String, int> countMap = {};
          for (var item in data) {
            String animal = item["animal"] ?? "Unknown";
            countMap[animal] = (countMap[animal] ?? 0) + 1;
          }

          setState(() {
            detections = data;
            animalCount = countMap;
            isLoading = false;
          });
        } else {
          throw Exception("Unexpected response format");
        }
      } else {
        throw Exception("Failed to load detections");
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detection Report',
          style: TextStyle(
              fontWeight: FontWeight.bold, color: Colors.white, fontSize: 24.0),
        ),
        backgroundColor: Colors.redAccent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : hasError
          ? const Center(child: Text("Failed to load data"))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🧮 Total Detections
            Card(
              color: Colors.blueAccent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total Detections",
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      detections.length.toString(),
                      style: const TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              "Animal-wise Breakdown",
              style: TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: animalCount.length,
                itemBuilder: (context, index) {
                  String animal = animalCount.keys.elementAt(index);
                  int count = animalCount[animal]!;
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.pets,
                          color: Colors.redAccent),
                      title: Text(
                        animal,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600),
                      ),
                      trailing: Text(
                        count.toString(),
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}