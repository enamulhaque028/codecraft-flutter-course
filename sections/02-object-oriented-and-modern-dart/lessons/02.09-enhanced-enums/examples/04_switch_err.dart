enum OrderStatus { pending, shipped, delivered }

String message(OrderStatus status) => switch (status) {
      OrderStatus.pending => '⏳ Preparing your order',
      OrderStatus.shipped => '📦 On its way',
    };

void main() {
  print(message(OrderStatus.shipped));
}
