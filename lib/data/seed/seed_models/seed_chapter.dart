import 'seed_topic.dart';



class SeedChapter {


  final String number;

  final String titleAr;

  final String titlePs;

  final List<SeedTopic> topics;



  const SeedChapter({

    required this.number,

    required this.titleAr,

    required this.titlePs,

    required this.topics,

  });




  factory SeedChapter.fromJson(
    Map<String,dynamic> json,
  ){


    return SeedChapter(

      number:
          json['number']
          .toString(),


      titleAr:
          json['titleAr']
          ?.toString() ?? '',


      titlePs:
          json['titlePs']
          ?.toString() ?? '',



    topics:
    (json['topics'] as List<dynamic>? ?? [])
        .map(
          (e) => SeedTopic.fromJson(
            e as Map<String, dynamic>,
          ),
        )
        .toList(),


    );

  }

}