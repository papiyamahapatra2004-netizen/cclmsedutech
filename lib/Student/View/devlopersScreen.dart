import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class DevelopersTeamScreen extends StatefulWidget {
  const DevelopersTeamScreen({super.key});

  @override
  State<DevelopersTeamScreen> createState() => _DevelopersTeamScreenState();
}

class _DevelopersTeamScreenState extends State<DevelopersTeamScreen>
    with TickerProviderStateMixin {
  late AnimationController _headerController;
  late Animation<double> _headerFade;
  late Animation<Offset> _headerSlide;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _headerFade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _headerController, curve: Curves.easeIn));

    _headerSlide = Tween<Offset>(begin: const Offset(0, -0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _headerController, curve: Curves.easeOutBack),
        );

    _headerController.forward();
  }

  @override
  void dispose() {
    _headerController.dispose();
    super.dispose();
  }

  final List<Map<String, String>> developers = [
    {
      'name': 'Abhranil Mandal',
      'role': 'Project Co-ordinator',
      'image': 'Assets/images/hodSir.png',
      'bio':
          'A Project Co-ordinator ensures smooth project execution by managing tasks, timelines, and team communication. They support developers and stakeholders to deliver the project efficiently and on time.',
    },
    {
      'name': 'Sanjay Jana',
      'role': 'API Programmer',
      'image': 'Assets/images/sanjaySir.png',
      'bio':
          'An API Programmer designs, develops, and maintains APIs to enable seamless communication between applications and services. They ensure secure data exchange, performance optimization, and smooth backend integration.',
    },
    {
      'name': 'Papiya Mahapatra',
      'role': 'Team Leader & Programmer',
      'image': 'Assets/images/papiyaMaam.png',
      'bio':
          'A Team Leader & Programmer guides the development team, assigns tasks, and ensures project goals are met on time. They also write and maintain code, solve technical challenges, and support the team in delivering high-quality software.',
    },
    {
      'name': 'Pritam Mandal',
      'role': 'Flutter Developer',
      'image': 'Assets/images/pritam.png',
      'bio':
          'A Flutter Developer builds and maintains cross-platform mobile applications using Flutter and Dart. They focus on creating responsive UI, integrating APIs, and ensuring smooth performance across Android and iOS devices.',
    },
    {
      'name': 'Gourab Giri',
      'role': 'Flutter Developer',
      'image': 'Assets/images/gourab.png',
      'bio':
          'A Flutter Developer builds and maintains cross-platform mobile applications using Flutter and Dart. They focus on creating responsive UI, integrating APIs, and ensuring smooth performance across Android and iOS devices.',
    },
    {
      'name': 'Chandan Das',
      'role': 'Flutter Developer',
      'image': 'Assets/images/chandan.png',
      'bio':
          'A Flutter Developer builds and maintains cross-platform mobile applications using Flutter and Dart. They focus on creating responsive UI, integrating APIs, and ensuring smooth performance across Android and iOS devices.',
    },
    {
      'name': 'Abhinandan Gayen',
      'role': 'Flutter Developer',
      'image': 'Assets/images/abhinandan.png',
      'bio':
          'A Flutter Developer builds and maintains cross-platform mobile applications using Flutter and Dart. They focus on creating responsive UI, integrating APIs, and ensuring smooth performance across Android and iOS devices.',
    },
    {
      'name': 'Madhab Shit',
      'role': 'Flutter Developer',
      'image': 'Assets/images/madhab.png',
      'bio':
          'A Flutter Developer builds and maintains cross-platform mobile applications using Flutter and Dart. They focus on creating responsive UI, integrating APIs, and ensuring smooth performance across Android and iOS devices.',
    },
    {
      'name': 'Sudip Shit',
      'role': 'Flutter Developer',
      'image': 'Assets/images/sudip.png',
      'bio':
          'A Flutter Developer builds and maintains cross-platform mobile applications using Flutter and Dart. They focus on creating responsive UI, integrating APIs, and ensuring smooth performance across Android and iOS devices.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: const Color(0xFF0F172A),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset("Assets/images/teamImg.jpeg", fit: BoxFit.cover),
                  Container(color: Colors.black.withOpacity(0.6)),
                  FadeTransition(
                    opacity: _headerFade,
                    child: SlideTransition(
                      position: _headerSlide,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          SizedBox(height: 40),
                          Text(
                            'Team Members',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Meet the Team members',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                return AnimationConfiguration.staggeredList(
                  position: index,
                  duration: const Duration(milliseconds: 600),
                  child: SlideAnimation(
                    verticalOffset: 50.0,
                    child: FadeInAnimation(
                      child: _modernDeveloperCard(developers[index]),
                    ),
                  ),
                );
              }, childCount: developers.length),
            ),
          ),
        ],
      ),
    );
  }

  Widget _modernDeveloperCard(Map<String, String> dev) {
    // Generate a unique tag per developer to fix the Hero error
    final String uniqueHeroTag = "${dev['image']}_${dev['name']}";
    final theme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 600),
            pageBuilder: (_, __, ___) =>
                DeveloperDetailsPage(dev: dev, heroTag: uniqueHeroTag),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: theme.primaryContainer,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 3,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: Row(
          children: [
            Hero(
              tag: uniqueHeroTag,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue),
                  borderRadius: BorderRadius.circular(300),
                ),
                child: CircleAvatar(
                  radius: 34,
                  backgroundImage: AssetImage(dev['image']!),
                ),
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dev['name']!,
                    style: TextStyle(
                      color: theme.onTertiary,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    dev['role']!,
                    style: const TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white24,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class DeveloperDetailsPage extends StatelessWidget {
  final Map<String, String> dev;
  final String heroTag;

  const DeveloperDetailsPage({
    super.key,
    required this.dev,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.onTertiary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            // const SizedBox(height: 20),
            Hero(
              tag: heroTag,
              child: Padding(
                padding: const EdgeInsets.all(50.0),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue),
                    borderRadius: BorderRadius.circular(300),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(300),
                    child: AspectRatio(
                      aspectRatio: 900 / 900,
                      child: Image.asset(
                        dev['image']!,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),
            Text(
              dev['name']!,
              style: TextStyle(
                color: theme.onTertiary,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              dev['role']!,
              style: const TextStyle(color: Colors.blueAccent, fontSize: 18),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  dev['bio']!,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: theme.onTertiary, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
