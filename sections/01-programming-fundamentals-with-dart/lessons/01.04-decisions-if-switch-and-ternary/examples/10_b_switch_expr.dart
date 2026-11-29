void main() {
  var weather = 'rainy';

  var advice = switch (weather) {
    'sunny' => 'Wear sunglasses',
    'rainy' => 'Take an umbrella',
    'snowy' => 'Wear a warm coat',
    _ => 'Check the forecast',
  };

  print(advice);
}
