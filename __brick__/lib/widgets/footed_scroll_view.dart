import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class FootedScrollView extends StatelessWidget {
  /// A custom scrollview that builds a linear array of widgets with a optional footer.
  FootedScrollView({
    super.key,
    this.controller,
    this.footerPadding,
    this.scrollExtent,
    this.physics = const BouncingScrollPhysics(),
    required List<Widget> children,
    this.footer,
    this.shrinkWrap = false,
  }) : sliverDelegate = SliverChildListDelegate(children);

  /// A custom scrollview that lazily builds a linear array of widgets with a optional footer.
  FootedScrollView.builder({
    super.key,
    this.controller,
    this.scrollExtent,
    this.footerPadding,
    this.physics = const BouncingScrollPhysics(),
    required List<Widget> children,
    this.footer,
    this.shrinkWrap = false,
  }) : sliverDelegate = SliverChildBuilderDelegate(
          (BuildContext context, int index) => children[index],
          childCount: children.length,
        );

  final ScrollController? controller;
  final ScrollPhysics? physics;
  final Widget? footer;
  final bool shrinkWrap;
  final SliverChildDelegate sliverDelegate;

  ///EX: ScrollCacheExtent.pixels(number of pixels to cache) or ScrollCacheExtent.viewport (cache one viewport)
  final ScrollCacheExtent? scrollExtent;
  final EdgeInsetsGeometry? footerPadding;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      scrollCacheExtent: scrollExtent,
      controller: controller,
      physics: physics,
      shrinkWrap: shrinkWrap,
      slivers: <Widget>[
        SliverList(delegate: sliverDelegate),
        if (footer != null)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: footerPadding ?? const EdgeInsets.only(top: 16.0),
                child: footer,
              ),
            ),
          )
      ],
    );
  }
}
