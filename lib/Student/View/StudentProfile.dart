import 'package:edutech/Student/View/TwoFactorPage.dart';
import 'package:edutech/Student/widget/examScreenWiget/examScreenWidgets.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';
import 'package:get/utils.dart';
import 'package:intl/intl.dart';

class Studentprofile extends StatefulWidget {
  const Studentprofile({super.key});

  @override
  State<Studentprofile> createState() => _StudentprofileState();
}

class _StudentprofileState extends State<Studentprofile> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: colorScheme.surface,
        centerTitle: true,
        title: Text(
          'Student Profile',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: colorScheme.onTertiary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// Avatar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
                boxShadow: Appcolor.boxShadow,
              ),
              child: Column(
                children: [
                  /// Avatar
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF22C55E),
                          boxShadow: Appcolor.boxShadow,
                        ),
                        child: CircleAvatar(
                          radius: 52,
                          // backgroundColor: Colors.transparent,
                          child: ClipOval(
                            child: UserData.user!.image == "no image"
                                ? Image.asset(
                                    "Assets/images/defaultProfileImg.png",
                                  )
                                : Image.network(
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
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
                      Container(
                        height: 22,
                        width: 22,
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: const BoxDecoration(
                          color: Color(0xFF22C55E),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 14,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),
                  Text(
                    UserData.user!.stdName,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onTertiary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "ID : ${UserData.user!.stdId}",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.scrim,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    UserData.user!.emailId == ""
                        ? "No Email"
                        : UserData.user!.emailId,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xFF22C55E),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      "ACCOUNT STATUS: ACTIVE",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// 2FA Card
            _card(
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(161, 185, 231, 205),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.verified_user,
                      color: Color(0xFF16A34A),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Two-Factor Authentication',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          getx.two_factor_expires_at.value == null ||
                                  getx.two_factor_expires_at.value.isEmpty
                              ? "Not Enabled"
                              : isExpired(getx.two_factor_expires_at.value)
                              ? "Two-Factor Authentication is Expire"
                              : "Two-Factor Authentication is ON",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Obx(() {
                    final expiry = getx.two_factor_expires_at.value;

                    if (expiry == null || expiry.isEmpty) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF6AD100),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(300),
                          ),
                        ),
                        onPressed: () {
                          Get.to(() => Twofactorpage());
                        },
                        child: Text(
                          "Enable 2FA",
                          style: TextStyle(
                            fontSize: 15,
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                      );
                    }

                    if (isExpired(expiry)) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1D4ED8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Enable 2FA",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF16A34A),
                          ),
                        ),
                      );
                    }

                    return const Center(
                      child: Text(
                        "2FA is ON",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6AD100),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),

            const SizedBox(height: 10),

            _sectionTitle('Academic Information', context),
            _infoTile(
              icon: Icons.school,
              title: 'CURRENT COURSE',
              value: 'Full Stack Web Development',
              context: context,
            ),
            Row(
              children: [
                Expanded(
                  child: _infoTile(
                    title: 'BATCH',
                    value: UserData.user!.batchName,
                    context: context,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _infoTile(
                    title: 'ENROLLED',
                    value: DateFormat(
                      'dd-MMMM-yyyy',
                    ).format(DateTime.parse(UserData.user!.admissionDate)),
                    context: context,
                  ),
                ),
              ],
            ),

            _sectionTitle('Personal & Contact', context),
            _infoTile(
              icon: Icons.email,
              title: 'EMAIL ADDRESS',
              value: UserData.user!.emailId == ""
                  ? "No Email"
                  : UserData.user!.emailId,
              trailing: Icons.copy,
              context: context,
            ),
            _infoTile(
              icon: Icons.group,
              title: 'GUARDIAN NAME',
              value: UserData.user!.guardianName,
              context: context,
            ),
            _infoTile(
              icon: Icons.perm_identity,
              title: 'CASTE',
              value: UserData.user!.caste,
              context: context,
            ),
            _infoTile(
              icon: Icons.perm_identity,
              title: 'GENDER',
              value: UserData.user!.gender,
              context: context,
            ),
            _infoTile(
              icon: Icons.phone,
              title: 'PRIMARY PHONE',
              value: UserData.user!.stdMobile,
              actions: true,
              context: context,
            ),
            _infoTile(
              icon: Icons.location_on,
              title: 'HOME ADDRESS',
              value: UserData.user!.address,
              context: context,
            ),
            const SizedBox(height: 5),
            _infoTile(
              icon: Icons.account_tree_rounded,
              title: 'BRANCH',
              value: UserData.user!.address,
              context: context,
            ),
            const SizedBox(height: 5),

            Center(
              child: Text(
                "CCLMS EDUTECH ACADEMIC PORTAL",
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade400,
                  letterSpacing: 1,
                ),
              ),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text, BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: getx.isdarkMode.value
            ? Theme.of(context).colorScheme.primaryContainer
            : const Color(0xFFF5FFE8),
        borderRadius: BorderRadius.circular(20),
        boxShadow: Appcolor.boxShadow,
      ),
      child: child,
    );
  }

  Widget _infoTile({
    IconData? icon,
    required String title,
    required String value,
    IconData? trailing,
    bool actions = false,
    required BuildContext context,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Row(
        children: [
          if (icon != null)
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                // color: const Color(0xFFF1F5F9),
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20),
            ),
          if (icon != null) const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null)
            InkWell(
              onTap: () async {
                await Clipboard.setData(
                  ClipboardData(text: UserData.user!.emailId),
                );
              },
              child: Icon(trailing, size: 24, color: Colors.grey),
            ),
          // if (actions)
          // Row(
          //   children: const [
          //     SizedBox(width: 8),
          //     CircleAvatar(
          //       radius: 20,
          //       backgroundColor: Color.fromARGB(255, 58, 73, 44),
          //       child: Icon(
          //         Icons.chat,
          //         size: 20,
          //         color: Color.fromARGB(255, 162, 230, 53),
          //       ),
          //     ),
          //     SizedBox(width: 8),
          //     CircleAvatar(
          //       radius: 20,
          //       backgroundColor: Color.fromARGB(255, 162, 230, 53),
          //       child: Icon(Icons.call, size: 20, color: Colors.black),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}

bool isExpired(String dateTime) {
  if (dateTime.isEmpty || dateTime == "") return true;
  DateTime expiry = DateTime.parse(dateTime.replaceAll(' ', 'T'));
  DateTime now = DateTime.now();
  return now.isAfter(expiry);
}
