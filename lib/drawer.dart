import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(

width : 190,
      child: Column(
        children: [

          // TOP BLUE SECTION
          Container(
            height: 170,
            width: double.infinity,
            color: Color(0xFF005CB9),

            child: Padding(
              padding: const EdgeInsets.only(
                top: 40,
                left: 16,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.white,
                    backgroundImage : AssetImage('assets/organics2.png'),

                    // child: Icon(
                    //   Icons.person,
                    //   size: 30,
                    //   color: Colors.blue,
                    // ),
                  ),

                  SizedBox(height: 12),

                  Text(
                    "Dhenusya\nFarm",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

Container(
width : 310,
height : 4,
color : Colors.orange,



),
          // FARM DETAILS
          Container(
            width: double.infinity,
            color: Colors.white,

            child: Padding(
              padding: const EdgeInsets.all(14),

              child: Column( 
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Hemanth kumar",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text("Role: ADMIN",style: TextStyle(fontWeight :FontWeight.bold),),

                  SizedBox(height: 4),

                  Text(
                    "Farm ID: N/A",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // MENU LIST
          Expanded(
            child: ListView(
              children: [

                ListTile(
                  leading: Icon(
                    Icons.people,
                    color: Colors.blue,
                  ),

                  title: Text("Employees"),

                  onTap: () {},
                ),

                ListTile(
                  leading: Icon(
                    Icons.pets,
                    color: Colors.blue,
                  ),

                  title: Text("Animals"),

                  onTap: () {},
                ),

                Container(
                  color: Colors.grey.shade300,

                  child: ListTile(
                    leading: Icon(
                      Icons.groups,
                      color: Colors.blue,
                    ),

                    title: Text("Grouping"),

                    onTap: () {},
                  ),
                ),

                ListTile(
                  leading: Icon(
                    Icons.park,
                    color: Colors.blue,
                  ),

                  title: Text("Pastures"),

                  onTap: () {},
                ),

                ListTile(
                  leading: Icon(
                    Icons.local_drink,
                    color: Colors.blue,
                  ),

                  title: Text("Milk Records"),

                  onTap: () {},
                ),

                ListTile(
                  leading: Icon(
                    Icons.bar_chart,
                    color: Colors.blue,
                  ),

                  title: Text("Milk Reports"),

                  onTap: () {},
                ),

                ListTile(
                  leading: Icon(
                    Icons.notifications,
                    color: Colors.blue,
                  ),

                  title: Text("DropDowns M..."),

                  onTap: () {},
                ),

                ListTile(
                  leading: Icon(
                    Icons.grass,
                    color: Colors.blue,
                  ),

                  title: Text("Fodder Manag..."),

                  onTap: () {},
                ),

                ListTile(
                  leading: Icon(
                    Icons.medical_services,
                    color: Colors.blue,
                  ),

                  title: Text("Medicine Man..."),

                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}