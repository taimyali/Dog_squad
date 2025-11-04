class ExerciseModel {
  String exercise, week, date, text;
  ExerciseModel({
    required this.exercise,
    required this.week,
    required this.date,
    required this.text,
  });
}

List<ExerciseModel> exRoutineList = [
  ExerciseModel(
    exercise: "Exercise",
    week: "1 Week",
    date: "March 1, 2023 to March 7, 2023",
    text: "Korem ipsum dolor sit amet, consectetur adipiscing elit.",
  ),
  ExerciseModel(
    exercise: "Exercise",
    week: "2 Week",
    date: "March 1, 2023 to March 7, 2023",
    text: "Korem ipsum dolor sit amet, consectetur adipiscing elit.",
  ),
];
