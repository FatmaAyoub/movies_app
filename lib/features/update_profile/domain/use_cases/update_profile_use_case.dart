
import 'package:movies_app/features/update_profile/domain/entities/profile_entity.dart';
import 'package:movies_app/features/update_profile/domain/repository/update_profile_repository.dart';

class UpdateProfileUseCase {
  final UpdateProfileRepository repository ;
  UpdateProfileUseCase(this.repository);

  Future<void> call(ProfileEntity profile){
    return repository.updateProfile(profile);
  }


}