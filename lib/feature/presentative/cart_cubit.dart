import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/product_model.dart';

class CartCubit extends Cubit<List<Product>> {
  CartCubit() : super([]);

  void addToCart(Product product) {
    List<Product> updated = List.from(state)..add(product);
    emit(updated);
  }

  void removeFromCart(Product product) {
    List<Product> updated = List.from(state)..remove(product);
    emit(updated);
  }

  double get totalPrice =>
      state.fold(0, (sum, item) => sum + item.price);
}
