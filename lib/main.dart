import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<List<News>> newsList() async {
  final url = "https://newsdata.io/api/1/latest?apikey=pub_4fe145b0b0784fe8952f62d07a7dbc9e&q=england";
  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    final List articles = data['results'];

    return articles.map((item) => News(
      title: item['title'] ?? "No title",
      description: item['description'] ?? "No description",
      imageUrl: item['image_url'] ?? "https://via.placeholder.com/150",
      source: item['source_name'] ?? "Unknown",
      pubDate: item['pubDate'] ?? "",
    )).toList();
  } else {
    throw Exception("Failed to load news");
  }
}

void main() {
  runApp(NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App',
      home: Scaffold(
        appBar: AppBar(
          title: Text('News'),
          backgroundColor: Colors.blueGrey,
        ),
        body: FutureBuilder<List<News>>(
          future: newsList(), // call the Future function
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());// show loading
            } else if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text("No news found"));
            } else {
              final news = snapshot.data!; // the actual List<News>
              return ListView.builder(
                itemCount: news.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.white30,
                    child: Column(
                      children: [
                        Text(news[index].title,
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                        Text(news[index].description),
                        Image.network(
                          news[index].imageUrl,
                          errorBuilder: (context, error, stackTrace){
                            return Text("Picha haipo", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),);
                          },

                          // width: 200,
                          // height: 200,
                        ),
                        Text("${news[index].source} | ${news[index].pubDate}",
                            style: TextStyle(color: Colors.blueGrey)),
                      ],
                    ),
                  );
                },
              );
            }
          },
        ),


      ),
    );
  }
}

class News {
  final String title;
  final String description;
  final String imageUrl;
  final String source;
  final String pubDate;

  News({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.source,
    required this.pubDate,
  });
}
