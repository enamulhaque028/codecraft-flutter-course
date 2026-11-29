enum Priority implements Comparable<Priority> {
  low('🟢'),
  medium('🟡'),
  high('🔴');

  const Priority(this.dot);
  final String dot;

  @override
  int compareTo(Priority other) => index.compareTo(other.index);

  bool operator >(Priority other) => compareTo(other) > 0;
}

void main() {
  final tasks = [('Reply to email', Priority.low), ('Fix the crash', Priority.high), ('Write tests', Priority.medium)];
  tasks.sort((a, b) => b.$2.compareTo(a.$2));
  for (final (task, p) in tasks) {
    print('${p.dot} $task');
  }
  print(Priority.high > Priority.low);
}
