String run(String input) => switch (input.split(' ')) {
      ['help'] => 'Commands: add, remove, list',
      ['add', var item] => 'Added $item',
      ['remove', var item] => 'Removed $item',
      ['list'] => 'Listing everything',
      [var command, ...] => 'Unknown command: $command',
      [] => 'Empty input',
    };

void main() {
  for (var input in ['help', 'add milk', 'remove eggs', 'list', 'dance now']) {
    print('> $input');
    print(run(input));
  }
}
