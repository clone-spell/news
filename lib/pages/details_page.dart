import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news/models/news.dart';

class DetailsPage extends StatelessWidget {
  final Article article;
  const DetailsPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Details'),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.bookmark_outline)),
        ],
      ),
      body: _buildUI(context),
    );
  }

  Widget _buildUI(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Padding(
        padding: EdgeInsets.all(MediaQuery.widthOf(context) * .02),
        child: Column(
          spacing: 18,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //image
            SizedBox(
              width: MediaQuery.widthOf(context),
              height: MediaQuery.heightOf(context) * .3,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: article.urlToImage.isNotEmpty
                    ? Image.network(
                        article.urlToImage,
                        fit: BoxFit.cover,
                        // Handles 404s or dead links
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey[300],
                          child: const Icon(Icons.broken_image),
                        ),
                        // Handles the "loading" phase
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: SizedBox(
                              width: 10,
                              height: 10,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        },
                      )
                    : Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported),
                      ),
              ),
            ),
            //author
            if (article.author != null && article.author!.isNotEmpty)
              Text('Author: ${article.author}'),
            //title
            Text(
              article.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              textAlign: TextAlign.justify,
            ),
            //description
            Text(article.description, textAlign: TextAlign.justify),
            //source
            Text('Source: ${article.source.name}'),
            //published datetime
            Text(
              'Published At: ${DateFormat('dd MMM, yyyy HH:mm').format(article.publishedAt)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
