import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/book_model.dart';

class FirestoreService {

  final CollectionReference booksCollection =
      FirebaseFirestore.instance.collection('books');

  Future<void> addBook(Book book) async {

    await booksCollection.add(book.toJson());

  }

  Stream<List<Book>> getBooks() {

    return booksCollection.snapshots().map((snapshot) {

      return snapshot.docs.map((doc) {

        return Book.fromJson(
          doc.data() as Map<String, dynamic>,
        );

      }).toList();

    });

  }

  Future<void> deleteBook(String id) async {

    await booksCollection.doc(id).delete();

  }

}