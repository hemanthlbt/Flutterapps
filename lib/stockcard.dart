// stock_card.dart

import 'package:flutter/material.dart';

class StockListCard extends StatelessWidget {

  final String batch;
  final String number;
  final String cost;
  final String fodderType;
  final String quantity;
  final Color quantityColor;

  const StockListCard({
    super.key,
    required this.batch,
    required this.number,
    required this.cost,
    required this.fodderType,
    required this.quantity,
    required this.quantityColor,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          // LEFT CIRCLE
          Container(
            height: 50,
            width: 50,

            decoration: const BoxDecoration(
              color: Color(0xFFE9DDF8),
              shape: BoxShape.circle,
            ),

            child: const Center(
              child: Text(
                "b",

                style: TextStyle(
                  fontSize: 24,
                  color: Color(0xFF5E3B8C),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(width: 14),

          // MIDDLE TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  batch,

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  number,

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "Cost Per Kg: $cost Rs",

                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  "Fodder Type: $fodderType",

                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // KG BOX
          Container(
            height: 42,
            width: 75,

            decoration: BoxDecoration(
              color: quantityColor,

              borderRadius: BorderRadius.circular(12),

              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),

            child: Center(
              child: Text(
                quantity,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}