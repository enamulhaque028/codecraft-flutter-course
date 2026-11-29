enum OrderStatus { pending, shipped, delivered }

void main() {
  var status = OrderStatus.shipped;
  print(status);
  print(status.name);
  print(status.index);
  print(OrderStatus.values);
}
