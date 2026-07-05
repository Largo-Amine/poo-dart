import 'package:oop_dart/model/geometric.design.dart';
import 'package:oop_dart/model/point.dart';
import 'package:oop_dart/model/line.dart';

void main() {
  final geometricDesign = GeometricDesign();
  
  // We add a new line to our design
  geometricDesign.add(
    Line(p1: const Point(x: 0, y: 0), p2: const Point(x: 100, y: 100)),
  );
  
  // Save it
  geometricDesign.save("data_with_line.json");
  
  // Read it back and display
  print("--- Loading from data_with_line.json ---");
  GeometricDesign reloadedDesign = GeometricDesign.fromFile("data_with_line.json");
  reloadedDesign.show();
}
