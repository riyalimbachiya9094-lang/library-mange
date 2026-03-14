import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class BooksScreen extends StatelessWidget {
  const BooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Library Books"),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('books').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  "Firestore error:\n${snapshot.error}",
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final docs = snapshot.data?.docs ?? [];

          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/empty_books.png",
                    height: 200,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "No Books Found",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final book = docs[index];
              final data = book.data() as Map<String, dynamic>;

              final String title = data['title'] ?? '';
              final String author = data['author'] ?? '';
              final String isbn = data['isbn'] ?? '';
              final int quantity = data['quantity'] ?? 0;
              final bool issued = data['issued'] ?? false;

              return Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  title: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text("$author • ISBN: $isbn"),
                      const SizedBox(height: 6),
                      Text("Quantity: $quantity"),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: issued ? Colors.red : Colors.green,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          issued ? "Issued" : "Available",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: issued ? "Return Book" : "Issue Book",
                        icon: const Icon(Icons.swap_horiz),
                        onPressed: () async {
                          await FirebaseFirestore.instance
                              .collection('books')
                              .doc(book.id)
                              .update({
                            'issued': !issued,
                          });
                        },
                      ),
                      IconButton(
                        tooltip: "Edit Book",
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          showEditDialog(
                            context,
                            docId: book.id,
                            title: title,
                            author: author,
                            isbn: isbn,
                            quantity: quantity,
                            issued: issued,
                          );
                        },
                      ),
                      IconButton(
                        tooltip: "Delete Book",
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await FirebaseFirestore.instance
                              .collection('books')
                              .doc(book.id)
                              .delete();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

void showEditDialog(
  BuildContext context, {
  required String docId,
  required String title,
  required String author,
  required String isbn,
  required int quantity,
  required bool issued,
}) {
  final titleController = TextEditingController(text: title);
  final authorController = TextEditingController(text: author);
  final isbnController = TextEditingController(text: isbn);
  final quantityController = TextEditingController(text: quantity.toString());

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Edit Book"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: "Title",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: authorController,
                decoration: const InputDecoration(
                  labelText: "Author",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: isbnController,
                decoration: const InputDecoration(
                  labelText: "ISBN",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Quantity",
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final updatedQuantity =
                  int.tryParse(quantityController.text.trim());

              if (titleController.text.trim().isEmpty ||
                  authorController.text.trim().isEmpty ||
                  isbnController.text.trim().isEmpty ||
                  updatedQuantity == null ||
                  updatedQuantity <= 0) {
                return;
              }

              await FirebaseFirestore.instance
                  .collection('books')
                  .doc(docId)
                  .update({
                'title': titleController.text.trim(),
                'author': authorController.text.trim(),
                'isbn': isbnController.text.trim(),
                'quantity': updatedQuantity,
                'issued': issued,
              });

              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            child: const Text("Update"),
          ),
        ],
      );
    },
  );
}