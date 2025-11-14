import 'package:flutter/material.dart';

class KodasProgressIndicator extends StatelessWidget {
  final double size;
  final Color? color;

  const KodasProgressIndicator({
    super.key,
    this.size = 40.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: CircularProgressIndicator(
        color: color ?? Theme.of(context).primaryColor,
        strokeWidth: 4,
      ),
    );
  }
}
