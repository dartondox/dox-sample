import 'package:dox_core/dox_core.dart';

part 'signup.dto.g.dart';

/// A DTO that only the tests use.
@Dto()
class Signup {
  const Signup({required this.name, required this.age});

  @MinLength(3)
  final String name;

  final int age;

  static const DtoSchema<Signup> schema = $SignupDto;
}
