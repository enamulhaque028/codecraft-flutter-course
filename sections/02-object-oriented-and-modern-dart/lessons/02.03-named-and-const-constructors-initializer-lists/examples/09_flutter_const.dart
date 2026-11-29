// Flutter rebuilds screens all the time.
// const widgets are created once, and simply reused:
const SizedBox(height: 16)
const Text('Welcome back!')
const Icon(Icons.star, color: Colors.amber)

// Not const: this text changes while the app runs
Text('Hello, $userName')
