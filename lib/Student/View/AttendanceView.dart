import 'dart:developer';

import 'package:edutech/core/Attendance_data.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

enum AttendanceStatus { present, late, absent, extra, pending }

class Attendanceview extends StatefulWidget {
  const Attendanceview({super.key});

  @override
  State<Attendanceview> createState() => _AttendanceviewState();
}

class _AttendanceviewState extends State<Attendanceview> {
  DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
  void _prevMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month + 1);
    });
  }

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

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color.fromARGB(255, 241, 248, 244),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _topBar(),
              // _summaryCards(),
              _calendarCard(),
              _historyHeader(),
              _historyCard(
                title: "Advanced Mathematics 101",
                date: "Oct 24, 2023 • 09:00 AM",
                status: "PRESENT",
                statusBg: const Color(0xffEAF7E6),
                statusText: const Color(0xff4CAF50),
                note: "On time, participated actively in group equations work.",
              ),
              _historyCard(
                title: "Computer Science II",
                date: "Oct 23, 2023 • 11:30 AM",
                status: "LATE",
                statusBg: const Color(0xffEAF0FF),
                statusText: const Color(0xff3B6DFF),
                note: "10 mins late due to bus delay. Completed the lab work.",
              ),
              _historyCard(
                title: "Physics & Mechanics",
                date: "Oct 22, 2023 • 02:00 PM",
                status: "ABSENT",
                statusBg: const Color(0xffFFF0F0),
                statusText: const Color(0xffFF4D4F),
                note: "",
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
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
              Icons.arrow_back_ios_new,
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
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xff7ED957), width: 2),
              image: const DecorationImage(
                image: NetworkImage("https://i.pravatar.cc/150"),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────── SUMMARY CARDS ─────────────────

  // Widget _summaryCards() {
  //   var monthDatas = AttendanceData.userAttendance!.data;
  //   var monthDuration = AttendanceData.userAttendance!.data.length;
  //   bool isValidMonth = monthDuration > currentMonth.month - 1;
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 16),
  //     child: Row(
  //       children: [
  //         _summaryCard(
  //           title: "Present",
  //           value: isValidMonth
  //               ? monthDatas[currentMonth.month - 1]['total_present']
  //               : 0,
  //           percent: "",
  //           bg: const Color(0xffEAF7E6),
  //           icon: Icons.check_circle,
  //           iconColor: const Color(0xff7ED957),
  //         ),
  //         const SizedBox(width: 12),
  //         _summaryCard(
  //           title: "Absent",
  //           value: isValidMonth
  //               ? monthDatas[currentMonth.month - 1]['total_classes'] -
  //                     monthDatas[currentMonth.month - 1]['total_present']
  //               : 0,
  //           percent: "",
  //           bg: const Color(0xffFFF0F0),
  //           icon: Icons.cancel,
  //           iconColor: const Color(0xffFF4D4F),
  //         ),
  //         const SizedBox(width: 12),
  //         _summaryCard(
  //           title: "Extra",
  //           value: isValidMonth
  //               ? monthDatas[currentMonth.month - 1]['extra_classes']
  //               : 0,
  //           percent: "",
  //           bg: const Color(0xffEAF0FF),
  //           icon: Icons.keyboard_double_arrow_up_outlined,
  //           iconColor: const Color(0xff3B6DFF),
  //         ),
  //       ],
  //     ),
  //   );
  // }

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
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Icon(icon, color: iconColor, size: 18),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              value.toString(),
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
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
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(20),
        ),
        child: TableCalendar(
          firstDay: DateTime.utc(2010, 1, 1),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: _focusedDay,
          calendarFormat: CalendarFormat.month,
          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
          daysOfWeekStyle: DaysOfWeekStyle(
            weekdayStyle: TextStyle(
              color: Theme.of(context).colorScheme.onTertiary,
            ),
            weekendStyle: TextStyle(
              color: Theme.of(context).colorScheme.onTertiary,
            ),
          ),
          calendarStyle: CalendarStyle(
            defaultDecoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            todayDecoration: BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
            weekendDecoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
          ),
          headerStyle: HeaderStyle(
            titleTextStyle: TextStyle(
              color: Theme.of(context).colorScheme.onTertiary,
              fontWeight: FontWeight.bold,
            ),
          ),
          availableCalendarFormats: const {CalendarFormat.month: 'Month'},
        ),
      ),
    );
    // return Container(
    //   // margin: const EdgeInsets.fromLTRB(16, 20, 16, 0),
    //   margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    //   padding: const EdgeInsets.all(16),
    //   decoration: _cardDecoration(),
    //   child: Column(
    //     children: [
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         children: [
    //           Text(
    //             "Attendance",
    //             style: TextStyle(
    //               fontSize: 16,
    //               fontWeight: FontWeight.w700,
    //               color: Theme.of(context).colorScheme.onTertiary,
    //             ),
    //           ),
    //           Row(
    //             children: [
    //               GestureDetector(
    //                 onTap: _prevMonth,
    //                 child: const Icon(Icons.chevron_left, color: Colors.grey),
    //               ),
    //               const SizedBox(width: 6),
    //               Text(
    //                 "${_monthName(currentMonth.month)} ${currentMonth.year}",
    //                 style: TextStyle(
    //                   fontSize: 14,
    //                   fontWeight: FontWeight.w600,
    //                   color: Theme.of(context).colorScheme.onTertiary,
    //                 ),
    //               ),
    //               const SizedBox(width: 6),
    //               GestureDetector(
    //                 onTap: _nextMonth,
    //                 child: const Icon(Icons.chevron_right, color: Colors.grey),
    //               ),
    //             ],
    //           ),
    //         ],
    //       ),
    //       const SizedBox(height: 16),
    //       _weekRow(),
    //       const SizedBox(height: 14),
    //       _dateGrid(),
    //       const SizedBox(height: 16),
    //       _legend(),
    //     ],
    //   ),
    // );
  }

  Widget _dateItem(
    int day, {
    bool selected = false,
    required AttendanceStatus status,
  }) {
    Color bgColor;
    Color textColor = Colors.white;

    switch (status) {
      case AttendanceStatus.present:
        bgColor = const Color(0xff7ED957);
        break;
      case AttendanceStatus.late:
        bgColor = Colors.blue;
        break;
      case AttendanceStatus.absent:
        bgColor = const Color(0xffFF4D4F);
        break;
      case AttendanceStatus.extra:
        bgColor = Colors.amber;
        break;
      case AttendanceStatus.pending:
        bgColor = const Color.fromARGB(255, 193, 193, 193);
        break;
    }

    // return GridView.builder(
    //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //     crossAxisCount: 7,
    //   ),
    //   itemCount: day,
    //   shrinkWrap: true,
    //   itemBuilder: (context, index) {
    //     log(currentMonth.toString());
    //     return Container(
    //       height: 40,
    //       width: 40,
    //       alignment: Alignment.center,
    //       decoration: BoxDecoration(
    //         color: bgColor,
    //         shape: BoxShape.circle,
    //         border: selected
    //             ? Border.all(color: const Color(0xff3B6DFF), width: 2)
    //             : null,
    //       ),
    //       child: Text(
    //         "$day",
    //         style: TextStyle(
    //           fontSize: 14,
    //           fontWeight: FontWeight.w700,
    //           color: textColor,
    //         ),
    //       ),
    //     );
    //   },
    // );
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

  Widget _weekRow() {
    const days = ["S", "M", "T", "W", "T", "F", "S"];
    // return Row(
    //   mainAxisAlignment: MainAxisAlignment.spaceAround,
    //   children: days
    //       .map(
    //         (e) => Text(
    //           e,
    //           style: const TextStyle(
    //             color: Colors.grey,
    //             fontSize: 12,
    //             fontWeight: FontWeight.w600,
    //           ),
    //         ),
    //       )
    //       .toList(),
    // );
    return Container(
      width: double.infinity,
      height: 20,
      color: Colors.green,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,

        itemCount: days.length,
        itemBuilder: (context, index) {
          return Row(
            spacing: 20,

            children: [
              Container(
                decoration: BoxDecoration(color: Colors.red),
                child: Text("${days[index]}"),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _dateGrid() {
    var monthDuration = AttendanceData.userAttendance!.data.length;
    bool isValidMonth = monthDuration > currentMonth.month - 1;
    int daysInMonth = DateUtils.getDaysInMonth(
      currentMonth.year,
      currentMonth.month,
    );

    return Wrap(
      spacing: 22,
      runSpacing: 18,
      children: List.generate(daysInMonth, (i) {
        int day = i + 1;

        AttendanceStatus status = AttendanceStatus.pending;
        var dates = isValidMonth
            ? AttendanceData.userAttendance!.data[currentMonth.month -
                  1]['dates']
            : [];
        for (int i = 0; i < dates.length; i++) {
          if (day == DateTime.parse(dates[i]['date']).day) {
            switch (dates[i]['status']) {
              case 'Present':
                status = AttendanceStatus.present;
                break;
              case 'Absent':
                status = AttendanceStatus.absent;
                break;
              case 'Extra':
                status = AttendanceStatus.extra;
                break;
            }
          }
        }
        return _dateItem(day, selected: day == 5, status: status);
      }),
    );
  }

  Widget _legend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _legendDot(const Color(0xff7ED957), "PRESENT"),
        const SizedBox(width: 18),
        _legendDot(const Color(0xffFF4D4F), "ABSENT"),
        const SizedBox(width: 18),
        _legendDot(Colors.amber, "Extra Class"),
      ],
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
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  // ───────────────── HISTORY ─────────────────

  Widget _historyHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Attendance History",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onTertiary,
            ),
          ),
          Text(
            "View All",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xff3B6DFF),
            ),
          ),
        ],
      ),
    );
  }

  Widget _historyCard({
    required String title,
    required String date,
    required String status,
    required Color statusBg,
    required Color statusText,
    required String note,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: statusText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(date, style: const TextStyle(fontSize: 13, color: Colors.grey)),
          if (note.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.chat_bubble_outline,
                  size: 18,
                  color: Colors.grey,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    note,
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Theme.of(context).colorScheme.primaryContainer,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 14,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }
}
