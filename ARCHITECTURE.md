# Flutter UI Base Architecture

[English](README.md) | [한국어](README.ko.md) | [Architecture](ARCHITECTURE.md) | [아키텍처](ARCHITECTURE.ko.md)

Composable presentation primitives, design tokens and adaptive geometry.

## Design principles

BOILED libraries favor small reusable units, explicit contracts and boundaries, one-way dependencies, and host-owned state and effects. Libraries do not take ownership of host business rules or production infrastructure. Each responsibility is validated against source contracts and tests.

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
