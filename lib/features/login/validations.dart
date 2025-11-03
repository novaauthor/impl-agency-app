/// Login validation configuration
/// ------------------------------------
/// Defines the validation rules for Login fields.
/// These configs can easily be extended per client or environment.
/// You can treat this like a Dart-based JSON.
library;

final Map<String, dynamic> loginValidationConfig = {
  "username": {
    "required": true,
    "minLength": 4,
    "maxLength": 16,
    "errorMessages": {
      "required": "Please enter your username",
      "minLength": "Username must be at least 4 characters long",
      "maxLength": "Username cannot exceed 16 characters",
    },
  },
  "password": {
    "required": true,
    "minLength": 3,
    "maxLength": 20,
    "errorMessages": {
      "required": "Please enter your password",
      "minLength": "Password must be at least 6 characters long",
      "maxLength": "Password cannot exceed 20 characters",
    },
  },
};
