// Karim Toson || kareemtoson1@gmail.com || Wed Dec 16 2026 19:37:57

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti7/features/product/cubit/states.dart'
    show InitalState, Item, ProductState, UpdateState;

class ProductCubit extends Cubit<ProductState> {
  ProductCubit()
    : super(
        InitalState(
          items: [
            Item(name: 'a', isFavorite: false),
            Item(name: 'b', isFavorite: false),
            Item(name: 'c', isFavorite: true),
          ],
        ),
      );

  void toggle(int index) {
    List<Item> updatedItems = List.from(state.items);
    updatedItems[index] = Item(
      name: updatedItems[index].name,
      isFavorite: !updatedItems[index].isFavorite,
    );
    emit(UpdateState(items: updatedItems));
  }
}
