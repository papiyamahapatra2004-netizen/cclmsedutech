import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  final double score = 0.88;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF1E5BA8)),
          onPressed: () {},
        ),
        title: Text(
          'Preliminary Results',
          style: GoogleFonts.ptSerif(
            color: Color(0xFF1E5BA8),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            children: [
              SizedBox(height: 10),

              Text(
                'Advanced Word\nProcessing',
                textAlign: TextAlign.center,
                style: GoogleFonts.ptSerif(
                  color: Color(0xFF1E5BA8),
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'CCLMS EDUTECH ASSESSMENT',
                style: GoogleFonts.ptSerif(
                  color: Colors.grey,
                  fontSize: 14,
                  letterSpacing: 2,
                ),
              ),

              SizedBox(height: 20),

              CircularPercentIndicator(
                radius: 110,
                lineWidth: 20,
                percent: score,
                animation: true,
                animationDuration: 1500,
                circularStrokeCap: CircularStrokeCap.round,
                backgroundColor: const Color.fromARGB(255, 240, 240, 240),
                progressColor: Color.fromARGB(255, 41, 221, 47),
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${(score * 100).toInt()}%',
                      style: const TextStyle(
                        color: Color.fromARGB(255, 41, 221, 47),
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'ACCURACY SCORE',
                      style: GoogleFonts.ptSerif(
                        color: Colors.grey,
                        fontSize: 13,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Text(
                '"Excellent work! You have successfully\npassed the preliminary assessment."',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF1E5BA8),
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  card('TOTAL\nQUESTIONS', '50', Colors.blue),
                  card('CORRECT', '44', Color(0xFF4CAF50)),
                  card('INCORRECT', '06', Colors.red),
                ],
              ),

              SizedBox(height: 30),

              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Color(0xFFF0F4FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Passing Threshold',
                          style: GoogleFonts.ptSerif(
                            color: Color(0xFF1E5BA8),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '75% required',
                          style: GoogleFonts.ptSerif(
                            color: Color(0xFF1E5BA8),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: score,
                        minHeight: 12,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color.fromARGB(255, 41, 221, 47),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'STATUS: QUALIFIED',
                          style: GoogleFonts.ptSerif(
                            color: Color(0xFF1E5BA8),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'LEVEL: ADVANCED',
                          style: GoogleFonts.ptSerif(
                            color: Color(0xFF1E5BA8),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF1E5BA8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.home, color: Colors.white),
                      SizedBox(width: 12),
                      Text(
                        'Back to Exam Portal',
                        style: GoogleFonts.ptSerif(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget card(String label, String value, Color color) {
    return Container(
      width: 105,
      height: 115,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.ptSerif(
              color: Colors.grey[600],
              fontSize: 11,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
          SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}