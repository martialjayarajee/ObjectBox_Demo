import 'package:objectbox/objectbox.dart';

@Entity()
class UserInput {
  int id;
  String field1;
  String field2;
  String field3;
  String field4;

  UserInput({
    this.id = 0,
    required this.field1,
    required this.field2,
    required this.field3,
    required this.field4,
  });
}