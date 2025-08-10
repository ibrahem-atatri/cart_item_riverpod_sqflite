import 'package:flutter/material.dart';

class Item {
  int id;
  String title;
  int r;
  int g;
  int b;
  int favorite = 0;
  Item({
    required this.id,
    required this.title,
    required this.r,
    required this.g,
    required this.b,
    this.favorite = 0,
  });

  Map<String, dynamic> toMap() {
    return {'title': title, 'r': r, 'g': g, 'b': b, 'favorite': favorite};
  }

  factory Item.fromJson(Map<String, dynamic> item) => Item(
    id: item['id'],
    title: item['title'],
    r: item['r'],
    g: item['g'],
    b: item['b'],
    favorite: item['favorite'],
  );
  Item copyWith({
    int? id,
    String? title,
    int? r,
    int? g,
    int? b,
    int? favorite,
  }) {
    return Item(
      id: id ?? this.id,
      title: title ?? this.title,
      r: r ?? this.r,
      g: g ?? this.g,
      b: b ?? this.b,
      favorite: favorite ?? this.favorite,
    );
  }

  @override
  bool operator ==(Object other) {
    // TODO: implement ==
    return super == other;
  }
}
