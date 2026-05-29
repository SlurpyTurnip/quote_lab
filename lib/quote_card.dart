import 'package:flutter/material.dart';
import 'quote.dart';
import 'package:intl/intl.dart';

class QuoteCard extends StatelessWidget {
  final Quote quote;
  final Function() like;

  const QuoteCard({
    super.key,
    required this.quote,
    required this.like,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: getCategoryColor(quote.category),
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[

            Text(
              quote.text,
              style: TextStyle(
                fontSize: 18.0,
                color: Colors.grey[600],
              ),
            ),

            const SizedBox(height: 6.0),

            Text(
              quote.author,
              style: TextStyle(
                fontSize: 14.0,
                color: Colors.grey[800],
              ),
            ),

            const SizedBox(height: 8),

            Chip(
              label: Text(quote.category),
            ),

            Text(
              DateFormat('MMM d, yyyy').format(quote.createdAt),
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),

            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.thumb_up),
                  onPressed: like,
                ),
                Text('${quote.likes}'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color getCategoryColor(String category) {
  switch (category.toLowerCase()) {
    case 'inspiration':
      return Colors.blue.withOpacity(0.2);
    case 'humor':
      return Colors.red.withOpacity(0.2);
    case 'philosophical':
      return Colors.purple.withOpacity(0.2);
    default:
      return Colors.grey.withOpacity(0.1);
  }
}
}