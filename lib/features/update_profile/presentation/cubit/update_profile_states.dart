enum UpdateProfileStatus{initial , loading , success , failure}




class UpdateProfileStates {
  final UpdateProfileStatus status;
  final int selectedAvatarId;
  final String name;
  final String phone;
  final bool isLoading;
  final String? errorMessage;

  const UpdateProfileStates({
    this.selectedAvatarId=1 ,
    this.name='',
    this.phone='',
    this.isLoading=false,
    this.errorMessage,
    this.status = UpdateProfileStatus.initial
});
  UpdateProfileStates copywith({
    int? selectedAvatarId,
    String? name,
    String? phone,
    bool? isLoading,
    String? errorMessage,
    UpdateProfileStatus? status,
}){
    return UpdateProfileStates(
      selectedAvatarId: selectedAvatarId ?? this.selectedAvatarId,
      name: name?? this.name ,
      phone: phone ?? this.phone ,
      isLoading: isLoading ?? this.isLoading ,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage ,
    );
  }
}