class CategoryModel {
  final int id;
  final String name;

  CategoryModel({required this.id, required this.name});

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      CategoryModel(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};

  List<CategoryModel> categoryListFromJson(Object? json){
    if(json is List){
      return json.map((item) => CategoryModel.fromJson(item as Map<String, dynamic>)).toList();
    }
    return [];
  }
}
