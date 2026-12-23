import 'package:dox_core/dox_core.dart';
import 'package:dox_core/testing.dart';
import 'package:dox_sample/config/app.dart';
import 'package:dox_sample/generated/dtos.g.dart';
import 'package:test/test.dart';

import 'support/signup.dto.dart';

/// dox_core exports the dox_validation schemas (`v`).
/// The same schema works in a route with `req.validateSchema(schema)`.
void main() {
  test('validation: user input with a fluent schema', () {
    ObjectSchema schema = v.object(<String, Schema<Object?>>{
      'name': v.string().trim().min(3),
      'email': v.string().email(),
    });

    ParseResult<Map<String, dynamic>> ok = schema.safeParse(<String, dynamic>{
      'name': '  Dox  ',
      'email': 'dox@dox.dev',
    });
    expect(ok.success, isTrue);
    expect(ok.value?['name'], 'Dox');

    ParseResult<Map<String, dynamic>> bad = schema.safeParse(<String, dynamic>{
      'name': 'Do',
      'email': 'not-an-email',
    });
    expect(bad.success, isFalse);
    expect(bad.errors.keys, containsAll(<String>['name', 'email']));
  });

  test('a DTO answer has the type errors and the rule errors', () async {
    dtos.add(Signup.schema);
    Route.post('/test/signup', (DoxRequest req) async {
      await req.validate<Signup>();
      return 'ok';
    });
    DoxTestClient client = await DoxTestClient.start(appConfig);
    addTearDown(client.close);

    TestResponse res = await client.post(
      '/test/signup',
      body: <String, dynamic>{'name': 'Do', 'age': 'old'},
    );
    res.expectStatus(422);
    expect(
      (res.json as Map<String, dynamic>).keys,
      containsAll(<String>['name', 'age']),
    );
  });
}
