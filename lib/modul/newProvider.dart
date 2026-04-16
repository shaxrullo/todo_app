import 'package:flutter/widgets.dart';
import 'package:todolist/modul/modulpro.dart';

class listProvider extends ChangeNotifier {
  List<Modulpro> lists = [];
  void addlists({
    required String about,
    required String date,
    required String startTime,
    required String endTime,
    required int how,
  }) {
    lists.add(
      Modulpro(
        date: date,
        endtime: endTime,
        name: about,
        starttime: startTime,
        how: how,
      ),
    );
    notifyListeners();
  }

  List<Modulpro> getTodosByDate(int date) {
    return lists.where((todo) {
      int itemDay = int.tryParse(todo.date.split('.')[0]) ?? 0;
      return itemDay == date;
    }).toList();
  }
}
