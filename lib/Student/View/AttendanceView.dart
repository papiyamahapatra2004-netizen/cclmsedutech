import 'dart:developer';

import 'package:edutech/Student/Controller/AttendanceController.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:edutech/Student/Model/Attendance.dart';
import 'package:edutech/core/Attendance_data.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

enum AttendanceStatus { present, late, absent, extra, pending }

class Attendanceview extends StatefulWidget {
  const Attendanceview({super.key});

  @override
  State<Attendanceview> createState() => _AttendanceviewState();
}

class _AttendanceviewState extends State<Attendanceview> {
  DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
  List<Map<String, String>> history = [];
  AttendanceDate? _selectedPendingRecord;
  final TextEditingController _reasonController = TextEditingController();
  bool isLoading = true;
  dynamic attendanceData;
  int present = 0;
  int absent = 0;
  int extra = 0;
  @override
  void initState() {
    super.initState();
    loadAttendance();
    check(currentMonth);
  }

  Future<void> loadAttendance() async {
    isLoading = true;
    try {
      attendanceData = await AttendanceController.fetchStudentAttendance(
        UserData.user!.id.toInt(),
        UserData.token.toString(),
      );
      // log("att:${attendanceData}");
    } catch (e) {
      debugPrint('Attendance error: $e');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void check(DateTime month) {
    log(AttendanceData.userAttendance.toString());

    if (AttendanceData.userAttendance == null || UserData.user == null) return;

    // Scheduled weekdays (1 = Monday ... 7 = Sunday)
    final scheduledWeekdays = UserData.user!.scheduleTime
        .map((e) => int.tryParse(e['weekday']))
        .whereType<int>()
        .toList();

    present = AttendanceData.userAttendance!.calculateScheduledPresent(
      scheduledWeekdays,
      month: month,
    );
    absent = AttendanceData.userAttendance!.calculateScheduledAbsent(
      scheduledWeekdays,
      month: month,
    );
    extra = AttendanceData.userAttendance!.calculateExtraClasses(
      scheduledWeekdays,
      month: month,
    );
    // log(extra.toString());
  }

  // void _prevMonth() {
  //   setState(() {
  //     currentMonth = DateTime(currentMonth.year, currentMonth.month - 1);
  //     check(currentMonth);
  //   });
  // }

  // void _nextMonth() {
  //   setState(() {
  //     currentMonth = DateTime(currentMonth.year, currentMonth.month + 1);
  //     check(currentMonth);
  //   });
  // }

  String _monthName(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color.fromARGB(255, 241, 248, 244),
      body: SafeArea(
        child: RefreshIndicator(
          color: const Color(0xFF1E3A8A),
          backgroundColor: Colors.white,
          onRefresh: loadAttendance,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                _topBar(),
                _summaryCards(),
                !isLoading
                    ? _calendarCard()
                    : Padding(
                        padding: const EdgeInsets.all(50),
                        child: Center(
                          child: CircularProgressIndicator(color: Colors.blue),
                        ),
                      ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (UserData.user != null) {
            showQRDialog(context, UserData.user!.stdId.toString());
          }
        },
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        tooltip: 'Scan QR Code',
        child: Icon(Icons.qr_code_scanner, size: 30),
      ),
    );
  }

  // ───────────────── TOP BAR ─────────────────

  Widget _topBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back,
              color: Theme.of(context).colorScheme.onTertiary,
            ),
          ),

          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Attendance",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
              SizedBox(height: 2),
              Text(
                "CCLMS EDUTECH",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff3B6DFF),
                ),
              ),
            ],
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(right: 0),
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
      ),
    );
  }

  // ───────────────── SUMMARY CARDS ─────────────────

  Widget _summaryCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _summaryCard(
            title: "Present",
            value: present,

            percent: "",
            bg: Theme.of(context).colorScheme.primaryFixedDim,
            icon: Icons.check_circle,
            iconColor: Color(0xff7ED957),
          ),
          const SizedBox(width: 12),
          _summaryCard(
            title: "Absent",
            value: absent,
            percent: "",

            bg: Theme.of(context).colorScheme.tertiaryFixedDim,
            icon: Icons.cancel,
            iconColor: const Color(0xffFF4D4F),
          ),
          const SizedBox(width: 12),
          _summaryCard(
            title: "Extra",
            value: extra,
            percent: "",
            bg: Theme.of(context).colorScheme.secondaryFixedDim,
            icon: Icons.keyboard_double_arrow_up_outlined,
            iconColor: const Color(0xff3B6DFF),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard({
    required String title,
    required int value,
    required String percent,
    required Color bg,
    required IconData icon,
    required Color iconColor,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: Appcolor.boxShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Icon(icon, color: iconColor, size: 18),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              value.toString(),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
            if (percent.isNotEmpty)
              Text(
                percent,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: iconColor,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ───────────────── CALENDAR ─────────────────

  Widget _calendarCard() {
    int daysInMonth = DateUtils.getDaysInMonth(
      currentMonth.year,
      currentMonth.month,
    );

    // Scheduled weekdays (1 = Monday ... 7 = Sunday)
    final scheduledWeekdays = UserData.user!.scheduleTime
        .map((e) => int.tryParse(e['weekday']))
        .whereType<int>()
        .toList();

    // Attendance data
    List<AttendanceDate> monthData = [];
    if (AttendanceData.userAttendance != null) {
      monthData = AttendanceData.userAttendance!.dates;
    }

    // First weekday of the month (1 = Monday ... 7 = Sunday)
    int firstWeekdayOfMonth = DateTime(
      currentMonth.year,
      currentMonth.month,
      1,
    ).weekday;

    // Empty slots before first day
    int emptySlots = firstWeekdayOfMonth - 1; // Mon = 0, Tue = 1, ..., Sun = 6
    int totalSlots = emptySlots + daysInMonth;
    if (totalSlots % 7 != 0) {
      totalSlots += (7 - (totalSlots % 7));
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(20),
          boxShadow: Appcolor.boxShadow,
        ),
        child: Column(
          children: [
            // Month header
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // GestureDetector(
                //   onTap: _prevMonth,
                //   child: const Icon(Icons.chevron_left, color: Colors.grey),
                // ),
                Text(
                  "${_monthName(currentMonth.month)} ${currentMonth.year}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                // GestureDetector(
                //   onTap: _nextMonth,
                //   child: const Icon(Icons.chevron_right, color: Colors.grey),
                // ),
              ],
            ),
            const SizedBox(height: 10),

            // Weekday header
            _weekRow(),
            const SizedBox(height: 10),

            // Dates grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 15,
                crossAxisSpacing: 6,
              ),
              itemCount: totalSlots,
              itemBuilder: (context, index) {
                // Empty slots before the first day
                if (index < emptySlots) return Container();

                int day = index - emptySlots + 1;

                // If day exceeds actual days in month, return empty container
                if (day > daysInMonth) return Container();

                DateTime date = DateTime(
                  currentMonth.year,
                  currentMonth.month,
                  day,
                );

                AttendanceStatus status = AttendanceStatus.pending;

                // Check if there's a record for this day
                AttendanceDate? recordForDay;
                for (var record in monthData) {
                  DateTime recordDate = DateTime.parse(record.date);
                  if (recordDate.year == date.year &&
                      recordDate.month == date.month &&
                      recordDate.day == date.day) {
                    recordForDay = record;
                    break;
                  }
                }

                if (recordForDay != null) {
                  if (recordForDay.status.toLowerCase() == 'present' &&
                      !scheduledWeekdays.contains(date.weekday)) {
                    status = AttendanceStatus.extra;
                  } else {
                    switch (recordForDay.status.toLowerCase()) {
                      case 'present':
                        status = AttendanceStatus.present;
                        break;
                      case 'absent':
                        status = AttendanceStatus.absent;
                        break;
                      default:
                        status = AttendanceStatus.late;
                    }
                  }
                } else {
                  // No record for this day
                  if (scheduledWeekdays.contains(date.weekday)) {
                    status = AttendanceStatus
                        .late; // Blue for scheduled but not attended
                  } else {
                    status = AttendanceStatus.pending; // Grey for non-scheduled
                  }
                }

                return _dateItem(day, status: status);
              },
            ),

            const SizedBox(height: 10),
            _legend(),
          ],
        ),
      ),
    );
  }

  Widget _weekRow() {
    const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: days
          .map(
            (e) => Text(
              e,
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _dateItem(
    int day, {
    required AttendanceStatus status,
    bool selected = false,
  }) {
    Color bgColor;
    Color textColor = Colors.white;

    switch (status) {
      case AttendanceStatus.present:
        bgColor = const Color(0xff7ED957); // green
        break;
      case AttendanceStatus.absent:
        bgColor = const Color(0xffFF4D4F); // red
        break;
      case AttendanceStatus.extra:
        bgColor = Colors.amber; // amber
        // textColor = Colors.black;
        break;
      case AttendanceStatus.late:
        bgColor = const Color(0xff3B6DFF); // blue for scheduled no record
        break;
      case AttendanceStatus.pending:
        bgColor = Colors.grey.shade300; // non-scheduled
        textColor = Colors.black;
        break;
    }

    return Container(
      height: 40,
      width: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        border: selected
            ? Border.all(color: const Color(0xff3B6DFF), width: 2)
            : null,
      ),
      child: Text(
        "$day",
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }

  Widget _legend() {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _legendDot(const Color(0xff7ED957), "Present"),
          const SizedBox(width: 12),
          _legendDot(const Color(0xffFF4D4F), "Absent"),
          const SizedBox(width: 12),
          _legendDot(Colors.amber, "Extra Class"),
          const SizedBox(width: 12),
          _legendDot(const Color(0xff3B6DFF), "Scheduled"),
        ],
      ),
    );
  }

  Widget _legendDot(Color color, String text) {
    return Row(
      children: [
        Container(
          height: 8,
          width: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onTertiary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // Widget _historyHeader() {
  //   return Padding(
  //     padding: const EdgeInsets.fromLTRB(16, 22, 16, 10),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Text(
  //           "Attendance History",
  //           style: TextStyle(
  //             fontSize: 18,
  //             fontWeight: FontWeight.w700,
  //             color: Theme.of(context).colorScheme.onTertiary,
  //           ),
  //         ),
  //         Text(
  //           "View All",
  //           style: TextStyle(
  //             fontSize: 14,
  //             fontWeight: FontWeight.w600,
  //             color: Color(0xff3B6DFF),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _historyCard({
  //   required String title,
  //   required String date,
  //   required String status,
  //   required Color statusBg,
  //   required Color statusText,
  //   required String note,
  // }) {
  //   return Container(
  //     margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
  //     padding: const EdgeInsets.all(16),
  //     decoration: BoxDecoration(
  //       color: Theme.of(context).colorScheme.primaryContainer,
  //       borderRadius: BorderRadius.circular(18),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.05),
  //           blurRadius: 14,
  //           offset: const Offset(0, 6),
  //         ),
  //       ],
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           children: [
  //             Expanded(
  //               child: Text(
  //                 title,
  //                 style: TextStyle(
  //                   fontSize: 16,
  //                   fontWeight: FontWeight.w700,
  //                   color: Theme.of(context).colorScheme.onTertiary,
  //                 ),
  //               ),
  //             ),
  //             Container(
  //               padding: const EdgeInsets.symmetric(
  //                 horizontal: 12,
  //                 vertical: 6,
  //               ),
  //               decoration: BoxDecoration(
  //                 color: statusBg,
  //                 borderRadius: BorderRadius.circular(20),
  //               ),
  //               child: Text(
  //                 status,
  //                 style: TextStyle(
  //                   fontSize: 12,
  //                   fontWeight: FontWeight.w700,
  //                   color: statusText,
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //         const SizedBox(height: 6),
  //         Text(date, style: const TextStyle(fontSize: 13, color: Colors.grey)),
  //         if (note.isNotEmpty) ...[
  //           const SizedBox(height: 12),
  //           Row(
  //             children: [
  //               const Icon(
  //                 Icons.chat_bubble_outline,
  //                 size: 18,
  //                 color: Colors.grey,
  //               ),
  //               const SizedBox(width: 8),
  //               Expanded(
  //                 child: Text(
  //                   note,
  //                   style: const TextStyle(fontSize: 13, color: Colors.grey),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ],
  //       ],
  //     ),
  //   );
  // }

  // ───────── REASON SUBMISSION & HISTORY ─────────
  // Widget _reasonSubmissionAndHistory() {
  //   // Filter pending records for dropdown
  //   List<AttendanceDate> pendingRecords =
  //       AttendanceData.userAttendance?.dates
  //           .where(
  //             (record) =>
  //                 (record.status == "Absent" || record.status == "Extra") &&
  //                 (record.attendanceType == null ||
  //                     record.attendanceType!.isEmpty),
  //           )
  //           .toList() ??
  //       [];

  //   AttendanceDate? selectedRecord = pendingRecords.isNotEmpty
  //       ? pendingRecords.first
  //       : null;

  //   final TextEditingController reasonController = TextEditingController();

  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         // ───────── Reason Submission Card ─────────
  //         Container(
  //           width: double.infinity,
  //           padding: const EdgeInsets.all(16),
  //           decoration: BoxDecoration(
  //             color: const Color(0xff1E1F1C), // dark green card
  //             borderRadius: BorderRadius.circular(16),
  //           ),
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               const Row(
  //                 children: [
  //                   Icon(Icons.edit, color: Colors.green, size: 20),
  //                   SizedBox(width: 8),
  //                   Text(
  //                     "Reason Submission",
  //                     style: TextStyle(
  //                       color: Colors.white,
  //                       fontWeight: FontWeight.bold,
  //                       fontSize: 16,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //               const SizedBox(height: 12),
  //               // Dropdown to select date
  //               if (pendingRecords.isNotEmpty)
  //                 DropdownButtonFormField<AttendanceDate>(
  //                   value: selectedRecord,
  //                   dropdownColor: const Color(0xff1E1F1C),
  //                   decoration: InputDecoration(
  //                     filled: true,
  //                     fillColor: const Color(0xff2A2C26),
  //                     border: OutlineInputBorder(
  //                       borderRadius: BorderRadius.circular(8),
  //                       borderSide: BorderSide.none,
  //                     ),
  //                   ),
  //                   items: pendingRecords
  //                       .map(
  //                         (record) => DropdownMenuItem(
  //                           value: record,
  //                           child: Text(
  //                             "${_formatDate(record.date)} - ${record.status}",
  //                             style: const TextStyle(color: Colors.white),
  //                           ),
  //                         ),
  //                       )
  //                       .toList(),
  //                   onChanged: (val) {
  //                     selectedRecord = val;
  //                   },
  //                 ),
  //               const SizedBox(height: 12),
  //               // Reason input
  //               TextField(
  //                 controller: reasonController,
  //                 maxLines: 3,
  //                 style: const TextStyle(color: Colors.white),
  //                 decoration: InputDecoration(
  //                   hintText:
  //                       "Please describe why you were absent or working extra hours...",
  //                   hintStyle: TextStyle(color: Colors.white54),
  //                   filled: true,
  //                   fillColor: const Color(0xff2A2C26),
  //                   border: OutlineInputBorder(
  //                     borderRadius: BorderRadius.circular(8),
  //                     borderSide: BorderSide.none,
  //                   ),
  //                 ),
  //               ),
  //               const SizedBox(height: 12),
  //               // Submit Button
  //               SizedBox(
  //                 width: double.infinity,
  //                 child: ElevatedButton(
  //                   style: ElevatedButton.styleFrom(
  //                     backgroundColor: Colors.greenAccent.shade400,
  //                     foregroundColor: Colors.black,
  //                     padding: const EdgeInsets.symmetric(vertical: 14),
  //                     shape: RoundedRectangleBorder(
  //                       borderRadius: BorderRadius.circular(8),
  //                     ),
  //                   ),
  //                   onPressed: selectedRecord == null
  //                       ? null
  //                       : () {
  //                           if (reasonController.text.trim().isNotEmpty) {
  //                             selectedRecord!.attendanceType = reasonController
  //                                 .text
  //                                 .trim();
  //                             setState(() {
  //                               history.add({
  //                                 "date": selectedRecord!.date,
  //                                 "status": selectedRecord!.status,
  //                                 "reason": selectedRecord!.attendanceType!,
  //                                 "statusText": "Pending",
  //                               });
  //                             });
  //                             reasonController.clear();
  //                           }
  //                         },
  //                   child: const Text(
  //                     "Submit Reason",
  //                     style: TextStyle(fontWeight: FontWeight.bold),
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //         const SizedBox(height: 16),
  //         // ───────── History Header ─────────
  //         const Text(
  //           "History",
  //           style: TextStyle(
  //             color: Colors.white,
  //             fontSize: 16,
  //             fontWeight: FontWeight.bold,
  //           ),
  //         ),
  //         const SizedBox(height: 8),
  //         // ───────── History List ─────────
  //         Column(
  //           children: history.map((item) {
  //             Color statusColor;
  //             String statusText = item["statusText"] ?? "Pending";

  //             switch (statusText.toLowerCase()) {
  //               case "pending":
  //                 statusColor = Colors.yellow;
  //                 break;
  //               case "approved":
  //                 statusColor = Colors.greenAccent;
  //                 break;
  //               case "verified":
  //                 statusColor = Colors.green;
  //                 break;
  //               default:
  //                 statusColor = Colors.grey;
  //             }

  //             IconData iconData;
  //             switch (item["status"]) {
  //               case "Absent":
  //                 iconData = Icons.cancel_outlined;
  //                 break;
  //               case "Extra":
  //                 iconData = Icons.add;
  //                 break;
  //               default:
  //                 iconData = Icons.check_circle_outline;
  //             }

  //             return Container(
  //               width: double.infinity,
  //               margin: const EdgeInsets.only(bottom: 8),
  //               padding: const EdgeInsets.all(12),
  //               decoration: BoxDecoration(
  //                 color: const Color(0xff2A2C26),
  //                 borderRadius: BorderRadius.circular(12),
  //               ),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Row(
  //                     children: [
  //                       Icon(iconData, color: statusColor, size: 18),
  //                       const SizedBox(width: 8),
  //                       Expanded(
  //                         child: Text(
  //                           "${_formatDate(item["date"]!)} - ${item["status"]}",
  //                           style: const TextStyle(
  //                             color: Colors.white,
  //                             fontWeight: FontWeight.bold,
  //                           ),
  //                         ),
  //                       ),
  //                       Text(statusText, style: TextStyle(color: statusColor)),
  //                     ],
  //                   ),
  //                   const SizedBox(height: 6),
  //                   Text(
  //                     "Reason: ${item["reason"]!}",
  //                     style: const TextStyle(
  //                       color: Colors.white70,
  //                       fontSize: 13,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             );
  //           }).toList(),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Helper to format date
  String _formatDate(String dateString) {
    DateTime date = DateTime.parse(dateString);
    return "${_monthName(date.month)} ${date.day}, ${date.year}";
  }
}

void showQRDialog(BuildContext context, String studentId) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      title: Center(
        child: Text(
          "Student QR Code",
          style: TextStyle(color: Theme.of(context).colorScheme.onTertiary),
        ),
      ),

      content: SizedBox(
        width: 250,
        height: 260,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            QrImageView(
              data: studentId,
              version: QrVersions.auto,
              size: 200,
              backgroundColor: Colors.white,
            ),
            const SizedBox(height: 10),
            Text(
              "Student ID: $studentId",
              style: TextStyle(color: Theme.of(context).colorScheme.onTertiary),
            ),
          ],
        ),
      ),
    ),
  );
}
