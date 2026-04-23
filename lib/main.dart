import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// --- STEP 1: THE STARTING LINE ---
void main() async {
  // We have to wait for the app to wake up before talking to Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // This connects your app to your Firebase project
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey:
          "AIzaSyBV3BmUG49ipLxkC3549OUuXXLHdTb7__g", // You get these from your Firebase Console
      appId: "1:514059116341:web:b5eadc094b143d3af0b67c",
      messagingSenderId: "514059116341",
      projectId: "studentmark-11271",
    ),
  );

  runApp(const StudentMarksApp());
}

class StudentMarksApp extends StatelessWidget {
  const StudentMarksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const MarkEntryScreen(),
    );
  }
}

// --- STEP 2: THE SCREEN ---
class MarkEntryScreen extends StatefulWidget {
  const MarkEntryScreen({super.key});

  @override
  State<MarkEntryScreen> createState() => _MarkEntryScreenState();
}

class _MarkEntryScreenState extends State<MarkEntryScreen> {
  // These are like "catchers" for what you type in the boxes
  final TextEditingController nameController = TextEditingController();
  final TextEditingController marksController = TextEditingController();

  // This is the function that sends data to the "Cloud Bucket"
  void saveData() {
    String name = nameController.text;
    String marks = marksController.text;

    if (name.isNotEmpty && marks.isNotEmpty) {
      FirebaseFirestore.instance.collection('students').add({
        'name': name,
        'marks': int.parse(marks), // Change text to a number
        'timestamp': FieldValue.serverTimestamp(), // Keeps them in order
      });

      // Clear the boxes so we can type a new student
      nameController.clear();
      marksController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Teacher's Gradebook")),
      body: Column(
        children: [
          // --- THE INPUT FORM ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: "Student Name",
                      ),
                    ),
                    TextField(
                      controller: marksController,
                      decoration: const InputDecoration(
                        labelText: "Marks (0-100)",
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: saveData,
                      child: const Text("Add to Database"),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const Divider(thickness: 2),

          // --- THE LIVE LIST ---
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              // This is the "Magic Window" looking at the database
              stream: FirebaseFirestore.instance
                  .collection('students')
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Text("Something went wrong");
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                return ListView(
                  children: snapshot.data!.docs.map((
                    DocumentSnapshot document,
                  ) {
                    Map<String, dynamic> data =
                        document.data()! as Map<String, dynamic>;
                    return ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.person)),
                      title: Text(data['name']),
                      subtitle: Text("Marks: ${data['marks']}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => document.reference.delete(),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
