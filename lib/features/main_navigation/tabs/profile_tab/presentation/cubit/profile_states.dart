import 'package:equatable/equatable.dart';
import 'package:movies_app/features/auth/domain/user_entity.dart';

enum ProfileStatus {initial , loading , success , failure}

class ProfileStates extends Equatable{

  final ProfileStatus status;
  final UserEntity? user ;
  final String? errorMessage;

  const ProfileStates({
    this.status = ProfileStatus.initial,
    this.user,
    this.errorMessage,
});
  ProfileStates copywith({
    ProfileStatus? status,
    UserEntity? user,
    String? errorMessage,
}) {
    return ProfileStates(
      status: status ?? this.status ,
      user:  user?? this.user,
      errorMessage: errorMessage
    );
  }




  @override

  List<Object?> get props =>[
    status,
    user,
    errorMessage
  ];

}