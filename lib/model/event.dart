class Event {
  //todo collectionName
  static String collectionName = 'Events';
  String id;
  String eventName;
  String eventImage;
  String title;
  String description;
  String eventTime;
  DateTime eventDateTime;
  bool isFavorite;

  Event({
    this.id = '',
    required this.eventName,
    required this.title,
    required this.description,
    required this.eventImage,
    required this.eventDateTime,
    required this.eventTime,
    this.isFavorite = false,
  });

  //todo object=>json
  Map<String, dynamic> toFireStore() {
    return {
      'id': id,
      'event_name': eventName,
      'event_image': eventImage,
      'event_time': eventTime,
      'event_date_time': eventDateTime.millisecondsSinceEpoch,
      'title': title,
      'description': description,
      'is_favorite': isFavorite,
    };
  }

  //todo json=>object
  Event.fromFireStore(Map<String, dynamic> data)
    : this(
        id: data['id'],
        title: data['title'],
        description: data['description'],
        eventImage: data['event_image'],
        eventName: data['event_name'],
        eventDateTime: DateTime.fromMillisecondsSinceEpoch(
          data['event_date_time'],
        ),
        eventTime: data['event_time'],
        isFavorite: data['is_favorite'],
      );
}
