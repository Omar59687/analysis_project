## Library System App - Quick Reference Guide

### Navigation Flow
```
Home Screen
    │
    ├── Search Books Screen
    │   └── Real-time search with filtering
    │
    ├── Reserve Book Screen
    │   └── List of available books → Confirmation → Success
    │
    ├── Suggest Book Screen
    │   └── Form (Title, Author, Reason) → Submit → Success
    │
    └── Book Hall Screen
        └── Select Date → Select Hall → Select Time → Confirm → Success
```

### Key Components by Screen

#### 1. Home Screen
- Grid layout with 4 menu cards
- Navigation to all main features
- Clean, modern design

#### 2. Search Books Screen
- TextField with search icon
- Clear button for quick reset
- ListView of search results
- Availability chips (Available/Unavailable)
- Empty state when no results

#### 3. Reserve Book Screen
- ListView of available books only
- Reserve button on each card
- Confirmation dialog
- Success dialog with pickup instructions
- Reserved status tracking

#### 4. Suggest Book Screen
- Form with 3 fields (all required):
  * Book Title
  * Author
  * Reason (min 10 chars)
- Submit and Clear buttons
- Form validation
- List of submitted suggestions below

#### 5. Book Hall Screen
- Date selector (horizontal scroll, next 7 days)
- Hall cards with facilities and capacity
- Time slot chips (booked slots disabled)
- Bottom confirmation button
- Multi-step booking process

### Sample Data Available

**Books (10 total):**
- Flutter Complete Guide
- Dart Programming Language
- Mobile App Development
- Clean Code
- The Pragmatic Programmer
- Introduction to Algorithms
- Design Patterns
- To Kill a Mockingbird
- 1984
- The Great Gatsby

**Halls (5 total):**
- American Corner (50 capacity)
- Prince Hasan Corner (30 capacity)
- Main Reading Hall (100 capacity)
- Conference Room A (25 capacity)
- Conference Room B (20 capacity)

**Time Slots:**
09:00, 10:00, 11:00, 12:00, 13:00, 14:00, 15:00, 16:00, 17:00

### Color Scheme
- Primary: Indigo
- Search: Blue
- Reserve: Green
- Suggest: Orange
- Book Hall: Purple

### Widget Highlights
- **Cards**: Elevated, rounded corners (12px radius)
- **Buttons**: FilledButton, OutlinedButton, TextButton
- **Chips**: For status, categories, facilities
- **CircleAvatar**: For book/hall icons
- **AlertDialog**: For confirmations
- **ChoiceChip**: For time slot selection
- **Form validation**: Real-time feedback
