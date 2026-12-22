// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:math' as math;
import 'dart:ui' show lerpDouble;
import 'package:material_ui/material_ui.dart';

const double _kFullRadius = 50.0;
const double _kInnerRadius = 8.0;
const double _kDenseRadius = 4.0;
const double _kHPad = 16.0;
const double _kVPad = 10.0;
const double _kMinButtonWidth = _kFullRadius + _kInnerRadius + 4.0;
const double _kIconMinButtonWidth = 88.0;
const double _kIconVPad = 14.0;
const double _kIconSize = 28.0;
const double _kDenseIconSize = 24.0;
const Duration _kAnimDuration = Duration(milliseconds: 200);

class _DynamicPillBorder extends ShapeBorder {
  final double leftRadius;
  final double rightRadius;

  const _DynamicPillBorder({
    required this.leftRadius,
    required this.rightRadius,
  });

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final double maxR = rect.height / 2.0;
    final double actualLeft = leftRadius.clamp(0.0, maxR);
    final double actualRight = rightRadius.clamp(0.0, maxR);

    return Path()
      ..addRRect(
        RRect.fromRectAndCorners(
          rect,
          topLeft: Radius.circular(actualLeft),
          bottomLeft: Radius.circular(actualLeft),
          topRight: Radius.circular(actualRight),
          bottomRight: Radius.circular(actualRight),
        ),
      );
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => _DynamicPillBorder(
        leftRadius: leftRadius * t,
        rightRadius: rightRadius * t,
      );

  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) {
    if (a is _DynamicPillBorder) {
      return _DynamicPillBorder(
        leftRadius: lerpDouble(a.leftRadius, leftRadius, t)!,
        rightRadius: lerpDouble(a.rightRadius, rightRadius, t)!,
      );
    }
    return super.lerpFrom(a, t);
  }

  @override
  ShapeBorder? lerpTo(ShapeBorder? b, double t) {
    if (b is _DynamicPillBorder) {
      return _DynamicPillBorder(
        leftRadius: lerpDouble(leftRadius, b.leftRadius, t)!,
        rightRadius: lerpDouble(rightRadius, b.rightRadius, t)!,
      );
    }
    return super.lerpTo(b, t);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is _DynamicPillBorder &&
        other.leftRadius == leftRadius &&
        other.rightRadius == rightRadius;
  }

  @override
  int get hashCode => Object.hash(leftRadius, rightRadius);
}

ShapeBorder _computeBorder({
  required int index,
  required int count,
  required double selFrac,
  required bool isRtl,
  required bool dense,
}) {
  final bool isFirst = index == 0;
  final bool isLast = index == count - 1;
  final double clamped = selFrac.clamp(0.0, 1.0);

  final bool fullLeft = isRtl ? isLast : isFirst;
  final bool fullRight = isRtl ? isFirst : isLast;

  final double outerRadius = dense ? _kDenseRadius : _kFullRadius;
  final double innerRadius = dense ? _kDenseRadius : _kInnerRadius;
  final double leftR =
      lerpDouble(fullLeft ? outerRadius : innerRadius, _kFullRadius, clamped)!;
  final double rightR =
      lerpDouble(fullRight ? outerRadius : innerRadius, _kFullRadius, clamped)!;

  return _DynamicPillBorder(leftRadius: leftR, rightRadius: rightR);
}

class ConnectedButtonGroup extends StatefulWidget {
  static double widthOf(BuildContext context, List<String> labels) {
    final style = Theme.of(context).textTheme.labelLarge;
    final textScaler = MediaQuery.textScalerOf(context);
    final textDirection = Directionality.of(context);
    var width = 0.0;
    for (final label in labels) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: style),
        textScaler: textScaler,
        textDirection: textDirection,
      )..layout();
      width += math.max(_kMinButtonWidth, painter.width + 2 * _kHPad) + 2;
      painter.dispose();
    }
    return width - 2;
  }

  final List<String> labels;
  final List<IconData>? icons;
  final int selectedIndex;
  final ValueChanged<int> onSelectionChanged;
  final MainAxisAlignment mainAxisAlignment;
  final Color? restingColor;
  final bool expanded;
  final bool dense;

  const ConnectedButtonGroup({
    super.key,
    required this.labels,
    this.icons,
    required this.selectedIndex,
    required this.onSelectionChanged,
    this.mainAxisAlignment = MainAxisAlignment.center,
    this.restingColor,
    this.expanded = false,
    this.dense = false,
  });

  @override
  State<ConnectedButtonGroup> createState() => _ConnectedButtonGroupState();
}

