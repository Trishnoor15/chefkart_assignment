import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Variable to hold the list of dishes
  List<dynamic> dishes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDishes();
  }

  // 1. Function to Fetch Data from Link 2
  Future<void> fetchDishes() async {
    final url = Uri.parse('https://8b648f3c-b624-4ceb-9e7b-8028b7df0ad0.mock.pstmn.io/dishes/v1/');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          // Assuming the API returns a list under a key like 'dishes' or 'popularDishes'
          // If the API returns a direct list, use: dishes = data;
          // Based on typical mock APIs, let's assume it returns a list directly or check structure.
          // For this assignment, we will assume the API returns a list of items.
          dishes = data['popularDishes'] ?? []; // Adjust based on actual API response key
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error fetching data: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
        title: const Text("Select Dishes", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 2. Black Banner Section
                      Container(
                        width: double.infinity,
                        color: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Align(
                          alignment: Alignment.center,
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.9,
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Row(children: [Icon(Icons.calendar_today), SizedBox(width: 5), Text("18 Dec 2025")]),
                                VerticalDivider(),
                                Row(children: [Icon(Icons.access_time), SizedBox(width: 5), Text("10:30 Pm-12:30 Pm")]),
                              ],
                            ),
                          ),
                        ),
                      ),
                      
                      // 3. Category Chips (Italian, Indian, etc)
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          children: [
                            _buildChip("Italian", true),
                            _buildChip("Indian", false),
                            _buildChip("Indian", false),
                            _buildChip("Indian", false),
                          ],
                        ),
                      ),

                      const Padding(
                        padding: EdgeInsets.only(left: 15.0),
                        child: Text("Popular Dishes", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),

                      // 4. Circle Avatars List (Horizontal)
                      SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: dishes.length,
                          itemBuilder: (context, index) {
                            return Container(
                              margin: const EdgeInsets.all(8),
                              child: CircleAvatar(
  radius: 35,
  // 1. We use NetworkImage for specific shapes like circles
  backgroundImage: const NetworkImage(
    'https://t3.ftcdn.net/jpg/04/41/20/18/360_F_441201852_XQqB3b2A1y5c5fc01y5c5fc0.jpg'
  ),
  child: Text(dishes[index]['name'] ?? '', style: const TextStyle(color: Colors.white, fontSize: 10)),
),
                               
                            );
                          },
                        ),
                      ),

                      Divider(thickness: 1, color: Colors.grey[300]),

                      // 5. Main Vertical List
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: dishes.length,
                        itemBuilder: (context, index) {
                          final dish = dishes[index];
                          return Container(
                            padding: const EdgeInsets.all(15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(dish['name'] ?? "Dish Name", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                          const SizedBox(width: 5),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                            color: Colors.green,
                                            child: Text(dish['rating']?.toString() ?? "4.2", style: const TextStyle(color: Colors.white, fontSize: 10)),
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        children: [
                                          Container(width: 1, height: 30, color: Colors.grey), // Refrigerator visual placeholder
                                          const SizedBox(width: 10),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text("Ingredients", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                                              // NAVIGATION TRIGGER
                                              GestureDetector(
                                                onTap: () {
                                                  // This navigates to the second page
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(builder: (context) => const DetailsScreen()),
                                                  );
                                                },
                                                child: const Text("View list >", style: TextStyle(color: Colors.orange, fontSize: 10, fontWeight: FontWeight.bold)),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 5),
                                      Text(dish['description'] ?? "Description text here...", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                    ],
                                  ),
                                ),
                                Stack(
                                  alignment: Alignment.bottomCenter,
                                  children: [
                                    Container(
  height: 80,
  width: 100,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(10),
    image: DecorationImage(
      fit: BoxFit.cover,
      // 2. We use NetworkImage inside DecorationImage for rounded corners/boxes
      image: const NetworkImage(
        'https://images.unsplash.com/photo-1565557623262-b51c2513a641?ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80'
      ),
    ),
  ),
),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(color: Colors.orange),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: const Text("Add", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                                    )
                                  ],
                                )
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 80), // Space for floating bar
                    ],
                  ),
                ),
                // Floating Bottom Bar
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(10)),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("3 food items selected", style: TextStyle(color: Colors.white)),
                        Icon(Icons.arrow_forward, color: Colors.white)
                      ],
                    ),
                  ),
                )
              ],
            ),
    );
  }

  Widget _buildChip(String label, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.orange.withOpacity(0.1) : Colors.white,
        border: Border.all(color: isActive ? Colors.orange : Colors.grey[300]!),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: TextStyle(color: isActive ? Colors.orange : Colors.grey)),
    );
  }
}