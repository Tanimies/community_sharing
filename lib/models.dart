library;

enum ItemCategory {
  clothes,
  utensils,
  books,
  other;

  String get displayName {
    switch (this) {
      case ItemCategory.clothes:
        return 'Clothes';
      case ItemCategory.utensils:
        return 'Utensils';
      case ItemCategory.books:
        return 'Books';
      case ItemCategory.other:
        return 'Other';
    }
  }

  String get emoji {
    switch (this) {
      case ItemCategory.clothes:
        return '👚';
      case ItemCategory.utensils:
        return '🍳';
      case ItemCategory.books:
        return '📚';
      case ItemCategory.other:
        return '🧸';
    }
  }
}

class Item {
  final String id;
  final String name;
  final ItemCategory category;
  final String description;
  final String condition;
  final String donorId;
  final String donorName;
  final String donorContact;
  final String location;
  final String datePosted;

  String status;
  int requestCount;

  Item({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.condition,
    required this.donorId,
    required this.donorName,
    required this.donorContact,
    required this.location,
    required this.datePosted,
    required this.status,
    this.requestCount = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category.name,
      'description': description,
      'condition': condition,
      'donorId': donorId,
      'donorName': donorName,
      'donorContact': donorContact,
      'location': location,
      'datePosted': datePosted,
      'status': status,
      'requestCount': requestCount,
    };
  }

  factory Item.fromJson(
    Map<String, dynamic> json,
  ) {
    return Item(
      id: json['id'],
      name: json['name'],
      category: ItemCategory.values.firstWhere(
        (e) => e.name == json['category'],
      ),
      description: json['description'],
      condition: json['condition'],
      donorId: json['donorId'],
      donorName: json['donorName'],
      donorContact: json['donorContact'],
      location: json['location'],
      datePosted: json['datePosted'],
      status: json['status'],
      requestCount: json['requestCount'] ?? 0,
    );
  }

  Item copyWith({
    String? status,
    int? requestCount,
  }) {
    return Item(
      id: id,
      name: name,
      category: category,
      description: description,
      condition: condition,
      donorId: donorId,
      donorName: donorName,
      donorContact: donorContact,
      location: location,
      datePosted: datePosted,
      status: status ?? this.status,
      requestCount: requestCount ?? this.requestCount,
    );
  }
}

class RequestItem {
  final String id;
  final String itemId;
  final String itemName;
  final ItemCategory itemCategory;
  final String donorId;
  final String donorName;
  final String receiverId;
  final String receiverName;
  final String receiverContact;
  final String message;

  String status;
  final String dateRequested;

  String? pickupInstructions;

  RequestItem({
    required this.id,
    required this.itemId,
    required this.itemName,
    required this.itemCategory,
    required this.donorId,
    required this.donorName,
    required this.receiverId,
    required this.receiverName,
    required this.receiverContact,
    required this.message,
    required this.status,
    required this.dateRequested,
    this.pickupInstructions,
  });
}

class Message {
  final String id;
  final String requestId;
  final String senderId;
  final String text;
  final String timestamp;

  Message({
    required this.id,
    required this.requestId,
    required this.senderId,
    required this.text,
    required this.timestamp,
  });
}

class UserProfile {
  final String id;
  final String name;
  final String contact;
  final String role;
  final int points;
  final String location;

  UserProfile({
    required this.id,
    required this.name,
    required this.contact,
    required this.role,
    required this.points,
    required this.location,
  });

  UserProfile copyWith({
    int? points,
  }) {
    return UserProfile(
      id: id,
      name: name,
      contact: contact,
      role: role,
      points: points ?? this.points,
      location: location,
    );
  }
}

extension RequestItemJson on RequestItem {
  Map<String,dynamic> toJson()=>{'id':id,'itemId':itemId,'itemName':itemName,'itemCategory':itemCategory.name,'donorId':donorId,'donorName':donorName,'receiverId':receiverId,'receiverName':receiverName,'receiverContact':receiverContact,'message':message,'status':status,'dateRequested':dateRequested,'pickupInstructions':pickupInstructions};
  static RequestItem fromJson(Map<String,dynamic> j)=>RequestItem(id:j['id'],itemId:j['itemId'],itemName:j['itemName'],itemCategory:ItemCategory.values.firstWhere((e)=>e.name==j['itemCategory']),donorId:j['donorId'],donorName:j['donorName'],receiverId:j['receiverId'],receiverName:j['receiverName'],receiverContact:j['receiverContact'],message:j['message'],status:j['status'],dateRequested:j['dateRequested'],pickupInstructions:j['pickupInstructions']);
}
extension MessageJson on Message {
  Map<String,dynamic> toJson()=>{'id':id,'requestId':requestId,'senderId':senderId,'text':text,'timestamp':timestamp};
  static Message fromJson(Map<String,dynamic> j)=>Message(id:j['id'],requestId:j['requestId'],senderId:j['senderId'],text:j['text'],timestamp:j['timestamp']);
}
extension UserProfileJson on UserProfile {
  Map<String,dynamic> toJson()=>{'id':id,'name':name,'contact':contact,'role':role,'points':points,'location':location};
  static UserProfile fromJson(Map<String,dynamic> j)=>UserProfile(id:j['id'],name:j['name'],contact:j['contact'],role:j['role'],points:j['points'],location:j['location']);
}
