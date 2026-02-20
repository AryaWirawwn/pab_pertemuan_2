import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController taskController = TextEditingController(); // Controller untuk text field nama tugas
  final List<String> tasks = []; // List untuk menampung daftar tugas

  // Fungsi untuk tambah tugas
  void tambahTask() {
    if (taskController.text.isNotEmpty) {
      setState(() {
        tasks.add(taskController.text);
      });
      taskController.clear();
    }
  }

  // Fungsi untuk hapus tugas
  void hapusTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("To Do List"),
          backgroundColor: Colors.teal,
        ),
        body: Padding( // Padding untuk memberikan ruang kosong di sekeliling widget anak (child)
          padding: const EdgeInsets.all(20), // Untuk mengatur ukuran padding
          child: Column(
            children: [
              TextField( 
                controller: taskController,
                decoration: const InputDecoration(
                  labelText: "Masukkan Task",
                  border: OutlineInputBorder(),
                ),
              ), //Textfield untuk daftar tugas
              const SizedBox(height: 10), //SizedBox digunakan untuk memberikan jarak antara widget
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: tambahTask,
                  child: const Text("Tambah"),
                ), //SizedBox digunakan untuk mengubah lebar widget button
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        title: Text(tasks[index]),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => hapusTask(index),
                        ), // IconButton untuk membuat sebuah icon dapat di klik
                      ),
                    );
                  },
                ), // ListView.builder untuk menampilkan daftar tugas
              ), // Expanded untuk mengambil seluruh ruang tersisa untuk widget anak (child)
            ],
          ),
        ),
      ),
    );
  }
}