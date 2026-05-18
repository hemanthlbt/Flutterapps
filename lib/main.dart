import 'package:flutter/material.dart';
import 'drawer.dart';
import 'stockcard.dart';
import 'reports.dart';
import 'consume.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// HOME PAGE
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // ACTIVE TAB
  String selectedTab = "Overview";

  @override
  Widget build(BuildContext context) {

    return Scaffold(

        backgroundColor: const Color(0xFFF4EEF5),

      drawer: const MyDrawer(),
       // FLOATING ACTION BUTTON
  floatingActionButton: selectedTab == "Stock"

      ? FloatingActionButton(
          backgroundColor: Colors.lightBlue,

          onPressed: () {},

          child: const Icon(
            Icons.add,
            color: Colors.white,
            size: 32,
          ),
        )

      : null,


      // app bar I have to check this later!!!!!!!!
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),

        child: Column(
          children: [

            Expanded(
              child: AppBar(
                backgroundColor: const Color(0xFF005CB9),

                // HAMBURGER ICON COLOR
                iconTheme: const IconThemeData(
                  color: Colors.white,
                ),

                title: Row(
  mainAxisAlignment: MainAxisAlignment.center,

  children: [

    Image.asset(
      'assets/organics2.png',
      height: 50,
    ),

    SizedBox(width: 10),

    Text(
      "Dairy Portal",

      style: TextStyle(
        color: Colors.white,
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),
    ),
  ],
),

                centerTitle: true,
              ),
            ),

            // ORANGE LINE
            Container(
              height: 4,
              color: Colors.orange,
            ),
          ],
        ),
      ),

      // BODY
      body: Column(
        children: [

          // TOP BLUE BAR
          Container(
            height: 45,
            width: double.infinity,
            color: const Color(0xFF64B5F6),
child: Stack(
  alignment: Alignment.center,
  children: [

    // BACK ICON
    const Positioned(
      left: 10,

      child: Icon(
        Icons.arrow_back,
        color: Colors.orange,
        size: 28,
      ),
    ),

    // TITLE management!!!! bunty need to work on this later...!!!!!!
    const Text(
      "Fodder Management",

      style: TextStyle(
        fontSize: 24,
        color: Colors.white,
      ),
    ),
  ],
),
          ),

          // GREEN SECTION
          Container(
            height: 155,
            width: double.infinity,

            decoration: const BoxDecoration(
              color: Color(0xFF2E7D32),

              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(22),
                bottomRight: Radius.circular(22),
              ),
            ),

            child: Padding(
              padding: const EdgeInsets.only(
                top: 12,
                left: 5,
                right: 5,
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  buildCard(
                    Icons.grass,
                    "3",
                    "Total Types",
                  ),

                  buildCard(
                    Icons.warning,
                    "0",
                    "Low Stock",
                  ),

                  buildCard(
                    Icons.check_circle,
                    "20",
                    "Active",
                  ),
                ],
              ),
            ),
          ),

          // TABS
          Container(
            margin: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),

              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                tabItem("Overview"),
                tabItem("Stock"),
                tabItem("Consume"),
                tabItem("Reports"),

              ],
            ),
          ),

          // TAB CONTENT
          // TAB CONTENT
