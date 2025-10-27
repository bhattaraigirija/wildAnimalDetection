import 'package:flutter/material.dart';
import 'detection_report.dart';
import 'recent_detection.dart'; // <-- import the new page

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Map<String, dynamic>> dashboardItems = [
    {"title": "Recent Detection", "icon": Icons.newspaper, "color": Colors.blue},
    {"title": "Reports", "icon": Icons.bar_chart, "color": Colors.green},
    {"title": "Notifications", "icon": Icons.notifications, "color": Colors.red},
    {"title": "Settings", "icon": Icons.settings, "color": Colors.teal},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        title: const Text(
          "निगरानी",
          style: TextStyle(
              fontWeight: FontWeight.bold, color: Colors.white, fontSize: 24.0),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: dashboardItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.2,
          ),
          itemBuilder: (context, index) {
            final item = dashboardItems[index];
            return GestureDetector(
              onTap: () {
                if (item['title'] == "Recent Detection") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const RecentDetection()),
                  );
                } else if(item['title'] == "Reports")  {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const DetectionReport()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${item['title']} clicked")),
                  );
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: item["color"].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: item["color"].withOpacity(0.3)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item["icon"], color: item["color"], size: 40),
                    const SizedBox(height: 10),
                    Text(
                      item["title"],
                      style: const TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}