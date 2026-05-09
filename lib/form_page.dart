import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();
  final nimController = TextEditingController();

  // FUNCTION POST API
  Future<void> simpanData() async {
    final response = await http.post(
      Uri.parse('https://69fbf969fce564e259171fbf.mockapi.io/mahasiswa'),

      headers: {"Content-Type": "application/json"},

      body: jsonEncode({
        "nama": namaController.text,
        "nim": nimController.text,
      }),
    );

    if (response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Data berhasil ditambahkan")),
      );

      namaController.clear();
      nimController.clear();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Gagal menambahkan data")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEEF2FF),

      appBar: AppBar(
        title: const Text(
          "Form Mahasiswa",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.white,

        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff7F5AF0), Color(0xff6246EA)],
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            children: [
              const SizedBox(height: 30),

              Container(
                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(30),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    // AVATAR
                    Container(
                      width: 100,
                      height: 100,

                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xff7F5AF0), Color(0xff6246EA)],
                        ),

                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.person,
                        size: 50,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      "Input Data Mahasiswa",

                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff1F1F39),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Silakan isi data mahasiswa dengan benar",

                      style: TextStyle(color: Colors.grey[600], fontSize: 15),
                    ),

                    const SizedBox(height: 35),

                    // NAMA
                    TextFormField(
                      controller: namaController,

                      decoration: InputDecoration(
                        labelText: "Nama Mahasiswa",

                        prefixIcon: const Icon(Icons.person_outline),

                        filled: true,
                        fillColor: const Color(0xffF5F7FF),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),

                          borderSide: BorderSide.none,
                        ),
                      ),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Nama tidak boleh kosong";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // NIM
                    TextFormField(
                      controller: nimController,

                      decoration: InputDecoration(
                        labelText: "NIM",

                        prefixIcon: const Icon(Icons.badge_outlined),

                        filled: true,
                        fillColor: const Color(0xffF5F7FF),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),

                          borderSide: BorderSide.none,
                        ),
                      ),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "NIM tidak boleh kosong";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 35),

                    // BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 58,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff7F5AF0),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            simpanData();
                          }
                        },

                        child: const Text(
                          "Simpan Data",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
