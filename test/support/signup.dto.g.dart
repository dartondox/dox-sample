// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [Signup].
const DtoSchema<Signup> $SignupDto = _$SignupDto();

class _$SignupDto extends DtoSchema<Signup>
    implements JsonObjectWriter, JsonObjectReader {
  const _$SignupDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['name', 'age']);
  static final JsonRun _nameKey = JsonRun('{"name":');
  static final JsonRun _ageKey = JsonRun(',"age":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => Signup;

  @override
  String get name => 'Signup';

  @override
  bool get usesRequiredWhen => false;

  @override
  Signup? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // name: String
    Object? name = state.string(
      state.read(input, 'name'),
      path,
      'name',
      _messages,
    );
    if (name == null || name is Undefined)
      state.required(path, 'name', _messages);
    // age: int
    Object? age = state.integer(
      state.read(input, 'age'),
      path,
      'age',
      _messages,
    );
    if (age == null || age is Undefined) state.required(path, 'age', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (name is String) {
      if (!(name.runes.length >= 3)) {
        state.fail(
          path,
          'name',
          IssueCodes.minLength,
          DefaultMessages.minLength,
          name,
          params: const <String, Object?>{'min': 3},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return Signup(name: name as String, age: age as int);
  }

  @override
  Signup? readObject(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? name = undefined;
    Object? age = undefined;
    for (
      int $at = $reader.firstKey(_jsonKeys);
      $at != JsonKeys.end;
      $at = $reader.nextKey(_jsonKeys, $at)
    ) {
      switch ($at) {
        case 0:
          name = state.string($reader.string(), path, 'name', _messages);
        case 1:
          age = state.integer($reader.integer(), path, 'age', _messages);
        default:
          $reader.skip();
      }
    }
    if (name == null || name is Undefined) $reader.giveUp();
    if (age == null || age is Undefined) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
    if (name is String) {
      if (!(name.runes.length >= 3)) {
        state.fail(
          path,
          'name',
          IssueCodes.minLength,
          DefaultMessages.minLength,
          name,
          params: const <String, Object?>{'min': 3},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return Signup(name: name as String, age: age as int);
  }

  @override
  Signup fromMap(Map<String, dynamic> map) {
    return Signup(
      name: map['name'] as String,
      age: (map['age'] as num).toInt(),
    );
  }

  @override
  Map<String, dynamic> toMap(Signup dto) {
    return <String, dynamic>{'name': dto.name, 'age': dto.age};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeSignup(object as Signup, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'Signup',
      'properties': <String, dynamic>{
        'name': <String, dynamic>{'type': 'string', 'minLength': 3},
        'age': <String, dynamic>{'type': 'integer'},
      },
      'required': <dynamic>['name', 'age'],
    };
  }
}

/// Writes the JSON of [Signup], as `toMap()` gives it.
void $writeSignup(Signup dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a22656d616e227b);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, dto.name);
    writer.word(at, 0x3a22656761222c22);
    at += 8;
    at = writer.putInt(at, dto.age);
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$SignupDto._nameKey);
  writer.string(dto.name);
  writer.run(_$SignupDto._ageKey);
  writer.integer(dto.age);
  writer.run(_$SignupDto._end);
}
