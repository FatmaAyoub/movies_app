import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/features/update_profile/domain/entities/profile_entity.dart';
import 'package:movies_app/features/update_profile/domain/repository/update_profile_repository.dart';

class UpdateProfileRepositoryImpl implements UpdateProfileRepository{
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  UpdateProfileRepositoryImpl(this._auth , this._firestore);

  @override
  Future<void> updateProfile(ProfileEntity profile) async{
    final user = _auth.currentUser;
   if(user == null){
      throw Exception('No user Logged in ');
    }



    await _firestore.collection('users').doc(user.uid).update({
      'name': profile.name,
      'phone': profile.phone,
      'avatarIndex': profile.avatarId
    });
  }

}