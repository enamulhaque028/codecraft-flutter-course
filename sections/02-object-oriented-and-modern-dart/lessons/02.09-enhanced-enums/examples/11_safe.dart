enum OrderStatus {
  pending('⏳', 'Preparing your order'),
  shipped('📦', 'On its way'),
  delivered('✅', 'Delivered');

  const OrderStatus(this.icon, this.label);

  final String icon;
  final String label;

  bool get isFinished => this == delivered;

  String get display => '$icon $label';

  static OrderStatus? tryParse(String name) =>
      values.where((s) => s.name == name).firstOrNull;
}

void main() {
  for (final text in ['shipped', 'returned']) {
    final status = OrderStatus.tryParse(text);
    print(status?.display ?? '❓ Unknown status: $text');
  }
}
