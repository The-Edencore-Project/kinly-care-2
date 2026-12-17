class Circle {
  final String code;
  final String name;
  final int createdAt;

  const Circle({
    required this.code,
    required this.name,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'code': code,
        'name': name,
        'created_at': createdAt,
      };

  factory Circle.fromMap(Map<String, dynamic> map) => Circle(
        code: map['code'] as String,
        name: map['name'] as String,
        createdAt: map['created_at'] as int,
      );
}