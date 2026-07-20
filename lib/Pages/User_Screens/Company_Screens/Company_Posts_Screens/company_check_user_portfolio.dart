import 'package:elevate_app/Custom_Widgets/Header/elevate_header.dart';
import 'package:elevate_app/Custom_Widgets/Buttons/texxt_button.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/PortfolioCard.dart';
import 'package:elevate_app/Pages/User_Screens/Company_Screens/Company_Posts_Screens/company_check_portfolio_description.dart';
import 'package:flutter/material.dart';

class CompanyCheckUserPortfolio extends StatefulWidget {
  const CompanyCheckUserPortfolio({super.key});

  @override
  State<CompanyCheckUserPortfolio> createState() =>
      _CompanyCheckUserPortfolioState();
}

class _CompanyCheckUserPortfolioState extends State<CompanyCheckUserPortfolio> {
  int currentIndex = 0;

  final ScrollController _scrollController = ScrollController();

  final List<Map<String, String>> portfolioList = [
    {
      "title": "E-Commerce\nMobile Application",
      "desc": "A mobile platform for online shopping",
      "role": "Lead Developer",
    },
    {
      "title": "Food Delivery\nApplication",
      "desc": "Fast and reliable food delivery system",
      "role": "Backend Developer",
    },
    {
      "title": "Chat Application",
      "desc": "Real-time messaging app",
      "role": "Flutter Developer",
    },
    {
      "title": "Portfolio Website",
      "desc": "Personal branding website",
      "role": "Frontend Developer",
    },
    {
      "title": "Portfolio Website",
      "desc": "Personal branding website",
      "role": "Frontend Developer",
    },

    {
      "title": "Portfolio Website",
      "desc": "Personal branding website",
      "role": "Frontend Developer",
    },

    {
      "title": "Portfolio Website",
      "desc": "Personal branding website",
      "role": "Frontend Developer",
    },
    {
      "title": "Portfolio Website",
      "desc": "Personal branding website",
      "role": "Frontend Developer",
    },
  ];

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      double offset = _scrollController.offset;

      double itemHeight = 180;

      int newIndex = (offset / itemHeight).round();

      if (newIndex != currentIndex &&
          newIndex >= 0 &&
          newIndex < portfolioList.length) {
        setState(() {
          currentIndex = newIndex;
        });
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                ElevateHeader(
                  title: "MOIZ PORTFOLIO",
                  subTitle: "Showcasing your proven technical abilities",
                  titleSize: 40,
                  subtitleSize: 25,
                ),
                Positioned(
                  top: 170,
                  right: 120,
                  child: TexxtButton(
                    text: "Back",
                    width: 120,
                    height: 50,
                    textSize: 12,
                    textWeight: FontWeight.w500,
                    textColor: const Color.fromARGB(255, 255, 255, 255),
                    backgroundColor: const Color.fromARGB(224, 114, 114, 114),
                    borderColor: const Color(0xFF8B8B8B),
                    borderRadius: 80,
                    borderWidth: 1,
                    onTap: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),

            Expanded(
              child: ListView.separated(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                itemCount: portfolioList.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = portfolioList[index];
                  final bool isActive = currentIndex == index;

                  return AnimatedScale(
                    scale: isActive ? 1.0 : 0.95,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: PortfolioCard(
                        isActive: isActive,
                        title: item["title"]!,
                        description: item["desc"]!,
                        role: item["role"]!,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  CompanyCheckPortfolioDescription(),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
