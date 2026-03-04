import 'dart:convert';
import 'User.dart';

void main()
{
  final json =  jsonDecode('{"id": "usr-4f8a", "name": "Ana Lima", "email": "ana.lima@exemplo.com", "cell": "+5511999990000", "created": "2024-09-15T10:30:00Z", "active": true, "pickUrl": null}') as Map<String, dynamic>;

  User user = User(
    id: "usr123",
    fullName: "john",
    email: "johndoe@gmaill.com",
    cellphone: "123456",
    createdAt: DateTime.now()
  );

  User user2 = User(
    id: "usr123",
    fullName: "john",
    email: "johndoe@gmaill.com",
    cellphone: "123456",
    createdAt: DateTime.now()
  );

  User user3 = User.fromJson(json);
  User user4 = user.copyWith(profilePickUrl: "1234567891000");
  
  print(user3);
  print(user == user2);
  print(user4);
  print(user.toJson());
}