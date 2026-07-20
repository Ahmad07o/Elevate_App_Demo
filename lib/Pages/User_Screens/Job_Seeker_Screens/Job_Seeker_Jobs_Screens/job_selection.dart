import 'package:elevate_app/Custom_Widgets/Buttons/text_button_gradient.dart';
import 'package:elevate_app/Custom_Widgets/Buttons/texxt_button.dart';
import 'package:elevate_app/Custom_Widgets/Header/elevate_header.dart';
import 'package:elevate_app/Custom_Widgets/Text/custom_text.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/company_tile.dart';
import 'package:elevate_app/Data_Model_Classes/Api_Models/api_job_model.dart';
import 'package:elevate_app/Pages/User_Screens/Job_Seeker_Screens/Job_Seeker_Jobs_Screens/user_cold_email.dart';
import 'package:elevate_app/Resources/Colors/Solid_Colors/solid_colors.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class JobSelection extends StatelessWidget {
  final ApiJobModel job;

  /// Optional: if provided, "Apply Now" shows an email dialog instead of
  /// opening the external URL.
  final String? companyEmail;

  const JobSelection({super.key, required this.job, this.companyEmail});

  Future<void> openApply(BuildContext context) async {
    final uri = Uri.parse(job.applyUrl);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Cannot open link")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ElevateColor.white,
      extendBodyBehindAppBar: true,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Column(
          children: [
            /// HEADER + COMPANY TILE
            Stack(
              children: [
                ElevateHeader(title: "", subTitle: ""),

                Padding(
                  padding: const EdgeInsets.only(top: 150.0, left: 80),
                  child: CompanyTile(
                    name: job.company,
                    location: job.location,
                    tileHeight: 180,
                    tileWidth: 250,
                    imageSize: 85,
                    spacingBetweenImageAndText: 12,
                    nameFontSize: 16,
                    nameColor: Colors.black,
                    nameFontWeight: FontWeight.bold,
                    nameLineHeight: 1.2,
                    descriptionFontSize: 12,
                    descriptionColor: Colors.grey,
                    descriptionFontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),

            /// CONTENT (FIXED)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 30.0,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),

                      CustomText(
                        text: "Job Details",
                        fontSize: 19,
                        color: const Color.fromARGB(255, 99, 99, 99),
                        fontWeight: FontWeight.w700,
                      ),

                      const SizedBox(height: 15),

                      CustomText(
                        text:
                            "Salary: ${job.salary ?? "Not disclosed"}\n"
                            "Type: ${job.jobType ?? "Full Time"}\n"
                            "Platform: ${job.platform}\n"
                            "${job.isRemote ? "Remote" : "On-site"}",
                        fontSize: 12,
                        color: const Color.fromARGB(255, 99, 99, 99),
                        fontWeight: FontWeight.w400,
                        textAlign: TextAlign.left,
                        lineHeight: 1.5,
                      ),

                      const SizedBox(height: 25),

                      CustomText(
                        text: "Description",
                        fontSize: 19,
                        color: const Color.fromARGB(255, 99, 99, 99),
                        fontWeight: FontWeight.w700,
                      ),

                      const SizedBox(height: 15),

                      CustomText(
                        text: job.description ?? "No description available",
                        fontSize: 12,
                        color: const Color.fromARGB(255, 99, 99, 99),
                        fontWeight: FontWeight.w400,
                        textAlign: TextAlign.justify,
                        lineHeight: 1.5,
                      ),

                      const SizedBox(height: 40),

                      /// QUICK MAIL
                      TexxtButton(
                        text: "Quick Mail",
                        height: 50,
                        textSize: 14,
                        textColor: ElevateColor.gray,
                        textWeight: FontWeight.w400,
                        borderRadius: 50,
                        backgroundColor: Colors.transparent,
                        borderColor: ElevateColor.gray,
                        borderWidth: 1,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => UserColdEmail(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 15),

                      /// APPLY NOW
                      TextButtonGradient(
                        text: "Apply Now",
                        height: 50,
                        textSize: 14,
                        textWeight: FontWeight.w400,
                        borderRadius: 50,
                        onTap: () {
                          if (companyEmail != null &&
                              companyEmail!.isNotEmpty) {
                            _showApplyEmailDialog(context, companyEmail!);
                          } else {
                            openApply(context);
                          }
                        },
                      ),

                      const SizedBox(height: 30),
                      TexxtButton(
                        text: "Back",
                        height: 50,
                        textSize: 14,
                        textColor: ElevateColor.gray,
                        textWeight: FontWeight.w400,
                        borderRadius: 50,
                        backgroundColor: Colors.transparent,
                        borderColor: ElevateColor.gray,
                        borderWidth: 1,
                        onTap: () {
                          Navigator.pop(context);
                        },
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

  void _showApplyEmailDialog(BuildContext context, String email) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 31, 31, 31),
                Color.fromARGB(255, 65, 65, 65),
              ],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('lib/Resources/Images/elevate_logo.png', height: 48),
              const SizedBox(height: 20),
              const CustomText(
                text: "Send your CV to this email:",
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.white,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: SelectableText(
                    email,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const CustomText(
                    text: "Okay",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
