import 'package:stacked_cli/src/commands/explore/explore_steps.dart';
import 'package:test/test.dart';

void main() {
  group('parseExploreSteps -', () {
    test('@Home is a wait step', () {
      expect(parseExploreSteps(['@HomeViewModel']),
          [const ExploreToken.wait('HomeViewModel')]);
    });

    test('an action without input', () {
      expect(parseExploreSteps(['incrementCounter']),
          [const ExploreToken.act('incrementCounter')]);
    });

    test('an action with a string input', () {
      expect(parseExploreSteps(['setEmail', '"a@b.com"']), [
        const ExploreToken.act('setEmail', input: 'a@b.com', hasInput: true),
      ]);
    });

    test('an action with a number input', () {
      expect(parseExploreSteps(['setCount', '42']), [
        const ExploreToken.act('setCount', input: 42, hasInput: true),
      ]);
    });

    test('an action with an object input', () {
      expect(parseExploreSteps(['respond', '{"confirmed":true}']), [
        const ExploreToken.act('respond',
            input: {'confirmed': true}, hasInput: true),
      ]);
    });

    test('an action with an array input', () {
      expect(parseExploreSteps(['setTags', '["a","b"]']), [
        const ExploreToken.act('setTags', input: ['a', 'b'], hasInput: true),
      ]);
    });

    test('an action with a null input keeps the input', () {
      final token = parseExploreSteps(['reset', 'null']).single;
      expect(token.hasInput, isTrue);
      expect(token.input, isNull);
    });

    test('an action followed by @X has no input', () {
      expect(parseExploreSteps(['incrementCounter', '@HomeViewModel']), [
        const ExploreToken.act('incrementCounter'),
        const ExploreToken.wait('HomeViewModel'),
      ]);
    });

    test('two actions in a row', () {
      expect(parseExploreSteps(['incrementCounter', 'showDialog']), [
        const ExploreToken.act('incrementCounter'),
        const ExploreToken.act('showDialog'),
      ]);
    });

    test('a mix of steps keeps their order', () {
      expect(
        parseExploreSteps(['@Home', 'setEmail', '"x"', 'Child.go', 'submit']),
        [
          const ExploreToken.wait('Home'),
          const ExploreToken.act('setEmail', input: 'x', hasInput: true),
          const ExploreToken.act('Child.go'),
          const ExploreToken.act('submit'),
        ],
      );
    });

    test('no steps is fine', () {
      expect(parseExploreSteps([]), isEmpty);
    });

    test('a lone @ throws', () {
      expect(() => parseExploreSteps(['@']), throwsFormatException);
    });

    test('invalid tokens throw', () {
      expect(() => parseExploreSteps(['']), throwsFormatException);
      expect(() => parseExploreSteps(['{bad']), throwsFormatException);
      expect(() => parseExploreSteps(['42']), throwsFormatException);
      expect(() => parseExploreSteps(['login', '{bad']), throwsFormatException);
    });
  });

  group('toDartLiteral -', () {
    test('null, bool and numbers use toString', () {
      expect(toDartLiteral(null), 'null');
      expect(toDartLiteral(true), 'true');
      expect(toDartLiteral(false), 'false');
      expect(toDartLiteral(3), '3');
      expect(toDartLiteral(2.5), '2.5');
    });

    test('strings are JSON encoded with \$ escaped', () {
      expect(toDartLiteral('a@b.com'), '"a@b.com"');
      expect(toDartLiteral(r'cost: $5 and "quotes"'),
          r'"cost: \$5 and \"quotes\""');
      expect(toDartLiteral('line\nbreak'), r'"line\nbreak"');
    });

    test('lists are typed', () {
      expect(toDartLiteral([1, 'a', null]), '<Object?>[1, "a", null]');
      expect(toDartLiteral([]), '<Object?>[]');
    });

    test('maps are typed and keys are rendered as strings', () {
      expect(
          toDartLiteral({
            'k': 1,
            'n': [true]
          }),
          '<String, Object?>{"k": 1, "n": <Object?>[true]}');
      expect(toDartLiteral({r'$k': {}}),
          r'<String, Object?>{"\$k": <String, Object?>{}}');
    });
  });
}
