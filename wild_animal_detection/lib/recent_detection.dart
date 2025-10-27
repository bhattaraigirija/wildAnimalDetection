import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class RecentDetection extends StatefulWidget {
  const RecentDetection({super.key});

  @override
  State<RecentDetection> createState() => _RecentDetectionState();
}

class _RecentDetectionState extends State<RecentDetection> {
  List<dynamic> detections = [];
  bool isLoading = true;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    fetchDetections();
  }

  Future<void> fetchDetections() async {
    const String apiUrl = "https://backend-1-rrhp.onrender.com/api/get_detections";

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List) {
          setState(() {
            detections = data;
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
        title: const Text('Recent Detections',style: TextStyle(
            fontWeight: FontWeight.bold, color: Colors.white, fontSize: 24.0),),
        backgroundColor: Colors.redAccent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : hasError
          ? const Center(child: Text("Failed to load data"))
          : detections.isEmpty
          ? const Center(child: Text("No detections available"))
          : ListView.builder(
        itemCount: detections.length,
        itemBuilder: (context, index) {
          final data = detections[index];
          final date = DateFormat('yyyy-MM-dd hh:mm a')
              .format(DateTime.parse(data["created_at"]));

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(data["image"]),
                radius: 28,
              ),
              title: Text(
                data["animal"] ?? "",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("${data["camera"]["name"]}\n$date"),
              onTap: () => _showDetailsPopup(context, data),
            ),
          );
        },
      ),
    );
  }

  void _showDetailsPopup(BuildContext context, Map<String, dynamic> data) {
    final date = DateFormat('yyyy-MM-dd hh:mm a')
        .format(DateTime.parse(data["created_at"]));

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(data["image"], fit: BoxFit.cover),
                ),
                const SizedBox(height: 16),

                // Animal name
                Text(
                  data["animal"].toString().toUpperCase(),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                // Details
                _detailRow("Camera Name", data["camera"]["name"]),
                _detailRow("Location", data["camera"]["location"]),
                _detailRow("Latitude", data["camera"]["coordinates"]["lat"]),
                _detailRow("Longitude", data["camera"]["coordinates"]["lng"]),
                _detailRow("IP Address", data["camera"]["ip"]),
                _detailRow("Correct", data["correct"]),
                _detailRow("Detected At", date),
                const SizedBox(height: 16),
                const Divider(),

                // 🌍 Navigate to map button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () async {
                      final lat = data["camera"]["coordinates"]["lat"];
                      final lng = data["camera"]["coordinates"]["lng"];
                      final url =
                          "https://www.google.com/maps/search/?api=1&query=$lat,$lng";

                      if (await canLaunchUrl(Uri.parse(url))) {
                        await launchUrl(Uri.parse(url),
                            mode: LaunchMode.externalApplication);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Could not open Google Maps"),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.map, color: Colors.white),
                    label: const Text(
                      "Navigate to Map",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              "$title:",
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(value, style: const TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }
}