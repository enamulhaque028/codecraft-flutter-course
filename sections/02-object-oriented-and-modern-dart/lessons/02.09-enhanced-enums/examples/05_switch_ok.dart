enum OrderStatus { pending, shipped, delivered }

String message(OrderStatus status) => switch (status) {
      OrderStatus.pending => '⏳ Preparing your order',
      OrderStatus.shipped => '📦 On its way',
      OrderStatus.delivered => '✅ Delivered',
    };

void main() {
  for (final status in OrderStatus.values) {
    print(message(status));
  }
}
