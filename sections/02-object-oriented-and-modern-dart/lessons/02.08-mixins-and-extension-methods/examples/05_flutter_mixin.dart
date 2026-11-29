class _SpinnerState extends State<Spinner>
    with SingleTickerProviderStateMixin {
  // the mixin gives this class a "ticker":
  // a heartbeat that drives smooth animations
  late final controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  );
}
