import 'package:form_field_validator/form_field_validator.dart';

class HWLMinLengthValidator extends TextFieldValidator {
  final int min;

  HWLMinLengthValidator(this.min, {required String errorText})
      : super(errorText);

  @override
  bool get ignoreEmptyValues => false;

  @override
  bool isValid(String? value) {
    if (value != null) {
      return value.trim().length >= min;
    }
    return false;
  }
}
