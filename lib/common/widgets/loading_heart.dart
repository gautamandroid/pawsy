import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class LoadingHeart extends StatelessWidget {
  const LoadingHeart({super.key, this.size = 50});

  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SpinKitPumpingHeart(color: theme.colorScheme.primary, size: size),
    );
  }
}
