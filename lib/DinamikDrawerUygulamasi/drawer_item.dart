abstract class IDrawerItem {
  String get name;
  String get url;
}

class DrawerItem implements IDrawerItem {
  @override
  final String name;
  @override
  final String url;

  DrawerItem({required this.name, required this.url});
}
