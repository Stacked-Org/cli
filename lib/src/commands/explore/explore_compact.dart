/// Shrinks one `stacked explore` JSON line: drops a null `input` and replaces
/// `node` with its [compactNode] form. Every other key is kept as-is.
Map<String, dynamic> compactExploreLine(Map<String, dynamic> line) {
  final result = <String, dynamic>{};
  line.forEach((key, value) {
    if (key == 'input' && value == null) return;
    if (key == 'node' && value is Map) {
      result[key] = compactNode(Map<String, dynamic>.from(value));
      return;
    }
    result[key] = value;
  });
  return result;
}

/// Compact form of a node: actions become signature strings and empty
/// optional keys are left out.
Map<String, dynamic> compactNode(Map<String, dynamic> node) {
  final result = <String, dynamic>{
    'name': node['name'],
    'kind': node['kind'],
  };
  if (node['route'] != null) result['route'] = node['route'];
  result['state'] = node['state'];
  result['actions'] = _signatures(node['actions']);

  final children = node['children'];
  if (children is List && children.isNotEmpty) {
    result['children'] = [
      for (final child in children)
        if (child is Map)
          <String, dynamic>{
            'name': child['name'],
            'state': child['state'],
            'actions': _signatures(child['actions']),
          },
    ];
  }

  final lent = node['lent'];
  if (lent is List && lent.isNotEmpty) result['lent'] = _signatures(lent);

  if (node['overlay'] != null) result['overlay'] = node['overlay'];

  final warnings = node['warnings'];
  if (warnings is List && warnings.isNotEmpty) result['warnings'] = warnings;

  return result;
}

List<String> _signatures(Object? actions) {
  if (actions is! List) return const [];
  return [
    for (final action in actions)
      if (action is Map) actionSignature(Map<String, dynamic>.from(action)),
  ];
}

/// One-line signature of an action JSON object, such as
/// `login(email: string, remember?: bool)`.
String actionSignature(Map<String, dynamic> action) {
  final name = action['name'];
  final String signature;
  final unsupported = action['unsupported'];
  if (unsupported != null) {
    signature = '$name(...) [unsupported: $unsupported]';
  } else {
    final params = action['params'];
    final rendered = <String>[];
    if (params is List) {
      for (final param in params) {
        if (param is! Map) continue;
        final optional = param['required'] == false ? '?' : '';
        final type = param['type'] == 'enum' && param['enumValues'] is List
            ? 'enum[${(param['enumValues'] as List).join('|')}]'
            : '${param['type']}';
        rendered.add('${param['name']}$optional: $type');
      }
    }
    signature = '$name(${rendered.join(', ')})';
  }
  final from = action['from'];
  return from != null ? '$signature from $from' : signature;
}
