/// VALIDATOR FUNCTION FOR REGISTRATION PASSWORD TEXT FIELDS
String? validatePasswordRegistration(String? value) {
  RegExp regexA = RegExp(r'^(?=.*?[A-Z])');
  RegExp regexB = RegExp(r'^(?=.*?[a-z])');
  RegExp regexC = RegExp(r'^(?=.*?[0-9])');
  RegExp regexSpecial = RegExp(r'^(?=.*?[!@#\$&*~])');
  RegExp regexDot = RegExp(r'\.');

  if (value == null || value.isEmpty) {
    return 'Enter a valid password';
  } else if (!regexA.hasMatch(value)) {
    return 'Password must contain an upper case letter';
  } else if (!regexB.hasMatch(value)) {
    return 'Password must contain a lower case letter';
  } else if (!regexC.hasMatch(value)) {
    return 'Password must contain a number';
  } else if (!regexSpecial.hasMatch(value)) {
    return 'Password must contain at least one special character';
  } else if (regexDot.hasMatch(value)) {
    return 'Password must not contain a dot (.) character';
  } else if (value.length < 8) {
    return 'Password must be at least 8 characters';
  } else {
    return null;
  }
}

/// VALIDATOR FUNCTION FOR REGISTRATION PASSWORD TEXT FIELDS
String? validateOldPassword(String? value) {
  RegExp regexA = RegExp(r'^(?=.*?[A-Z])');
  RegExp regexB = RegExp(r'^(?=.*?[a-z])');
  RegExp regexC = RegExp(r'^(?=.*?[0-9])');
  RegExp regexSpecial = RegExp(r'^(?=.*?[!@#\$&*~])');
  RegExp regexDot = RegExp(r'\.');

  if (value == null || value.isEmpty) {
    return 'Enter old password';
  } else if (!regexA.hasMatch(value)) {
    return 'Password must contain an upper case letter';
  } else if (!regexB.hasMatch(value)) {
    return 'Password must contain a lower case letter';
  } else if (!regexC.hasMatch(value)) {
    return 'Password must contain a number';
  } else if (!regexSpecial.hasMatch(value)) {
    return 'Password must contain at least one special character';
  } else if (regexDot.hasMatch(value)) {
    return 'Password must not contain a dot (.) character';
  } else if (value.length < 8) {
    return 'Password must be at least 8 characters';
  } else {
    return null;
  }
}

/// VALIDATOR FUNCTION FOR PASSWORD TEXT FIELDS
String? validatePasswordLogin(String? value) {
  if ((value?.length ?? 0) < 8) {
    return 'Password must be atleast 8 charachters';
  } else {
    return null;
  }
}

/// VALIDATOR FUNCTION FOR  NAME TEXT FIELDS
String? validateName(String? value) {
  if (value == null || value == '') {
    return 'Enter your name';
  }
  return null;
}

/// VALIDATOR FUNCTION FOR  PHONE FIELDS

String? validatePhone(String? value) {
  if (value == null || value.isEmpty) {
    return 'Phone number is required.';
  }
  const pattern = r'^[6-9]\d{9}$';
  final regExp = RegExp(pattern);
  if (!regExp.hasMatch(value.trim())) {
    return 'Enter a valid phone number.';
  }
  return null;
}
