import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Day 7 Assignment',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<String> courses = [
    'Flutter',
    'Java',
    'Python',
    'C',
    'C++',
    'Data Structures',
    'Algorithms',
    'Web Development',
    'Android',
    'Machine Learning',
  ];

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Laptop',
      'price': 50000,
      'icon': Icons.laptop,
    },
    {
      'name': 'Phone',
      'price': 25000,
      'icon': Icons.phone_android,
    },
    {
      'name': 'Watch',
      'price': 3000,
      'icon': Icons.watch,
    },
    {
      'name': 'Camera',
      'price': 15000,
      'icon': Icons.camera_alt,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Day 7 - List & Grid'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            const Text(
              'Course List',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(
              height: 300,
              child: ListView.builder(
                itemCount: courses.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.book),
                    title: Text(courses[index]),
                  );
                },
              ),
            ),

            const Divider(),

            const Text(
              'Product Grid',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(10),
              itemCount: products.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        products[index]['icon'],
                        size: 50,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        products[index]['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '₹${products[index]['price']}',
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}