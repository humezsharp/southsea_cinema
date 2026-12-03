
class OrderRecord{
  
  final int? id;
  final String synopsis;
  final int bookingNumber;
  final String screenTime;
  final double ticketPrice; 

  const OrderRecord({
    this.id,
    required this.synopsis,
    required this.bookingNumber,
    required this.ticketPrice, 
    required this.screenTime,
  });

  Map<String, Object?> toMap() {
    final Map<String, Object?> data = <String, Object?>{
        'id': id,
        'synopsis': synopsis,
        'booking_number': bookingNumber,
        'ticket_price': ticketPrice,
        'screen_time': screenTime,
    };
    if (id != null) {
      data['id'] = id;
    }
    return data;
  }

  factory OrderRecord.fromMap(Map<String, Object?> map) {
    final int id = map['id'] as int;
    final String synopsis = map['synopsis'] as String;
    final int bookingNumber = map['booking_number'] as int;
    final String screenTime = map['screen_time'] as String;
    final double ticketPrice = map['ticket_price'] as double; 

    return OrderRecord(
      id: map['id'] as int?,
      synopsis: synopsis, 
      bookingNumber: bookingNumber, 
      ticketPrice: ticketPrice, 
      screenTime: screenTime
    );
  }
}