import 'package:edutech/Student/Controller/LoginController.dart';
import 'package:edutech/Student/View/studentForgotPassword.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Studentlogin extends StatefulWidget {
  const Studentlogin({super.key});

  @override
  State<Studentlogin> createState() => _Studentlogin();
}

class _Studentlogin extends State<Studentlogin> {
  late LoginController controller;
  @override
  void initState() {
    super.initState();
    controller = LoginController();
    SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, 
      statusBarIconBrightness: Brightness.dark, 
    ),
  );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(
      // backgroundColor: const Color(0xFFF8FBFF),
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Stack(
          children: [
            // TOP RIGHT CURVE
            Positioned(
              top: -120,
              right: -120,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: getx.isdarkMode.value
                      ? Color.fromRGBO(9, 12, 19, 1)
                      : Color(0xFFDFF0C8),
                ),
              ),
            ),

            // BOTTOM LEFT CURVE
            Positioned(
              bottom: -160,
              left: -160,
              child: Container(
                width: 360,
                height: 360,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: getx.isdarkMode.value
                      ? Color.fromRGBO(9, 12, 19, 1)
                      : Color(0xFFD6E6EA),
                ),
              ),
            ),

            // MAIN CONTENT
            Container(
              constraints: BoxConstraints(minHeight: screenheight),

              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                // spacing: 50,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    spacing: 5,
                    children: [
                      SizedBox(height: 40),
                      // LOGO
                      Container(
                        width: 103,
                        height: 103,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).colorScheme.primaryContainer,
                          border: Border.all(
                            color: const Color(0xFF9ACD32),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,

                              border: Border.all(
                                color: const Color(0xFF9ACD32),
                                width: 2,
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.school,
                                color: Color(0xFF9ACD32),
                                size: 50,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // TITLE
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: "CCLMS ",
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0A57A4),
                              ),
                            ),
                            TextSpan(
                              text: "EDUTECH",
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF9ACD32),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // SUB TITLE
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          "Empowering your future",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Theme.of(context).colorScheme.onTertiary,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.all(20),
                    margin: EdgeInsets.symmetric(horizontal: 30),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 0),
                          blurRadius: 8,
                          color: Colors.black38,
                        ),
                      ],
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        spacing: 8,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "STUDENT LOGIN",
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onTertiary,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "STUDENT ID",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                          ),
                          TextFormField(
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                            onTapOutside: (event) =>
                                FocusManager.instance.primaryFocus!.unfocus(),
                            controller: controller.usernameCtrl,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (v) => v == null || v.isEmpty
                                ? "Username required"
                                : null,
                            keyboardType: TextInputType.number,
                            cursorColor: Theme.of(
                              context,
                            ).colorScheme.onTertiary,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Theme.of(
                                context,
                              ).colorScheme.surfaceBright,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              prefixIcon: Icon(
                                Icons.person,
                                color: Colors.grey,
                              ),
                              hintText: "Enter your ID",

                              hintStyle: TextStyle(color: Colors.grey),
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "PASSWORD",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                          ),
                          TextFormField(
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                            onTapOutside: (event) =>
                                FocusManager.instance.primaryFocus!.unfocus(),
                            obscureText: controller.obscurePassword,
                            controller: controller.passwordCtrl,
                            autofillHints: [AutofillHints.password],
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (value) {
                              if (value == '') {
                                return 'Please enter password';
                              }
                              return null;
                            },
                            keyboardType: TextInputType.visiblePassword,
                            cursorColor: Theme.of(
                              context,
                            ).colorScheme.onTertiary,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Theme.of(
                                context,
                              ).colorScheme.surfaceBright,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),

                              prefixIcon: Icon(Icons.lock, color: Colors.grey),
                              hintText: "* * * * * *",
                              hintStyle: TextStyle(color: Colors.grey),
                              suffixIcon: InkWell(
                                onTap: () {
                                  setState(() {
                                    controller.togglePassword();
                                  });
                                },
                                child: Icon(
                                  controller.obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          StudentForgotPassword(),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Forgot Password?",
                                  style: TextStyle(
                                    color: getx.isdarkMode.value
                                        ? Color.fromARGB(255, 60, 158, 234)
                                        : Color(0xff015697),
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff015697),
                              shape: ContinuousRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(20),
                              ),
                              fixedSize: Size(screenheight - 50, 50),
                            ),
                            onPressed: () async {
                              if (controller.isLoading) return;

                              setState(() {
                                controller.isLoading = true;
                              });

                              await controller.login(context);

                              if (!mounted) return;
                              setState(() {
                                controller.isLoading = false;
                              });
                            },

                            child: controller.isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : Row(
                                    spacing: 5,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "SIGN IN",
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ],
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: screenwidth / 1.5,
                    child: Column(
                      spacing: 8,
                      children: [
                        Text(
                          "UNDER SARADA DEVI EDUCATION  CHARITABLE TRUST",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onTertiary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Row(
                          spacing: 5,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Color(0xffAED983),
                            ),
                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Color(0xff7399B7),
                            ),
                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Color(0xffAED983),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
