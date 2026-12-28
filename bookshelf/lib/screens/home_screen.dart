import 'package:flutter/material.dart';

import '../models/book.dart';
import '../screens/detail_screen.dart';
import '../widgets/book_card.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  const HomeScreen({super.key, required this.onToggleTheme});

  List<Book> get _demoBooks => [
        Book(
          title: 'Этюд в багровых тонах',
          author: 'А. К. Дойл',
          year: 2017,
          pages: 448,
          genres: {'детектив'},
          status: ReadingStatus.finished,
        ),
        Book(
          title: 'На западном фронте без перемен',
          author: 'Э. М. Ремарк',
          year: 2023,
          pages: 256,
          genres: {'роман'},
          status: ReadingStatus.planned,
        ),
        Book(
          title: 'Преступление и наказание',
          author: 'Ф. М. Достоевский',
          year: 2019,
          pages: 608,
          genres: {'роман'},
          status: ReadingStatus.finished,
        ),
        Book(
          title: 'Японские мифы: от кицунэ и ёкаев до "звонка" и "наруто"',
          author: 'Д. Фридман',
          year: 2022,
          pages: 272,
          genres: {'Научно-популярная литература'},
          status: ReadingStatus.finished,
        ),
        Book(
          title: 'Мастер и Маргарита',
          author: 'М. А. Булгаков',
          year: 2012,
          pages: 480,
          genres: {'роман'},
          status: ReadingStatus.planned,
        ),
        Book(
          title: 'Крещение огнем',
          author: 'А. Сапковский',
          year: 2025,
          pages: 384,
          genres: {'фэнтези'},
          status: ReadingStatus.finished,
        ),
        Book(
          title: 'Трудно быть богом',
          author: 'А. и Б. Стругацкие',
          year: 2019,
          pages: 256,
          genres: {'фантастика'},
          status: ReadingStatus.finished,
        ),
        Book(
          title: 'Галлюцинации',
          author: 'Оливер Сакс',
          year: 2026,
          pages: 416,
          genres: {'Научно-популярная литература'},
          status: ReadingStatus.finished,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final books = _demoBooks;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Моя библиотека'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            tooltip: 'Светлая / тёмная тема',
            onPressed: onToggleTheme,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: Text('Книг: ${books.length}')),
          ),
        ],
      ),
      body: books.isEmpty
          ? const Center(child: Text('Каталог пуст'))
          : ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) => BookCard(
                book: books[index],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(book: books[index]),
                  ),
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Скоро будет')));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
