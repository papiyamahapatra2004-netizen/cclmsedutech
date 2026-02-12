import 'package:cached_network_image/cached_network_image.dart';
import 'package:edutech/Student/Controller/feesController.dart';
import 'package:edutech/Student/Controller/receiptController.dart';
import 'package:edutech/Student/Model/feesModel.dart';
import 'package:edutech/Student/View/qrCodeDisplay.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class Paymentdetails extends StatefulWidget {
  final String token;
  const Paymentdetails({super.key, required this.token});

  @override
  State<Paymentdetails> createState() => _PaymentdetailsState();
}

class _PaymentdetailsState extends State<Paymentdetails> {
  final GetController getx = GetController();

  final TextEditingController _searchController = TextEditingController();

  late Future<StudentFees> studentFeesFuture;

  String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    studentFeesFuture = Feescontroller().fetchStudentFees(widget.token)
      ..then((value) {
        print("API success");
        print(value);
      }).catchError((error) {
        print("API error: $error");
        Get.snackbar("Error", "Failed to fetch data: $error");
      });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: theme.surface,
      appBar: AppBar(
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF22C55E),
                boxShadow: Appcolor.boxShadow,
              ),
              child: CircleAvatar(
                radius: 20,
                // backgroundColor: Colors.transparent,
                child: ClipOval(
                  child: UserData.user!.image == "no image"
                      ? Image.asset(
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          "Assets/images/defaultProfileImg.png",
                        )
                      : Image.network(
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            }

                            return Center(
                              child: SizedBox(
                                height: 25,
                                width: 25,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onTertiary,
                                ),
                              ),
                            );
                          },
                          "$studentimageurl${UserData.user!.image}",
                        ),
                ),
              ),
            ),
         
          ),
        ],
        title: Text(
          "Payments",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<StudentFees>(
        future: studentFeesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error fetching fees:\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (snapshot.hasData) {
            final fees = snapshot.data!;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _searchBar(),
                  const SizedBox(height: 24),

                  Obx(
                    () => getx.checkSearch.value
                        ? SizedBox.shrink()
                        : Column(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Upcoming Payment",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                  ),
                                ),
                              ),
                              SizedBox(height: 12),
                              _upcomingPaymentCard(
                                fees.upcomingFees,
                                fees.upiId,
                              ),
                              SizedBox(height: 28),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Payment History",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onTertiary,
                                    ),
                                  ),
                                  fees.paidFees.isNotEmpty
                                      ? GestureDetector(
                                          onTap: () {
                                            getx.showAll.value =
                                                !getx.showAll.value;
                                          },
                                          child: Text(
                                            getx.showAll.value
                                                ? "View Less"
                                                : "View All",
                                            style: const TextStyle(
                                              color: Colors.blue,
                                            ),
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                ],
                              ),
                              //
                              SizedBox(height: 12),
                            ],
                          ),
                  ),

                  Obx(() {
                    final filteredPaid = Feescontroller().filteredPaidFees(
                      fees.paidFees,
                    );
                    if (fees.paidFees.isEmpty) {
                      return Container(
                        height: 150,
                        alignment: Alignment.center,
                        child: Text(
                          "No Payment History Found",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 16,
                          ),
                        ),
                      );
                    }
                    if (filteredPaid.isEmpty) {
                      return Container(
                        height: 200,
                        child: Center(
                          child: Text(
                            getx.checkSearch.value ? "No results found" : "",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      );
                    }

                    final displayedPaid = getx.showAll.value
                        ? filteredPaid
                        : filteredPaid.take(3).toList();

                    return Column(
                      children: displayedPaid
                          .map(
                            (paid) => _historyItem(
                              id: paid.id,
                              title: paid.feesType,
                              date:
                                  "Paid on ${formatDate(DateTime.parse(paid.feesDate))}",
                              amount:
                                  "₹${paid.payable_amount.toStringAsFixed(2)}",
                              method: paid.paidBy,
                            ),
                          )
                          .toList(),
                    );
                  }),
                  const SizedBox(height: 20),
                ],
              ),
            );
          } else {
            return const Center(child: Text('No fees data available'));
          }
        },
      ),
    );
  }

  Widget _searchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 50,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(10),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Colors.grey.shade600),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              style: TextStyle(color: Theme.of(context).colorScheme.onTertiary),
              cursorColor: Theme.of(context).colorScheme.onTertiary,
              controller: _searchController,
              onTapOutside: (event) =>
                  FocusManager.instance.primaryFocus?.unfocus(),
              onChanged: (value) {
                Feescontroller().searchFeesHistory(value);
                getx.checkSearch.value = value.isNotEmpty;
              },
              decoration: InputDecoration(
                hintText: "Search by date or fees ...",
                hintStyle: TextStyle(color: Colors.grey.shade600),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Obx(
            () => getx.checkSearch.value
                ? GestureDetector(
                    onTap: () {
                      _searchController.clear();
                      getx.checkSearch.value = false;
                      Feescontroller().searchFeesHistory('');
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    child: Icon(Icons.cancel, color: Colors.grey.shade600),
                  )
                : SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  // 💳 Upcoming Payment Card
  Widget _upcomingPaymentCard(UpcomingFee upcomingFee, upiId) {
    getx.startCountdown(upcomingFee.instDate);
    return Obx(
      () => Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: getx.isdarkMode.value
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
          boxShadow: Appcolor.boxShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "DUE FOR CCLMS EDUTECH",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    SizedBox(height: 4),
                    Text(
                      upcomingFee.instType,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                getx.days.value <= 0 &&
                        getx.hours.value <= 0 &&
                        getx.mins.value <= 0
                    ? Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(95, 122, 4, 4),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.red, width: 1),
                        ),
                        child: const Text(
                          "PENDING",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      )
                    : Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(136, 231, 82, 36),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "Upcoming",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
              ],
            ),
            const SizedBox(height: 20),
            Text("Amount Due", style: TextStyle(color: Colors.white70)),
            SizedBox(height: 6),
            Text(
              "₹${upcomingFee.amount.toStringAsFixed(2)}",
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Obx(() {
              if (getx.days.value <= 0 &&
                  getx.hours.value <= 0 &&
                  getx.mins.value <= 0) {
                return Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(95, 122, 4, 4),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.red, width: 1),
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 20,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "You have pending payment",
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _timeBox(getx.days.value.toString(), "DAYS"),
                  _timeBox(getx.hours.value.toString(), "HOURS"),
                  _timeBox(getx.mins.value.toString(), "MINS"),
                ],
              );
            }),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  upcomingFee.instDate != null
                      ? "Due: ${formatDate(DateTime.parse(upcomingFee.instDate!))}"
                      : "",
                  style: TextStyle(color: Colors.white70),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFF22C55E),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: InkWell(
                    onTap: () {
                      Get.to(
                        Qrcodedisplay(
                          upiId: upiId ?? "",
                          instType: upcomingFee.instType,
                          payAmount: upcomingFee.amount.toString(),
                        ),
                        transition: Transition.downToUp,
                      );
                    },
                    child: Text(
                      "Pay Now",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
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
    required String id,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
        boxShadow: Appcolor.boxShadow,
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
          const SizedBox(height: 6),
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
              IconButton(
                icon: Icon(
                  Icons.remove_red_eye_sharp,
                  size: 18,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
                onPressed: () async {
                  await ReceiptController().fetchReceiptAndSave(id);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
