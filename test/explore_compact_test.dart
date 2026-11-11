import 'dart:convert';

import 'package:stacked_cli/src/commands/explore/explore_compact.dart';
import 'package:test/test.dart';

void main() {
  group('actionSignature', () {
    test('no params', () {
      expect(
          actionSignature({'name': 'incrementCounter'}), 'incrementCounter()');
    });

    test('required and optional params', () {
      expect(
        actionSignature({
          'name': 'login',
          'params': [
            {'name': 'email', 'type': 'string'},
            {'name': 'remember', 'type': 'bool', 'required': false},
          ],
        }),
        'login(email: string, remember?: bool)',
      );
    });

    test('required: true is treated as required', () {
      expect(
        actionSignature({
          'name': 'a',
          'params': [
            {'name': 'x', 'type': 'int', 'required': true},
          ],
        }),
        'a(x: int)',
      );
    });

    test('enum param', () {
      expect(
        actionSignature({
          'name': 'setMode',
          'params': [
            {
              'name': 'mode',
              'type': 'enum',
              'enumValues': ['light', 'dark'],
            },
          ],
        }),
        'setMode(mode: enum[light|dark])',
      );
    });

    test('optional enum param', () {
      expect(
        actionSignature({
          'name': 'setMode',
          'params': [
            {
              'name': 'mode',
              'type': 'enum',
              'required': false,
              'enumValues': ['light', 'dark'],
            },
          ],
        }),
        'setMode(mode?: enum[light|dark])',
      );
    });

    test('unsupported ignores params', () {
      expect(
        actionSignature({
          'name': 'pickFile',
          'params': [
            {'name': 'file', 'type': 'object'},
          ],
          'unsupported': "Parameter file has type File.",
        }),
        'pickFile(...) [unsupported: Parameter file has type File.]',
      );
    });

    test('from without params', () {
      expect(actionSignature({'name': 'goBack', 'from': 'navigator'}),
          'goBack() from navigator');
    });

    test('from with params', () {
      expect(
        actionSignature({
          'name': 'respond',
          'params': [
            {'name': 'confirmed', 'type': 'bool', 'required': false},
            {'name': 'data', 'type': 'any', 'required': false},
          ],
          'from': 'dialog',
        }),
        'respond(confirmed?: bool, data?: any) from dialog',
      );
    });

    test('unsupported with from', () {
      expect(
        actionSignature({'name': 'x', 'unsupported': 'nope', 'from': 'sheet'}),
        'x(...) [unsupported: nope] from sheet',
      );
    });
  });

  group('compactNode', () {
    test('minimal node keeps name, kind, state, actions only', () {
      final node = compactNode({
        'name': 'HomeViewModel',
        'kind': 'route',
        'state': {'a': 1},
        'actions': [
          {'name': 'incrementCounter'},
        ],
        'children': [],
        'lent': [],
        'warnings': [],
      });
      expect(node.keys.toList(), ['name', 'kind', 'state', 'actions']);
      expect(node['actions'], ['incrementCounter()']);
    });

    test('full node has the specified key order and shape', () {
      final node = compactNode({
        'warnings': ['careful'],
        'overlay': {'type': 'dialog'},
        'lent': [
          {'name': 'goBack', 'from': 'navigator'},
        ],
        'children': [
          {
            'name': 'PostCardModel',
            'kind': 'widget',
            'state': {'liked': false},
            'actions': [
              {
                'name': 'like',
                'params': [
                  {'name': 'id', 'type': 'int'},
                ],
              },
            ],
          },
        ],
        'actions': [
          {'name': 'a'},
        ],
        'state': {},
        'route': '/home-view',
        'kind': 'route',
        'name': 'HomeViewModel',
      });
      expect(node.keys.toList(), [
        'name',
        'kind',
        'route',
        'state',
        'actions',
        'children',
        'lent',
        'overlay',
        'warnings',
      ]);
      expect(node['children'], [
        {
          'name': 'PostCardModel',
          'state': {'liked': false},
          'actions': ['like(id: int)'],
        },
      ]);
      expect(node['lent'], ['goBack() from navigator']);
      expect(node['overlay'], {'type': 'dialog'});
      expect(node['warnings'], ['careful']);
    });

    test('route, overlay omitted when null', () {
      final node = compactNode({
        'name': 'N',
        'kind': 'widget',
        'route': null,
        'state': {},
        'actions': [],
        'overlay': null,
      });
      expect(node.containsKey('route'), isFalse);
      expect(node.containsKey('overlay'), isFalse);
    });

    test('child actions use signatures and child drops kind', () {
      final node = compactNode({
        'name': 'N',
        'kind': 'route',
        'state': {},
        'actions': [],
        'children': [
          {'name': 'C', 'kind': 'widget', 'state': {}, 'actions': []},
        ],
      });
      expect((node['children'] as List).single,
          {'name': 'C', 'state': {}, 'actions': <String>[]});
    });
  });

  group('compactExploreLine', () {
    test('drops a null input', () {
      final line = compactExploreLine({
        'step': 2,
        'op': 'act',
        'action': 'incrementCounter',
        'input': null,
        'ok': true,
      });
      expect(line.containsKey('input'), isFalse);
      expect(line['action'], 'incrementCounter');
    });

    test('keeps a non-null input', () {
      final line = compactExploreLine({
        'step': 2,
        'op': 'act',
        'input': {'email': 'a@b.c'},
        'ok': true,
      });
      expect(line['input'], {'email': 'a@b.c'});
    });

    test('replaces node and keeps other keys in place', () {
      final line = compactExploreLine({
        'step': 0,
        'op': 'boot',
        'ok': true,
        'node': {
          'name': 'StartupViewModel',
          'kind': 'route',
          'state': {},
          'actions': [
            {'name': 'runStartupLogic'},
          ],
        },
      });
      expect(line.keys.toList(), ['step', 'op', 'ok', 'node']);
      expect((line['node'] as Map)['actions'], ['runStartupLogic()']);
    });

    test('error line is untouched apart from the node', () {
      final error = {
        'code': 'unknown_action',
        'message': 'No action "nope".',
        'available': ['incrementCounter'],
      };
      final line = compactExploreLine({
        'step': 3,
        'op': 'act',
        'action': 'nope',
        'input': null,
        'ok': false,
        'error': error,
        'node': {
          'name': 'HomeViewModel',
          'kind': 'route',
          'state': {},
          'actions': [],
        },
      });
      expect(line['error'], error);
      expect(line['ok'], false);
      expect(line.containsKey('input'), isFalse);
      expect((line['node'] as Map)['actions'], isEmpty);
    });

    test('line without node and error is untouched', () {
      final error = {'code': 'invalid_steps', 'message': 'bad'};
      final input = {'done': true, 'ok': false, 'error': error};
      expect(compactExploreLine(input), input);
    });

    test('done line is untouched', () {
      final input = {
        'done': true,
        'ok': false,
        'steps': 3,
        'networkBlocked': [
          {'method': 'GET', 'url': 'https://example.com'},
        ],
      };
      final out = compactExploreLine(input);
      expect(jsonEncode(out), jsonEncode(input));
    });
  });
}
