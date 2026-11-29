import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
 final String name;
 final  String phone;
 final int avatarId;

 const ProfileEntity({
   required this.name,
   required this.phone,
   required this.avatarId
});

  @override
  List<Object?> get props =>[
    name,
    phone,
    avatarId
  ];
}