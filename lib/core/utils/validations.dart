/// ------------------------------------------------------------
/// Validations Utility
/// ------------------------------------------------------------
/// A reusable, centralized set of validation helper methods.
///
/// ✅ Supports default and custom error messages
/// ✅ Designed to work with ValidationBuilder and config maps
/// ✅ Can be reused in all features (login, register, profile, etc.)
///
/// Example:
///   validator: Validations.combine([
///     (val) => Validations.required(val, errorMessage: 'Name required'),
///     (val) => Validations.minLength(val, 4),
///   ]),
///
library;

import 'package:flutter/material.dart';

class Validations {
  /// 🔹 Checks if value is not empty
  static String? required(String? value, {String? errorMessage, String fieldName = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return errorMessage ?? '$fieldName is required';
    }
    return null;
  }

  /// 🔹 Minimum character length check
  static String? minLength(
    String? value,
    int min, {
    String? errorMessage,
    String fieldName = 'Field',
  }) {
    if (value == null || value.trim().isEmpty) {
      return errorMessage ?? '$fieldName is required';
    }
    if (value.trim().length < min) {
      return errorMessage ?? '$fieldName must be at least $min characters long';
    }
    return null;
  }

  /// 🔹 Maximum character length check
  static String? maxLength(
    String? value,
    int max, {
    String? errorMessage,
    String fieldName = 'Field',
  }) {
    if (value != null && value.trim().length > max) {
      return errorMessage ?? '$fieldName cannot exceed $max characters';
    }
    return null;
  }

  /// 🔹 Email format check
  static String? email(String? value, {String? errorMessage}) {
    if (value == null || value.trim().isEmpty) {
      return errorMessage ?? 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$'); // RFC-like email regex
    if (!emailRegex.hasMatch(value.trim())) {
      return errorMessage ?? 'Invalid email format';
    }
    return null;
  }

  /// 🔹 Numeric-only check
  static String? number(String? value, {String? errorMessage, String fieldName = 'Number'}) {
    if (value == null || value.trim().isEmpty) {
      return errorMessage ?? '$fieldName is required';
    }
    final numRegex = RegExp(r'^\d+$');
    if (!numRegex.hasMatch(value.trim())) {
      return errorMessage ?? '$fieldName must contain only numbers';
    }
    return null;
  }

  /// 🔹 Range validation for numeric input
  static String? range(
    String? value,
    double min,
    double max, {
    String? errorMessage,
    String fieldName = 'Value',
  }) {
    if (value == null || value.trim().isEmpty) {
      return errorMessage ?? '$fieldName is required';
    }
    final parsed = double.tryParse(value);
    if (parsed == null) {
      return errorMessage ?? '$fieldName must be a number';
    }
    if (parsed < min || parsed > max) {
      return errorMessage ?? '$fieldName must be between $min and $max';
    }
    return null;
  }

  /// 🔹 Allows any custom validation logic from UI or config
  static FormFieldValidator<String> custom(String Function(String value)? validator) {
    return (value) {
      if (validator == null) return null;
      return validator(value ?? '');
    };
  }

  /// 🔹 Combines multiple validators in sequence
  ///
  /// Example:
  /// ```
  /// validator: Validations.combine([
  ///   (val) => Validations.required(val),
  ///   (val) => Validations.minLength(val, 3),
  /// ]),
  /// ```
  static FormFieldValidator<String> combine(List<FormFieldValidator<String>> validators) {
    return (value) {
      for (final validator in validators) {
        final result = validator(value);
        if (result != null) return result; // stop on first failure
      }
      return null;
    };
  }
}
