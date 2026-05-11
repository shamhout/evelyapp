abstract class Validators {
  static String? validateName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return "Name is requird";
    }
    if (name.length < 4) {
      return "Name Should at least 6 chars";
    }
    return null;
  }

  static String? validatemail(String? email) {
    if (email == null || email.trim().isEmpty) {
      return "E-mail is requird";
    }
    if (!isvalidemail(email)) {
      return 'email bad format';
    }
    return null;
  }

  static String? validatpassword(String? password) {
    if (password == null || password.trim().isEmpty) {
      return 'password required';
    }
    if (!isvalidpassword(password)) {
      return 'weak password';
    }
    return null;
  }

}

bool isvalidemail(String email) {
  return RegExp(
          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
      .hasMatch(email);
}

bool isvalidpassword(String password) {
  return RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$')
      .hasMatch(password);
}
