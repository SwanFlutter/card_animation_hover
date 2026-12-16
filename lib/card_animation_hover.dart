library;

import 'dart:async';
import 'dart:math';

import 'package:card_animation_hover/src/widget/card-widget.dart';
import 'package:material_ui/material_ui.dart';

/// Which hover behaviour a [CardAnimationHover] instance uses.
///
/// The variant is internal and only selected through the named constructors:
/// [CardAnimationHover] (default tilt), [CardAnimationHover.scale], and
/// [CardAnimationHover.glow].
enum _CardVariant { tilt, scale, glow, shop, shine }

/// A widget that displays a card with hover animation.
///
/// Example:
///
/// ```dart
/// CardAnimationHover(
///   card: {
///     image': imageUrls[index],
///      'header': 'Canyons',
///     'content': 'Lorem ipsum dolor sit amet, consectetur adipisicing elit.',
///   },
///   onTap: () {
///     navigator.push('/canyons');
///   },
///   showAnimation: true,
///   height: 320.0,
///   width: 240.0,
/// )
/// ```
///
/// [card]: A map containing the card data (e.g., image, header, content,). It is required.
///
/// [onTap]: A callback function that is triggered when the card is tapped. It is optional.
///
/// [showAnimation]: A boolean value to enable or disable the hover animation. Defaults to `true`.
///
/// [height]: The height of the card. Defaults to `320.0`.
///
/// [width]: The width of the card. Defaults to `240.0`.
///
/// [CardAnimationHover] is a widget that animates a card when hovered over, providing an interactive 3D tilt effect. It is useful for web and desktop applications built with Flutter.
///
/// Two extra, fully separate hover styles are available as named constructors:
///
/// * [CardAnimationHover.scale] - a smooth zoom of the whole card.
/// * [CardAnimationHover.glow] - a colored bloom around the card.
class CardAnimationHover extends StatefulWidget {
  /// A map containing the card data (e.g., title, subtitle, etc.).
  final Map<String, String> card;

  /// A callback function that is triggered when the card is tapped.
  final void Function()? onTap;

  /// A boolean value to enable or disable the hover animation.
  final bool showAnimation;

  /// The height of the card.
  final double height;

  /// The width of the card.
  final double width;

  /// The scale reached at full hover for [CardAnimationHover.scale] and
  /// [CardAnimationHover.glow]. Ignored by the default tilt constructor.
  final double scaleFactor;

  /// The bloom color used by [CardAnimationHover.glow].
  final Color glowColor;

  /// The enter/exit animation duration for the [CardAnimationHover.scale] and
  /// [CardAnimationHover.glow] constructors.
  final Duration animationDuration;

  /// The internal hover behaviour selected by the constructor used.
  final _CardVariant _variant;

  /// Creates a [CardAnimationHover] widget with the default 3D tilt effect.
  ///
  /// The [card] parameter is required. The [onTap], [showAnimation], [height], and [width] parameters are optional.
  const CardAnimationHover({
    super.key,
    required this.card,
    this.onTap,
    this.showAnimation = true,
    this.height = 320.0,
    this.width = 240.0,
    this.scaleFactor = 1.06,
    this.glowColor = Colors.white,
    this.animationDuration = const Duration(milliseconds: 350),
  }) : _variant = _CardVariant.tilt;

  /// Creates a [CardAnimationHover] that zooms the whole card towards the
  /// viewer on hover.
  ///
  /// This is a standalone hover style: it does not tilt the card and does not
  /// reuse the pointer-driven logic of the default constructor.
  ///
  /// [scaleFactor] is the scale reached at full hover (defaults to `1.06`).
  /// [animationDuration] controls the enter/exit animation (defaults to
  /// `350ms`).
  const CardAnimationHover.scale({
    super.key,
    required this.card,
    this.onTap,
    this.height = 320.0,
    this.width = 240.0,
    this.scaleFactor = 1.06,
    this.animationDuration = const Duration(milliseconds: 350),
  })  : showAnimation = true,
        glowColor = Colors.white,
        _variant = _CardVariant.scale;

