import 'package:email_validator/email_validator.dart';

class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    if (!EmailValidator.validate(value)) {
      return 'Please enter a valid email';
    }
    
    return null;
  }
  
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    
    return null;
  }
  
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    
    if (value != password) {
      return 'Passwords do not match';
    }
    
    return null;
  }
  
  static String? validateTopic(String? value) {
    if (value == null || value.isEmpty) {
      return 'Topic is required';
    }
    
    if (value.length < 3) {
      return 'Topic must be at least 3 characters';
    }
    
    return null;
  }
  
  static String? validateSlideCount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Slide count is required';
    }
    
    final count = int.tryParse(value);
    if (count == null) {
      return 'Please enter a valid number';
    }
    
    if (count < 1 || count > 50) {
      return 'Slide count must be between 1 and 50';
    }
    
    return null;
  }
}
