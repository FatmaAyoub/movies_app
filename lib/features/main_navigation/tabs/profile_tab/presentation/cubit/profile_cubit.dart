import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/features/auth/domain/use_cases/get_current_user_use_case.dart';
import 'package:movies_app/features/main_navigation/tabs/profile_tab/presentation/cubit/profile_states.dart';

class ProfileCubit extends Cubit<ProfileStates>{
  final GetCurrentUserUseCase getCurrentUserUseCase;

  ProfileCubit(this.getCurrentUserUseCase) : super(const ProfileStates());

  Future<bool> getProfileData()async{
    emit(state.copywith(status: ProfileStatus.loading));

    final result = await getCurrentUserUseCase();
    // use .fold() 3ashan el repo returns either failure or user Entity
    return result.fold(
          (failure) {
      emit(state.copywith(
        status: ProfileStatus.failure,
        errorMessage: failure.messageKey
      ),
      );
      return false;
    },
           (user) {
      emit(state.copywith(
        status: ProfileStatus.success,
        user: user,

      ),
      );
      return true;
        },
    );
  }
}