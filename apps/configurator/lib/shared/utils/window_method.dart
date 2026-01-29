enum WindowMethod {
  setAlwaysOnTop('setAlwaysOnTop'),
  setTitle('setTitle'),
  close('close');

  final String method;
  const WindowMethod(this.method);
}
