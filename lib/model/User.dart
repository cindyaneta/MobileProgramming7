class User {
  int? id;
  String? name;
  String? telepon;
  String? deskripsi;

  userMap() {
    var mapping = <String, dynamic>{};
    mapping['id'] = id;
    mapping['name'] = name!;
    mapping['telepon'] = telepon!;
    mapping['deskripsi'] = deskripsi!;
    return mapping;
  }
}
