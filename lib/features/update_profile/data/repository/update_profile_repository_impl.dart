import 'package:movies_app/features/update_profile/domain/entities/profile_entity.dart';
import 'package:movies_app/features/update_profile/domain/repository/update_profile_repository.dart';

class UpdateProfileRepositoryImpl implements UpdateProfileRepository{
  @override
  Future<void> updateProfile(ProfileEntity profile) async{
    await Future.delayed(const Duration(seconds: 2));

    print('Profile updated successfully!');
    print('Name: ${profile.name}');
    print('Phone: ${profile.phone}');
    print('Avatar ID: ${profile.avatarId}');
  }

}