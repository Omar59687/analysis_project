# Library System Mobile App

A simple and user-friendly library management mobile application built with Flutter.

## Features

### 1. 🔍 Search for Books
- Search books by title, author, or keyword
- Real-time search results
- View book availability status
- Display book categories

### 2. 📚 Reserve Books
- Browse available books
- One-click reservation
- Confirmation dialog for safety
- Track reserved books
- Success notification with pickup instructions

### 3. 💡 Suggest Books for Purchase
- Submit book suggestions to the library
- Form validation for quality input
- Required fields: title, author, and reason
- View your submitted suggestions
- Success confirmation

### 4. 🏛️ Book Halls for Events
- Browse available halls:
  - American Corner
  - Prince Hasan Corner
  - Main Reading Hall
  - Conference Rooms A & B
- Select date from next 7 days
- Choose from multiple time slots (9:00 AM - 5:00 PM)
- View hall facilities and capacity
- Real-time availability checking
- Booking confirmation

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── book.dart                      # Book data model
│   ├── hall.dart                      # Hall data model
│   └── book_suggestion.dart           # Book suggestion model
├── data/
│   └── sample_data.dart               # Placeholder data
└── screens/
    ├── home_screen.dart               # Main dashboard
    ├── search_books_screen.dart       # Book search
    ├── reserve_book_screen.dart       # Book reservation
    ├── suggest_book_screen.dart       # Book suggestion form
    └── book_hall_screen.dart          # Hall booking

## Getting Started

### Prerequisites
- Flutter SDK (3.6.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository or navigate to the project directory:
```bash
cd "c:\flutter Projects\Analysis Project\analysis"
```

2. Get Flutter dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Usage

### Home Screen
The home screen displays four main options as cards:
- **Search Books**: Find books in the library
- **Reserve Book**: Reserve available books
- **Suggest Book**: Suggest new books for purchase
- **Book Hall**: Reserve halls for events

### Search Books
1. Tap "Search Books" from home
2. Enter search term (title, author, or keyword)
3. View results with availability status

### Reserve a Book
1. Tap "Reserve Book" from home
2. Browse available books
3. Tap "Reserve" button on desired book
4. Confirm reservation
5. View success message

### Suggest a Book
1. Tap "Suggest Book" from home
2. Fill in the form:
   - Book title
   - Author name
   - Reason for suggestion (minimum 10 characters)
3. Tap "Submit Suggestion"
4. View submitted suggestions at the bottom

### Book a Hall
1. Tap "Book Hall" from home
2. Select a date (next 7 days available)
3. Choose a hall from the list
4. Select an available time slot
5. Tap "Confirm Booking"
6. View confirmation details

## Sample Data

The app includes sample data for demonstration:
- **10 books** across various categories (Programming, Fiction, Computer Science)
- **5 halls** with different capacities and facilities
- **9 time slots** per day (09:00 - 17:00)

## UI/UX Features

- **Material Design 3** with modern aesthetics
- **Indigo color scheme** for professional look
- **Responsive cards and buttons** for better interaction
- **Form validation** for data quality
- **Confirmation dialogs** to prevent accidental actions
- **Visual feedback** with chips, icons, and colors
- **Clean navigation** with back button support

## Future Enhancements

- User authentication and profiles
- Backend integration with real database
- Push notifications for reservations
- QR code for book checkout
- Payment integration for fines
- Reading history tracking
- Book ratings and reviews
- Advanced search filters
- Calendar integration for hall bookings
- Email confirmations

## Technologies Used

- **Flutter**: UI framework
- **Dart**: Programming language
- **Material Design 3**: Design system

## License

This project is a prototype for educational purposes.
