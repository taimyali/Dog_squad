import 'package:dogsquad/view/widgets/Bar_Chart/individual_bar.dart';

class BarData {
  final double friAmount;
  final double satAmount;
  final double sunAmount;
  final double monAmount;
  final double tuesAmount;
  final double wedAmount;
  final double thurAmount;

  BarData(
      {required this.friAmount,
      required this.satAmount,
      required this.sunAmount,
      required this.monAmount,
      required this.tuesAmount,
      required this.wedAmount,
      required this.thurAmount});

  List<IndividualBar> barData = [];

  // ignore: non_constant_identifier_names
  void InitializeBarData() {
    barData = [
      IndividualBar(x: 0, y: friAmount),
      IndividualBar(x: 1, y: satAmount),
      IndividualBar(x: 2, y: sunAmount),
      IndividualBar(x: 3, y: monAmount),
      IndividualBar(x: 4, y: tuesAmount),
      IndividualBar(x: 5, y: wedAmount),
      IndividualBar(x: 6, y: thurAmount),
    ];
  }
}
