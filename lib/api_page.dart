import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiPage extends StatelessWidget {
  const ApiPage({super.key});

  // FUNCTION GET API
  Future<List<dynamic>> fetchMahasiswa() async {
    final response = await http.get(
      Uri.parse('https://69fbf969fce564e259171fbf.mockapi.io/mahasiswa'),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal mengambil data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEEF2FF),

      appBar: AppBar(
        title: const Text(
          "Data Mahasiswa",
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

      body: FutureBuilder<List<dynamic>>(
        future: fetchMahasiswa(),

        builder: (context, snapshot) {
          // LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // ERROR
          else if (snapshot.hasError) {
            return Center(child: Text("Terjadi Error: ${snapshot.error}"));
          }
          // SUCCESS
          else if (snapshot.hasData) {
            final data = snapshot.data!;

            return ListView.builder(
              padding: const EdgeInsets.all(20),

              itemCount: data.length,

              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 18),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(25),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),

                  child: ListTile(
                    contentPadding: const EdgeInsets.all(18),

                    leading: Container(
                      width: 60,
                      height: 60,

                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xff7F5AF0), Color(0xff6246EA)],
                        ),

                        shape: BoxShape.circle,
                      ),

                      child: Center(
                        child: Text(
                          data[index]['id'].toString(),

                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),

                    title: Text(
                      data[index]['nama'],

                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff1F1F39),
                      ),
                    ),

                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),

                      child: Text(
                        "NIM: ${data[index]['nim']}",

                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey[700],
                          height: 1.5,
                        ),
                      ),
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.grey,
                      size: 18,
                    ),
                  ),
                );
              },
            );
          }

          return const Center(child: Text("Tidak ada data"));
        },
      ),
    );
  }
}
