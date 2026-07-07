import 'package:flutter/widgets.dart';

/// A description of a Phosphor icon, wrapping the underlying [IconData].
///
/// Flutter 3.44 marked [IconData] as `final`, so it can no longer be
/// subclassed. Phosphor icons therefore hold a const [IconData] built with
/// literal code points in the generated icon classes, which keeps icon-font
/// tree-shaking working.
///
/// Pass [iconData] to a [PhosphorIcon] (recommended) or to the native [Icon]
/// widget.
@immutable
class PhosphorIconData {
  const PhosphorIconData(this.iconData);

  /// The underlying Flutter [IconData] for this Phosphor icon.
  final IconData iconData;
}

class PhosphorFlatIconData extends PhosphorIconData {
  const PhosphorFlatIconData(super.iconData);
}

class PhosphorDuotoneIconData extends PhosphorIconData {
  const PhosphorDuotoneIconData(super.iconData, this.secondary);

  final PhosphorIconData secondary;
}
