class Conversation {
  final String id;
  final List<String> participants;
  final String? timber;
  final String? timberTitle;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;
  final DateTime createdAt;

  Conversation({
    required this.id,
    required this.participants,
    this.timber,
    this.timberTitle,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    required this.createdAt,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id']?.toString() ?? '',
      participants: (json['participants'] as List).map((p) => p.toString()).toList(),
      timber: json['timber']?.toString(),
      timberTitle: json['timber_title'],
      lastMessage: json['last_message'] ?? '',
      lastMessageTime: DateTime.parse(json['last_message_time'] ?? DateTime.now().toIso8601String()),
      unreadCount: json['unread_count'] ?? 0,
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
    );
  }
}

class Message {
  final String id;
  final String conversation;
  final String sender;
  final String senderName;
  final String messageType;
  final String? text;
  final String? fileUrl;
  final String? fileName;
  final Map<String, dynamic>? offerData;
  final bool isRead;
  final DateTime createdAt;

  Message({
    required this.id,
    required this.conversation,
    required this.sender,
    required this.senderName,
    required this.messageType,
    this.text,
    this.fileUrl,
    this.fileName,
    this.offerData,
    this.isRead = false,
    required this.createdAt,
  });

  bool get isTextMessage => messageType == 'text';
  bool get isImageMessage => messageType == 'image';
  bool get isFileMessage => messageType == 'file';
  bool get isOfferMessage => messageType == 'offer';

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id']?.toString() ?? '',
      conversation: json['conversation']?.toString() ?? '',
      sender: json['sender']?.toString() ?? '',
      senderName: json['sender_name'] ?? '',
      messageType: json['message_type'] ?? 'text',
      text: json['text'],
      fileUrl: json['file_url'],
      fileName: json['file_name'],
      offerData: json['offer_data'],
      isRead: json['is_read'] ?? false,
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'conversation': conversation,
      'message_type': messageType,
      'text': text,
      'file_url': fileUrl,
      'file_name': fileName,
      'offer_data': offerData,
    };
  }
}
