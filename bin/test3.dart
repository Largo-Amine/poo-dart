import 'package:oop_dart/model/circle.dart';
import 'package:oop_dart/model/geometric.design.dart';
import 'package:oop_dart/model/point.dart';
import 'package:oop_dart/model/rectangle.dart';

void main() {
  final geometricDesign = GeometricDesign();
  geometricDesign.add(
    Circle(p1: Point.from([10, 20]), p2: Point.from([30, 40])),
  );
  geometricDesign.add(
    Circle(p1: Point.from([33, 44]), p2: Point.from([55, 66])),
  );
  geometricDesign.add(
    Rectangle(p1: Point.from([100, 200]), p2: Point.from([300, 400])),
  );
  print(geometricDesign.toJson());
  geometricDesign.show();
  geometricDesign.save("data.json");
}
