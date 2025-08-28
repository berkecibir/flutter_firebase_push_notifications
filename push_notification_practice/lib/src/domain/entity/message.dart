class MessageEntity {
  final String? id;
  final String? title;
  final String? body;
  final Map<String, dynamic>? data;

  MessageEntity({this.id, this.title, this.body, this.data});

  factory MessageEntity.fromMap(Map<String, dynamic> map) {
    return MessageEntity(
      id: map['id'] as String?,
      title: map['title'] as String?,
      body: map['body'] as String?,
      data: map['data'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'body': body, 'data': data};
  }
}
