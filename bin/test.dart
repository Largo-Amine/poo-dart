import 'package:oop_dart/model/circle.dart';
import 'package:oop_dart/model/point.dart';
import 'package:oop_dart/model/rectangle.dart';
import 'package:oop_dart/model/shape.dart';

void main() {
  Shape circle = Circle(p1: const Point(x: 10, y: 10), p2: const Point(x: 30, y: 40));
  print(circle.toJson());
  print("Area = ${circle.getArea()}");
  print("Perimeter = ${circle.getPerimeter()}");
  print("Radius = ${(circle as Circle).getRadius()}");
  print("-" * 70);
  
  Shape rectangle = Rectangle(
    p1: Point.from([33, 44]),
    p2: Point.from([77, 88]),
  );
  print(rectangle.toJson());
  print("Area = ${rectangle.getArea()}");
  print("Perimeter = ${rectangle.getPerimeter()}");
  print("Width = ${(rectangle as Rectangle).getWidth()}");
  print("Height = ${rectangle.getHeight()}");
}
