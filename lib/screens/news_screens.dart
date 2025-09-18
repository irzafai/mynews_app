import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:quran_app/controller/news_controller.dart';
import 'package:quran_app/screens/news_detail.dart';

class NewsScreens extends StatelessWidget {
  final c = Get.put(NewsController());

  String formateDated(String date) {
    DateTime dateTime = DateTime.parse(date);
    return DateFormat('dd MMM yyyy, HH:mm').format(dateTime);
  }

  Widget categoryButton(String label, String type) {
    return Obx(() {
      final bool isSelected = c.selectedCategory.value == type;
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: isSelected ? Colors.orange : Colors.black,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        onPressed: () {
          c.changeCategory(type);
        },
        child: Text(
          label,
          style: TextStyle(color: isSelected ? Colors.orange : Colors.black),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.orangeAccent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        title: const Text(
          "MyNews",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: Obx(
          () => IconButton(
            onPressed: () {
              c.changeTheme();
            },
            icon: c.isTheme.value
                ? const Icon(Icons.dark_mode, color: Colors.white)
                : const Icon(Icons.light_mode, color: Colors.white),
          ),
        ),
      ),
      body: Column(
        children: [
          // search
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (value) {
                c.search.value = value.toLowerCase();
              },
              decoration: InputDecoration(
                hintText: "Cari berita",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // kategori
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                categoryButton("Semua", ""),
                const SizedBox(width: 8),
                categoryButton("Nasional", "nasional"),
                const SizedBox(width: 8),
                categoryButton("Internasional", "internasional"),
                const SizedBox(width: 8),
                categoryButton("Ekonomi", "ekonomi"),
                const SizedBox(width: 8),
                categoryButton("Olahraga", "olahraga"),
                const SizedBox(width: 8),
                categoryButton("Teknologi", "teknologi"),
                const SizedBox(width: 8),
                categoryButton("Hiburan", "hiburan"),
                const SizedBox(width: 8),
                categoryButton("Gaya Hidup", "gaya-hidup"),
              ],
            ),
          ),

          // list berita
          Expanded(
            child: Obx(() {
              if (c.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              final filtered = c.filteredNews;

              if (filtered.isEmpty) {
                return const Center(child: Text("Tidak ada berita ditemukan"));
              }

              return ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(NewsDetail(news: item));
                    },
                    child: Card(
                      elevation: 2,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (item['image'] != null &&
                                item['image']['large'] != null)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  item['image']['large'],
                                  width: double.infinity,
                                  height: 200,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            const SizedBox(height: 10),
                            Text(
                              item['title'] ?? "No Title",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              formateDated(item['isoDate']),
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