  /// Creates a [CardAnimationHover] that emits a colored bloom around the
  /// card on hover.
  ///
  /// This is a standalone hover style: it does not tilt the card and does not
  /// reuse the pointer-driven logic of the default constructor.
  ///
  /// [glowColor] is the bloom color (defaults to white). [scaleFactor] is the
  /// subtle lift reached at full hover (defaults to `1.06`).
  /// [animationDuration] controls the enter/exit animation (defaults to
  /// `350ms`).
  const CardAnimationHover.glow({
    super.key,
    required this.card,
    this.onTap,
    this.height = 320.0,
    this.width = 240.0,
    this.scaleFactor = 1.06,
    this.glowColor = Colors.white,
    this.animationDuration = const Duration(milliseconds: 350),
  })  : showAnimation = true,
        _variant = _CardVariant.glow;

  /// Creates a [CardAnimationHover] tuned for modern product/shop cards.
  ///
  /// On hover the card lifts up, scales slightly, and casts a soft elevation
  /// shadow with a subtle [glowColor] accent. The motion uses an ease-out
  /// curve for a smooth, premium feel.
  ///
  /// This is a standalone hover style: it does not tilt the card and does not
  /// reuse the pointer-driven logic of the default constructor.
  ///
  /// [glowColor] is the accent shadow color (defaults to white).
  /// [scaleFactor] is the scale reached at full hover (defaults to `1.04`).
  /// [animationDuration] controls the enter/exit animation (defaults to
  /// `320ms`).
  const CardAnimationHover.shop({
    super.key,
    required this.card,
    this.onTap,
    this.height = 320.0,
    this.width = 240.0,
    this.scaleFactor = 1.04,
    this.glowColor = Colors.white,
    this.animationDuration = const Duration(milliseconds: 320),
  })  : showAnimation = true,
        _variant = _CardVariant.shop;

  /// Creates a [CardAnimationHover] with a glossy light sweep across the card
  /// on hover, for a polished storefront look.
  ///
  /// On hover a soft diagonal band of [glowColor] sweeps across the card while
  /// the card lifts slightly. The motion uses an ease-out curve.
  ///
  /// This is a standalone hover style: it does not tilt the card and does not
  /// reuse the pointer-driven logic of the default constructor.
  ///
  /// [glowColor] is the shine color (defaults to white).
  /// [scaleFactor] is the slight scale reached at full hover (defaults to
  /// `1.02`).
  /// [animationDuration] controls the sweep duration (defaults to `700ms`).
  const CardAnimationHover.shine({
    super.key,
    required this.card,
    this.onTap,
    this.height = 320.0,
    this.width = 240.0,
    this.scaleFactor = 1.02,
    this.glowColor = Colors.white,
    this.animationDuration = const Duration(milliseconds: 700),
  })  : showAnimation = true,
        _variant = _CardVariant.shine;

  @override
  // The variant decides which standalone hover implementation backs this
  // widget, so the state class has to be selected here.
  // ignore: no_logic_in_create_state
  State<CardAnimationHover> createState() => _stateFor(_variant);

  static State<CardAnimationHover> _stateFor(_CardVariant variant) {
    switch (variant) {
      case _CardVariant.tilt:
        return _CardAnimationHoverState();
      case _CardVariant.scale:
        return _ScaleHoverState();
      case _CardVariant.glow:
        return _GlowHoverState();
      case _CardVariant.shop:
        return _ShopHoverState();
      case _CardVariant.shine:
        return _ShineHoverState();
    }
  }
}

