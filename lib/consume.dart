import 'package:flutter/material.dart';

class ConsumeTab extends StatelessWidget {
  const ConsumeTab({super.key});

  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),

        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: const Color(0xFFF4EFF4),
          borderRadius: BorderRadius.circular(20),

          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),

        child: Column(
          children: [

            // FODDER TYPE
            TextField(
              decoration: InputDecoration(

                labelText: "Fodder Type",

                hintText: "Select fodder type",

                prefixIcon: const Icon(Icons.grass),

                suffixIcon: const Icon(Icons.arrow_drop_down),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ANIMALS
            TextField(
              decoration: InputDecoration(

                hintText: "Select Animals/Groups",

                prefixIcon: const Icon(Icons.pets),

                suffixIcon: const Icon(Icons.arrow_drop_down),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // QUANTITY
            TextField(
              decoration: InputDecoration(

                hintText: "Quantity (kg)",

                prefixIcon: const Icon(Icons.scale),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // DATE
            TextField(
              decoration: InputDecoration(

                hintText: "2025/12/15",

                prefixIcon: const Icon(Icons.calendar_month),

                suffixIcon: const Icon(Icons.calendar_today),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // TIME SLOT
            TextField(
              decoration: InputDecoration(

                hintText: "Time Slot",

                prefixIcon: const Icon(Icons.grass),

                suffixIcon: const Icon(Icons.arrow_drop_down),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // BUTTON
             SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),

                onPressed: () {},

                child: const Text(
                  "Record Consumption",

                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}