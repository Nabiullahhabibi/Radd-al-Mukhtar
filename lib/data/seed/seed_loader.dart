import 'dart:convert';

import 'package:flutter/services.dart';

import 'seed_models/seed_book.dart';


class SeedLoader {


  Future<SeedBook> loadBook() async {


    final jsonString = await rootBundle.loadString(
      'assets/database/radd_al_mukhtar.json',
    );


    final json = jsonDecode(jsonString);


    return SeedBook.fromJson(
      json['book'],
    );
  }
}