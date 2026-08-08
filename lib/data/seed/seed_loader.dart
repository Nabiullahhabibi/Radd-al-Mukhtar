import 'dart:convert';

import 'package:flutter/services.dart';

import 'seed_models/seed_book.dart';


class SeedLoader {


  Future<List<SeedBook>> loadBooks() async {


    final jsonString =
        await rootBundle.loadString(
          'assets/database/radd_al_mukhtar_test.json',
        );



    final Map<String, dynamic> json =
        jsonDecode(jsonString)
            as Map<String, dynamic>;



    final List<dynamic> books =
        json['books']
            as List<dynamic>;



    return books
        .map(
          (book) => SeedBook.fromJson(
            book as Map<String, dynamic>,
          ),
        )
        .toList();


  }

}