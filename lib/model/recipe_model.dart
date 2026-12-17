class RecipeModel {
  int? id;
  String? name;
  String? image;
  String? cuisine;
  String? difficulty;
  int? prepTimeMinutes;
  int? servings;
  num? rating;
  List<String>? ingredients;
  List<String>? instructions;

  RecipeModel({
    this.id,
    this.name,
    this.image,
    this.cuisine,
    this.difficulty,
    this.prepTimeMinutes,
    this.servings,
    this.rating,
    this.ingredients,
    this.instructions,
  });

  RecipeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    cuisine = json['cuisine'];
    difficulty = json['difficulty'];
    prepTimeMinutes = json['prepTimeMinutes'];
    servings = json['servings'];
    rating = json['rating'];
    ingredients = List.from(json['ingredients']);
    instructions = List.from(json['instructions']);
  }
}
