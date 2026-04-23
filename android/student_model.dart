class Student {
  String id;
  String name;
  int marks;

  Student({required this.id, required this.name, required this.marks});

  // Convert Firestore document to Student Object
  factory Student.fromMap(Map<String, dynamic> data, String id) {
    return Student(id: id, name: data['name'] ?? '', marks: data['marks'] ?? 0);
  }

  // Convert Student Object to Map for Firestore
  Map<String, dynamic> toMap() {
    return {'name': name, 'marks': marks};
  }
}
