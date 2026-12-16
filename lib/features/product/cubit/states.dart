// Karim Toson || kareemtoson1@gmail.com || Wed Dec 16 2026 19:36:18

abstract class ProductState {
  final List<Item> items;

  ProductState({required this.items});
}

class InitalState extends ProductState {
  InitalState({required super.items});
}

class UpdateState extends ProductState {
  UpdateState({required super.items});
}

class Item {
  final String name;
  final bool isFavorite;

  Item({required this.name, required this.isFavorite});
}
