class SeedTopic {

  final String number;

  final String titleAr;

  final String titlePs;

  final String contentAr;

  final String contentPs;

  final int startPage;

  final int endPage;


  const SeedTopic({
    required this.number,
    required this.titleAr,
    required this.titlePs,
    required this.contentAr,
    required this.contentPs,
    required this.startPage,
    required this.endPage,
  });


  factory SeedTopic.fromJson(
    Map<String,dynamic> json,
  ){

    return SeedTopic(

      number: json['number'],

      titleAr: json['titleAr'],

      titlePs: json['titlePs'],

      contentAr: json['contentAr'],

      contentPs: json['contentPs'],

      startPage: json['startPage'],

      endPage: json['endPage'],

    );
  }
}