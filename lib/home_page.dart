import 'package:flutter/material.dart';
import 'form_page.dart';
import 'api_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode
          ? const Color(0xff121212)
          : const Color(0xffEEF2FF),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Hello 👋",
                          style: TextStyle(
                            fontSize: 18,
                            color: isDarkMode ? Colors.white70 : Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "Dyah Amarruli",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: isDarkMode ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
                    ),

                    // RIGHT HEADER
                    Row(
                      children: [
                        // DARK MODE BUTTON
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isDarkMode = !isDarkMode;
                            });
                          },

                          child: Container(
                            width: 55,
                            height: 55,

                            margin: const EdgeInsets.only(right: 12),

                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? const Color(0xff2D2D44)
                                  : Colors.black,

                              borderRadius: BorderRadius.circular(15),
                            ),

                            child: Icon(
                              isDarkMode ? Icons.light_mode : Icons.dark_mode,

                              color: Colors.white,
                            ),
                          ),
                        ),

                        // PROFILE
                        Container(
                          width: 65,
                          height: 65,

                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xff7F5AF0), Color(0xff2CB67D)],
                            ),

                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 35,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                // BANNER
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xff7F5AF0), Color(0xff6246EA)],
                    ),

                    borderRadius: BorderRadius.circular(30),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: const [
                      Icon(Icons.flutter_dash, color: Colors.white, size: 60),

                      SizedBox(height: 20),

                      Text(
                        "Dashboard Mahasiswa",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Pemrograman Mobile",

                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                Text(
                  "Menu",

                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),

                const SizedBox(height: 20),

                // FORM MENU
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(builder: (_) => const FormPage()),
                    );
                  },

                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20),

                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? const Color(0xff1E1E1E)
                          : Colors.white,

                      borderRadius: BorderRadius.circular(25),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),

                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Row(
                      children: [
                        Container(
                          width: 70,
                          height: 70,

                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),

                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: const Icon(
                            Icons.edit_note,
                            color: Colors.blue,
                            size: 40,
                          ),
                        ),

                        const SizedBox(width: 20),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                "Form Mahasiswa",

                                style: TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold,
                                  color: isDarkMode
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                "Input Data Mahasiswa",

                                style: TextStyle(
                                  color: isDarkMode
                                      ? Colors.white70
                                      : Colors.grey,

                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                      ],
                    ),
                  ),
                ),

                // API MENU
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(builder: (_) => const ApiPage()),
                    );
                  },

                  child: Container(
                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? const Color(0xff1E1E1E)
                          : Colors.white,

                      borderRadius: BorderRadius.circular(25),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),

                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Row(
                      children: [
                        Container(
                          width: 70,
                          height: 70,

                          decoration: BoxDecoration(
                            color: Colors.purple.withOpacity(0.1),

                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: const Icon(
                            Icons.cloud_done,
                            color: Colors.purple,
                            size: 40,
                          ),
                        ),

                        const SizedBox(width: 20),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                "Data API",

                                style: TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold,
                                  color: isDarkMode
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                "Data Mahasiswa",

                                style: TextStyle(
                                  color: isDarkMode
                                      ? Colors.white70
                                      : Colors.grey,

                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
