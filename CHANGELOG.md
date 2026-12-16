## 0.1.0

* Add five hover styles on `CardAnimationHover`:
  * Default `CardAnimationHover(...)` — pointer-driven 3D tilt (unchanged
    original behaviour).
  * `CardAnimationHover.scale(...)` — standalone zoom/lift of the whole card.
  * `CardAnimationHover.glow(...)` — standalone colored bloom with a subtle
    lift.
  * `CardAnimationHover.shop(...)` — storefront-style lift, slight scale, and
    soft elevation shadow with an accent, on an ease-out curve.
  * `CardAnimationHover.shine(...)` — glossy diagonal light sweep across the
    card with a slight lift.
* Every named constructor is a fully separate hover style and does not change
  the default tilt behaviour.
* Add `scaleFactor`, `glowColor`, and `animationDuration` options for the named
  constructors.
* Update the example app to show all five styles side by side.
* Add widget tests covering every constructor, sizing, and `onTap`.

## 0.0.3

* Replace deprecated `withOpacity` calls with `withValues`.
* Update minimum Dart and Flutter SDK constraints.

## 0.0.2

* Fix the pub package point.

## 0.0.1

* Create package.
