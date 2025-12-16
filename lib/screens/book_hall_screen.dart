import 'package:flutter/material.dart';
import '../models/hall.dart';
import '../data/sample_data.dart';

class BookHallScreen extends StatefulWidget {
  const BookHallScreen({super.key});

  @override
  State<BookHallScreen> createState() => _BookHallScreenState();
}

class _BookHallScreenState extends State<BookHallScreen> {
  Hall? _selectedHall;
  String? _selectedTimeSlot;
  String? _selectedDate;
  final Map<String, List<String>> _bookings = {};

  void _selectHall(Hall hall) {
    setState(() {
      _selectedHall = hall;
      _selectedTimeSlot = null;
    });
  }

  void _selectDate(String date) {
    setState(() {
      _selectedDate = date;
      _selectedTimeSlot = null;
    });
  }

  void _bookHall() {
    if (_selectedHall == null ||
        _selectedTimeSlot == null ||
        _selectedDate == null) {
      return;
    }

    final bookingKey = '${_selectedDate} ${_selectedTimeSlot}';

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Booking'),
          content: Text(
            'Book ${_selectedHall!.name} on $_selectedDate at $_selectedTimeSlot?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                setState(() {
                  if (_bookings[_selectedHall!.id] == null) {
                    _bookings[_selectedHall!.id] = [];
                  }
                  _bookings[_selectedHall!.id]!.add(bookingKey);
                });
                Navigator.pop(context);
                _showSuccessDialog();
              },
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 48,
          ),
          title: const Text('Booking Confirmed'),
          content: Text(
            'You have successfully booked ${_selectedHall!.name}\n\nDate: $_selectedDate\nTime: $_selectedTimeSlot\n\nPlease arrive 15 minutes early.',
          ),
          actions: [
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _selectedHall = null;
                  _selectedTimeSlot = null;
                  _selectedDate = null;
                });
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  bool _isTimeSlotBooked(Hall hall, String timeSlot) {
    if (_selectedDate == null) return false;
    final bookingKey = '$_selectedDate $timeSlot';
    return hall.bookedSlots.contains(bookingKey) ||
        (_bookings[hall.id]?.contains(bookingKey) ?? false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book a Hall'),
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Select a Date',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  _buildDateSelector(),
                  const SizedBox(height: 24),
                  Text(
                    'Select a Hall',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  ...SampleData.halls.map((hall) => _buildHallCard(hall)),
                  if (_selectedHall != null && _selectedDate != null) ...[
                    const SizedBox(height: 24),
                    Text(
                      'Select Time Slot',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    _buildTimeSlotSelector(),
                  ],
                ],
              ),
            ),
          ),
          if (_selectedHall != null &&
              _selectedTimeSlot != null &&
              _selectedDate != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: FilledButton.icon(
                onPressed: _bookHall,
                icon: const Icon(Icons.check),
                label: const Text('Confirm Booking'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDateSelector() {
    final today = DateTime.now();
    final dates = List.generate(7, (index) {
      final date = today.add(Duration(days: index));
      return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    });

    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        itemBuilder: (context, index) {
          final date = dates[index];
          final dateObj = DateTime.parse(date);
          final isSelected = _selectedDate == date;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () => _selectDate(date),
              child: Container(
                width: 70,
                decoration: BoxDecoration(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey[300]!,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      [
                        'Sun',
                        'Mon',
                        'Tue',
                        'Wed',
                        'Thu',
                        'Fri',
                        'Sat'
                      ][dateObj.weekday % 7],
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.grey[700],
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dateObj.day.toString(),
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      [
                        'Jan',
                        'Feb',
                        'Mar',
                        'Apr',
                        'May',
                        'Jun',
                        'Jul',
                        'Aug',
                        'Sep',
                        'Oct',
                        'Nov',
                        'Dec'
                      ][dateObj.month - 1],
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.grey[700],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHallCard(Hall hall) {
    final isSelected = _selectedHall?.id == hall.id;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: isSelected ? Theme.of(context).colorScheme.primaryContainer : null,
      child: InkWell(
        onTap: _selectedDate != null ? () => _selectHall(hall) : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.meeting_room,
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey[700],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      hall.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : null,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Icon(
                      Icons.check_circle,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.people, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Capacity: ${hall.capacity}',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: hall.facilities.map((facility) {
                  return Chip(
                    label: Text(
                      facility,
                      style: const TextStyle(fontSize: 12),
                    ),
                    backgroundColor: Colors.blue[50],
                    side: BorderSide.none,
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSlotSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: SampleData.timeSlots.map((timeSlot) {
        final isBooked = _isTimeSlotBooked(_selectedHall!, timeSlot);
        final isSelected = _selectedTimeSlot == timeSlot;

        return ChoiceChip(
          label: Text(timeSlot),
          selected: isSelected,
          onSelected: isBooked
              ? null
              : (selected) {
                  setState(() {
                    _selectedTimeSlot = selected ? timeSlot : null;
                  });
                },
          backgroundColor: isBooked ? Colors.grey[200] : null,
          selectedColor: Theme.of(context).colorScheme.primary,
          labelStyle: TextStyle(
            color: isBooked
                ? Colors.grey[500]
                : isSelected
                    ? Colors.white
                    : null,
          ),
          avatar: isBooked
              ? Icon(Icons.block, size: 16, color: Colors.grey[500])
              : null,
        );
      }).toList(),
    );
  }
}
