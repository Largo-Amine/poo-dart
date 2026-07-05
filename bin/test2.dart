import 'package:oop_dart/model/geometric.design.dart';

void main() {
  GeometricDesign geometricDesign = GeometricDesign.fromFile("data.json");
  geometricDesign.show();
}
