class Hall {
  final String id;
  final String name;
  final int capacity;
  final List<String> facilities;
  final List<String> bookedSlots;

  Hall({
    required this.id,
    required this.name,
    required this.capacity,
    required this.facilities,
    this.bookedSlots = const [],
  });

  bool isAvailable(String timeSlot) {
    return !bookedSlots.contains(timeSlot);
  }

  Hall copyWith({
    String? id,
    String? name,
    int? capacity,
    List<String>? facilities,
    List<String>? bookedSlots,
  }) {
    return Hall(
      id: id ?? this.id,
      name: name ?? this.name,
      capacity: capacity ?? this.capacity,
      facilities: facilities ?? this.facilities,
      bookedSlots: bookedSlots ?? this.bookedSlots,
    );
  }
}
