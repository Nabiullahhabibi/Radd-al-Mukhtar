import 'seed_chapter.dart';



class SeedBook {


  final String titleAr;

  final String titlePs;

  final String author;

  final List<SeedChapter> chapters;



  const SeedBook({

    required this.titleAr,

    required this.titlePs,

    required this.author,

    required this.chapters,

  });




  factory SeedBook.fromJson(
    Map<String,dynamic> json,
  ){


    return SeedBook(

      titleAr:
          json['titleAr']?.toString() ?? '',


      titlePs:
          json['titlePs']?.toString() ?? '',


      author:
          json['author']?.toString() ?? '',



      chapters:
          (json['chapters'] as List<dynamic>? ?? [])

          .map(

            (e) =>
              SeedChapter.fromJson(e),

          )

          .toList(),


    );

  }

}