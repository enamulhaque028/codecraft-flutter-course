sealed class CartEvent {}

class AddItem extends CartEvent {
  final String item;
  AddItem(this.item);
}

class RemoveItem extends CartEvent {
  final String item;
  RemoveItem(this.item);
}

class ClearCart extends CartEvent {}

void main() {
  final cart = <String>[];
  final events = [AddItem('Coffee'), AddItem('Bagel'), RemoveItem('Coffee'), ClearCart(), AddItem('Tea')];

  for (final event in events) {
    switch (event) {
      case AddItem(:final item):
        cart.add(item);
      case RemoveItem(:final item):
        cart.remove(item);
      case ClearCart():
        cart.clear();
    }
    print('${event.runtimeType.toString().padRight(10)} → $cart');
  }
}
