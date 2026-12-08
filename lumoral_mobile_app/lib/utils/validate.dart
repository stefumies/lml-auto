enum ErrorCode { empty, email, name, password, termsAndConditions }

class Validator {
  final bool isValid;
  final ErrorCode? errorCode;

  const Validator({required this.isValid, this.errorCode});
}

Validator emptyValidator(String text) {
  return Validator(isValid: text.isEmpty == false, errorCode: text.isEmpty ? ErrorCode.empty : null);
}

Validator nameValidator(String text) {
  final name = text.trim();
  if (name.length < 2) {
    return const Validator(isValid: false, errorCode: ErrorCode.name);
  }

  return const Validator(isValid: true);
}

Validator emailValidator(String text) {
  final RegExp emailRegex = RegExp(
    r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$',
  );
  final email = text.trim();
  if (!emailRegex.hasMatch(email)) {
    return const Validator(isValid: false, errorCode: ErrorCode.email);
  }

  return const Validator(isValid: true);
}

Validator passwordValidator(String text) {
  final password = text.trim();
  if (password.length < 6) {
    return const Validator(isValid: false, errorCode: ErrorCode.password);
  }

  return const Validator(isValid: true);
}

Validator termsAndConditionsValidator(bool agreedsTermsAndConditions) {
  return Validator(
      isValid: agreedsTermsAndConditions, errorCode: agreedsTermsAndConditions ? null : ErrorCode.termsAndConditions);
}

String? validate<T>(T? value, List<Validator Function(T)> validators, Map<ErrorCode, String> errorMappers) {
  if (value == null) {
    return null;
  }

  for (final validator in validators) {
    final validated = validator(value);
    if (!validated.isValid) {
      return errorMappers[validated.errorCode];
    }
  }

  return null;
}
