import 'package:flutter/material.dart';
import '../../common/color_extension.dart';

class OnBoardingPage extends StatelessWidget {
  final Map pObj;
  final bool isActive;
  const OnBoardingPage({super.key, required this.pObj, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return SafeArea(
      top: true,
      bottom: false,
      child: SizedBox(
        width: media.width,
        height: media.height,
        child: Column(
          children: [
            // Image takes available space but constrained to avoid overflow
            Expanded(
              flex: 6,
              child: Padding(
                padding: EdgeInsets.only(top: media.height * 0.06),
                child: Center(
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 350),
                    opacity: isActive ? 1.0 : 0.6,
                    child: AnimatedScale(
                      duration: const Duration(milliseconds: 350),
                      scale: isActive ? 1.0 : 0.96,
                      child: Image.asset(
                        pObj["image"].toString(),
                        width: media.width,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Text area: limited height and scrollable if needed on very small screens
            Expanded(
              flex: 4,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 350),
                        opacity: isActive ? 1.0 : 0.7,
                        child: AnimatedSlide(
                          duration: const Duration(milliseconds: 350),
                          offset:
                              isActive ? Offset.zero : const Offset(0, 0.03),
                          child: Text(
                            pObj["title"].toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: TColor.black,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 350),
                        opacity: isActive ? 1.0 : 0.7,
                        child: AnimatedSlide(
                          duration: const Duration(milliseconds: 350),
                          offset:
                              isActive ? Offset.zero : const Offset(0, 0.03),
                          child: Text(
                            pObj["subtitle"].toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: TColor.gray,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
