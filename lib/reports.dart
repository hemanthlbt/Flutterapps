// reports_tab.dart

import 'package:flutter/material.dart';

class ReportsTab extends StatelessWidget {
  const ReportsTab({super.key});

  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(

      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ),

      child: Column(
        children: [

          const SizedBox(height: 15),

          reportTile(
            Icons.bar_chart,
            Colors.blue,
            "Weekly Consumption",
          ),

          const SizedBox(height: 18),

          reportTile(
            Icons.history,
            Colors.orange,
            "Stock History",
          ),

          const SizedBox(height: 18),

          reportTile(
            Icons.pets,
            Colors.green,
            "Animal Usage",
          ),

          const SizedBox(height: 18),

          reportTile(
            Icons.warning,
            Colors.red,
            "Low Stock Alert",
          ),
        ],
      ),
    );
  }
}

// REPORT TILE
Widget reportTile(
  IconData icon,
  Color iconColor,
  String title,
) {

  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 22,
    ),

    decoration: BoxDecoration(
      color: Colors.white,

      borderRadius: BorderRadius.circular(18),

      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 5,
          offset: Offset(0, 3),
        ),
      ],
    ),

    child: Row(
      children: [

        Icon(
          icon,
          color: iconColor,
          size: 34,
        ),

        const SizedBox(width: 20),

        Expanded(
          child: Text(
            title,

            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const Icon(
          Icons.chevron_right,
          color: Colors.grey,
          size: 32,
        ),
      ],
    ),
  );
}