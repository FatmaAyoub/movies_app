
import 'package:movies_app/features/update_profile/domain/entities/profile_entity.dart';
abstract class UpdateProfileRepository {
  Future<void> updateProfile(ProfileEntity profile);
}