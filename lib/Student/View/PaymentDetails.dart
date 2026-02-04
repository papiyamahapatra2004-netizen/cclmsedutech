import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Paymentdetails extends StatefulWidget {
  const Paymentdetails({super.key});

  @override
  State<Paymentdetails> createState() => _PaymentdetailsState();
}

class _PaymentdetailsState extends State<Paymentdetails> {
  GetController getX = Get.find<GetController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,

        surfaceTintColor: Color.fromARGB(255, 241, 248, 244),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),

          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Payments",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              // backgroundColor: const Color(0xFFF1F3F6),
              child: Icon(Icons.notifications_none),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _searchBar(),
            const SizedBox(height: 24),

            Text(
              "Upcoming Payment",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
            const SizedBox(height: 12),

            _upcomingPaymentCard(),
            const SizedBox(height: 28),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Payment History",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                Text("View All", style: TextStyle(color: Colors.blue)),
              ],
            ),
            const SizedBox(height: 12),

            _historyItem(
              title: "Addmission Fee",
              date: "Paid on Sept 15, 2023",
              amount: "\₹299.00",
              method: "Cash",
            ),
            _historyItem(
              title: "1st Installment",
              date: "Paid on Aug 15, 2023",
              amount: "\₹450.00",
              method: "Cash Pay",
            ),
            _historyItem(
              title: "2nd Installment",
              date: "Paid on July 15, 2023",
              amount: "\₹150.00",
              method: "Cash Pay",
            ),
            _historyItem(
              title: "3rd Installment",
              date: "Paid on June 15, 2023",
              amount: "\₹99.00",
              method: "Bank Payment",
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // 🔍 Search Bar
  Widget _searchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 50,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: const [
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 10),
          Text(
            "Search by course or date...",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // 💳 Upcoming Payment Card
  Widget _upcomingPaymentCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        //  colors: [Color(0xFF0B1F44), Color(0xFF102B5E)],
        gradient: getX.isdarkMode.value
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0E1A1F),
                  Color(0xFF13262C),
                  Color(0xFF18352F),
                ],
              )
            : LinearGradient(colors: [Color(0xFF0B1F44), Color(0xFF102B5E)]),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "DUE FOR CCLMS EDUTECH",
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "5th Installment",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFF9CFF00),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "PENDING",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Text("Amount Due", style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 6),
          const Text(
            "\₹450.00",
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _timeBox("03", "DAYS"),
              _timeBox("12", "HOURS"),
              _timeBox("45", "MINS"),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Due: Oct 15, 2023",
                style: TextStyle(color: Colors.white70),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFF9CFF00),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  "Pay Now",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ⏱ Time Box
  Widget _timeBox(String value, String label) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
  }

  // 📜 History Item
  Widget _historyItem({
    required String title,
    required String date,
    required String amount,
    required String method,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8FFD8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "SUCCESS",
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            date,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onTertiary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$amount  •  $method",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
              const Icon(Icons.download, size: 18),
            ],
          ),
        ],
      ),
    );
  }
}
