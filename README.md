# Flutter UI Base

[English](README.md) | [한국어](README.ko.md) | [Architecture](ARCHITECTURE.md) | [아키텍처](ARCHITECTURE.ko.md)

Composable presentation primitives, design tokens and adaptive geometry.

## Installation

This release is distributed through GitHub only, not pub.dev. Add this dependency to your pubspec.yaml.

~~~yaml
dependencies:
  flutter_ui_base:
    git:
      url: https://github.com/hoony5/boiled-flutter-ui-base.git
      ref: v0.4.12
~~~

flutter pub get

## Example

~~~dart
import 'package:flutter/material.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';

void main() => runApp(const MaterialApp(home: Scaffold(body: AppResponsiveContent(child: AppText('BOILED')))));
~~~

## Components and responsibilities

- tokens: semantic colors, typography, spacing and viewport policy
- atoms: text, touch targets and responsive geometry
- controls/composites/cards: caller-owned properties and callbacks
- patterns/media/overlays/skeleton/runtime: reusable presentation and resource lifecycle.

## Data flow

~~~text
Host → patterns / composites / controls → atoms and tokens
~~~

## Boundaries and limitations

Host owns routing, state, authentication, effects, theme and fonts. Shadcn controls require its theme. No font binaries are included. Preserve Lucide ISC and Feather MIT notices in doc/LUCIDE-LICENSE.txt.

## Verification

~~~sh
flutter pub get
flutter analyze
flutter test
~~~

Passing status and performance claims require actual execution evidence.

## License

[MIT](LICENSE) · BOILED / hoony5. Third-party notices remain applicable.
