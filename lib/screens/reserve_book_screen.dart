import 'package:flutter/material.dart';
import '../models/book.dart';
import '../data/sample_data.dart';

class ReserveBookScreen extends StatefulWidget {
  const ReserveBookScreen({super.key});

  @override
  State<ReserveBookScreen> createState() => _ReserveBookScreenState();
}

class _ReserveBookScreenState extends State<ReserveBookScreen> {
  List<Book> _availableBooks = [];
  final Set<String> _reservedBooks = {};

  @override
  void initState() {
    super.initState();
    _availableBooks =
        SampleData.books.where((book) => book.isAvailable).toList();
  }

  void _reserveBook(Book book) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Reservation'),
          content: Text(
            'Are you sure you want to reserve "${book.title}"?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                setState(() {
                  _reservedBooks.add(book.id);
                });
                Navigator.pop(context);
                _showSuccessDialog(book);
              },
              child: const Text('Reserve'),
            ),
          ],
        );
      },
    );
  }

  void _showSuccessDialog(Book book) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 48,
          ),
          title: const Text('Reservation Successful'),
          content: Text(
            'You have successfully reserved "${book.title}".\n\nPlease collect your book within 3 days.',
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reserve a Book'),
        elevation: 0,
      ),
      body: _availableBooks.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.book_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No available books',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _availableBooks.length,
              itemBuilder: (context, index) {
                final book = _availableBooks[index];
                final isReserved = _reservedBooks.contains(book.id);

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: const Icon(
                        Icons.book,
                        color: Colors.white,
                      ),
                    ),
                    title: Text(
                      book.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('by ${book.author}'),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.category,
                              size: 14,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              book.category,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: isReserved
                        ? Chip(
                            label: const Text(
                              'Reserved',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            backgroundColor: Colors.green[600],
                            avatar: const Icon(
                              Icons.check_circle,
                              color: Colors.white,
                              size: 18,
                            ),
                          )
                        : FilledButton.icon(
                            onPressed: () => _reserveBook(book),
                            icon: const Icon(Icons.book_online, size: 18),
                            label: const Text('Reserve'),
                          ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}
