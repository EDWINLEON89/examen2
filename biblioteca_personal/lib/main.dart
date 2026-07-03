import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

//======================
// MODELO DE DATOS
//======================

class Book {
  String title;
  String author;
  int pages;
  bool isFiction;

  Book({
    required this.title,
    required this.author,
    required this.pages,
    required this.isFiction,
  });
}

//======================
// APLICACIÓN
//======================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Biblioteca Personal',
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const BibliotecaScreen(),
    );
  }
}

//======================
// PANTALLA PRINCIPAL
//======================

class BibliotecaScreen extends StatefulWidget {
  const BibliotecaScreen({super.key});

  @override
  State<BibliotecaScreen> createState() => _BibliotecaScreenState();
}

class _BibliotecaScreenState extends State<BibliotecaScreen> {
  List<Book> books = [
    Book(
      title: "Cien años de soledad",
      author: "Gabriel García Márquez",
      pages: 471,
      isFiction: true,
    ),
    Book(
      title: "Sapiens",
      author: "Yuval Noah Harari",
      pages: 443,
      isFiction: false,
    ),
    Book(
      title: "1984",
      author: "George Orwell",
      pages: 328,
      isFiction: true,
    ),
  ];

  final tituloController = TextEditingController();
  final autorController = TextEditingController();
  final paginasController = TextEditingController();

  bool esFiccion = true;

  @override
  void dispose() {
    tituloController.dispose();
    autorController.dispose();
    paginasController.dispose();
    super.dispose();
  }

  void mostrarFormulario() {
    tituloController.clear();
    autorController.clear();
    paginasController.clear();
    esFiccion = true;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text("Agregar Libro"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: tituloController,
                      decoration: const InputDecoration(
                        labelText: "Título",
                        prefixIcon: Icon(Icons.book),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: autorController,
                      decoration: const InputDecoration(
                        labelText: "Autor",
                        prefixIcon: Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: paginasController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Páginas",
                        prefixIcon: Icon(Icons.menu_book),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SwitchListTile(
                      title: Text(
                        esFiccion ? "Ficción" : "No Ficción",
                      ),
                      value: esFiccion,
                      onChanged: (valor) {
                        setDialogState(() {
                          esFiccion = valor;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Cancelar"),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (tituloController.text.isEmpty ||
                        autorController.text.isEmpty ||
                        paginasController.text.isEmpty) {
                      return;
                    }

                    setState(() {
                      books.add(
                        Book(
                          title: tituloController.text,
                          author: autorController.text,
                          pages: int.parse(paginasController.text),
                          isFiction: esFiccion,
                        ),
                      );
                    });

                    Navigator.pop(context);
                  },
                  child: const Text("Guardar"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mi Biblioteca"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          Book libro = books[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              leading: Icon(
                Icons.menu_book,
                color:
                    libro.isFiction ? Colors.deepPurple : Colors.blue,
              ),
              title: Text(
                libro.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(libro.author),
                  Text("${libro.pages} páginas"),
                  Text(
                    libro.isFiction ? "Ficción" : "No Ficción",
                    style: TextStyle(
                      color: libro.isFiction
                          ? Colors.deepPurple
                          : Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: mostrarFormulario,
        child: const Icon(Icons.add),
      ),
    );
  }
}