import 'package:equatable/equatable.dart';

enum UpdateProfileStatus{initial , loading , success , failure}




class UpdateProfileStates extends Equatable {
  final UpdateProfileStatus status;
  final int selectedAvatarId;
  final String name;
  final String phone;
  final String? errorMessage;

  const UpdateProfileStates({
    this.selectedAvatarId=1 ,
    this.name='',
    this.phone='',
    this.errorMessage,
    this.status = UpdateProfileStatus.initial
});
  UpdateProfileStates copywith({
    int? selectedAvatarId,
    String? name,
    String? phone,
    String? errorMessage,
    UpdateProfileStatus? status,
    bool clearErrorMessage = false,
}){
    return UpdateProfileStates(
      selectedAvatarId: selectedAvatarId ?? this.selectedAvatarId,
      name: name?? this.name ,
      phone: phone ?? this.phone ,
      status: status ?? this.status,
      errorMessage: clearErrorMessage ? null: errorMessage ?? this.errorMessage ,
    );
  }
  // props (properties) for equatable comparing
  @override
  List<Object?> get props => [
    status,
    selectedAvatarId,
    name,
    phone,
    errorMessage,
  ];
}