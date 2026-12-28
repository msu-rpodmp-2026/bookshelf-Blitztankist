import 'package:flutter/material.dart';
import '../models/book.dart';

class BookCard extends StatelessWidget {
  final VoidCallback onTap;
  final Book book;

  const BookCard({super.key, required this.onTap, required this.book});

  Widget _cover(BuildContext context) {
    final coverUrl = book.coverUrl;
    if (coverUrl == null) {
      return Container(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        alignment: Alignment.center,
        child: const Icon(Icons.menu_book),
      );
    }
    return Image.network(coverUrl, fit: BoxFit.cover);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: SizedBox(width: 56, height: 84, child: _cover(context)),
            ),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(book.title,
                      style: theme.textTheme.titleMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  Text(book.author, style: theme.textTheme.bodySmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text('${book.year}'),
                      ),
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text(book.status.label),
                      ),
                    ],
                  ),
                ])),
          ]),
        ),
      ),
    );
  }
}
