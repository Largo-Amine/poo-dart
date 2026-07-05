import 'dart:convert';
import 'dart:io';
import 'package:oop_dart/model/circle.dart';
import 'package:oop_dart/model/rectangle.dart';
import 'package:oop_dart/model/shape.dart';
import 'package:oop_dart/model/point.dart';
import 'package:oop_dart/model/line.dart';

class GeometricDesign {
  List<Shape> shapes = [];

  GeometricDesign();

  GeometricDesign.fromFile(String fileName) {
    File file = File(fileName);
    String data = file.readAsStringSync();
    dynamic dataObject = json.decode(data);
    List<Shape> dataShapes = (dataObject['shapes'] as List).map((shape) {
      if (shape['type'] == 'Circle') {
        // center is a Map<String, dynamic> containing x and y
        Point p1 = Point.fromJson(shape['center']);
        double radius = shape['radius'];
        Point p2 = Point(x: p1.x + radius, y: p1.y);
        return Circle(p1: p1, p2: p2);
      } else if (shape['type'] == 'Rectangle') {
        Point p1 = Point(x: shape['x'], y: shape['y']);
        double w = shape['width'];
        double h = shape['height'];
        Point p2 = Point(x: p1.x + w, y: p1.y + h);
        return Rectangle(p1: p1, p2: p2);
      } else if (shape['type'] == 'Line') {
        Point p1 = Point.fromJson(shape['p1']);
        Point p2 = Point.fromJson(shape['p2']);
        return Line(p1: p1, p2: p2);
      } else {
        throw Exception("Unknown shape type: ${shape['type']}");
      }
    }).toList();
    shapes = dataShapes;
  }

  Shape add(Shape shape) {
    shapes.add(shape);
    return shape;
  }

  String toJson() {
    JsonEncoder jsonEncoder = JsonEncoder.withIndent(" ");
    return jsonEncoder.convert({"shapes": shapes});
  }

  void save(String fileName) {
    File file = File(fileName);
    file.writeAsStringSync(toJson());
  }

  void show() {
    print("Geometric Design Start ....");
    for (Shape shape in shapes) {
      print("-" * 70);
      print(shape.toString());
      print("Area : ${shape.getArea()}");
      print("Perimeter : ${shape.getPerimeter()}");
      if (shape is Circle) {
        print("Radius= ${shape.getRadius()}");
      } else if (shape is Rectangle) {
        print("Width = ${shape.getWidth()}");
        print("Height = ${shape.getHeight()}");
      } else if (shape is Line) {
        print("Length = ${shape.getLength()}");
      }
    }
  }
}
