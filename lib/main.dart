import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: BookListScreen(),
    );
  }
}

class BookListScreen extends StatelessWidget {
  const BookListScreen({super.key});

  final List<Map<String, String>> books = const [
    {'title': 'penerapan algoritma k-means tingkat penyebaran pademi', 'author': 'Nayuni Dwitri', 'pdf': 'assets/book1.pdf'},
    {'title': 'pelatihan pembuatan yoghurt di kecamatan kota semarang', 'author': 'Farikha Maharani', 'pdf': 'assets/book2.pdf'},
    {'title': 'pelatihan pembuatan produk olahan hasil pertanin mentimun menjadi spray muka kecantikan', 'author': 'Iqbal Maulana', 'pdf': 'assets/book3.pdf'},
    {'title': 'faktor yang mempengaruhi fraud di pemerintahan klaten', 'author': 'Yanita Maya Adinda', 'pdf': 'assets/book4.pdf'},
    {'title': 'pembuatan pupuk organik dari kotoran ternak untuk meningkatkan produksi pertanian', 'author': 'Adi Ratriyanto', 'pdf': 'assets/book5.pdf'},
    {'title': 'pengembangan website SMK N 3 Sukoharjo', 'author': 'Tino Feri Efendi', 'pdf': 'assets/book6.pdf'},
    {'title': 'eksistensi makanan tradisional di tengah gempuran makanan korea', 'author': 'Meylva Anggraeni Candra', 'pdf': 'assets/book7.pdf'},
    {'title': 'pengembangan sistem informasi akademik berbasis website menggunakan metode RAD', 'author': 'Lukman Santoso', 'pdf': 'assets/book8.pdf'},
    {'title': 'potensi makanan tradisional sebagai daya tarik wisata kuliner di DIY', 'author': 'Minta Harsana', 'pdf': 'assets/book9.pdf'},
    {'title': 'pentingnya gizi balita dan praktik pembuatan bubur jagung sebagai upaya pencegahan stunting di teloyo, wonosari, kab klaten', 'author': 'Muhammad Irfan Arifai', 'pdf': 'assets/book10.pdf'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book List')),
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
                    pdfPath: books[index]['pdf']!,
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
  final String pdfPath;

  const BookDetailScreen({
    super.key,
    required this.title,
    required this.author,
    required this.pdfPath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: $title',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text('Author: $author'),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReadingBookFile(pdfPath: pdfPath),
                  ),
                );
              },
              child: const Text('Read the book'),
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatelessWidget {
  final String pdfPath;

  const ReadingBookFile({super.key, required this.pdfPath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Read PDF')),
      body: SfPdfViewer.asset(pdfPath),
    );
  }
}