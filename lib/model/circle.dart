import 'dart:math';
import 'package:oop_dart/model/shape.dart';

class Circle extends Shape {
  Circle({required super.p1, required super.p2});

  @override
  double getArea() {
    double radius = getRadius();
    return pi * radius * radius;
  }

  @override
  double getPerimeter() {
    double radius = getRadius();
    return 2 * pi * radius;
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "type": "Circle",
      "center": p1.toJson(),
      "radius": getRadius()
    };
  }

  double getRadius() {
    return p1.distanceTo(p2);
  }
}
