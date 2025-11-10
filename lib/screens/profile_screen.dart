import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'edit_profile_screen.dart'; // halaman edit profil

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    // Data dummy
    const String userName = 'Rinyyani Dwi Hartati';
    const String email = 'rinyyani@email.com';
    const int totalCards = 4;
    const int totalTransactions = 125;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDarkMode
                ? [Colors.black, Colors.grey.shade800]
                : [const Color(0xFF1565C0), const Color(0xFFE3F2FD)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),

                // ===== Avatar Profil =====
                FadeInDown(
                  duration: const Duration(milliseconds: 600),
                  child: const CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage('assets/images/avatar.jpg'),
                  ),
                ),
                const SizedBox(height: 16),

                // ===== Nama & Email =====
                FadeInDown(
                  duration: const Duration(milliseconds: 700),
                  child: Column(
                    children: [
                      Text(
                        userName,
                        style: TextStyle(
                          color: isDarkMode ? Colors.white : Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        email,
                        style: TextStyle(
                          color:
                              isDarkMode ? Colors.white70 : Colors.white70,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // ===== Statistik Keuangan =====
                FadeInUp(
                  duration: const Duration(milliseconds: 800),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard(
                        'Jumlah Kartu',
                        '$totalCards',
                        Icons.credit_card,
                        Colors.blueAccent,
                      ),
                      _buildStatCard(
                        'Total Transaksi',
                        '$totalTransactions',
                        Icons.swap_horiz,
                        Colors.greenAccent,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // ===== Info Akun =====
                FadeInUp(
                  duration: const Duration(milliseconds: 900),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 10,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Informasi Akun',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1565C0),
                          ),
                        ),
                        SizedBox(height: 12),
                        ListTile(
                          leading: Icon(Icons.person, color: Colors.blueAccent),
                          title: Text('Nama Lengkap'),
                          subtitle: Text('Rinyyani Dwi Hartati'),
                        ),
                        ListTile(
                          leading: Icon(Icons.email, color: Colors.blueAccent),
                          title: Text('Email'),
                          subtitle: Text('rinyyani@email.com'),
                        ),
                        ListTile(
                          leading: Icon(Icons.phone, color: Colors.blueAccent),
                          title: Text('Nomor Telepon'),
                          subtitle: Text('+62 812-3456-7890'),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // ===== Tombol Aksi =====
                FadeInUp(
                  duration: const Duration(milliseconds: 1000),
                  child: Column(
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.edit, color: Colors.white),
                        label: const Text(
                          'Edit Profil',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          minimumSize: const Size(200, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const EditProfileScreen()),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.logout, color: Colors.white),
                        label: const Text(
                          'Logout',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          minimumSize: const Size(200, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),

                      const SizedBox(height: 30),

                      // ===== Switch Dark Mode =====
                      SwitchListTile(
                        title: const Text(
                          "Dark Mode",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                        value: isDarkMode,
                        onChanged: (val) {
                          setState(() => isDarkMode = val);
                        },
                        secondary:
                            const Icon(Icons.dark_mode, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ===== Widget Kartu Statistik =====
  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 36, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
