import '../../../../../common_libs.dart';

class SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  SliverAppBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  double get minExtent => _tabBar.preferredSize.height;

  @override
  bool shouldRebuild(SliverAppBarDelegate oldDelegate) {
    return false;
  }

  @override
  Widget build(BuildContext _, double shrinkOffset, bool overlapsContent) {
    return Builder(
      builder: (context) {
        return ColoredBox(color: context.colorScheme.surface, child: _tabBar);
      },
    );
  }
}
