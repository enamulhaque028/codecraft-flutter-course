extension ContextTools on BuildContext {
  ThemeData get theme => Theme.of(this);
  Size get screenSize => MediaQuery.sizeOf(this);
}

// Before:  Theme.of(context).colorScheme.primary
// After:   context.theme.colorScheme.primary
