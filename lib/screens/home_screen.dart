import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:fl_chart/fl_chart.dart';
import '../widgets/atm_card.dart';
import '../widgets/transaction_item.dart';
import '../models/transaction.dart';
import '../widgets/grid_menu_item.dart';
import 'profile_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // ===== Dialog Saldo Bank =====
  void showBankDialog(BuildContext context, String bankName, String balance, String cardNumber) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Center(
          child: Material(
            color: Colors.transparent,
            child: FadeInDown(
              duration: const Duration(milliseconds: 300),
              child: Container(
                width: 300,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      bankName,
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1565C0),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Saldo Anda',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      balance,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Nomor Kartu: $cardNumber',
                      style: GoogleFonts.poppins(color: Colors.black54),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Text('Tutup', style: GoogleFonts.poppins()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return FadeTransition(opacity: anim1, child: ScaleTransition(scale: anim1, child: child));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel('Coffee Shop', 'Food', '-Rp35.000'),
      TransactionModel('Grab Ride', 'Travel', '-Rp25.000'),
      TransactionModel('Gym Membership', 'Health', '-Rp150.000'),
      TransactionModel('Movie Ticket', 'Event', '-Rp60.000'),
      TransactionModel('Salary', 'Income', '+Rp5.000.000'),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1565C0), Color(0xFFE3F2FD)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ===== Custom AppBar =====
                FadeInDown(
                  duration: const Duration(milliseconds: 400),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Finance Mate',
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 1,
                          shadows: [
                            Shadow(
                              blurRadius: 6,
                              color: Colors.black.withOpacity(0.3),
                              offset: const Offset(1, 2),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const ProfileScreen()),
                          );
                        },
                        child: const CircleAvatar(
                          backgroundImage: AssetImage('assets/images/avatar.jpg'),
                          radius: 22,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                FadeInLeft(
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    'My Cards',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 5,
                          color: Colors.black.withOpacity(0.25),
                          offset: const Offset(1, 2),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                FadeInUp(
                  duration: const Duration(milliseconds: 600),
                  child: SizedBox(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildAtmCard(context, 'Bank BRI', 'Rp12.500.000', '**** 2345',
                            Colors.black, const Color(0xFF434343), 'assets/images/logos/bri.png'),
                        _buildAtmCard(context, 'Bank BCA', 'Rp5.350.000', '**** 8765',
                            const Color(0xFF1976D2), const Color(0xFF64B5F6), 'assets/images/logos/bca.png'),
                        _buildAtmCard(context, 'Bank Mandiri', 'Rp8.750.000', '**** 5566',
                            const Color(0xFFFBC02D), const Color(0xFFFFF59D), 'assets/images/logos/mandiri.png'),
                        _buildAtmCard(context, 'Bank BNI', 'Rp2.300.000', '**** 9944',
                            const Color(0xFFFF7043), const Color(0xFFFFA270), 'assets/images/logos/bni.png'),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ===== Category Buttons =====
                FadeInUp(
                  duration: const Duration(milliseconds: 700),
                  child: Container(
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
                    child: GridView.count(
                      crossAxisCount: 3,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 24,
                      crossAxisSpacing: 24,
                      childAspectRatio: 0.9,
                      children: const [
                        GridMenuItem(imagePath: 'assets/images/food.jpg', label: 'Food'),
                        GridMenuItem(imagePath: 'assets/images/travel.jpg', label: 'Travel'),
                        GridMenuItem(imagePath: 'assets/images/health.jpg', label: 'Health'),
                        GridMenuItem(imagePath: 'assets/images/income.jpg', label: 'Income'),
                        GridMenuItem(imagePath: 'assets/images/event.jpg', label: 'Event'),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ===== Financial Chart =====
                FadeInLeft(
                  duration: const Duration(milliseconds: 800),
                  child: Text(
                    'Financial Overview',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                FadeInUp(
                  duration: const Duration(milliseconds: 850),
                  child: Container(
                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white.withOpacity(0.9),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        borderData: FlBorderData(show: false),
                        gridData: const FlGridData(show: false),
                        titlesData: FlTitlesData(
                          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (double value, TitleMeta meta) {
                                const style = TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                );
                                Widget text;
                                switch (value.toInt()) {
                                  case 0:
                                    text = const Text('Food', style: style);
                                    break;
                                  case 1:
                                    text = const Text('Travel', style: style);
                                    break;
                                  case 2:
                                    text = const Text('Health', style: style);
                                    break;
                                  case 3:
                                    text = const Text('Event', style: style);
                                    break;
                                  case 4:
                                    text = const Text('Income', style: style);
                                    break;
                                  default:
                                    text = const Text('', style: style);
                                }
                                return SideTitleWidget(
                                  axisSide: meta.axisSide,
                                  space: 8,
                                  child: text,
                                );
                              },
                            ),
                          ),
                        ),
                        barGroups: [
                          _barGroup(0, 3.5, Colors.redAccent),
                          _barGroup(1, 2.0, Colors.orangeAccent),
                          _barGroup(2, 5.0, Colors.greenAccent),
                          _barGroup(3, 2.5, Colors.purpleAccent),
                          _barGroup(4, 8.0, Colors.blueAccent),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ===== Transaction Section =====
                FadeInUp(
                  duration: const Duration(milliseconds: 900),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF1565C0).withOpacity(0.8),
                          const Color(0xFF64B5F6).withOpacity(0.8),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(4, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recent Transactions',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: transactions.length,
                          itemBuilder: (context, index) {
                            return FadeInUp(
                              duration: Duration(milliseconds: 200 * index),
                              child: TransactionItem(transaction: transactions[index]),
                            );
                          },
                        ),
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

  // ==== Helper Grafik ====
  static BarChartGroupData _barGroup(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          borderRadius: BorderRadius.circular(6),
          width: 20,
        ),
      ],
    );
  }

  // ==== Helper Kartu ====
  Widget _buildAtmCard(
    BuildContext context,
    String bank,
    String saldo,
    String noKartu,
    Color c1,
    Color c2,
    String logo,
  ) {
    return GestureDetector(
      onTap: () => showBankDialog(context, bank, saldo, noKartu),
      child: ZoomIn(
        duration: const Duration(milliseconds: 400),
        child: AtmCard(
          bankName: bank,
          cardNumber: noKartu,
          balance: saldo,
          color1: c1,
          color2: c2,
          logoAsset: logo,
        ),
      ),
    );
  }
}
