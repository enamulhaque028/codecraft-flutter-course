// Inside Flutter itself (simplified):
abstract class StatelessWidget extends Widget {
  const StatelessWidget({super.key});

  // no body: every widget you write must fill this in
  Widget build(BuildContext context);
}
