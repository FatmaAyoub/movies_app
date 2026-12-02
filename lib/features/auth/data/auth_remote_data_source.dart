import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/features/auth/data/user_model.dart';


abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    required String phone,
    required int avatarIndex,
  });
  Future<void> resetPassword(String email);
  Future<UserModel> signInWithGoogle();
  Future<UserModel> getCurrentUser();
  Future<void> deleteAccount();
  Future<void> logout();

}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    required String phone,
    required int avatarIndex,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = UserModel(
      uid: credential.user!.uid,
      name: name,
      email: email,
      phone: phone,
      avatarIndex: avatarIndex,
    );
    await credential.user!.updateDisplayName(name);
    await _users.doc(user.uid).set(user.toJson());
    return user;
  }



@override
Future<UserModel> login({
  required String email,
  required String password,
}) async {
  final credential = await _auth.signInWithEmailAndPassword(
    email: email,
    password: password,
  );
  final firebaseUser = credential.user!;
  final docRef = _users.doc(firebaseUser.uid);
  final doc = await docRef.get();

  if (doc.exists && doc.data() != null) {
    return UserModel.fromJson(doc.data()!);
  }

  final fallbackUser = UserModel(
    uid: firebaseUser.uid,
    name: firebaseUser.displayName ?? '',
    email: firebaseUser.email ?? email,
    phone: firebaseUser.phoneNumber ?? '',
    avatarIndex: 0,
  );
  await docRef.set(fallbackUser.toJson());
  return fallbackUser;
}


  @override
  Future<void> resetPassword(String email) =>
      _auth.sendPasswordResetEmail(email: email);


@override
Future<UserModel> signInWithGoogle() async {
  final userCredential =
      await _auth.signInWithProvider(GoogleAuthProvider());
  final firebaseUser = userCredential.user!;

  final docRef = _users.doc(firebaseUser.uid);
  final doc = await docRef.get();
  if (doc.exists) return UserModel.fromJson(doc.data()!);

  final user = UserModel(
    uid: firebaseUser.uid,
    name: firebaseUser.displayName ?? '',
    email: firebaseUser.email ?? '',
    phone: firebaseUser.phoneNumber ?? '',
    avatarIndex: 1,
  );
  await docRef.set(user.toJson());
  return user;
}

  @override
  Future<void> deleteAccount() async{
    final user = _auth.currentUser;

    if(user == null){
      throw Exception('No user logged in');
    }


    //authentication acc
    await user.delete();
  }

  @override
  Future<UserModel> getCurrentUser()async {
    final user = _auth.currentUser;

    if(user == null){
      throw Exception('No user Logged in ');
    }
    final doc = await _users.doc(user.uid).get();

    if(! doc.exists || doc.data()==null){
      throw Exception('No User data Found');
    }
    return UserModel.fromJson(doc.data()!);
  }

  @override
  Future<void> logout() async{
    await _auth.signOut();
  }

}



