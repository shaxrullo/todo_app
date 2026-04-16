import 'package:flutter/material.dart';
import 'package:todolist/modul/modul.dart';

List<String> taskNames = [
  "Research process",
  "Team meeting",
  "UI Design",
  "Code implementation",
  "Testing process",
  "Fix bugs",
  "Write documentation",
  "Client discussion",
  "Update project",
  "Review code",
];

List<Color> colors = [
  Colors.brown.shade100,
  Colors.brown.shade200,
  Colors.brown.shade300,
  Colors.brown.shade400,
  Colors.brown.shade500,
  Colors.brown.shade600,
  Colors.blue.shade100,
  Colors.blue.shade200,
  Colors.blue.shade300,
  Colors.blue.shade400,
  Colors.blue.shade500,
  Colors.blue.shade600,
  Colors.green.shade100,
  Colors.green.shade200,
  Colors.green.shade300,
  Colors.green.shade400,
  Colors.green.shade500,
  Colors.green.shade600,
  Colors.orange.shade100,
  Colors.orange.shade200,
  Colors.orange.shade300,
  Colors.orange.shade400,
  Colors.orange.shade500,
  Colors.orange.shade600,
  Colors.purple.shade100,
  Colors.purple.shade200,
  Colors.purple.shade300,
  Colors.purple.shade400,
  Colors.purple.shade500,
  Colors.purple.shade600,
  Colors.red.shade100,
  Colors.red.shade200,
  Colors.red.shade300,
  Colors.red.shade400,
  Colors.red.shade500,
  Colors.red.shade600,
  Colors.teal.shade100,
  Colors.teal.shade200,
  Colors.teal.shade300,
  Colors.teal.shade400,
  Colors.teal.shade500,
  Colors.teal.shade600,
];

List<Modul> toDo = List.generate(65, (index) {
  int day = (index ~/ 5) + 1;
  int insiteindex = index % 5;
  int startHour = 7 + (insiteindex * 2);
  int endHours = startHour + 2;

  return Modul(
    color: colors[index % colors.length],
    date: day,
    name: taskNames[index % taskNames.length],
    time: "${startHour.toString().padLeft(2, '0')}:00",
    time1: "${endHours.toString().padLeft(2, '0')}:00",
  );
});
