class Note {
  int? id;
  String title, description, date;
  List<String> images;

  Note({
    this.id,
    required this.title,
    required this.description,
    required this.images,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'description': description,
    'date': date,
    'images': images.join(','),
  };

  factory Note.fromMap(Map<String, dynamic> m) => Note(
    id: m['id'],
    title: m['title'],
    description: m['description'],
    date: m['date'],
    images: m['images'] != null && m['images'] != '' ? m['images'].split(',') : [],
  );
}
class Profile {
  final int id;
  final String name;
  final String email;
  final String? imagePath;

  Profile({
    this.id = 1,
    required this.name,
    required this.email,
    this.imagePath,
  });

  factory Profile.fromMap(Map<String, dynamic> map) {
    return Profile(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      imagePath: map['imagePath'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'imagePath': imagePath,
    };
  }
}
