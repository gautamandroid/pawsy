import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SliverGap extends StatelessWidget {
  const SliverGap({this.height, this.width, super.key});

  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(height: height, width: width),
    );
  }
}
