import 'package:formz/formz.dart';
import 'package:gym_crm/core/utils/validators/generic_validations.dart';

class PasswordFormz extends FormzInput<String, GenericValidations> {
  const PasswordFormz.pure() : super.pure('');
  const PasswordFormz.dirty([super.value = '']) : super.dirty();

  static final passwordRegExp = RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$',
  );

  @override
  GenericValidations? validator(String? value) {
    if (value == '' || value == null) return GenericValidations.empty;
    return passwordRegExp.hasMatch(value) ? null : GenericValidations.invalid;
  }
}
