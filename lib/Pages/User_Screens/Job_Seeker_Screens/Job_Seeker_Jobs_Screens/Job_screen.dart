import 'package:elevate_app/Custom_Widgets/Text/custom_text.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/featured_job_card.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/filter_card.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/job_compact_tile.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/job_header.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/job_skill_filter_chip.dart';
import 'package:elevate_app/Data_Model_Classes/Api_Models/api_job_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/job_post_model.dart';
import 'package:elevate_app/Database/Online_Database/auth_provider.dart';
import 'package:elevate_app/Pages/User_Screens/Job_Seeker_Screens/Job_Seeker_Jobs_Screens/job_selection.dart';
import 'package:elevate_app/Pages/User_Screens/Job_Seeker_Screens/Job_Seeker_Jobs_Screens/other_platform_jobs.dart';
import 'package:elevate_app/Resources/Colors/Solid_Colors/solid_colors.dart';
import 'package:elevate_app/data/mock/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class JobEntry {
  final String title;
  final String company;
  final String companyEmail;
  final String location;
  final String salary;
  final String jobType;
  final bool isRemote;
  final String description;
  final List<String> requiredSkills;

  const JobEntry({
    required this.title,
    required this.company,
    this.companyEmail = '',
    required this.location,
    required this.salary,
    required this.jobType,
    required this.isRemote,
    required this.description,
    this.requiredSkills = const [],
  });
}

String tierForScore(double score) {
  if (score >= 90) return 'Gold';
  if (score >= 75) return 'Silver';
  if (score >= 60) return 'Bronze';
  return 'Bronze';
}

String badgeImageForTier(String tier) {
  switch (tier) {
    case 'Gold':
      return 'lib/Resources/Images/Badges/gold.png';
    case 'Silver':
      return 'lib/Resources/Images/Badges/silver.png';
    default:
      return 'lib/Resources/Images/Badges/bronze.png';
  }
}

class JobScreen extends ConsumerStatefulWidget {
  final String niche;
  final String experience;

  const JobScreen({super.key, this.niche = '', this.experience = ''});

  @override
  ConsumerState<JobScreen> createState() => JobScreenState();
}

class JobScreenState extends ConsumerState<JobScreen> {
  List<SkillBadge> mySkills = [];
  List<JobEntry> recommendedJobs = [];
  List<JobEntry> allOtherJobs = [];
  List<JobEntry> filteredJobs = [];
  String? activeSkillID;

  @override
  void initState() {
    super.initState();
    loadFromDummyData();
  }

  void loadFromDummyData() {
    final jobSeekerID =
        ref.read(authProvider).jobSeeker?.jobSeekerID ?? 'js_001';

    final passedResults = DummyData.results
        .where((r) => r.jobSeekerID == jobSeekerID && r.isPassed)
        .toList();

    final bestScoreBySkillID = <String, double>{};
    for (final result in passedResults) {
      final test = DummyData.tests
          .where((t) => t.testID == result.testID)
          .firstOrNull;
      if (test == null || test.skillID.isEmpty) continue;
      final current = bestScoreBySkillID[test.skillID] ?? 0.0;
      if (result.score > current) {
        bestScoreBySkillID[test.skillID] = result.score;
      }
    }

    final skillBadges = <SkillBadge>[];
    for (final entry in bestScoreBySkillID.entries) {
      final skill = DummyData.skills
          .where((s) => s.skillID == entry.key)
          .firstOrNull;
      if (skill == null) continue;
      final tier = tierForScore(entry.value);
      skillBadges.add(
        SkillBadge(
          skillID: entry.key,
          skillName: skill.skillName,
          score: entry.value,
          tier: tier,
          badgeImage: badgeImageForTier(tier),
        ),
      );
    }

    final passedSkillNames = skillBadges
        .map((b) => b.skillName.toLowerCase())
        .toSet();

    final companyMap = {
      for (final c in DummyData.companies) c.companyID: c.companyName,
    };
    final emailMap = {
      for (final c in DummyData.companies) c.companyID: c.email,
    };

    JobEntry toEntry(JobPostModel j) => JobEntry(
      title: j.title,
      company: companyMap[j.companyID] ?? 'Company',
      companyEmail: emailMap[j.companyID] ?? '',
      location: j.location,
      salary: j.salary,
      jobType: j.jobType,
      isRemote: j.location.toLowerCase().contains('remote'),
      description: j.description,
      requiredSkills: j.requiredSkills,
    );

    final recommended = DummyData.jobs
        .where(
          (j) =>
              !j.isClosed &&
              j.requiredSkills.any(
                (s) => passedSkillNames.contains(s.toLowerCase()),
              ),
        )
        .map(toEntry)
        .toList();

    final recommendedTitles = recommended.map((j) => j.title).toSet();

    final other = DummyData.jobs
        .where((j) => !j.isClosed && !recommendedTitles.contains(j.title))
        .map(toEntry)
        .toList();

    setState(() {
      mySkills = skillBadges;
      recommendedJobs = recommended;
      allOtherJobs = other;
      filteredJobs = other;
      activeSkillID = null;
    });
  }

