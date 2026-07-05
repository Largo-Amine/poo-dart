import 'package:oop_dart/model/shape.dart';

class Line extends Shape {
  Line({required super.p1, required super.p2});

  @override
  double getArea() => 0.0;

  @override
  double getPerimeter() => p1.distanceTo(p2);

  double getLength() => p1.distanceTo(p2);

  @override
  Map<String, dynamic> toJson() {
    return {
      "type": "Line",
      "p1": p1.toJson(),
      "p2": p2.toJson(),
    };
  }
}