Expanded(
  child: selectedTab == "Overview"

      // OVERVIEW PAGE
      ? SingleChildScrollView(

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // QUICK ACTIONS
                const Text(
                  "Quick Actions",

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: [

                    quickActionCard(
                      Icons.add,
                      Colors.blue,
                      "Add\nStock",
                    ),

                    quickActionCard(
                      Icons.remove,
                      Colors.orange,
                      "Record\nUse",
                    ),

                    quickActionCard(
                      Icons.grass,
                      Colors.green,
                      "Add Type",
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // STOCK STATUS
                const Text(
                  "Stock Status",

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                stockCard(
                  "Wet grass",
                  "2704 / 3099 kg",
                  0.87,
                ),

                const SizedBox(height: 18),

                stockCard(
                  "grass_x",
                  "2100 / 3100 kg",
                  0.68,
                ),

                const SizedBox(height: 18),

                stockCard(
                  "grass Y",
                  "400 / 2300 kg",
                  0.17,
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        )

      // STOCK PAGE
      : selectedTab == "Stock"

          ? SingleChildScrollView(

              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),

              child: Column(
                children: [

                  StockListCard(
                    batch: "batch_1762929658",
                    number: "369",
                    cost: "20.00",
                    fodderType: "Wet grass",
                    quantity: "6 kg",
                    quantityColor: Colors.orange,
                  ),

                  StockListCard(
                    batch: "batch_1762929692",
                    number: "957",
                    cost: "20.00",
                    fodderType: "Wet grass",
                    quantity: "0 kg",
                    quantityColor: Colors.red,
                  ),

                  StockListCard(
                    batch: "batch_1764912917",
                    number: "797",
                    cost: "20.00",
                    fodderType: "grass_x",
                    quantity: "0 kg",
                    quantityColor: Colors.red,
                  ),

                  StockListCard(
                    batch: "batch_176492551",
                    number: "4854",
                    cost: "20.00",
                    fodderType: "Wet grass",
                    quantity: "20 kg",
                    quantityColor: Colors.orange,
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            )

          // REPORTS PAGE
         // REPORTS PAGE
: selectedTab == "Reports"

    ? const ReportsTab()

    // CONSUME PAGE
    : const ConsumeTab(),
),
        ],
      ),
    );
  } 

  // TAB ITEM
  Widget tabItem(String title) {

    bool active = selectedTab == title;

    return GestureDetector(

      onTap: () {

        setState(() {
          selectedTab = title;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),

        decoration: BoxDecoration(
          border: active
              ? const Border(
                  bottom: BorderSide(
                    color: Colors.lightBlue,
                    width: 3,
                  ),
                )
              : null,
        ),

        child: Text(
          title,

          style: TextStyle(
            fontSize: 16,

            color: active
                ? Colors.lightBlue
                : Colors.grey,

            fontWeight: active
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

// TOP GREEN CARDS
Widget buildCard(
  IconData icon,
  String number,
  String title,
) {

  return Container(
    height: 110,
    width: 100,

    decoration: BoxDecoration(
      color: Colors.white,

      borderRadius: BorderRadius.circular(18),

      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 8,
          offset: Offset(0, 4),
        ),
      ],
    ),

    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Icon(
          icon,
          color: Colors.green,
          size: 32,
        ),

        const SizedBox(height: 8),

        Text(
          number,

          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          title,

          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
      ],
    ),
  );
}

// QUICK ACTION CARD
Widget quickActionCard(
  IconData icon,
  Color color,
  String title,
) {

  return Container(
    height: 110,
    width: 110,

    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),

      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
          offset: Offset(0, 3),
        ),
      ],
    ),
// child coloumn!!
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Icon(
          icon,
          color: color,
          size: 30,
        ),

        const SizedBox(height: 20),

        Text(
          title,
          textAlign: TextAlign.center,

          style: const TextStyle(
            fontSize: 16,
          ),
        ),
      ],
    ),
  );
}

// STOCK STATUS CARD
Widget stockCard(
  String title,
  String amount,
  double value,
) {

  return Container(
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
      children: [

        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.green,

          child: const Icon(
            Icons.grass,
            color: Colors.white,
            size: 30,
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                title,

                style: const TextStyle(
                  fontSize: 19,
                ),
              ),

              Row(
                children: [

                  Expanded(
                    child: LinearProgressIndicator(
                      value: value,
                      minHeight: 9,

                      borderRadius: BorderRadius.circular(20),

                      backgroundColor: Colors.grey.shade300,

                      color: Colors.green,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Text(
                    "${(value * 100).toInt()}%",
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Text(
                amount,

                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}