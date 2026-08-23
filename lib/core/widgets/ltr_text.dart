import 'package:flutter/widgets.dart';

/// Keeps digits and unit strings in left-to-right order when the tree is RTL.
///
/// Mixed runs like `500 جم` or `1,540` otherwise get reshuffled by the
/// Unicode bidi algorithm and the quantity no longer reads as a number.
class LtrText extends StatelessWidget {
  const LtrText(
    this.data, {
    super.key,
    this.style,
    this.maxLines,
    this.overflow,
  });

  final String data;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Text(
        data,
        style: style,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: TextAlign.start,
      ),
    );
  }
}
