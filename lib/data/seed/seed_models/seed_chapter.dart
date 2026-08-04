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
    Map<String, dynamic> json,
  ) {
    return SeedChapter(
      number: json['number'],

      titleAr: json['titleAr'],

      titlePs: json['titlePs'],

      topics: (json['topics'] as List)
          .map(
            (e) => SeedTopic.fromJson(e),
          )
          .toList(),
    );
  }
}