import 'package:flutter/material.dart';

class Planet {
  final String name;
  final String about;
  final String title;
  final Widget image;
  final String model;
  final int distanceFromSun;
  final double lengthOfDay;
  final double orbitalPeriod;
  final double radius;
  final String mass;
  final double gravity;
  final String surfaceArea;

  Planet({
    required this.name,
    required this.about,
    required this.title,
    required this.image,
    required this.model,
    required this.distanceFromSun,
    required this.lengthOfDay,
    required this.orbitalPeriod,
    required this.radius,
    required this.mass,
    required this.gravity,
    required this.surfaceArea,
  });
}
