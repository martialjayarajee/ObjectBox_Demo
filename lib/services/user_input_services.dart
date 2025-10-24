import '../models/user_input.dart';
import '../auto_generated/objectbox.dart';

class UserInputService {
  final box = store.box<UserInput>();

  int save(UserInput input) => box.put(input);

  List<UserInput> getAll() => box.getAll();

  UserInput? getById(int id) => box.get(id);
}