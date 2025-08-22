import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:iqzone_app/Views/quiz_screen.dart';

class QuizCategory extends StatefulWidget {
  const QuizCategory({super.key});

  @override
  State<QuizCategory> createState() => _QuizCategoryState();
}

class _QuizCategoryState extends State<QuizCategory> {
  final CollectionReference myCollection =
      FirebaseFirestore.instance.collection("ListOfQuestions");

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: StreamBuilder(
          stream: myCollection.snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            if (snapshot.hasError ||
                !snapshot.hasData ||
                snapshot.data!.docs.isEmpty) {
              return const Center(
                child: Text("No categories found"),
              );
            }

            // Convert snapshot to a modifiable list
            List<DocumentSnapshot> docs = snapshot.data!.docs;

            // Move "Primary" category to the first index if exists
            final int primaryIndex =
                docs.indexWhere((doc) => doc['title'] == "Primary");
            if (primaryIndex != -1) {
              final primaryDoc = docs.removeAt(primaryIndex);
              docs.insert(0, primaryDoc);
            }

            final List<Color> colors = [
              Colors.purpleAccent,
              Colors.grey,
              Colors.lightGreen,
              Colors.orangeAccent,
              Colors.indigoAccent,
              Colors.redAccent,
              Colors.green,
            ];

            return GridView.builder(
              itemCount: docs.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15),
              itemBuilder: (context, index) {
                final DocumentSnapshot documentSnapshot = docs[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            QuizScreen(categoryName: documentSnapshot['title']),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: colors[index % colors.length],
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.network(
                            documentSnapshot['image_url'],
                            height: 130,
                            width: double.maxFinite,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          documentSnapshot['title'],
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: const TextStyle(
                            height: 1.2,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
