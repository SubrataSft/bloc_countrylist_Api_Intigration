import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class Country extends Equatable {
  final int id;
  final String name;
  final String capital;
  final String short_description;
  final String flag;

  const Country({
    required this.id,
    required this.name,
    required this.capital,
    required this.short_description,
    required this.flag,
  });


  // decilarise json - object convert kora

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      id: json["id"] as int,
      name: json["name"] as String,
      capital: json["capital"] as String,
      short_description: json["short_description"] as String,
      flag: json["flag"] as String,
    );
  }


  // cilarise  obj-json
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "capital": capital,
      "short_description": short_description,
      "flag": flag,
    };
  }


  @override
  // TODO: implement props
  List<Object?> get props => [id, name, capital, short_description, flag];

  @override
  String toString() {
    // TODO: implement toString
    return "Country(id:$id,name:$name,capital:$capital,short_description:$short_description,flag:$flag)";
  }
}
