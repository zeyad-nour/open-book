import 'package:dio/dio.dart';

class StoryData {
  final String Imageconver;
  final String nameStory;
  StoryData({required this.Imageconver, required this.nameStory});
}

class BookModel {
  final String title;
  final String thumbnail;
  final String previewLink;

  BookModel({
    required this.title,
    required this.thumbnail,
    required this.previewLink,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      title: json['volumeInfo']['title'] ?? "No Title",
      thumbnail: json['volumeInfo']['imageLinks']?['thumbnail'] ?? "",
      previewLink: json['volumeInfo']['previewLink'] ?? '',
    );
  }
}

class BookService {
  final Dio dio = Dio();

  Future<List<BookModel>> fetchBooks(String query) async {
    final response = await dio.get(
      'https://www.googleapis.com/books/v1/volumes',
      queryParameters: {'q': query},
    );

    List<BookModel> books = [];
    for (var item in response.data['items']) {
      books.add(BookModel.fromJson(item));
    }

    return books;
  }
}
