import '../database/app_database.dart';

import 'seed_loader.dart';

import 'seed_models/seed_book.dart';
import 'seed_models/seed_chapter.dart';
import 'seed_models/seed_topic.dart';



class DatabaseSeeder {


  final AppDatabase database;

  final SeedLoader loader;



  const DatabaseSeeder({
    required this.database,
    required this.loader,
  });



  Future<void> seed() async {


    final books =
        await loader.loadBooks();



    await database.transaction(() async {


      for (final book in books) {


        await _insertBook(book);


      }


    });


  }



  // ============================================================
  // BOOK
  // ============================================================


  Future<void> _insertBook(
    SeedBook book,
  ) async {


    final bookId =
        await database.into(
          database.books,
        )
        .insert(

          BooksCompanion.insert(

            titleAr: book.titleAr,

            titlePs: book.titlePs,

            author: book.author,

          ),

        );



    for(
      var i = 0;
      i < book.chapters.length;
      i++
    ){


      await _insertChapter(

        bookId: bookId,

        chapter: book.chapters[i],

        sortOrder: i,

      );


    }

  }




  // ============================================================
  // CHAPTER
  // ============================================================


  Future<void> _insertChapter({

    required int bookId,

    required SeedChapter chapter,

    required int sortOrder,

  }) async {



    final chapterId =
        await database.into(
          database.chapters,
        )
        .insert(

          ChaptersCompanion.insert(

            bookId: bookId,

            number: chapter.number,

            titleAr: chapter.titleAr,

            titlePs: chapter.titlePs,

            sortOrder: sortOrder,

          ),

        );




    for(
      var i = 0;
      i < chapter.topics.length;
      i++
    ){


      await _insertTopic(

        chapterId: chapterId,

        topic: chapter.topics[i],

        sortOrder: i,

      );


    }

  }




  // ============================================================
  // TOPIC
  // ============================================================


  Future<void> _insertTopic({

    required int chapterId,

    required SeedTopic topic,

    required int sortOrder,

  }) async {



    await database.into(
      database.topics,
    )
    .insert(

      TopicsCompanion.insert(

        chapterId: chapterId,

        number: topic.number,

        titleAr: topic.titleAr,

        titlePs: topic.titlePs,

        contentAr: topic.contentAr,

        contentPs: topic.contentPs,

        startPage: topic.startPage,

        endPage: topic.endPage,

        sortOrder: sortOrder,

      ),

    );


  }

}