
import 'package:addtask/screen/Login.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> pages = [
    {
      'title': 'Welcome',
      'desc': 'Manage your tasks efficiently and easily.',
      'image': 'assets/lottie/splash.json',
    },
    {
      'title': 'Organize',
      'desc': 'Add, edit and delete tasks anytime.',
      'image': 'assets/lottie/splash.json',
    },
    {
      'title': 'Get Started',
      'desc': 'Sign up or login to continue.',
      'image': 'assets/lottie/splash.json',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: pages.length,
              onPageChanged: (index) => setState(() => currentIndex = index),
              itemBuilder: (context, index) => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(pages[index]['image']!, width: 200),
                  const SizedBox(height: 20),
                  Text(
                    pages[index]['title']!,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      pages[index]['desc']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              pages.length,
              (index) => Container(
                margin: const EdgeInsets.all(4),
                width: currentIndex == index ? 20 : 10,
                height: 10,
                decoration: BoxDecoration(
                  color: currentIndex == index ? Colors.indigo : Colors.grey,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (currentIndex == pages.length - 1) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              } else {
                _controller.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );
              }
            },
            child: Text(
              currentIndex == pages.length - 1 ? 'Get Started' : 'Next',
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}