  void selectSkill(String? skillID) {
    if (skillID == null) {
      setState(() {
        activeSkillID = null;
        filteredJobs = allOtherJobs;
      });
      return;
    }

    final badge = mySkills.firstWhere((b) => b.skillID == skillID);
    final skillName = badge.skillName.toLowerCase();

    final companyMap = {
      for (final c in DummyData.companies) c.companyID: c.companyName,
    };
    final emailMap = {
      for (final c in DummyData.companies) c.companyID: c.email,
    };

    final filtered = DummyData.jobs
        .where(
          (j) =>
              !j.isClosed &&
              j.requiredSkills.any((s) => s.toLowerCase() == skillName),
        )
        .map(
          (j) => JobEntry(
            title: j.title,
            company: companyMap[j.companyID] ?? 'Company',
            companyEmail: emailMap[j.companyID] ?? '',
            location: j.location,
            salary: j.salary,
            jobType: j.jobType,
            isRemote: j.location.toLowerCase().contains('remote'),
            description: j.description,
            requiredSkills: j.requiredSkills,
          ),
        )
        .toList();

    setState(() {
      activeSkillID = skillID;
      filteredJobs = filtered;
    });
  }

  String getInitials(String text) {
    final words = text.trim().split(' ');
    return words
        .take(2)
        .map((w) => w.isNotEmpty ? w[0] : '')
        .join()
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async => loadFromDummyData(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Image.asset(
                  'lib/Animation/Welcome.gif',
                  width: 150,
                  height: 50,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 15),
                const JobScreenHeader(),
                const SizedBox(height: 30),

                const CustomText(
                  text: 'Recommended For You',
                  fontSize: 18,
                  color: ElevateColor.gray,
                  fontWeight: FontWeight.w700,
                ),
                const SizedBox(height: 12),

                recommendedJobs.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: CustomText(
                          text:
                              'Pass a skill test to unlock matched jobs here.',
                          fontSize: 13,
                          color: ElevateColor.gray,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    : SizedBox(
                        height: 210,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: recommendedJobs.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(width: 14),
                          itemBuilder: (context, i) {
                            final job = recommendedJobs[i];
                            return SizedBox(
                              width: 280,
                              child: FeaturedJobCard(
                                initials: getInitials(job.company),
                                title: job.title.toUpperCase(),
                                companyAndLocation:
                                    '${job.company}  •  ${job.location}',
                                description: job.description,
                                jobType: job.jobType,
                                salary: job.salary,
                                onApplyTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => JobSelection(
                                        job: ApiJobModel(
                                          id: job.title,
                                          title: job.title,
                                          company: job.company,
                                          location: job.location,
                                          salary: job.salary,
                                          jobType: job.jobType,
                                          isRemote: job.isRemote,
                                          description: job.description,
                                          applyUrl: '',
                                          platform: 'Elevate',
                                        ),
                                        companyEmail: job.companyEmail,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    const Expanded(
                      child: CustomText(
                        text: 'OTHER JOBS FOR YOU',
                        fontSize: 16,
                        color: ElevateColor.gray,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OtherPlatformJobs(
                            experience: widget.experience,
                            niche: widget.niche,
                          ),
                        ),
                      ),
                      child: Container(
                        height: 34,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF595959), Color(0xFF111111)],
                          ),
                        ),
                        child: const Center(
                          child: CustomText(
                            text: 'MORE JOBS',
                            fontSize: 10,
                            color: ElevateColor.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                if (mySkills.isNotEmpty) ...[
                  SizedBox(
                    height: 44,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: JobSkillFilterChip(
                            text: 'All',
                            isSelected: activeSkillID == null,
                            onTap: () => selectSkill(null),
                          ),
                        ),
                        ...mySkills.map(
                          (b) => Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: JobSkillFilterChip(
                              text: b.skillName,
                              isSelected: activeSkillID == b.skillID,
                              onTap: () => selectSkill(b.skillID),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                filteredJobs.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Center(
                          child: CustomText(
                            text: 'No jobs match this filter yet.',
                            fontSize: 13,
                            color: ElevateColor.gray,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    : Column(
                        children: filteredJobs
                            .map(
                              (job) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: JobCompactTile(
                                  title: job.title,
                                  company: job.company,
                                  location: job.location,
                                  salary: job.salary,
                                  isRemote: job.isRemote,
                                  jobType: job.jobType,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => JobSelection(
                                          job: ApiJobModel(
                                            id: job.title,
                                            title: job.title,
                                            company: job.company,
                                            location: job.location,
                                            salary: job.salary,
                                            jobType: job.jobType,
                                            isRemote: job.isRemote,
                                            description: job.description,
                                            applyUrl: '',
                                            platform: 'Elevate',
                                          ),
                                          companyEmail: job.companyEmail,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            )
                            .toList(),
                      ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
