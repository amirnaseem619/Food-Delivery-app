class Food {
  final String img;
  final String name;

  const Food({
    required this.img,
    required this.name,
  });

  factory Food.fromJson(Map<String, dynamic> json) => Food(
    img: json['img'] as String,
    name: json['name'] as String,
  );

  Map<String, dynamic> toJson() => {
    'img': img,
    'name': name,
  };
}