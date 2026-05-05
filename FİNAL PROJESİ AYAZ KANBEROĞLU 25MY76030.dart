import 'package:flutter/material.dart';

void main() {
  runApp(const DersProgramiUygulamasi());
}

class DersProgramiUygulamasi extends StatelessWidget {
  const DersProgramiUygulamasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const ProgramSayfasi(),
    );
  }
}

class ProgramSayfasi extends StatelessWidget {
  const ProgramSayfasi({super.key});

  //  Ders Programı 
  final List<Map<String, String>> dersler = const [
    {"gun": "Pazartesi", "saat": "09:00 - 12:00", "ders": "Android temel programlama", "sinif": "Lab-2"},
    {"gun": "Salı", "saat": "13:00 - 15:00", "ders": "Veri tabanı", "sinif": "Derslik C101"},
    {"gun": "Çarşamba", "saat": "10:00 - 12:00", "ders": "algoritma uygulamaları", "sinif": "Derslik D218"},
    {"gun": "Perşembe", "saat": "14:00 - 17:00", "ders": "web programlama", "sinif": "Derslik D204"},
    {"gun": "Cuma", "saat": "11:00 - 13:00", "ders": "matematik ve mantık", "sinif": "Online"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Öğrenci Ders Programı"),
        centerTitle: true,
        elevation: 2,
      ),
      body: Column(
        children: [
          // ÜST KISIM: ÖĞRENCİ BİLGİLERİ
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.blue.shade50,
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.blue,
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Ayaz KANBEROĞLU",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text("Okan Üniversitesi", style: TextStyle(color: Colors.grey)),
                      Text("Web Tasarım ve kodlama", style: TextStyle(fontWeight: FontWeight.w500)),
                      Text("1. Sınıf"),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const Divider(height: 1),

          // ALT KISIM: DERS PROGRAMI LİSTESİ
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text(
              "Haftalık Program",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              itemCount: dersler.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        dersler[index]["gun"]!,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                    title: Text(dersler[index]["ders"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${dersler[index]["saat"]} - ${dersler[index]["sinif"]}"),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
