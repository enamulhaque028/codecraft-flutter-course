Future<void> _loadProfile() async {
  final profile = await api.fetchProfile();
  // While we waited, the user may have left this screen!
  if (!mounted) return;
  setState(() => _profile = profile);
}
