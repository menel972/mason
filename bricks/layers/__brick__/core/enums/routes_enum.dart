enum Routes {
  // SCREENS
  init('/'),
  authentication('/auth'),
  home('/home');

  // MODALS

  final String path;
  const Routes(this.path);
}
