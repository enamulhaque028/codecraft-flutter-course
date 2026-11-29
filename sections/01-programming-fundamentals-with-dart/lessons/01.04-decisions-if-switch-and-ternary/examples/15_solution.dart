void main() {
  var light = 'yellow';

  var action = switch (light) {
    'red' => 'Stop',
    'yellow' => 'Slow down',
    'green' => 'Go',
    _ => 'Be careful',
  };

  print(action);
}
