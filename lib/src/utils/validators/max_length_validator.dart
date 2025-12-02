import 'package:form_field_validator/form_field_validator.dart';

class HWLMaxLengthValidator extends TextFieldValidator {
  final int max;

  HWLMaxLengthValidator(this.max, {required String errorText})
      : super(errorText);

  @override
  bool isValid(String? value) {
    if (value != null) {
      return value.trim().length <= max;
    }
    return false;
  }
}
