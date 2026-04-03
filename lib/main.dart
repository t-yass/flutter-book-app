import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter/services.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

void main() {
  runApp(MaterialApp(
    home: BookListScreen(),
  ));
}

class BookListScreen extends StatelessWidget {
  BookListScreen({super.key});
  final List<Map<String, String>> books = [
    {
      'title': 'Introduction to Python Programming',
      'author': 'Udayan Das, Aubrey Lawson',
      'description': 'Detailed introduction to Python covering syntax, data types, functions, file handling, OOP, and basic GUI programming with Tkinter.',
      'file': 'assets/pdf/Introduction-to-Python-Programming.pdf'
    },
    {
      'title': 'An Introduction to Programming in Go',
      'author': 'Caleb Doxsey',
      'description': 'Clear, approachable introduction to Go covering fundamentals, concurrency, packages, and testing.',
      'file': 'assets/pdf/an-introduction-to-programming.pdf'
    },
    {
      'title': 'JavaScript For Impatient Programmers',
      'author': 'Dr. Axel Rauschmayer',
      'description': 'Modern JavaScript guide for experienced programmers, covering ES2019+ features, async programming, modules, and advanced concepts.',
      'file': 'assets/pdf/JavaScript-For-Impatient-Programmers.pdf'
    },
    {
      'title': 'JavaScript for beginners',
      'author': 'Daniel Winterstein',
      'description': 'Beginner-friendly introduction to JavaScript covering variables, functions, DOM manipulation, and basic programming concepts.',
      'file': 'assets/pdf/JavaScript-for-beginners.pdf'
    },
    {
      'title': 'Python for Everybody',
      'author': 'Charles R. Severance',
      'description': 'Widely-used introduction to Python covering data structures, web scraping, databases, and data visualization. Designed for non-programmers.',
      'file': 'assets/pdf/Python-for-Everybody.pdf'
    },
    {
      'title': 'PHP Reference: Beginner to Intermediate PHP5',
      'author': 'Mario Lurig',
      'description': 'Reference guide covering PHP5 functions, string manipulation, arrays, file handling, and database operations. Quick-lookup format with examples.',
      'file': 'assets/pdf/PHP-Reference.-Beginner-to-Intermediate.pdf'
    },
    {
      'title': 'Introduction to Matlab for engineering students',
      'author': 'David Houcque',
      'description': 'Practical introduction to MATLAB for engineering students, covering the workspace, arrays, plotting, and basic programming constructs.',
      'file': 'assets/pdf/Introduction-to-Matlab-for-engineering-students.pdf'
    },
    {
      'title': 'A Gentle Introduction to Relational and Object Oriented Databases',
      'author': 'Frank Stajano',
      'description': 'Step-by-step guide to object oriented database',
      'file': 'assets/pdf/a-gentle-introduction-to-relational-and-object-oriented-databases.pdf'
    },
    {
      'title': 'Introduction to Web Development',
      'author': 'Hackr.io',
      'description': 'Quick-start guide for absolute beginners covering frontend (HTML, CSS, JS), backend (databases, servers, APIs), Git, and SEO essentials.',
      'file': 'assets/pdf/Introduction-to-Web-Development.pdf'
    },
    {
      'title': 'Kotlin Notes for Professionals',
      'author': 'GoalKicker',
      'description': 'Quick reference covering Kotlin fundamentals, null safety, collections, lambdas, and generics. CC BY-SA.',
      'file': 'assets/pdf/kotlin-notes-for-professionals.pdf'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book List')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(books[index]['title']!),
            subtitle: Text(books[index]['author']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailScreen(
                    title: books[index]['title']!,
                    author: books[index]['author']!,
                    description: books[index]['description']!,
                    file: books[index]['file']!,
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

class BookDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String description;
  final String file;


  const BookDetailScreen({super.key, required this.title, required this.author, required this.description, required this.file}) ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: $title', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Author: $author', style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
            SizedBox(height: 12),
            Text('Description:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(description, style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Back'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReadingBookFile(file: file),
                  ),
                );
              },
              child: Text('Read the book'),
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatefulWidget {
  final String file;

  const ReadingBookFile({super.key, required this.file});

  @override
  State<ReadingBookFile> createState() => _ReadingBookFileState();
}

class _ReadingBookFileState extends State<ReadingBookFile> {
  String? localPath;

  @override
  void initState() {
    super.initState();
    loadPdf();
  }

  Future<void> loadPdf() async {
    final bytes = await rootBundle.load(widget.file);
    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/temp.pdf");

    await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);

    setState(() {
      localPath = file.path;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Read Book")),
      body: localPath == null
          ? Center(child: CircularProgressIndicator())
          : PDFView(
        filePath: localPath!,
      ),
    );
  }
}