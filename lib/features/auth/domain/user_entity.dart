import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  const UserEntity({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.avatarIndex,
  });

  final String uid;
  final String name;
  final String email;
  final String phone;
  final int avatarIndex;

  @override
  List<Object?> get props => [uid, name, email, phone, avatarIndex];
}