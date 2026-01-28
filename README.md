# newsapp

A Flutter news application that fetches and displays the latest news articles.

## What's in main.dart

The main.dart file implements a News App with the following functionality:

- **newsList()**: An async function that fetches news articles from the NewsData.io API. It queries articles related to "england" and parses the JSON response to extract title, description, image URL, source, and publication date.

- **NewsApp**: The main widget that sets up a MaterialApp with a Scaffold containing an AppBar and a body built with FutureBuilder.

- **FutureBuilder**: Handles the asynchronous data loading states:
  - Shows a loading spinner while fetching data
  - Displays an error message if the request fails
  - Shows "No news found" if the list is empty
  - Renders a ListView of news articles on success

- **News Cards**: Each news article is displayed as a Card with:
  - Bold title
  - Description text
  - Article image (with a fallback message if the image fails to load)
  - Source and publication date

- **News Model**: A simple class that represents a news article with properties for title, description, imageUrl, source, and pubDate.

## Getting Started

This project is built with Flutter. To run it:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
