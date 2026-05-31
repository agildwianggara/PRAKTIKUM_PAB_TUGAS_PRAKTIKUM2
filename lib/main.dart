import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const AdopsiPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pets),
            label: "Adopsi",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// ================= HOME =================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.black,
              width: 2,
            ),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/foto.png",
                height: 150,
              ),

              const SizedBox(height: 20),

              const Text(
                "Agil Dwi Anggara",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "PRAKTIKUM PAB 2026",
                style: TextStyle(fontSize: 18),
              ),

              const Divider(),

              const ListTile(
                leading: Icon(Icons.badge),
                title: Text("1462300050"),
              ),

              const ListTile(
                leading: Icon(Icons.phone),
                title: Text("0895360821608"),
              ),

              const ListTile(
                leading: Icon(Icons.email),
                title: Text(
                  "agildwianggara@gmail.com",
                ),
              ),

              const ListTile(
                leading: Icon(Icons.location_on),
                title: Text("Surabaya, Jawa Timur"),
              ),

              const ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text("@_anggaraagildwi"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                onPressed: () {},
                child: const Text(
                  "Masuk",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// ================= ADOPSI =================

class AdopsiPage extends StatelessWidget {
  const AdopsiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Project 1"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 10),

              Image.asset(
                "assets/banner.jpg",
                height: 180,
              ),

              const SizedBox(height: 20),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [

                  tombolHewan(
                    context,
                    "Kucing",
                    "Luna",
                    "assets/kucing.jpg",
                    "Kucing yang ramah dan sehat.",
                  ),

                  tombolHewan(
                    context,
                    "Anjing",
                    "Buddy",
                    "assets/anjing.jpg",
                    "Anjing yang aktif dan suka bermain.",
                  ),

                  tombolHewan(
                    context,
                    "Kelinci",
                    "Milo",
                    "assets/kelinci.jpg",
                    "Kelinci yang lucu dan jinak.",
                  ),

                  tombolHewan(
                    context,
                    "Burung",
                    "Rio",
                    "assets/burung.jpg",
                    "Burung yang sehat dan lincah.",
                  ),

                  tombolHewan(
                    context,
                    "Kucing 2",
                    "Kitty",
                    "assets/kucing.jpg",
                    "Kucing Persia yang lucu.",
                  ),

                  tombolHewan(
                    context,
                    "Anjing 2",
                    "Rocky",
                    "assets/anjing.jpg",
                    "Anjing penjaga yang setia.",
                  ),

                  tombolHewan(
                    context,
                    "Kelinci 2",
                    "Snow",
                    "assets/kelinci.jpg",
                    "Kelinci putih yang aktif.",
                  ),

                  tombolHewan(
                    context,
                    "Burung 2",
                    "Coco",
                    "assets/burung.jpg",
                    "Burung yang suka bernyanyi.",
                  ),

                  tombolHewan(
                    context,
                    "Kucing 3",
                    "Mimi",
                    "assets/kucing.jpg",
                    "Kucing yang manja.",
                  ),

                  tombolHewan(
                    context,
                    "Anjing 3",
                    "Max",
                    "assets/anjing.jpg",
                    "Anjing yang ramah dengan anak-anak.",
                  ),
                   tombolHewan(
                    context,
                    "Kelinci 3",
                    "Snow",
                    "assets/kelinci.jpg",
                    "Kelinci putih yang manja.",
                  ),

                  tombolHewan(
                    context,
                    "Burung 3",
                    "Coco",
                    "assets/burung.jpg",
                    "Burung yang suka bebicara.",
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget tombolHewan(
    BuildContext context,
    String kategori,
    String nama,
    String gambar,
    String deskripsi,
  ) {
    return SizedBox(
      width: 150,
      height: 100,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailPage(
                nama: nama,
                gambar: gambar,
                deskripsi: deskripsi,
              ),
            ),
          );
        },
        child: Text(
          kategori,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
// ================= DETAIL =================

class DetailPage extends StatelessWidget {
  final String nama;
  final String gambar;
  final String deskripsi;

  const DetailPage({
    super.key,
    required this.nama,
    required this.gambar,
    required this.deskripsi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(nama),
      ),
      body: Center(
        child: SizedBox(
          width: 350,
          child: Column(
            children: [
              const SizedBox(height: 20),

              Image.asset(
                gambar,
                height: 220,
              ),

              const SizedBox(height: 20),

              Text(
                nama,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                deskripsi,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Jadwalkan Kunjungan"),
                      content: Text(
                        "Ingin mengunjungi $nama di shelter kami?",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("Batal"),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text("AJUKAN ADOPSI"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= PROFILE =================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.black,
              width: 2,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/foto.png",
                height: 120,
              ),

              const SizedBox(height: 20),

              const Text(
                "Agil Dwi Anggara",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "NBI : 1462300050",
              ),
            ],
          ),
        ),
      ),
    );
  }
}