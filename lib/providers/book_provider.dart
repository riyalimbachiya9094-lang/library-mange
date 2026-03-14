import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../services/firestore_service.dart';

class BookProvider extends ChangeNotifier {

  List<Book> books = [];

  bool loading = true;

  final FirestoreService firestore = FirestoreService();

  BookProvider(){
    listenBooks();
  }

  void listenBooks(){

    firestore.getBooks().listen((data){

      books = data;

      loading = false;

      notifyListeners();

    });

  }

  void addBook(Book book){

    firestore.addBook(book);

  }

  void deleteBook(int index){

    // delete not implemented by index with firestore
  }

  void toggleIssue(int index){

    books[index].issued = !books[index].issued;

    notifyListeners();

  }

  void updateBook(int index, Book updatedBook){

    books[index] = updatedBook;

    notifyListeners();

  }

}