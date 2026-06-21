import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_key.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final response = await http.get(
    Uri.parse("https://api.pexels.com/v1/curated?per_page=5"),
    headers: {
      "Authorization": pexelsApiKey,
    },
  );

  print("STATUS CODE: ${response.statusCode}");

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WallpaperHomePage(),
    );
  }
}

class WallpaperHomePage extends StatefulWidget {
  const WallpaperHomePage({super.key});

  @override
  State<WallpaperHomePage> createState() => _WallpaperHomePageState();
}

class _WallpaperHomePageState extends State<WallpaperHomePage> {
  String selectedCategory = "Trending";

  final List<String> wallpapers = [
    "https://picsum.photos/id/1018/400/600",
    "https://picsum.photos/id/1015/400/600",
    "https://picsum.photos/id/1019/400/600",
    "https://picsum.photos/id/1020/400/600",
    "https://picsum.photos/id/1024/400/600",
    "https://picsum.photos/id/1035/400/600",
    "https://picsum.photos/id/1040/400/600",
    "https://picsum.photos/id/1041/400/600",
    "https://picsum.photos/id/1042/400/600",
    "https://picsum.photos/id/1050/400/600",
    "https://picsum.photos/id/1060/400/600",
    "https://picsum.photos/id/1074/400/600",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("DP Wallpapers"),
        centerTitle: true,
        leading: const Icon(Icons.menu),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.favorite, color: Colors.red),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Search here...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                categoryButton("Trending"),
                categoryButton("Featured"),
                categoryButton("Nature"),
                categoryButton("Sky"),
              ],
            ),

            const SizedBox(height: 15),

            Expanded(
              child: GridView.builder(
                itemCount: wallpapers.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => WallpaperDetailScreen(
                            imageUrl: wallpapers[index],
                          ),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        wallpapers[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget categoryButton(String title) {
    bool isSelected = selectedCategory == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = title;
        });
      },
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight:
                  isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            height: 3,
            width: 40,
            color:
                isSelected ? Colors.black : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
class WallpaperDetailScreen extends StatelessWidget {
  final String imageUrl;

  const WallpaperDetailScreen({
    super.key,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 40,
            left: 10,
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 30,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.share, color: Colors.white, size: 35),
                Icon(Icons.download, color: Colors.white, size: 35),
                Icon(Icons.favorite_border,
                    color: Colors.white, size: 35),
              ],
            ),
          ),
        ],
      ),
    );
  }
}