class ModelUsers {
  static String collectionName = 'Users';
  String id;
  String name;
  String email;

  ModelUsers({required this.id, required this.name, required this.email});

  //todo object=>jason
  Map<String, dynamic> toFireStore() {
    return {'id': id, 'name': name, 'email': email};
  }

  //todo jason=>object
  ModelUsers.fromFireStore(Map<String, dynamic> data)
    : this(id: data['id'], name: data['name'], email: data['email']);
}
