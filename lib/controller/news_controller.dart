import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class NewsController extends GetxController {
  var url = 'https://berita-indo-api.vercel.app/v1/cnn-news/'.obs;

  var isTheme = false.obs;
  var search = ''.obs;
  var bookMarks = <Map<String, dynamic>>[].obs;

  var isLoading = true.obs;
  var newsList = <Map<String, dynamic>>[].obs;
  var selectedCategory = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getNews();
  }

  Future<void> getNews() async {
    try {
      isLoading(true);
      final response = await http.get(Uri.parse(url.value));
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        final data = json['data'] as List;
        newsList.value = data.map((e) => e as Map<String, dynamic>).toList();
      } else {
        throw Exception('Failed to load news');
      }
    } finally {
      isLoading(false);
    }
  }

  // ambil berita detail (kalau API support detail)
  Future<Map<String, dynamic>> getDetail(int number) async {
    final response = await http.get(Uri.parse(url.value + number.toString()));

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return json;
    } else {
      throw Exception('Failed to load news');
    }
  }

  // filter hanya berdasarkan search (bukan kategori lagi)
  List<Map<String, dynamic>> get filteredNews {
    return newsList.where((item) {
      final title = (item['title'] ?? '').toString().toLowerCase();
      return title.contains(search.value.toLowerCase());
    }).toList();
  }

  // ganti kategori sesuai endpoint API CNN
  void changeCategory(String type) {
    selectedCategory.value = type;

    if (type.isEmpty) {
      url.value = 'https://berita-indo-api.vercel.app/v1/cnn-news/';
    } else {
      url.value = 'https://berita-indo-api.vercel.app/v1/cnn-news/$type';
    }

    getNews();
  }

  void changeTheme() {
    isTheme.value = !isTheme.value;
    if (isTheme.value) {
      Get.changeTheme(ThemeData.dark());
    } else {
      Get.changeTheme(ThemeData.light());
    }
  }

  // void addBookmarks(Map<String, dynamic> news) {
  //   if (!bookMarks.contains(news)) {
  //     bookMarks.add(news);
  //   }
  // }

  // void removeBookmark(Map<String, dynamic> news) {
  //   bookMarks.remove(news);
  // }

  // bool isBookmark(Map<String, dynamic> news) {
  //   return bookMarks.contains(news);
  // }
}
