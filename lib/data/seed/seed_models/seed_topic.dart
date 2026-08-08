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

      number:
          json['number']
          .toString(),


      titleAr:
          json['titleAr']
          ?.toString() ?? '',


      titlePs:
          json['titlePs']
          ?.toString() ?? '',


      contentAr:
          json['contentAr']
          ?.toString() ?? '',


      contentPs:
          json['contentPs']
          ?.toString() ?? '',



      startPage:
    (json['startPage'] as num?)?.toInt() ?? 0,


endPage:
    (json['endPage'] as num?)?.toInt() ?? 0,

    );


  }

}