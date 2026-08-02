import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:meals_app/core/constans/colors.dart' as AppColors;
import 'package:meals_app/data/onboarding_data.dart';
import 'package:meals_app/pages/homescreen.dart';
import 'package:meals_app/widget/onboardingIndicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        itemCount: onboardingData.length,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  onboardingData[index].image,
                  fit: BoxFit.cover,
                ),
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: 400,
                  margin: const EdgeInsets.all(40),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 30,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(.9),
                    borderRadius: BorderRadius.circular(48),
                  ),

                  child: Column(
                    children: [
                      Text(
                        onboardingData[index].title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Gap(15),

                      Text(
                        onboardingData[index].subtitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),

                      const Gap(30),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          onboardingData.length,
                          (indicatorIndex) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: CustomIndicator(
                              isActive: currentIndex == indicatorIndex,
                            ),
                          ),
                        ),
                      ),

                      const Spacer(),

                      currentIndex == onboardingData.length - 1
                          ? Center(
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const Homescreen(),
                                    ),
                                  );
                                },
                                borderRadius: BorderRadius.circular(35),
                                child: Container(
                                  width: 70,
                                  height: 70,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.arrow_forward,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    _pageController.jumpToPage(
                                      onboardingData.length - 1,
                                    );
                                  },
                                  child: const Text(
                                    "Skip",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),

                                TextButton(
                                  onPressed: () {
                                    _pageController.nextPage(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      curve: Curves.easeInOut,
                                    );
                                  },
                                  child: const Text(
                                    "Next",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
