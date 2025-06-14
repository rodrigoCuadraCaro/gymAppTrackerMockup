import 'package:formz/formz.dart';
import 'package:gym_crm/core/utils/validators/generic_validations.dart';

class EmailFormz extends FormzInput<String, GenericValidations> {
  const EmailFormz.pure() : super.pure('');
  const EmailFormz.dirty([super.value = '']) : super.dirty();

  static final RegExp emailRegExp = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );

  @override
  GenericValidations? validator(String? value) {
    if (value == '' || value == null) return GenericValidations.empty;
    return emailRegExp.hasMatch(value) ? null : GenericValidations.invalid;
  }
}
