import 'package:objectbox/objectbox.dart';
import '../models/user_input.dart';
import 'objectbox.g.dart';

late final Store store;

Future<void> initObjectBox() async {
  store = await openStore();
}