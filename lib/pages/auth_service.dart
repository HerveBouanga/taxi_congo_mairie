class AuthService {

  static bool login(String email, String password) {

    return email.isNotEmpty && password.isNotEmpty;

  }
  
  static bool register(String name, String email, String password) {

    return name.isNotEmpty && email.isNotEmpty && password.length >= 6;

  }

}

