# Flutter UI Base 아키텍처

[English](README.md) | [한국어](README.ko.md) | [Architecture](ARCHITECTURE.md) | [아키텍처](ARCHITECTURE.ko.md)

조합 가능한 표현 위젯·디자인 토큰·적응형 화면 기하.

## 설계 원칙

작고 독립적인 재사용 단위, 명시적인 계약과 경계, 단방향 의존성, 호스트 소유의 상태 및 부작용을 우선한다. 라이브러리는 호스트의 도메인 규칙이나 운영 인프라를 대신 소유하지 않는다. 각 책임은 실제 코드의 계약과 테스트로 확인한다.

## 구성과 책임

- tokens: 의미 기반 색상·타이포·간격·뷰포트 정책
- atoms: 텍스트·터치 영역·반응형 기하
- controls/composites/cards: 호출자가 제어하는 속성·콜백
- patterns/media/overlays/skeleton/runtime: 재사용 표현·자원 생명주기.

## 데이터 흐름

~~~text
호스트 → 패턴·복합 UI·컨트롤 → 원자 위젯·토큰
~~~

## 경계와 제약

라우팅·상태·인증·부작용·테마·폰트는 호스트 책임이다. Shadcn 컨트롤에는 해당 테마가 필요하다. 폰트 바이너리는 미포함이며 Lucide ISC 및 Feather MIT 고지를 유지한다.

## 검증

~~~sh
flutter pub get
flutter analyze
flutter test
~~~

실행 결과가 확인되기 전에는 테스트 통과나 성능을 보장하지 않는다.

## 라이선스

[MIT](LICENSE) · BOILED (보일드) / hoony5. 제3자 권리 고지는 별도로 적용된다.
