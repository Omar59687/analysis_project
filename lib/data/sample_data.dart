import '../models/book.dart';
import '../models/hall.dart';

class SampleData {
  static List<Book> books = [
    Book(
      id: '1',
      title: 'Flutter Complete Guide',
      author: 'John Smith',
      category: 'Programming',
      isAvailable: true,
    ),
    Book(
      id: '2',
      title: 'Dart Programming Language',
      author: 'Jane Doe',
      category: 'Programming',
      isAvailable: true,
    ),
    Book(
      id: '3',
      title: 'Mobile App Development',
      author: 'Robert Johnson',
      category: 'Technology',
      isAvailable: false,
    ),
    Book(
      id: '4',
      title: 'Clean Code',
      author: 'Robert Martin',
      category: 'Programming',
      isAvailable: true,
    ),
    Book(
      id: '5',
      title: 'The Pragmatic Programmer',
      author: 'Andrew Hunt',
      category: 'Programming',
      isAvailable: true,
    ),
    Book(
      id: '6',
      title: 'Introduction to Algorithms',
      author: 'Thomas Cormen',
      category: 'Computer Science',
      isAvailable: false,
    ),
    Book(
      id: '7',
      title: 'Design Patterns',
      author: 'Gang of Four',
      category: 'Software Engineering',
      isAvailable: true,
    ),
    Book(
      id: '8',
      title: 'To Kill a Mockingbird',
      author: 'Harper Lee',
      category: 'Fiction',
      isAvailable: true,
    ),
    Book(
      id: '9',
      title: '1984',
      author: 'George Orwell',
      category: 'Fiction',
      isAvailable: true,
    ),
    Book(
      id: '10',
      title: 'The Great Gatsby',
      author: 'F. Scott Fitzgerald',
      category: 'Fiction',
      isAvailable: false,
    ),
  ];

  static List<Hall> halls = [
    Hall(
      id: '1',
      name: 'American Corner',
      capacity: 50,
      facilities: ['Projector', 'Wi-Fi', 'Whiteboard', 'Sound System'],
      bookedSlots: ['2025-12-05 10:00', '2025-12-05 14:00'],
    ),
    Hall(
      id: '2',
      name: 'Prince Hasan Corner',
      capacity: 30,
      facilities: ['Projector', 'Wi-Fi', 'Whiteboard'],
      bookedSlots: ['2025-12-05 09:00'],
    ),
    Hall(
      id: '3',
      name: 'Main Reading Hall',
      capacity: 100,
      facilities: ['Wi-Fi', 'Study Desks'],
      bookedSlots: [],
    ),
    Hall(
      id: '4',
      name: 'Conference Room A',
      capacity: 25,
      facilities: ['Projector', 'Wi-Fi', 'Whiteboard', 'Video Conference'],
      bookedSlots: ['2025-12-05 11:00', '2025-12-05 15:00'],
    ),
    Hall(
      id: '5',
      name: 'Conference Room B',
      capacity: 20,
      facilities: ['Projector', 'Wi-Fi', 'Whiteboard'],
      bookedSlots: [],
    ),
  ];

  static List<String> timeSlots = [
    '09:00',
    '10:00',
    '11:00',
    '12:00',
    '13:00',
    '14:00',
    '15:00',
    '16:00',
    '17:00',
  ];
}
