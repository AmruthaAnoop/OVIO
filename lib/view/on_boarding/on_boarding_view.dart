import 'package:flutter/material.dart';
import 'package:healthcare/common_widget/on_boarding_page.dart';
import '../../common/color_extension.dart';
import './../login/signup_view.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  int selectPage = 0;
  PageController controller = PageController();

  @override
  void initState() {
    super.initState();

    controller.addListener(() {
      selectPage = controller.page?.round() ?? 0;

      setState(() {});
    });
  }

  List pageArr = [
    {
      "title": "Welcome to Your Cycle Companion",
      "subtitle":
          "Your cycle, your journey! We're here to help you track and understand your menstrual health effortlessly.",
      "image": "assets/img/cup.png"
    },
    {
      "title": "Set & Track",
      "subtitle":
          "Every cycle is unique, and so are you! We’ll help you stay informed and empowered.",
      "image": "assets/img/surf.png"
    },
    {
      "title": "Plan Your Life with Ease",
      "subtitle":
          "Self-care starts with understanding your body. Track your cycle, monitor symptoms, and embrace a healthier you!",
      "image": "assets/img/womenwithsan.png"
    },
    {
      "title": "Predict & Prepare",
      "subtitle":
          "Planning your routine around your cycle? We’ll make it easy for you.",
      "image": "assets/img/calender.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColor.white,
      body: Stack(
        alignment: Alignment.bottomRight,
        children: [
          PageView.builder(
              controller: controller,
              itemCount: pageArr.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                var pObj = pageArr[index] as Map? ?? {};
                var isActive = index == selectPage;
                return OnBoardingPage(pObj: pObj, isActive: isActive);
              }),
          // place the progress + next button inside SafeArea so it doesn't overlap
          SafeArea(
            bottom: true,
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0, bottom: 16.0),
              child: SizedBox(
                width: 120,
                height: 120,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 70,
                      height: 70,
                      child: CircularProgressIndicator(
                        color: TColor.primaryColor1,
                        value: (selectPage + 1) / pageArr.length,
                        strokeWidth: 2,
                      ),
                    ),
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                          color: TColor.primaryColor1,
                          borderRadius: BorderRadius.circular(35)),
                      child: IconButton(
                        splashRadius: 26,
                        splashColor: Colors.white.withOpacity(0.14),
                        highlightColor: Colors.white.withOpacity(0.08),
                        hoverColor: Colors.white.withOpacity(0.04),
                        icon: Icon(
                          Icons.navigate_next,
                          color: TColor.white,
                        ),
                        onPressed: () {
                          if (selectPage < pageArr.length - 1) {
                            selectPage = selectPage + 1;

                            controller.animateToPage(selectPage,
                                duration: const Duration(milliseconds: 350),
                                curve: Curves.easeInOut);

                            setState(() {});
                          } else {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const SignUpView()));
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