/// Default hover behaviour: pointer-driven 3D tilt (unchanged original).
class _CardAnimationHoverState extends State<CardAnimationHover>
    with SingleTickerProviderStateMixin {
  double _angleX = 0;
  double _angleY = 0;
  bool _isHovered = false;
  Timer? _hoverTimer;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _controller.addListener(() {
      setState(() {
        _angleX = _controller.value * 15;
        _angleY = _controller.value * 15;
      });
    });
  }

  void _onHover(PointerEvent event, Size cardSize) {
    final x = event.localPosition.dx;
    final y = event.localPosition.dy;

    final dx = (x - cardSize.width / 2) / (cardSize.width / 2);
    final dy = (y - cardSize.height / 2) / (cardSize.height / 2);

    setState(() {
      _angleY = dx * 15;
      _angleX = dy * -15;
      _isHovered = true;
    });

    _hoverTimer?.cancel();
  }

  void _onExit(PointerEvent event) {
    _hoverTimer = Timer(const Duration(seconds: 3), () {
      _controller.reverse(from: 1.0);
      setState(() {
        _isHovered = false;
      });
    });
  }

  @override
  void dispose() {
    _hoverTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (event) => _onHover(event, const Size(240, 320)),
      onExit: _onExit,
      child: InkWell(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return widget.showAnimation
                ? Transform(
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.002)
                      ..rotateX(_angleX * pi / 180)
                      ..rotateY(_angleY * pi / 180),
                    alignment: FractionalOffset.center,
                    child: CardWidget(
                      card: widget.card,
                      isHovered: _isHovered,
                      widget: widget,
                    ),
                  )
                : CardWidget(
                    card: widget.card,
                    isHovered: _isHovered,
                    widget: widget,
                  );
          },
          child: CardWidget(
            card: widget.card,
            isHovered: _isHovered,
            widget: widget,
          ),
        ),
      ),
    );
  }
}

