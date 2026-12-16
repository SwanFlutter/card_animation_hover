# Card Animation Hover

This class is a StatefulWidget that displays a card with a hover animation effect.

[![pub version](https://img.shields.io/pub/v/card_animation_hover.svg?logo=flutter&color=02569B)](https://pub.dev/packages/card_animation_hover)
[![pub points](https://img.shields.io/pub/points/card_animation_hover?color=2E8B57&label=pub%20points&logo=flutter)](https://pub.dev/packages/card_animation_hover/score)
[![pub likes](https://img.shields.io/pub/likes/card_animation_hover?color=FFD700&logo=heart)](https://pub.dev/packages/card_animation_hover/score)
[![pub downloads](https://img.shields.io/pub/dm/card_animation_hover?color=green&label=downloads%2Fmonth&logo=pub)](https://pub.dev/packages/card_animation_hover)

[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20macOS%20%7C%20Windows%20%7C%20Linux%20%7C%20Web-blue.svg?style=flat)](https://github.com/SwanFlutter/card_animation_hover)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=flat)](LICENSE)
[![Dart](https://img.shields.io/badge/Dart-3.6.0+-0078D4.svg?logo=dart)](https://dart.dev/)
[![Flutter](https://img.shields.io/badge/Flutter-3.27%2B-02569B.svg?logo=flutter)](https://flutter.dev/)

[![GitHub stars](https://img.shields.io/github/stars/SwanFlutter/card_animation_hover?color=FFD700&label=stars&logo=github)](https://github.com/SwanFlutter/card_animation_hover/stargazers)
[![GitHub issues](https://img.shields.io/github/issues/SwanFlutter/card_animation_hover?color=red&logo=github)](https://github.com/SwanFlutter/card_animation_hover/issues)
[![GitHub forks](https://img.shields.io/github/forks/SwanFlutter/card_animation_hover?color=4169E1&label=forks&logo=github)](https://github.com/SwanFlutter/card_animation_hover/network/members)

[![code size](https://img.shields.io/github/languages/code-size/SwanFlutter/card_animation_hover?color=FF6347&label=code%20size)](https://github.com/SwanFlutter/card_animation_hover)
[![last commit](https://img.shields.io/github/last-commit/SwanFlutter/card_animation_hover?color=FF4500&label=last%20commit)](https://github.com/SwanFlutter/card_animation_hover/commits/main)
[![code style](https://img.shields.io/badge/code%20style-flutter_lints-40C4FF.svg?style=flat)](https://pub.dev/packages/flutter_lints)



## Features

* **Default `CardAnimationHover`** — a pointer-driven 3D tilt effect.
* **`CardAnimationHover.scale`** — a standalone zoom: the whole card lifts
  towards the viewer on hover.
* **`CardAnimationHover.glow`** — a standalone colored bloom around the card
  with a subtle lift.
* **`CardAnimationHover.shop`** — a storefront-style hover: the card lifts,
  scales a touch, and casts a soft elevation shadow, on a smooth ease-out curve.
* **`CardAnimationHover.shine`** — a glossy diagonal light sweep across the card
  on hover for a polished product-card look.
* Every named constructor is completely independent of the default tilt
  behaviour; the original constructor is unchanged.
* Content reveal on hover with a readable image overlay.

![card_animation](https://github.com/user-attachments/assets/d7af5666-8472-4cfb-a8f3-d577f92cfbe1)

## Getting started

```yaml
dependencies:
  card_animation_hover: ^0.1.0
```

## Usage

Import the package and define a card. Every constructor needs the same `card`
map with the three required keys: `image`, `header`, and `content`.

```dart
import 'package:card_animation_hover/card_animation_hover.dart';

final Map<String, String> card = {
  'image': 'assets/canyons.png',            // required
  'header': 'Canyons',                      // required
  'content': 'Lorem ipsum dolor sit amet.', // required
};
```

### 1. Default 3D tilt

The original pointer-driven tilt. The card rotates towards the pointer.

```dart
CardAnimationHover(
  card: card,
  showAnimation: true,                 // set false to disable the tilt
  width: 240.0,
  height: 320.0,
  onTap: () {
    // handle tap
  },
)
```

### 2. Scale

A standalone zoom: the whole card lifts towards the viewer.

```dart
CardAnimationHover.scale(
  card: card,
  scaleFactor: 1.06,                                    // size at full hover
  animationDuration: const Duration(milliseconds: 350), // enter/exit speed
  width: 240.0,
  height: 320.0,
  onTap: () {
    // handle tap
  },
)
```

### 3. Glow

A standalone colored bloom around the card with a subtle lift.

```dart
CardAnimationHover.glow(
  card: card,
  glowColor: Colors.cyanAccent,                         // bloom color
  scaleFactor: 1.06,                                    // subtle lift
  animationDuration: const Duration(milliseconds: 350),
  width: 240.0,
  height: 320.0,
  onTap: () {
    // handle tap
  },
)
```

### 4. Shop

A storefront-style hover for modern product grids: the card lifts, scales a
touch, and casts a soft elevation shadow with a subtle accent, on an ease-out
curve.

```dart
CardAnimationHover.shop(
  card: card,
  glowColor: Colors.amberAccent,                        // accent shadow color
  scaleFactor: 1.04,                                    // scale at full hover
  animationDuration: const Duration(milliseconds: 320),
  width: 240.0,
  height: 320.0,
  onTap: () {
    // handle tap
  },
)
```

### 5. Shine

A glossy diagonal band of light sweeps across the card on hover, with a slight
lift.

```dart
CardAnimationHover.shine(
  card: card,
  glowColor: Colors.white,                              // shine band color
  scaleFactor: 1.02,                                    // slight lift
  animationDuration: const Duration(milliseconds: 700), // sweep duration
  width: 240.0,
  height: 320.0,
  onTap: () {
    // handle tap
  },
)
```

### Complete app example

```dart
import 'package:card_animation_hover/card_animation_hover.dart';
import 'package:flutter/material.dart';

void main() => runApp(const DemoApp());

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(40.0),
            child: Wrap(
              spacing: 24.0,
              runSpacing: 32.0,
              children: [
                // Default tilt.
                CardAnimationHover(
                  card: cards[0],
                  onTap: () {},
                ),
                // Zoom.
                CardAnimationHover.scale(
                  card: cards[1],
                  onTap: () {},
                ),
                // Color bloom.
                CardAnimationHover.glow(
                  card: cards[2],
                  glowColor: Colors.cyanAccent,
                  onTap: () {},
                ),
                // Storefront lift.
                CardAnimationHover.shop(
                  card: cards[0],
                  glowColor: Colors.amberAccent,
                  onTap: () {},
                ),
                // Glossy sweep.
                CardAnimationHover.shine(
                  card: cards[1],
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final List<Map<String, String>> cards = [
  {
    'image': 'assets/apple_watch_series_7_1.png',
    'header': 'Apple Watch',
    'content': 'Advanced features.',
  },
  {
    'image': 'assets/galaxy_watch_4_3.png',
    'header': 'Galaxy Watch',
    'content': 'Wear OS smartwatch.',
  },
  {
    'image': 'assets/samsung_q_60_a_1.png',
    'header': 'Samsung Q60A',
    'content': 'QLED display.',
  },
];
```

## API

Every constructor accepts `card` (required), `onTap`, `width` (`240.0`), and
`height` (`320.0`).

### `CardAnimationHover` (default tilt)

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `showAnimation` | `bool` | `true` | Enable or disable the tilt transform. |

### `CardAnimationHover.scale`

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `scaleFactor` | `double` | `1.06` | Scale reached at full hover. |
| `animationDuration` | `Duration` | `350ms` | Enter/exit animation length. |

### `CardAnimationHover.glow`

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `glowColor` | `Color` | `white` | Bloom color. |
| `scaleFactor` | `double` | `1.06` | Subtle lift at full hover. |
| `animationDuration` | `Duration` | `350ms` | Enter/exit animation length. |

### `CardAnimationHover.shop`

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `glowColor` | `Color` | `white` | Accent elevation shadow color. |
| `scaleFactor` | `double` | `1.04` | Scale reached at full hover. |
| `animationDuration` | `Duration` | `320ms` | Enter/exit animation length. |

### `CardAnimationHover.shine`

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `glowColor` | `Color` | `white` | Shine band color. |
| `scaleFactor` | `double` | `1.02` | Slight lift at full hover. |
| `animationDuration` | `Duration` | `700ms` | Sweep duration. |

## Additional information

If you have any issues, questions, or suggestions related to this package, please feel free to contact us at [swan.dev1993@gmail.com](mailto:swan.dev1993@gmail.com). We welcome your feedback and will do our best to address any problems or provide assistance.
For more information about this package, you can also visit our [GitHub repository](https://github.com/SwanFlutter/card_animation_hover) where you can find additional resources, contribute to the package's development, and file issues or bug reports. We appreciate your contributions and feedback, and we aim to make this package as useful as possible for our users.
Thank you for using our package, and we look forward to hearing from you!