class _ConnectedButtonGroupState extends State<ConnectedButtonGroup> {
  final List<GlobalKey> _buttonKeys = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollSelectedIntoView(Duration.zero);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(ConnectedButtonGroup oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _scrollSelectedIntoView(_kAnimDuration);
    }
  }

  void _scrollSelectedIntoView(Duration duration) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final buttonBox =
          _buttonKeys[widget.selectedIndex].currentContext?.findRenderObject();
      if (!mounted || buttonBox == null || !_scrollController.hasClients) {
        return;
      }
      _scrollController.position.ensureVisible(
        buttonBox,
        alignment: 0.5,
        duration: duration,
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    while (_buttonKeys.length < widget.labels.length) {
      _buttonKeys.add(GlobalKey());
    }
    final buttons = List.generate(
      widget.labels.length,
      (index) => Padding(
        key: _buttonKeys[index],
        padding: EdgeInsetsDirectional.only(
          start: index == 0 ? 0 : 1,
          end: index == widget.labels.length - 1 ? 0 : 1,
        ),
        child: _ConnectedButton(
          label: widget.labels[index],
          icon: widget.icons?[index],
          index: index,
          count: widget.labels.length,
          selectedIndex: widget.selectedIndex,
          onTap: () => widget.onSelectionChanged(index),
          restingColor: widget.restingColor,
          dense: widget.dense,
        ),
      ),
    );
    if (widget.expanded) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [for (final button in buttons) Expanded(child: button)],
        ),
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: constraints.maxWidth,
            ),
            child: IntrinsicHeight(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: widget.mainAxisAlignment,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: buttons,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ConnectedButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color? restingColor;
  final int index;
  final int count;
  final int selectedIndex;
  final VoidCallback onTap;
  final bool dense;

  const _ConnectedButton({
    required this.label,
    this.icon,
    this.restingColor,
    required this.index,
    required this.count,
    required this.selectedIndex,
    required this.onTap,
    required this.dense,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bool isSelected = index == selectedIndex;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: isSelected ? 1.0 : 0.0),
      duration: _kAnimDuration,
      curve: !isSelected ? Curves.easeOutBack : Curves.easeInBack,
      builder: (context, selFrac, _) {
        final isRtl = Directionality.of(context) == TextDirection.rtl;
        final shape = _computeBorder(
          index: index,
          count: count,
          selFrac: selFrac,
          isRtl: isRtl,
          dense: dense,
        );

        final Color bgColor = Color.lerp(
          restingColor ?? cs.surfaceContainer,
          cs.primary,
          selFrac.clamp(0.0, 1.0),
        )!;

        final Color fgColor = Color.lerp(
          cs.onSurfaceVariant,
          cs.onPrimary,
          selFrac.clamp(0.0, 1.0),
        )!;

        return Semantics(
          button: true,
          selected: isSelected,
          child: ConstrainedBox(
            constraints: BoxConstraints(
                minWidth:
                    icon == null ? _kMinButtonWidth : _kIconMinButtonWidth),
            child: Material(
              animationDuration: Duration.zero,
              color: bgColor,
              shape: shape,
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                customBorder: shape,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: _kHPad,
                    vertical: icon == null || dense ? _kVPad : _kIconVPad,
                  ),
                  child: Center(
                    child: icon == null
                        ? Text(
                            label,
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(color: fgColor),
                          )
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 4,
                            children: [
                              Icon(icon,
                                  size: dense ? _kDenseIconSize : _kIconSize,
                                  color: fgColor),
                              Text(
                                label,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(color: fgColor),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
