import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  Map<String, dynamic>? dishData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDetails();
  }

  // Fetch data from Link 3
  Future<void> fetchDetails() async {
    final url = Uri.parse('https://8b648f3c-b624-4ceb-9e7b-8028b7df0ad0.mock.pstmn.io/dishes/v1/1');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        setState(() {
          dishData = json.decode(response.body);
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                // Background Image Half-Screen
                Positioned(
                  top: 0,
                  right: -50,
                  child: Container(
                    height: 300,
                    width: 300,
                    decoration: BoxDecoration(
                       color: Colors.orange[50], // Placeholder color
                       shape: BoxShape.circle,
                    ),
                  ),
                ),
                SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(height: 20),
                        
                        // Header
                        Row(
                          children: [
                            Expanded(
                              child: Text(dishData?['name'] ?? "Masala Muglai", 
                                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                              color: Colors.green,
                              child: const Text("4.2", style: TextStyle(color: Colors.white)),
                            )
                          ],
                        ),
                        
                        const SizedBox(height: 10),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.6,
                          child: Text(dishData?['description'] ?? "Mughlai Masala is a style of cookery developed in the Indian Subcontinent...",
                            style: const TextStyle(color: Colors.grey)),
                        ),
                        
                        const SizedBox(height: 20),
                        const Row(
                          children: [
                            Icon(Icons.access_time),
                            SizedBox(width: 5),
                            Text("1 hour", style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),

                        // Image placeholder (Since API might not return a perfect transparent image, we place it here)
                        Align(
                          alignment: Alignment.centerRight,
                          child: Image.network(
                            // 1. Try to get image from API. If null, use the placeholder.
    dishData != null && dishData!['image'] != null && dishData!['image'] != ""
        ? dishData!['image']
        : 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
    height: 150,
    width: 150,
    fit: BoxFit.cover,
    
    // 2. THIS FIXES THE RED BOX ERROR
    // If the image fails to load (internet issue), show this icon instead.
    errorBuilder: (context, error, stackTrace) {
      return Container(
        height: 150,
        width: 150,
        decoration: BoxDecoration(
          color: Colors.orange.withOpacity(0.2), // Light orange circle
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.fastfood, size: 50, color: Colors.orange),
      );
    },
  ),
),

                        const SizedBox(height: 20),
                        const Text("Ingredients", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        const Text("For 2 people", style: TextStyle(color: Colors.grey)),
                        const Divider(),

                        // Dynamic Ingredients List
                        _buildIngredientSection("Vegetables (05)", [
                          {"name": "Cauliflower", "qty": "01 Pc"},
                          {"name": "Tomato", "qty": "10 Pc"},
                          {"name": "Spinach", "qty": "1/2 Kg"},
                        ]),

                        _buildIngredientSection("Spices (10)", [
                          {"name": "Coriander", "qty": "100 gram"},
                          {"name": "Mustard Oil", "qty": "1/2 litres"},
                        ]),
                        
                        const SizedBox(height: 20),
                        const Text("Appliances", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        
                        // Appliances Horizontal List
                        Row(
                          children: [
                            _buildApplianceCard(),
                            _buildApplianceCard(),
                            _buildApplianceCard(),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildIngredientSection(String title, List<Map<String, String>> items) {
    return ExpansionTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(item['name']!),
              Text(item['qty']!),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildApplianceCard() {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      width: 80,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.kitchen, size: 40),
          const SizedBox(height: 5),
          Text("Refrigerator", style: TextStyle(fontSize: 10, color: Colors.grey[600]))
        ],
      ),
    );
  }
}