import '../../../common_libs.dart';

class SubtleGradientLine extends StatelessWidget {
  const SubtleGradientLine({
    super.key,
    this.color,
    this.startOpacity = 0.7,
    this.endOpacity = 0.0,
    this.height = 1.0,
    this.margin = const EdgeInsets.symmetric(vertical: 8),
    this.gradient,
  });

  /// The color of the line. Defaults to theme divider color if not provided.
  final Color? color;

  /// The starting opacity of the gradient. Defaults to 0.7 (70%).
  final double startOpacity;

  /// The ending opacity of the gradient. Defaults to 0.0 (transparent).
  final double endOpacity;

  /// The height of the line. Defaults to 1.0.
  final double height;

  /// The margin around the line. Defaults to vertical padding of 8.
  final EdgeInsetsGeometry margin;

  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final lineColor = color ?? context.theme.dividerColor;

    return Container(
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        gradient:
            gradient ??
            LinearGradient(
              colors: [
                lineColor.withValues(alpha: startOpacity),
                lineColor.withValues(alpha: endOpacity),
              ],
            ),
      ),
    );
  }
}
