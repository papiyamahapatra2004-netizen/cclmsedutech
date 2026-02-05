import 'package:edutech/Student/widget/examScreenWidgets.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/url.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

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
      appBar: AppBar(
        elevation: 0,
        foregroundColor: const Color(0xFF0B1C2D),
        centerTitle: true,
        title: Text(
          'Student Profile',
          style: GoogleFonts.playfairDisplay(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: colorScheme.onTertiary,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.more_vert, color: colorScheme.onTertiary),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),

            /// Avatar
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF8CF400),
                  ),
                  child: CircleAvatar(
                    radius: 52,
                    backgroundImage: UserData.user!.image == "no image"
                        ? AssetImage("Assets/images/defaultProfileImg.png")
                        : NetworkImage(
                            "$studentimageurl${UserData.user!.image}",
                          ),
                  ),
                ),
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: const Color(0xFF8CF400),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Text(
              UserData.user!.stdName,
              style: GoogleFonts.playfairDisplay(
                fontSize: 28,
                fontWeight: FontWeight.w600,
                color: colorScheme.onTertiary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "ID : ${UserData.user!.stdId}",
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.scrim,
              ),
            ),

            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: Color(0xFF8CF400),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'ACTIVE STUDENT',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 28),

            /// 2FA Card
            _card(
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9FFD4),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.verified_user,
                      color: Color(0xFF6AD100),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Two-Factor Authentication',
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          UserData.user!.two_factor_key == ""
                              ? "ENABLED"
                              : 'MANAGE',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: UserData.user!.two_factor_key == ""
                          ? const Color(0xFF8CF400)
                          : Colors.blue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      UserData.user!.two_factor_key == ""
                          ? "Enabled"
                          : 'MANAGE',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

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
                    value: UserData.user!.admissionDate,
                    context: context,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),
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
            const SizedBox(height: 40),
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
          style: GoogleFonts.playfairDisplay(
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
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
        ],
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
                Text(
                  title,
                  style: GoogleFonts.inter(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: GoogleFonts.inter(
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
                await Clipboard.setData(ClipboardData(text: "cclms.org"));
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
