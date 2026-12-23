import 'package:dox_core/dox_core.dart';

/// Validation provider
/// --------------------------
/// Opt-in behaviors of dox_validation. Each isolate runs `setup()`.
/// `dtoAllErrors`: a DTO answer has the type errors and the rule errors
/// of all fields at the same time.
class ValidationProvider extends DoxProvider {
  @override
  Future<void> setup() async {
    Validator.flags = const ValidationFlags(dtoAllErrors: true);
  }
}
