// ignore_for_file: constant_identifier_names

import 'package:json_annotation/json_annotation.dart';

enum ImageType { network, asset, file, memory, bytes }

enum GenderType {
  @JsonValue(1)
  male,
  @JsonValue(2)
  female,
}

enum SubscriptionStatus {
  @JsonValue("inactive")
  inactive,
  @JsonValue("active")
  active,
  @JsonValue("expired")
  expired,
}

enum AnswerType {
  @JsonValue("PAIN")
  pain,
  @JsonValue("UNCOMFORTABLE")
  uncomfortable,
}

enum DateType {
  @JsonValue(1)
  monday('Monday', 1),
  @JsonValue(2)
  tuesday('Tuesday', 2),
  @JsonValue(3)
  wednesday('Wednesday', 3),
  @JsonValue(4)
  thursday('Thursday', 4),
  @JsonValue(5)
  friday('Friday', 5),
  @JsonValue(6)
  saturday('Saturday', 6),
  @JsonValue(0)
  sunday('Sunday', 0);

  final String name;
  final int value;
  const DateType(this.name, this.value);

  String translate(String? lang) {
    switch (lang) {
      case 'fr':
        return switch (this) {
          DateType.monday => 'Lundi',
          DateType.tuesday => 'Mardi',
          DateType.wednesday => 'Mercredi',
          DateType.thursday => 'Jeudi',
          DateType.friday => 'Vendredi',
          DateType.saturday => 'Samedi',
          DateType.sunday => 'Dimanche',
        };
      default:
        return name;
    }
  }
}