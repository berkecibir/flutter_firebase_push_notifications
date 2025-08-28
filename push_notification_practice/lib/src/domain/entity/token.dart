class TokenEntity {
  final String? token;

  TokenEntity({this.token});

  factory TokenEntity.fromMap(Map<String, dynamic> map) {
    return TokenEntity(token: map['token'] as String?);
  }

  Map<String, dynamic> toMap() {
    return {'token': token};
  }
}
