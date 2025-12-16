class Book {
  final String id;
  final String title;
  final String author;
  final String category;
  final bool isAvailable;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    this.isAvailable = true,
  });

  Book copyWith({
    String? id,
    String? title,
    String? author,
    String? category,
    bool? isAvailable,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      category: category ?? this.category,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}
