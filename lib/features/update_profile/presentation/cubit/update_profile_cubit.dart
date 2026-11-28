import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/constants/regex_constants.dart';
import 'package:movies_app/features/update_profile/domain/entities/profile_entity.dart';
import 'package:movies_app/features/update_profile/domain/use_cases/update_profile_use_case.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_states.dart';

class UpdateProfileCubit extends Cubit<UpdateProfileStates>{
  final UpdateProfileUseCase updateProfileUseCase;
  UpdateProfileCubit({
    required String name,
    required String phone,
    required this.updateProfileUseCase
}) : super(UpdateProfileStates(name: name , phone: phone));

  void selectAvatar(int avatarId){
    emit(state.copywith(selectedAvatarId: avatarId));
  }

  void updateName(String name){
    emit(state.copywith(name: name));
  }

  void updatePhone(String phone){
    emit(state.copywith(phone: phone));
  }

  void updateLoading(bool isLoading){
    emit(state.copywith(isLoading: isLoading));
  }


  Future<void> updateProfile()async{
    try{
      // i use the trim() ti remove empty spaces in the text field
      if(state.name.trim().isEmpty){
        emit(state.copywith(status: UpdateProfileStatus.failure,errorMessage: 'Name cannot be empty'));
        return;
      }
      if(state.phone.trim().isEmpty){
        emit(state.copywith(status: UpdateProfileStatus.failure,errorMessage: 'Phone cannot be empty'));
        return;
      }
      if(!RegExp(RegexConstants.phoneNumber).hasMatch(state.phone.trim())){
        emit(state.copywith(
          status: UpdateProfileStatus.failure,
          errorMessage: 'Phone number should contain 11-digit'
        ));
        return;
      }
      emit(state.copywith(
        status: UpdateProfileStatus.loading
      ));
      final profile = ProfileEntity(
          name: state.name.trim(),
          phone: state.phone.trim(),
          avatarId: state.selectedAvatarId,
      );
      await updateProfileUseCase(profile);

      emit(state.copywith(
        status: UpdateProfileStatus.success,
      ));
      print('Profile updated successfully!');
    }catch(e){
      emit(state.copywith(
        status: UpdateProfileStatus.failure,
        errorMessage: e.toString(),
      ));
    }


  }

  void resetStatus() {
    emit(state.copywith(
      status: UpdateProfileStatus.initial,
    ));
  }
}