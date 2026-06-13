import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class P2PComingSoonScreen extends StatefulWidget {
  const P2PComingSoonScreen({super.key});

  @override
  State<P2PComingSoonScreen> createState() => _P2PComingSoonScreenState();
}

class _P2PComingSoonScreenState extends State<P2PComingSoonScreen> {
  bool isBuySelected = true;
  int currentBottomIndex = 1; // "P2P" tab highlighted by default

  // Precise theme colors retained from your source
  static const Color backgroundColor = Color(0xff05080e);
  static const Color cardColor = Color(0xff0d1522);
  static const Color navBarColor = Color(0xff0d1420);
  static const Color toggleInactiveColor = Color(0xff121a26);
  static const Color borderColor = Color(0xff182538);
  static const Color primaryGreen = Color(0xff00b074);
  static const Color textGrey = Color(0xff64748b);
  static const Color textLightGrey = Color(0xff94a3b8);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    vertical: 16.h,
                    horizontal: 12.w,
                  ),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(
                      10.r,
                    ), // radius ko compact kiya
                    border: Border.all(color: borderColor, width: 1.w),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        // "assets/t.png",
                        "assets/tbgr.png",
                        width: 70.w,
                        height: 70.w,
                      ),
                      SizedBox(height: 12.h), // Gap kam kiya
                      // Card Titles (Size 22.sp -> 18.sp kiya)
                      Text(
                        'P2P Exchange',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        'Coming Soon!',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: primaryGreen,
                        ),
                      ),
                      SizedBox(height: 10.h),

                      // Description text size compact kiya (13.sp -> 11.sp)
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: textLightGrey,
                            height: 1.4.h,
                          ),
                          children: const [
                            TextSpan(
                              text:
                                  'Our team is working on the legal and compliance\nprocess to launch the ',
                            ),
                            TextSpan(
                              text: 'USDT to INR',
                              style: TextStyle(
                                color: primaryGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(text: ' P2P Exchange\nlegally in India.'),
                          ],
                        ),
                      ),
                      SizedBox(height: 18.h), // Margins tight kiye
                      // Dynamic Three Column Attribute Matrix
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildFeature(
                            Icons.verified_user_outlined,
                            'Secure',
                            'Your security is\nour priority',
                          ),
                          _buildFeature(
                            Icons.electric_bolt_outlined,
                            'Fast',
                            'Smooth and fast\ntransactions',
                          ),
                          _buildFeature(
                            Icons.phone_android_outlined,
                            'Coming Soon',
                            'Official app\non Play Store',
                          ),
                        ],
                      ),
                      SizedBox(height: 18.h),

                      // Subtext Internal Notification Strip
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 8.h, // vertical padding 12.h -> 8.h kiya
                        ),
                        decoration: BoxDecoration(
                          color: backgroundColor.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(color: borderColor, width: 0.8.w),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.calendar_month_outlined,
                              color: primaryGreen,
                              size: 18.sp, // Icon size 24.sp -> 18.sp kiya
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontSize: 10.5.sp, // Text thoda small kiya
                                    color: Colors.white,
                                    height: 1.3.h,
                                  ),
                                  children: const [
                                    TextSpan(
                                      text:
                                          'We are working 24/7 to launch soon.\nThank you for your patience and support! ',
                                    ),
                                    TextSpan(
                                      text: '❤️',
                                      style: TextStyle(fontFamily: 'Emoji'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),

                // "No Orders Found" Footer Indicator
                Icon(
                  Icons.assignment_outlined,
                  size: 32.sp, // Icon size 44.sp -> 32.sp kiya
                  color: textGrey.withOpacity(0.4),
                ),
                SizedBox(height: 2.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 24.w,
                      height: 0.5.h,
                      color: borderColor,
                    ), // Width kam ki
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Text(
                        'No Orders Found',
                        style: TextStyle(
                          color: textGrey,
                          fontSize: 10.sp, // Size 11.sp -> 10.sp kiya
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    Container(width: 24.w, height: 0.5.h, color: borderColor),
                  ],
                ),
                SizedBox(height: 8.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Extracted modular widget for feature elements (Isme bhi size compress kiya hai)
  Widget _buildFeature(IconData icon, String title, String subtitle) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 14.r, // Radius 18.r -> 14.r kiya (Compact circle)
            backgroundColor: const Color(0xff101c2a),
            child: Icon(
              icon,
              color: primaryGreen,
              size: 14.sp,
            ), // Icon size 18.sp -> 14.sp
          ),
          SizedBox(height: 6.h), // Gaps kam kiye
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 11.sp, // Font 12.sp -> 11.sp
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),
          Text(
            subtitle,
            style: TextStyle(
              color: textGrey,
              fontSize: 9.sp, // Font 10.sp -> 9.sp
              height: 1.2.h,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
