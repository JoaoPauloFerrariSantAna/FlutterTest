import 'package:intl/intl.dart';

class User
{
  final String id;
  final String fullName;
  final String email;
  final String cellphone;
  final String? profilePickUrl;
  final bool isActive;
  final DateTime createdAt;

  // default
  User({
     required this.id, 
     required this.fullName, 
     required this.email,
     required this.cellphone,
     required this.createdAt,
     this.isActive = true,
     this.profilePickUrl
    });

    User.fromJson(Map<String, dynamic> input)
      : id = input["id"] as String,
        fullName = input["name"] as String,
        email = input["email"] as String,
        cellphone = input["cell"] as String,
        createdAt = DateTime.parse(input["created"]),
        isActive = input["active"] as bool,
        profilePickUrl = input["pickUrl"];

    Map<String, dynamic> toJson() => {
      "id": id,
      "name": fullName,
      "email": email,
      "cellphone": cellphone,
      "createdAt": DateFormat.yMMMMd().format(createdAt),
      "isActive": isActive
    };

    User copyWith({
      String? id,
      String? fullName,
      String? email,
      String? cellphone,
      String? profilePickUrl,
      bool? isActive,
      DateTime? createdAt
    }) {
      return User(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        email: email ?? this.email,
        cellphone: cellphone ?? this.cellphone,
        profilePickUrl: profilePickUrl ?? this.profilePickUrl,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt
      );
    }

    @override
    String toString()
    {
      return 'name: $fullName.\nContanct is:\n- Email: $email.\n- Phone: $cellphone.\n\n\nIs active? ${ isActive? "Yes" : "No" }.\nAccount was created in $createdAt.\n';
    }

    @override
    bool operator ==(other) => (other is User) && (other.id == id);

    @override
    int get hashCode => id.hashCode;

}