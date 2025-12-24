/*import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:planit/core/utils/colors.dart';
import 'package:planit/feature/auth/presentation/login/page/login_screen.dart';
import 'package:planit/feature/intro/onboarding/onboarding_model.dart';
import 'package:planit/feature/intro/welcome/welcome1.dart';
import 'package:planit/feature/intro/welcome/authscreen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final pageController = PageController();
  int currentIndex = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (currentIndex != onboardingList.length - 1)
            TextButton(
              onPressed: () {
               Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => AuthScreen()),
);

              },
              child: const Text(
                'Skip',
                 style: TextStyle(
                         fontSize: 21,
                          color: AppColors.darkColor),
                      ),
  
              ),
               ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: pageController,
                onPageChanged: (index) {
                  setState(() => currentIndex = index);
                },
                itemCount: onboardingList.length,
                itemBuilder: (context, index) {
                  final item = onboardingList[index];
                  return Column(
                    children: [
                      const Spacer(),
                      // الصورة داخل Container
                      Image.asset(
                        item.imagePath1,
                        width: MediaQuery.of(context).size.width * 0.7,
                        height: 400,
                      ),

                      const Spacer(),
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        color: AppColors.darkColor                      
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const Gap(10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Text(
                          item.description,
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.greyColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const Spacer(flex: 3),
                    ],
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              height: 65,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmoothPageIndicator(
                    controller: pageController,
                    count: onboardingList.length,
                    effect: const ExpandingDotsEffect(
                      activeDotColor: AppColors.primaryColor,
                      dotColor: AppColors.greyColor,
                      dotHeight: 10,
                      dotWidth: 10,
                    ),
                  ),
                  if (currentIndex == onboardingList.length - 1)
                  TextButton(onPressed: (){ Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => AuthScreen()),
);}, child:  Text(
                        'Next',
                        style: TextStyle(
                         fontSize: 21,
                          color: AppColors.darkColor),
                      ),) 
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// موديل البيانات
class OnboardingModel {
  final String title;
  final String description;
  final String imagePath1;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.imagePath1,
  });
}

*/
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:planit/core/utils/colors.dart';
import 'package:planit/feature/auth/presentation/login/page/login_screen.dart';
import 'package:planit/feature/intro/onboarding/onboarding_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final pageController = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondaryColor,

      appBar: AppBar(
        backgroundColor: AppColors.secondaryColor,
        elevation: 0,
      leading: SizedBox(),
            actions: [
          if (currentIndex != onboardingList.length - 1)
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen()));
              },
              child: const Text(
                "Skip",
                style: TextStyle(
                    fontSize: 18,
                    color: AppColors.darkColor,
                    fontWeight: FontWeight.w500),
              ),
            )
        ],
      ),

      body: Column(
        children: [       
          Expanded(
            child: PageView.builder(
              controller: pageController,
              onPageChanged: (i) => setState(() => currentIndex = i),
              itemCount: onboardingList.length,
              itemBuilder: (context, index) {
                final item = onboardingList[index];
                final isFirst = index == 0;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ---------- نفس توزيع أول صورة تماماً ----------
                      Gap(isFirst ? 20 : 20),

                      Image.asset(
                        item.imagePath1,
                        height: 260,
                        fit: BoxFit.contain,
                      ),

                      Gap(25),

                      Column(
                         crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkColor,
                            ),
                            textAlign: TextAlign.start,
                          ),
                        ],
                      ),

                      const Gap(12),

                      Text(
                        item.description,
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.greyColor,
                        ),
                        textAlign: TextAlign.start,
                      ),

                      const Spacer(),
                    ],
                  ),
                );
              },
            ),
          ),

          // ==================== المؤشر ====================
          SmoothPageIndicator(
            controller: pageController,
            count: onboardingList.length,
            effect: const ExpandingDotsEffect(
              activeDotColor: AppColors.primaryColor,
              dotColor: AppColors.greyColor,
              dotHeight: 10,
              dotWidth: 10,
            ),
          ),

          const Gap(20),

          // ==================== الأزرار ====================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: currentIndex == 0
                ? SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () {
                        pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut);
                      },
                      child: const Text(
                        "Next",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  )
                : Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.primaryColor, width: 2),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () {
                            pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut);
                          },
                          child: const Text(
                            "Back",
                            style: TextStyle(
                                fontSize: 16, color: AppColors.primaryColor),
                          ),
                        ),
                      ),
                      const Gap(16),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () {
                            if (currentIndex == onboardingList.length - 1) {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) => LoginScreen()));
                            } else {
                              pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut);
                            }
                          },
                          child: Text(
                            currentIndex == onboardingList.length - 1
                                ? "Get Started"
                                : "Next",
                            style:
                                const TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),

          const Gap(25),
        ],
      ),
    );
  }
}
class OnboardingModel {
  final String title;
  final String description;
  final String imagePath1;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.imagePath1,
  });
}

