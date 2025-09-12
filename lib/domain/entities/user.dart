import 'package:equatable/equatable.dart';

class User extends Equatable {
  const User({
    required this.id,
    required this.email,
    required this.name,
    this.avatar,
    this.phoneNumber,
    this.isEmailVerified = false,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String email;
  final String name;
  final String? avatar;
  final String? phoneNumber;
  final bool isEmailVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  /// Creates a User with validation
  factory User.create({
    required final String id,
    required final String email,
    required final String name,
    final String? avatar,
    final String? phoneNumber,
    final DateTime? createdAt,
  }) {
    final user = User(
      id: id,
      email: email,
      name: name,
      avatar: avatar,
      phoneNumber: phoneNumber,
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final errors = user.validate();
    if (errors.isNotEmpty) {
      throw ArgumentError('Invalid User: ${errors.join(', ')}');
    }

    return user;
  }

  /// Validates the User entity and returns a list of validation errors
  List<String> validate() {
    final errors = <String>[];

    // ID validation
    if (id.isEmpty) {
      errors.add('ID cannot be empty');
    }

    // Email validation
    if (email.isEmpty) {
      errors.add('Email cannot be empty');
    } else if (!_isValidEmail(email)) {
      errors.add('Email format is invalid');
    }

    // Name validation
    if (name.isEmpty) {
      errors.add('Name cannot be empty');
    } else if (name.length < 2) {
      errors.add('Name must be at least 2 characters long');
    } else if (name.length > 50) {
      errors.add('Name cannot exceed 50 characters');
    }

    // Phone number validation (if provided)
    if (phoneNumber != null && phoneNumber!.isNotEmpty) {
      if (!_isValidPhoneNumber(phoneNumber!)) {
        errors.add('Phone number format is invalid');
      }
    }

    return errors;
  }

  /// Checks if the User is valid (no validation errors)
  bool get isValid => validate().isEmpty;

  /// Checks if the email is in valid format
  bool _isValidEmail(final String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Checks if the phone number is in valid format
  bool _isValidPhoneNumber(final String phoneNumber) {
    return RegExp(r'^\+?[1-9]\d{1,14}$').hasMatch(phoneNumber);
  }

  /// Gets the display name (first name or full name)
  String get displayName {
    final nameParts = name.split(' ');
    return nameParts.isNotEmpty ? nameParts.first : name;
  }

  /// Gets the initials for avatar
  String get initials {
    final nameParts = name.split(' ');
    if (nameParts.length >= 2) {
      return '${nameParts.first[0]}${nameParts.last[0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  User copyWith({
    final String? id,
    final String? email,
    final String? name,
    final String? avatar,
    final String? phoneNumber,
    final bool? isEmailVerified,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) => User(
    id: id ?? this.id,
    email: email ?? this.email,
    name: name ?? this.name,
    avatar: avatar ?? this.avatar,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    isEmailVerified: isEmailVerified ?? this.isEmailVerified,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        avatar,
        phoneNumber,
        isEmailVerified,
        createdAt,
        updatedAt,
      ];

  @override
  String toString() =>
      'User(id: $id, email: $email, name: $name, '
      'isEmailVerified: $isEmailVerified, createdAt: $createdAt)';
}
