import 'package:flutter/material.dart';

class DetectionReport extends StatelessWidget {
  const DetectionReport({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detection Report",style: TextStyle(
            fontWeight: FontWeight.bold, color: Colors.white, fontSize: 24.0),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "📊 Summary Report",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            // Summary Cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSummaryCard("Total Detections", "128"),
                _buildSummaryCard("False Alerts", "6"),
                _buildSummaryCard("Active Cameras", "14"),
              ],
            ),
            const SizedBox(height: 20),

            const Text(
              "📅 Monthly Overview",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),

            // Static Report Table
            _buildMonthlyTable(),
            const SizedBox(height: 20),

            const Text(
              "🐾 Top Detected Animals",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),

            // Static List of top detections
            _buildAnimalList(),
            const SizedBox(height: 20),

            const Text(
              "🕒 Recent Detection Logs",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),

            _buildDetectionLogs(),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value) {
    return Expanded(
      child: Card(
        color: Colors.deepPurple.shade50,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 4),
              Text(title, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMonthlyTable() {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade400),
      columnWidths: const {
        0: FlexColumnWidth(2),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1),
      },
      children: const [
        TableRow(
          decoration: BoxDecoration(color: Color(0xFFEDE7F6)),
          children: [
            _TableCellText("Month"),
            _TableCellText("Detections"),
            _TableCellText("Alerts"),
          ],
        ),
        TableRow(children: [
          _TableCellText("January"),
          _TableCellText("18"),
          _TableCellText("2"),
        ]),
        TableRow(children: [
          _TableCellText("February"),
          _TableCellText("23"),
          _TableCellText("1"),
        ]),
        TableRow(children: [
          _TableCellText("March"),
          _TableCellText("17"),
          _TableCellText("3"),
        ]),
        TableRow(children: [
          _TableCellText("April"),
          _TableCellText("31"),
          _TableCellText("0"),
        ]),
        TableRow(children: [
          _TableCellText("May"),
          _TableCellText("39"),
          _TableCellText("0"),
        ]),
      ],
    );
  }

  Widget _buildAnimalList() {
    final animals = [
      {"name": "Elephant", "count": "45"},
      {"name": "Tiger", "count": "32"},
      {"name": "Deer", "count": "29"},
      {"name": "Leopard", "count": "12"},
      {"name": "Rhino", "count": "10"},
    ];

    return Column(
      children: animals
          .map(
            (a) => Card(
          elevation: 1,
          child: ListTile(
            leading: const Icon(Icons.pets, color: Colors.deepPurple),
            title: Text(a["name"]!),
            trailing: Text("${a["count"]} detections"),
          ),
        ),
      )
          .toList(),
    );
  }

  Widget _buildDetectionLogs() {
    final logs = [
      "10:45 AM - Tiger detected near Sector 7",
      "09:22 AM - Elephant detected at Zone 3",
      "Yesterday - Deer movement in Sector 2",
      "2 days ago - Leopard near river bank",
    ];

    return Column(
      children: logs
          .map(
            (log) => Card(
          child: ListTile(
            leading: const Icon(Icons.notifications_active,
                color: Colors.deepPurple),
            title: Text(log),
          ),
        ),
      )
          .toList(),
    );
  }
}

class _TableCellText extends StatelessWidget {
  final String text;
  const _TableCellText(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 15),
      ),
    );
  }
}
