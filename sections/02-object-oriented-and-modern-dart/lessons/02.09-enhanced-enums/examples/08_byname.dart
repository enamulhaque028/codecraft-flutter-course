enum OrderStatus {
  pending('⏳', 'Preparing your order'),
  shipped('📦', 'On its way'),
  delivered('✅', 'Delivered');

  const OrderStatus(this.icon, this.label);

  final String icon;
  final String label;

  bool get isFinished => this == delivered;

  String get display => '$icon $label';
}

void main() {
  var fromServer = 'shipped';
  var status = OrderStatus.values.byName(fromServer);
  print(status.display);

  var sorted = [OrderStatus.delivered, OrderStatus.pending, OrderStatus.shipped]
    ..sort((a, b) => a.index.compareTo(b.index));
  print(sorted.map((s) => s.icon).join(' → '));
}
