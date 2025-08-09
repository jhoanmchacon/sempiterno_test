import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String? id;
  final String? email;
  final String? displayName;
  final String? photoURL;

  const UserEntity({
    this.id,
    this.email,
    this.displayName,
    this.photoURL,
  });

  @override
  List<Object?> get props => [id, email, displayName, photoURL];

  UserEntity copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoURL,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoURL: photoURL ?? this.photoURL,
    );
  }
}
