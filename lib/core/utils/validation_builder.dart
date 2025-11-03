import 'package:flutter/material.dart';
import 'validations.dart';

/// ---------------------------------------------------------------------------
/// ValidationBuilder
/// ---------------------------------------------------------------------------
/// Dynamically builds validator functions from config maps.
/// Ideal for feature-level or client-specific validation setups.
///
/// Example usage:
/// ```dart
/// validator: ValidationBuilder.fromConfig(loginValidationConfig['username']),
/// ```
///
/// Supported keys in config map:
///   - required: bool
///   - minLength: int
///   - maxLength: int
///   - email: bool
///   - number: bool
///   - range: [min, max]
///   - custom: FormFieldValidator<String>
///   - errorMessages: { "required": "...", "minLength": "...", etc. }
///
/// ---------------------------------------------------------------------------
class ValidationBuilder {
  /// Builds a combined [FormFieldValidator] from a field's config map.
  static FormFieldValidator<String> fromConfig(Map<String, dynamic> config) {
    final validators = <FormFieldValidator<String>>[];

    // Extract error messages if defined
    final errorMessages = Map<String, String>.from(config['errorMessages'] ?? {});

    // 🔹 Required
    if (config['required'] == true) {
      validators.add((val) => Validations.required(val, errorMessage: errorMessages['required']));
    }

    // 🔹 Min Length
    if (config['minLength'] != null) {
      validators.add(
        (val) => Validations.minLength(
          val,
          config['minLength'],
          errorMessage: errorMessages['minLength'],
        ),
      );
    }

    // 🔹 Max Length
    if (config['maxLength'] != null) {
      validators.add(
        (val) => Validations.maxLength(
          val,
          config['maxLength'],
          errorMessage: errorMessages['maxLength'],
        ),
      );
    }

    // 🔹 Email format
    if (config['email'] == true) {
      validators.add((val) => Validations.email(val, errorMessage: errorMessages['email']));
    }

    // 🔹 Numeric validation
    if (config['number'] == true) {
      validators.add((val) => Validations.number(val, errorMessage: errorMessages['number']));
    }

    // 🔹 Range (for numeric values)
    if (config['range'] != null) {
      final range = config['range'];
      if (range is List && range.length == 2) {
        validators.add(
          (val) => Validations.range(
            val,
            range[0].toDouble(),
            range[1].toDouble(),
            errorMessage: errorMessages['range'],
          ),
        );
      }
    }

    // 🔹 Custom validator (passed directly)
    if (config['custom'] is FormFieldValidator<String>) {
      validators.add(config['custom']);
    }

    // Combine all into a single validator
    return Validations.combine(validators);
  }
}