/// Standalone zoom hover behaviour used by [CardAnimationHover.scale].
class _ScaleHoverState extends State<CardAnimationHover>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _exitTimer;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
      value: 0.0,
    );
  }

  void _onEnter(PointerEvent event) {
    _exitTimer?.cancel();
    if (!_isHovered) {
      setState(() => _isHovered = true);
    }
    _controller.forward();
  }

  void _onExit(PointerEvent event) {
    _exitTimer?.cancel();
    _exitTimer = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      setState(() => _isHovered = false);
      _controller.reverse();
    });
  }

  @override
  void dispose() {
    _exitTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: _onEnter,
      onExit: _onExit,
      child: InkWell(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final scale = 1 + (widget.scaleFactor - 1) * _controller.value;
            return Transform.scale(
              scale: scale,
              child: CardWidget(
                card: widget.card,
                isHovered: _isHovered,
                widget: widget,
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Standalone bloom hover behaviour used by [CardAnimationHover.glow].
class _GlowHoverState extends State<CardAnimationHover>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _exitTimer;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
      value: 0.0,
    );
  }

  void _onEnter(PointerEvent event) {
    _exitTimer?.cancel();
    if (!_isHovered) {
      setState(() => _isHovered = true);
    }
    _controller.forward();
  }

  void _onExit(PointerEvent event) {
    _exitTimer?.cancel();
    _exitTimer = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      setState(() => _isHovered = false);
      _controller.reverse();
    });
  }

  @override
  void dispose() {
    _exitTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: _onEnter,
      onExit: _onExit,
      child: InkWell(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final t = _controller.value;
            final scale = 1 + (widget.scaleFactor - 1) * 0.5 * t;
            return Transform.scale(
              scale: scale,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: [
                    BoxShadow(
                      color: widget.glowColor.withValues(alpha: 0.45 * t),
                      blurRadius: 48 * t,
                      spreadRadius: 10 * t,
                    ),
                    BoxShadow(
                      color: widget.glowColor.withValues(alpha: 0.25 * t),
                      blurRadius: 90 * t,
                      spreadRadius: 20 * t,
                    ),
                  ],
                ),
                child: CardWidget(
                  card: widget.card,
                  isHovered: _isHovered,
                  widget: widget,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Storefront hover behaviour used by [CardAnimationHover.shop].
///
/// The card lifts, scales a touch, and casts a soft elevation shadow with a
/// subtle accent, all on an ease-out curve.
class _ShopHoverState extends State<CardAnimationHover>
    with SingleTickerProviderStateMixin {
  static const Curve _curve = Curves.easeOutCubic;

  late final AnimationController _controller;
  Timer? _exitTimer;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
      value: 0.0,
    );
  }

  void _onEnter(PointerEvent event) {
    _exitTimer?.cancel();
    if (!_isHovered) {
      setState(() => _isHovered = true);
    }
    _controller.forward();
  }

  void _onExit(PointerEvent event) {
    _exitTimer?.cancel();
    _exitTimer = Timer(const Duration(milliseconds: 220), () {
      if (!mounted) return;
      setState(() => _isHovered = false);
      _controller.reverse();
    });
  }

  @override
  void dispose() {
    _exitTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: _onEnter,
      onExit: _onExit,
      child: InkWell(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final t = _curve.transform(_controller.value);
            final scale = 1 + (widget.scaleFactor - 1) * t;
            return Transform.translate(
              offset: Offset(0, -14 * t),
              child: Transform.scale(
                scale: scale,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.30 * t),
                        blurRadius: 34 * t,
                        spreadRadius: 2 * t,
                        offset: Offset(0, 20 * t),
                      ),
                      BoxShadow(
                        color: widget.glowColor.withValues(alpha: 0.18 * t),
                        blurRadius: 26 * t,
                      ),
                    ],
                  ),
                  child: CardWidget(
                    card: widget.card,
                    isHovered: _isHovered,
                    widget: widget,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Glossy sweep hover behaviour used by [CardAnimationHover.shine].
///
/// A soft diagonal band of light sweeps across the card while the card lifts
/// slightly, on an ease-out curve.
class _ShineHoverState extends State<CardAnimationHover>
    with SingleTickerProviderStateMixin {
  static const Curve _curve = Curves.easeOutCubic;

  late final AnimationController _controller;
  Timer? _exitTimer;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
      value: 0.0,
    );
  }

  void _onEnter(PointerEvent event) {
    _exitTimer?.cancel();
    if (!_isHovered) {
      setState(() => _isHovered = true);
    }
    _controller.forward(from: 0.0);
  }

  void _onExit(PointerEvent event) {
    _exitTimer?.cancel();
    _exitTimer = Timer(const Duration(milliseconds: 160), () {
      if (!mounted) return;
      setState(() => _isHovered = false);
      _controller.reverse();
    });
  }

  @override
  void dispose() {
    _exitTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: _onEnter,
      onExit: _onExit,
      child: InkWell(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final t = _curve.transform(_controller.value);
            final scale = 1 + (widget.scaleFactor - 1) * t;
            return Transform.scale(
              scale: scale,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.0),
                child: Stack(
                  children: [
                    CardWidget(
                      card: widget.card,
                      isHovered: _isHovered,
                      widget: widget,
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: CustomPaint(
                          painter: _ShinePainter(
                            progress: _controller.value,
                            color: widget.glowColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Draws a soft diagonal band of light that travels across the card.
class _ShinePainter extends CustomPainter {
  const _ShinePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0.0 || progress >= 1.0) {
      return;
    }

    final bandWidth = size.width * 0.38;
    final travel = size.width + bandWidth * 2;
    final left = -bandWidth + progress * travel;
    final rect = Rect.fromLTWH(left, -size.height, bandWidth, size.height * 3);

    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          color.withValues(alpha: 0.0),
          color.withValues(alpha: 0.35),
          color.withValues(alpha: 0.0),
        ],
      ).createShader(rect);

    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(-0.45);
    canvas.translate(-size.width / 2, -size.height / 2);
    canvas.drawRect(rect, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ShinePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}
