import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: false,
        title: Text(
          "Overview",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Colors.grey.shade300,
              child: const Icon(Icons.person, color: Colors.black),
            ),
          )
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---------------- SUMMARY CARDS -----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                summaryCard("Total Salary", "\$1,289.38", Colors.white),
                summaryCard("Total Expense", "\$298.16", const Color(0xFF1D41F6), Colors.white),
                summaryCard("Monthly", "\$3,382.11", Colors.white),
              ],
            ),

            const SizedBox(height: 20),

            // ---------------- TAB BUTTONS -------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                tabButton("Savings", true),
                tabButton("Remind", false),
                tabButton("Budget", false),
              ],
            ),

            const SizedBox(height: 20),

            // ---------------- LATEST ENTRIES ----------------
            Text(
              "Latest Entries",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 15),

            entryTile("Food", "20 Feb 2024", "+ \$20 • VAT 0.5%", Icons.fastfood),
            entryTile("Uber", "13 Mar 2024", "- \$18 • VAT 0.8%", Icons.local_taxi),
            entryTile("Shopping", "11 Mar 2024", "- \$400 • VAT 0.12%", Icons.shopping_bag),

          ],
        ),
      ),

      // ---------------- BOTTOM NAV BAR -------------------
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 5,
              color: Colors.black12,
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(Icons.home_filled, color: Colors.grey.shade700, size: 28),
            
            CircleAvatar(
              radius: 28,
              backgroundColor: const Color(0xFF1D41F6),
              child: const Icon(Icons.add, size: 30, color: Colors.white),
            ),

            Icon(Icons.person, color: Colors.grey.shade700, size: 28),
          ],
        ),
      ),
    );
  }

  // Summary Card
  Widget summaryCard(String title, String value, Color bg, [Color textColor = Colors.black]) {
    return Container(
      width: 110,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 5)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600)),
          const SizedBox(height: 8),
          Text(value,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textColor,
              )),
        ],
      ),
    );
  }

  // Tab button
  Widget tabButton(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF1D41F6) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4),
        ],
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Entry tile
  Widget entryTile(String title, String date, String amount, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.blue.shade50,
            child: Icon(icon, color: const Color(0xFF1D41F6)),
          ),
          const SizedBox(width: 12),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  )),
              Text(date,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey,
                  )),
            ],
          ),

          const Spacer(),

          Text(
            amount,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: amount.startsWith("+") ? Colors.green : Colors.red,
            ),
          )
        ],
      ),
    );
  }
}
