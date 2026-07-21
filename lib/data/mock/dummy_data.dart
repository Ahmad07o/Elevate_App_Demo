// dummy_data.dart
// Central in-memory store for the static prototype.
// All lists are mutable so screens can add / remove / update
// entries at runtime without any network calls.

import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/admin_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/application_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/badge_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/career_guidance_task_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/comment_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/company_employee_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/company_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/education_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/follow_request_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/job_experience_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/job_post_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/job_seeker_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/post_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/project_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/result_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/review_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/skill_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/test_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/question_model.dart';

// ──────────────────────────────────────────────────────────────
// Logged-in session
// ──────────────────────────────────────────────────────────────
class MockSession {
  static String currentUserID = 'js_001';
  static String currentUserType =
      'JobSeeker'; // 'JobSeeker' | 'Company' | 'Admin'
}

// ──────────────────────────────────────────────────────────────
// DUMMY DATA STORE
// ──────────────────────────────────────────────────────────────
class DummyData {
  // ── Job Seekers ──────────────────────────────────────────────
  static final List<JobSeekerModel> jobSeekers = [
    JobSeekerModel(
      jobSeekerID: 'js_001',
      name: 'Ahtisham Arshad',
      email: 'ahtisham@gmail.com',
      password: '123456',
      profilePic:
          'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
      location: 'Lahore, Pakistan',
      about:
          'Passionate Flutter developer with 2+ years of experience building cross-platform applications. '
          'I love clean architecture, beautiful UI, and solving real-world problems with code.',
      shortDescription: 'Flutter Developer',
      experienceLevel: 'Mid-Level',
      skillCount: 4,
      following: ['js_002', 'company_001'],
      followers: ['js_002'],
      followRequests: ['fr_001'],
      followedCompanies: ['company_001'],
      postList: ['post_001', 'post_002'],
      portfolio: ['proj_001', 'proj_002'],
      mySkillTestsResultList: ['result_001'],
      totalTestsTaken: 1,
      appliedJobRequests: ['app_001'],
      becomeEmployee: [],
      careerGuidanceTasks: ['task_001', 'task_002'],
      earnedBadges: ['badge_001'],
      totalBadgesEarned: 1,
      education: [
        EducationModel(
          year: '2022',
          title: 'BSc Computer Science',
          school: 'FAST NUCES Lahore',
        ),
        EducationModel(
          year: '2018',
          title: 'FSc Pre-Engineering',
          school: 'Punjab College',
        ),
      ],
      jobExperience: [
        JobExperienceModel(
          jobTitle: 'Junior Flutter Developer',
          company: 'TechNova Inc.',
          from: 'Jan 2023',
          to: 'Present',
        ),
      ],
    ),
    JobSeekerModel(
      jobSeekerID: 'js_002',
      name: 'Sara Khan',
      email: 'sara@gmail.com',
      password: '123456',
      profilePic: 'lib/Resources/Images/Profile_Images/Sara_Khan.jfif',
      location: 'Karachi, Pakistan',
      about: 'Full-stack developer with a love for AI and data science.',
      shortDescription: 'Full Stack Developer',
      experienceLevel: 'Senior',
      skillCount: 6,
      following: ['js_001'],
      followers: ['js_001'],
      followRequests: [],
      followedCompanies: ['company_002'],
      postList: ['post_003'],
      portfolio: [],
      mySkillTestsResultList: [],
      totalTestsTaken: 3,
      appliedJobRequests: [],
      becomeEmployee: [],
      careerGuidanceTasks: [],
      earnedBadges: ['badge_002'],
      totalBadgesEarned: 1,
      education: [
        EducationModel(
          year: '2021',
          title: 'BSc Software Engineering',
          school: 'NED University',
        ),
      ],
      jobExperience: [
        JobExperienceModel(
          jobTitle: 'Senior Developer',
          company: 'SoftGenics',
          from: 'Mar 2021',
          to: 'Present',
        ),
      ],
    ),
    JobSeekerModel(
      jobSeekerID: 'js_003',
      name: 'Bilal Raza',
      email: 'bilal@gmail.com',
      password: '123456',
      profilePic: 'lib/Resources/Images/Profile_Images/Bilal_Raza.jfif',
      location: 'Islamabad, Pakistan',
      about:
          'Backend engineer specializing in Node.js and cloud infrastructure.',
      shortDescription: 'Backend Engineer',
      experienceLevel: 'Junior',
      skillCount: 3,
      following: [],
      followers: [],
      followRequests: [],
      followedCompanies: [],
      postList: [],
      portfolio: ['proj_003'],
      mySkillTestsResultList: [],
      totalTestsTaken: 0,
      appliedJobRequests: [],
      becomeEmployee: [],
      careerGuidanceTasks: [],
      earnedBadges: [],
      totalBadgesEarned: 0,
      education: [
        EducationModel(
          year: '2023',
          title: 'BSc Computer Science',
          school: 'COMSATS',
        ),
      ],
      jobExperience: [],
    ),
  ];

  // ── Companies ────────────────────────────────────────────────
  static final List<CompanyModel> companies = [
    CompanyModel(
      companyID: 'company_001',
      email: 'technova@gmail.com',
      password: '123456',
      companyName: 'TechNova Inc.',
      industry: 'FinTech',
      website: 'www.technova.com',
      logo: 'lib/Resources/Images/Profile_Images/Company_Logo.jpg',
      description:
          'TechNova Inc. is dedicated to building secure and user-friendly financial platforms. '
          'We foster a culture of collaboration, innovation, and continuous learning.',
      location: 'Lahore, Pakistan',
      companySize: 120,
      activeJobs: 3,
      followersCount: 238,
      followers: ['js_001', 'js_002'],
      followRequests: [],
      employeeList: ['emp_001'],
      companyWeaknessList: ['High Workload', 'Tight Deadlines'],
      companyStrengthList: [
        'Innovation',
        'Collaboration',
        'Supportive Management',
      ],
      achievementList: ['Best FinTech Startup 2024', 'ISO 27001 Certified'],
      receivedApplications: ['app_001'],
      postedJobs: ['job_001', 'job_002', 'job_003'],
    ),
    CompanyModel(
      companyID: 'company_002',
      email: 'softgenics@gmail.com',
      password: '123456',
      companyName: 'SoftGenics',
      industry: 'Software Development',
      website: 'www.softgenics.com',
      logo: 'lib/Resources/Images/Profile_Images/Soft_Genic.jfif',
      description:
          'SoftGenics builds enterprise software solutions for global clients.',
      location: 'Karachi, Pakistan',
      companySize: 60,
      activeJobs: 2,
      followersCount: 115,
      followers: ['js_002'],
      followRequests: [],
      employeeList: ['emp_002'],
      companyWeaknessList: ['Limited Benefits'],
      companyStrengthList: ['Career Growth', 'Learning Opportunities'],
      achievementList: ['Top Employer 2023'],
      receivedApplications: [],
      postedJobs: ['job_004', 'job_005'],
    ),
    CompanyModel(
      companyID: 'company_003',
      email: 'cloudworks@gmail.com',
      password: '123456',
      companyName: 'CloudWorks',
      industry: 'Cloud Computing',
      website: 'www.cloudworks.io',
      logo: 'lib/Resources/Images/Profile_Images/Cloud_Works.png',
      description:
          'CloudWorks provides scalable cloud infrastructure and DevOps consulting.',
      location: 'Islamabad, Pakistan',
      companySize: 30,
      activeJobs: 1,
      followersCount: 54,
      followers: [],
      followRequests: [],
      employeeList: [],
      companyWeaknessList: ['Poor Documentation'],
      companyStrengthList: ['Flexibility', 'Remote Work'],
      achievementList: [],
      receivedApplications: [],
      postedJobs: ['job_006'],
    ),
  ];

  // ── Admin ────────────────────────────────────────────────────
  static final List<AdminModel> admins = [
    AdminModel(
      adminID: 'admin_001',
      name: 'Ahtisham Admin',
      email: 'admin@elevate.com',
      password: 'admin123',
    ),
  ];

  // ── Job Posts ────────────────────────────────────────────────
  static final List<JobPostModel> jobs = [
    JobPostModel(
      jobID: 'job_001',
      companyID: 'company_001',
      title: 'Flutter Developer',
      description:
          'Build and maintain cross-platform mobile applications using Flutter and Dart.',
      location: 'Lahore, Pakistan',
      jobType: 'Full Time',
      salary: '\$800 – \$1,200/month',
      requiredSkills: ['Flutter', 'Dart', 'Firebase'],
      experienceLevel: 'Mid-Level',
      applicants: ['app_001'],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_002',
      companyID: 'company_001',
      title: 'UI/UX Designer',
      description:
          'Design user interfaces and improve user experience for web and mobile platforms.',
      location: 'Remote',
      jobType: 'Part Time',
      salary: '\$600/month',
      requiredSkills: ['Figma', 'Adobe XD'],
      experienceLevel: 'Junior',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_003',
      companyID: 'company_001',
      title: 'Backend Engineer (Node.js)',
      description: 'Develop robust REST APIs and manage cloud infrastructure.',
      location: 'Lahore, Pakistan',
      jobType: 'Full Time',
      salary: '\$1,000 – \$1,500/month',
      requiredSkills: ['Node.js', 'MongoDB', 'AWS'],
      experienceLevel: 'Senior',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_004',
      companyID: 'company_002',
      title: 'React Developer',
      description:
          'Build fast, responsive web applications using React.js and TypeScript.',
      location: 'Karachi, Pakistan',
      jobType: 'Full Time',
      salary: '\$900/month',
      requiredSkills: ['React', 'TypeScript', 'CSS'],
      experienceLevel: 'Mid-Level',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_005',
      companyID: 'company_002',
      title: 'QA Engineer',
      description: 'Write automated test cases and ensure software quality.',
      location: 'Remote',
      jobType: 'Full Time',
      salary: '\$700/month',
      requiredSkills: ['Selenium', 'Jest', 'Postman'],
      experienceLevel: 'Junior',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_006',
      companyID: 'company_003',
      title: 'DevOps Engineer',
      description: 'Automate CI/CD pipelines and manage Kubernetes clusters.',
      location: 'Islamabad, Pakistan',
      jobType: 'Full Time',
      salary: '\$1,200/month',
      requiredSkills: ['Docker', 'Kubernetes', 'Terraform'],
      experienceLevel: 'Senior',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_007',
      companyID: 'company_001',
      title: 'Data Analyst',
      description:
          'Analyze financial data and provide actionable business insights.',
      location: 'Lahore, Pakistan',
      jobType: 'Full Time',
      salary: '\$850/month',
      requiredSkills: ['Python', 'SQL', 'Power BI'],
      experienceLevel: 'Mid-Level',
      applicants: [],
      isClosed: true,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_008',
      companyID: 'company_002',
      title: 'Machine Learning Engineer',
      description:
          'Build and deploy ML models at scale for enterprise clients.',
      location: 'Remote',
      jobType: 'Full Time',
      salary: '\$1,500/month',
      requiredSkills: ['Python', 'TensorFlow', 'PyTorch'],
      experienceLevel: 'Senior',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    // ── Extra jobs to make filtering rich ──────────────────────
    JobPostModel(
      jobID: 'job_009',
      companyID: 'company_001',
      title: 'Senior Flutter Developer',
      description:
          'Lead cross-platform mobile development using Flutter. Drive architecture decisions and mentor junior devs.',
      location: 'Lahore, Pakistan',
      jobType: 'Full Time',
      salary: '\$1,500/month',
      requiredSkills: ['Flutter', 'Dart'],
      experienceLevel: 'Senior',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_010',
      companyID: 'company_003',
      title: 'Python Backend Developer',
      description:
          'Design scalable REST APIs using Django / FastAPI. Deep knowledge of Python required.',
      location: 'Remote',
      jobType: 'Full Time',
      salary: '\$1,100/month',
      requiredSkills: ['Python', 'Django', 'PostgreSQL'],
      experienceLevel: 'Mid-Level',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_011',
      companyID: 'company_002',
      title: 'JavaScript Frontend Engineer',
      description:
          'Build dynamic, responsive web interfaces using React and modern JavaScript (ES2024+).',
      location: 'Karachi, Pakistan',
      jobType: 'Full Time',
      salary: '\$950/month',
      requiredSkills: ['JavaScript', 'React', 'HTML', 'CSS'],
      experienceLevel: 'Mid-Level',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_012',
      companyID: 'company_003',
      title: 'Data Scientist – Python',
      description:
          'Apply machine learning techniques to large datasets. Proficiency in Python and pandas essential.',
      location: 'Islamabad, Pakistan',
      jobType: 'Full Time',
      salary: '\$1,300/month',
      requiredSkills: ['Python', 'Machine Learning', 'Pandas'],
      experienceLevel: 'Senior',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_013',
      companyID: 'company_001',
      title: 'Mobile App Developer (Flutter)',
      description:
          'Build and ship high-quality Flutter apps for both Android and iOS.',
      location: 'Remote',
      jobType: 'Part Time',
      salary: '\$700/month',
      requiredSkills: ['Flutter', 'Firebase'],
      experienceLevel: 'Junior',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
    JobPostModel(
      jobID: 'job_014',
      companyID: 'company_002',
      title: 'Full-Stack JavaScript Developer',
      description:
          'Work across Node.js backend and React frontend. Strong JavaScript skills mandatory.',
      location: 'Remote',
      jobType: 'Full Time',
      salary: '\$1,200/month',
      requiredSkills: ['JavaScript', 'Node.js', 'React'],
      experienceLevel: 'Mid-Level',
      applicants: [],
      isClosed: false,
      isExternal: false,
    ),
  ];

  // ── Community Posts ──────────────────────────────────────────
  static final List<PostModel> posts = [
    PostModel(
      postID: 'post_001',
      authorID: 'js_001',
      authorName: 'Muhammad Ahtisham',
      authorType: 'JobSeeker',
      authorProfilePic:
          'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
      title: 'My Flutter Journey',
      content:
          'Started learning Flutter 2 years ago and I\'m amazed at how far I\'ve come. '
          'The community here is incredibly supportive. Happy to share resources with anyone starting out!',
      likes: 24,
      likedByUserIDs: ['js_002', 'js_003'],
      totalCommentCount: 2,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    PostModel(
      postID: 'post_002',
      authorID: 'js_001',
      authorName: 'Ahtisham Ahmed',
      authorType: 'JobSeeker',
      authorProfilePic:
          'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
      title: 'New Portfolio Project Live!',
      content:
          'Just finished my latest portfolio piece — a full e-commerce app built with Flutter & Firebase. '
          'Check it out on GitHub. Open to feedback!',
      likes: 15,
      likedByUserIDs: ['js_002'],
      totalCommentCount: 1,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    PostModel(
      postID: 'post_003',
      authorID: 'js_002',
      authorName: 'Sara Khan',
      authorType: 'JobSeeker',
      authorProfilePic: 'lib/Resources/Images/Profile_Images/Sara_Khan.jfif',
      title: 'AI is changing how we code',
      content:
          'Been experimenting with LLM-assisted development workflows. Productivity is up 40%. '
          'Highly recommend integrating AI tools into your daily dev routine.',
      likes: 42,
      likedByUserIDs: ['js_001', 'js_003'],
      totalCommentCount: 3,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    PostModel(
      postID: 'post_004',
      authorID: 'company_001',
      authorName: 'TechNova Inc.',
      authorType: 'Company',
      authorProfilePic: 'lib/Resources/Images/Profile_Images/Company_Logo.jpg',
      title: 'We are Hiring! ',
      content:
          'TechNova is looking for talented Flutter developers and UI/UX designers. '
          'Join our team and work on cutting-edge FinTech products. Apply now!',
      likes: 61,
      likedByUserIDs: ['js_001', 'js_002', 'js_003'],
      totalCommentCount: 4,
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    PostModel(
      postID: 'post_005',
      authorID: 'company_002',
      authorName: 'SoftGenics',
      authorType: 'Company',
      authorProfilePic: 'lib/Resources/Images/Profile_Images/Soft_Genic.jfif',
      title: 'Tech Talk: Clean Architecture',
      content:
          'We hosted an internal tech talk on clean architecture in Flutter. '
          'Key takeaway: separation of concerns is not optional, it\'s essential!',
      likes: 33,
      likedByUserIDs: ['js_001'],
      totalCommentCount: 2,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  // ── Comments ─────────────────────────────────────────────────
  static final List<CommentModel> comments = [
    CommentModel(
      commentID: 'comment_001',
      postID: 'post_001',
      authorID: 'js_002',
      authorName: 'Sara Khan',
      commentText: 'This is so inspiring! Keep it up 🙌',
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
    ),
    CommentModel(
      commentID: 'comment_002',
      postID: 'post_001',
      authorID: 'js_003',
      authorName: 'Bilal Raza',
      commentText: 'Would love those Flutter resources you mentioned!',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    CommentModel(
      commentID: 'comment_003',
      postID: 'post_003',
      authorID: 'js_001',
      authorName: 'Ahtisham Ahmed',
      commentText: 'Which tools are you using exactly? GitHub Copilot?',
      createdAt: DateTime.now().subtract(const Duration(hours: 20)),
    ),
    CommentModel(
      commentID: 'comment_004',
      postID: 'post_003',
      authorID: 'js_003',
      authorName: 'Bilal Raza',
      commentText: 'Totally agree. AI is the future of software dev.',
      createdAt: DateTime.now().subtract(const Duration(hours: 18)),
    ),
    CommentModel(
      commentID: 'comment_005',
      postID: 'post_003',
      authorID: 'js_002',
      authorName: 'Sara Khan',
      commentText: 'I use a mix of Copilot + ChatGPT. Game changer!',
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    CommentModel(
      commentID: 'comment_006',
      postID: 'post_004',
      authorID: 'js_001',
      authorName: 'Ahtisham Ahmed',
      commentText: 'Applied! Looking forward to the interview.',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    CommentModel(
      commentID: 'comment_007',
      postID: 'post_004',
      authorID: 'js_002',
      authorName: 'Sara Khan',
      commentText: 'TechNova has great culture. Best of luck everyone!',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    CommentModel(
      commentID: 'comment_008',
      postID: 'post_002',
      authorID: 'js_002',
      authorName: 'Sara Khan',
      commentText: 'Looks awesome! Can you share the GitHub link?',
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
  ];

  // ── Skills ───────────────────────────────────────────────────
  static final List<SkillModel> skills = [
    SkillModel(
      skillID: 'skill_001',
      skillName: 'Flutter',
      skillDescription:
          'Cross-platform mobile development using the Flutter framework and Dart.',
      skillImage: 'lib/Resources/Images/App_Logo_Icon.png',
    ),
    SkillModel(
      skillID: 'skill_002',
      skillName: 'Python',
      skillDescription:
          'General-purpose programming language widely used in AI and data science.',
      skillImage: 'lib/Resources/Images/Skills/python.png',
    ),
    SkillModel(
      skillID: 'skill_003',
      skillName: 'Java',
      skillDescription:
          'Object-oriented language used for Android development and enterprise apps.',
      skillImage: 'lib/Resources/Images/Skills/java.png',
    ),
    SkillModel(
      skillID: 'skill_004',
      skillName: 'C#',
      skillDescription:
          'Microsoft language used for .NET applications, games (Unity), and enterprise software.',
      skillImage: 'lib/Resources/Images/Skills/sharp.png',
    ),
    SkillModel(
      skillID: 'skill_005',
      skillName: 'JavaScript',
      skillDescription:
          'The language of the web. Used for front-end, back-end (Node.js), and mobile (React Native).',
      skillImage: 'lib/Resources/Images/App_Logo_Icon.png',
    ),
  ];

  // ── Badges ───────────────────────────────────────────────────
  static final List<BadgeModel> badges = [
    BadgeModel(
      badgeID: 'badge_001',
      badgeName: 'Gold',
      badgeLevel: 'Gold',
      badgeImage: 'lib/Resources/Images/Badges/gold.png',
      minScore: 90.0,
      maxScore: 100.0,
    ),
    BadgeModel(
      badgeID: 'badge_002',
      badgeName: 'Silver',
      badgeLevel: 'Silver',
      badgeImage: 'lib/Resources/Images/Badges/silver.png',
      minScore: 75.0,
      maxScore: 90.0,
    ),
    BadgeModel(
      badgeID: 'badge_003',
      badgeName: 'Bronze',
      badgeLevel: 'Bronze',
      badgeImage: 'lib/Resources/Images/Badges/bronze.png',
      minScore: 60.0,
      maxScore: 75.0,
    ),
  ];

  // ── Tests ────────────────────────────────────────────────────
  static final List<TestModel> tests = [
    TestModel(
      testID: 'test_001',
      skillID: 'skill_001',
      testName: 'Flutter Developer Assessment',
      passingScore: 60.0,
      durationMinutes: 20,
      questions: [
        QuestionModel(
          questionID: 'q_001',
          questionText: 'What is the primary language used in Flutter?',
          options: ['Java', 'Kotlin', 'Dart', 'Swift'],
          correctAnswer: 'Dart',
          marks: 10,
        ),
        QuestionModel(
          questionID: 'q_002',
          questionText:
              'Which widget is used to display a list of items in Flutter?',
          options: ['Column', 'ListView', 'Stack', 'Row'],
          correctAnswer: 'ListView',
          marks: 10,
        ),
        QuestionModel(
          questionID: 'q_003',
          questionText: 'What does the "const" keyword ensure in Flutter?',
          options: [
            'Runtime evaluation',
            'Compile-time constant',
            'Mutable state',
            'Async behavior',
          ],
          correctAnswer: 'Compile-time constant',
          marks: 10,
        ),
        QuestionModel(
          questionID: 'q_004',
          questionText:
              'Which state management solution is official from the Flutter team?',
          options: ['Riverpod', 'Bloc', 'Provider', 'GetX'],
          correctAnswer: 'Provider',
          marks: 10,
        ),
        QuestionModel(
          questionID: 'q_005',
          questionText: 'What is a "Stateless Widget" in Flutter?',
          options: [
            'A widget that can change its state',
            'A widget with no UI',
            'A widget that does not change its state',
            'A widget only for animations',
          ],
          correctAnswer: 'A widget that does not change its state',
          marks: 10,
        ),
      ],
    ),
    TestModel(
      testID: 'test_002',
      skillID: 'skill_002',
      testName: 'Python Programming Assessment',
      passingScore: 60.0,
      durationMinutes: 15,
      questions: [
        QuestionModel(
          questionID: 'q_006',
          questionText: 'What is the output of: print(type([]))?',
          options: ['<class list>', "<class 'list'>", 'list', 'Array'],
          correctAnswer: "<class 'list'>",
          marks: 10,
        ),
        QuestionModel(
          questionID: 'q_007',
          questionText: 'Which keyword is used to define a function in Python?',
          options: ['function', 'def', 'fun', 'define'],
          correctAnswer: 'def',
          marks: 10,
        ),
        QuestionModel(
          questionID: 'q_008',
          questionText: 'What does "self" refer to in a Python class?',
          options: [
            'The class itself',
            'The current instance',
            'The parent class',
            'A static method',
          ],
          correctAnswer: 'The current instance',
          marks: 10,
        ),
        QuestionModel(
          questionID: 'q_009',
          questionText: 'Which of these is immutable in Python?',
          options: ['List', 'Dictionary', 'Set', 'Tuple'],
          correctAnswer: 'Tuple',
          marks: 10,
        ),
        QuestionModel(
          questionID: 'q_010',
          questionText: 'What is a lambda in Python?',
          options: [
            'A class method',
            'An anonymous function',
            'A loop keyword',
            'A data type',
          ],
          correctAnswer: 'An anonymous function',
          marks: 10,
        ),
      ],
    ),
    TestModel(
      testID: 'test_003',
      skillID: 'skill_003',
      testName: 'Java Programming Assessment',
      passingScore: 60.0,
      durationMinutes: 15,
      questions: [
        QuestionModel(
          questionID: 'q_011',
          questionText: 'Which keyword is used to create a subclass in Java?',
          options: ['implements', 'extends', 'inherits', 'super'],
          correctAnswer: 'extends',
          marks: 10,
        ),
      ],
    ),
    TestModel(
      testID: 'test_005',
      skillID: 'skill_005',
      testName: 'JavaScript Web Development Assessment',
      passingScore: 60.0,
      durationMinutes: 15,
      questions: [
        QuestionModel(
          questionID: 'q_012',
          questionText:
              'Which keyword defines a block-scoped local variable in JavaScript?',
          options: ['var', 'let', 'const', 'both let and const'],
          correctAnswer: 'both let and const',
          marks: 10,
        ),
      ],
    ),
  ];

  // ── Test Results ─────────────────────────────────────────────
  static final List<ResultModel> results = [
    // js_001 – Flutter (Gold: 90%)
    ResultModel(
      resultID: 'result_001',
      jobSeekerID: 'js_001',
      testID: 'test_001',
      score: 90.0,
      isPassed: true,
      startedAt: DateTime.now().subtract(const Duration(days: 10, hours: 2)),
      completedAt: DateTime.now().subtract(
        const Duration(days: 10, hours: 1, minutes: 45),
      ),
      timeTakenSeconds: 900,
      attemptNumber: 1,
      cooldownUntil: null,
      badgeEarned: 'badge_001',
    ),
    // js_001 – Python (Silver: 80%)
    ResultModel(
      resultID: 'result_002',
      jobSeekerID: 'js_001',
      testID: 'test_002',
      score: 80.0,
      isPassed: true,
      startedAt: DateTime.now().subtract(const Duration(days: 7, hours: 3)),
      completedAt: DateTime.now().subtract(
        const Duration(days: 7, hours: 2, minutes: 50),
      ),
      timeTakenSeconds: 600,
      attemptNumber: 1,
      cooldownUntil: null,
      badgeEarned: 'badge_002',
    ),
    // js_001 – JavaScript (Silver: 75%)
    ResultModel(
      resultID: 'result_003',
      jobSeekerID: 'js_001',
      testID: 'test_005',
      score: 75.0,
      isPassed: true,
      startedAt: DateTime.now().subtract(const Duration(days: 4, hours: 1)),
      completedAt: DateTime.now().subtract(
        const Duration(days: 4, hours: 0, minutes: 50),
      ),
      timeTakenSeconds: 600,
      attemptNumber: 1,
      cooldownUntil: null,
      badgeEarned: 'badge_002',
    ),
    // js_002 – Python (Bronze: 65%)
    ResultModel(
      resultID: 'result_004',
      jobSeekerID: 'js_002',
      testID: 'test_002',
      score: 65.0,
      isPassed: true,
      startedAt: DateTime.now().subtract(const Duration(days: 5, hours: 4)),
      completedAt: DateTime.now().subtract(
        const Duration(days: 5, hours: 3, minutes: 50),
      ),
      timeTakenSeconds: 700,
      attemptNumber: 1,
      cooldownUntil: null,
      badgeEarned: 'badge_003',
    ),
  ];

  // ── Portfolio Projects ────────────────────────────────────────
  static final List<ProjectModel> projects = [
    ProjectModel(
      projectID: 'proj_001',
      jobSeekerID: 'js_001',
      projectTitle: 'E-Commerce Mobile App',
      projectDescription:
          'A full-featured e-commerce application built with Flutter. '
          'Includes product browsing, cart management, payment integration, and order tracking.',
      techStack: ['Flutter', 'Dart', 'Firebase', 'Stripe'],
      projectURL: 'https://github.com/ahtisham/ecommerce_app',
      mediaFiles: ['lib/Resources/Images/mock.png'],
    ),
    ProjectModel(
      projectID: 'proj_002',
      jobSeekerID: 'js_001',
      projectTitle: 'AI Career Guidance Chat Bot',
      projectDescription:
          'A conversational AI assistant that provides personalized career guidance to job seekers '
          'based on their skills, interests, and market trends.',
      techStack: ['Python', 'FastAPI', 'OpenAI GPT', 'Flutter'],
      projectURL: 'https://github.com/ahtisham/career_bot',
      mediaFiles: ['lib/Resources/Images/mock2.png'],
    ),
    ProjectModel(
      projectID: 'proj_003',
      jobSeekerID: 'js_003',
      projectTitle: 'REST API with Node.js',
      projectDescription:
          'A scalable REST API built with Express.js, MongoDB, and JWT authentication.',
      techStack: ['Node.js', 'Express', 'MongoDB'],
      projectURL: 'https://github.com/bilal/node_api',
      mediaFiles: [],
    ),
  ];

  // ── Follow Requests ───────────────────────────────────────────
  static final List<FollowRequestModel> followRequests = [
    FollowRequestModel(
      requestID: 'fr_001',
      fromID: 'js_003',
      toID: 'js_001',
      status: 'Pending',
    ),
    FollowRequestModel(
      requestID: 'fr_002',
      fromID: 'js_002',
      toID: 'js_003',
      status: 'Accepted',
    ),
  ];

  // ── Employees ─────────────────────────────────────────────────
  static final List<CompanyEmployeeModel> employees = [
    CompanyEmployeeModel(
      employeeID: 'emp_001',
      jobSeekerID: 'js_001',
      companyID: 'company_001',
      position: 'Junior Flutter Developer',
      employeeStatus: 'Active',
    ),
    CompanyEmployeeModel(
      employeeID: 'emp_002',
      jobSeekerID: 'js_002',
      companyID: 'company_002',
      position: 'Senior Developer',
      employeeStatus: 'Active',
    ),
    // Extra entry so js_001 can demo the review submission flow
    CompanyEmployeeModel(
      employeeID: 'emp_003',
      jobSeekerID: 'js_001',
      companyID: 'company_002',
      position: 'React Developer (Contract)',
      employeeStatus: 'Terminated',
    ),
  ];

  // ── Applications ──────────────────────────────────────────────
  static final List<ApplicationModel> applications = [
    ApplicationModel(
      applicationID: 'app_001',
      jobID: 'job_001',
      jobSeekerID: 'js_001',
      companyID: 'company_001',
      coldEmail:
          'I am a passionate Flutter developer with 2 years of experience...',
      status: 'Pending',
    ),
  ];

  // ── Reviews ───────────────────────────────────────────────────
  static final List<ReviewModel> reviews = [
    ReviewModel(
      reviewID: 'review_001',
      companyID: 'company_001',
      jobSeekerID: 'js_001',
      rating: 4.5,
      text:
          'Great company culture and supportive management. Highly recommend!',
      sentiment: 'Positive',
    ),
    ReviewModel(
      reviewID: 'review_002',
      companyID: 'company_001',
      jobSeekerID: 'js_002',
      rating: 3.0,
      text: 'Good learning opportunities but workload can be intense.',
      sentiment: 'Neutral',
    ),
  ];

  // ── Career Guidance Tasks ─────────────────────────────────────
  static final List<CareerGuidanceTaskModel> careerTasks = [
    CareerGuidanceTaskModel(
      taskID: 'task_001',
      jobSeekerID: 'js_001',
      title: 'Complete Flutter Certification',
      description:
          'Take the official Flutter certification exam to validate your expertise and boost your profile.',
      priority: 'High',
      isCompleted: false,
      aiGenerated: true,
    ),
    CareerGuidanceTaskModel(
      taskID: 'task_002',
      jobSeekerID: 'js_001',
      title: 'Build a Portfolio Project',
      description:
          'Create a real-world project showcasing your Flutter skills. Focus on clean code and UI design.',
      priority: 'Medium',
      isCompleted: true,
      completedAt: DateTime.now().subtract(const Duration(days: 5)),
      aiGenerated: true,
    ),
    CareerGuidanceTaskModel(
      taskID: 'task_003',
      jobSeekerID: 'js_001',
      title: 'Apply to 5 Jobs This Week',
      description:
          'Consistently applying to relevant positions increases your chance of landing interviews.',
      priority: 'High',
      isCompleted: false,
      aiGenerated: false,
    ),
  ];

  // ── Community Members (for My Community screen) ───────────────
  static List<Map<String, String>> get communityMembers => [
    {
      'id': 'js_002',
      'name': 'Sara Khan',
      'subtitle': 'Senior Developer',
      'imageUrl': 'lib/Resources/Images/Profile_Images/Sara_Khan.jfif',
      'type': 'JobSeeker',
    },
    {
      'id': 'company_001',
      'name': 'TechNova Inc.',
      'subtitle': 'FinTech',
      'imageUrl': 'lib/Resources/Images/Profile_Images/Company_Logo.jpg',
      'type': 'Company',
    },
    {
      'id': 'js_001',
      'name': 'Ahtisham Ahmed',
      'subtitle': 'Flutter Developer',
      'imageUrl':
          'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
      'type': 'JobSeeker',
    },
  ];

  // ── Helper: find by ID ────────────────────────────────────────
  static JobSeekerModel? findJobSeeker(String id) {
    try {
      return jobSeekers.firstWhere((s) => s.jobSeekerID == id);
    } catch (_) {
      return null;
    }
  }

  static CompanyModel? findCompany(String id) {
    try {
      return companies.firstWhere((c) => c.companyID == id);
    } catch (_) {
      return null;
    }
  }

  static AdminModel? findAdmin(String id) {
    try {
      return admins.firstWhere((a) => a.adminID == id);
    } catch (_) {
      return null;
    }
  }

  static PostModel? findPost(String id) {
    try {
      return posts.firstWhere((p) => p.postID == id);
    } catch (_) {
      return null;
    }
  }

  static List<CommentModel> commentsForPost(String postID) =>
      comments.where((c) => c.postID == postID).toList()
        ..sort((a, b) => a.createdAt.compareTo(b.createdAt));

  static List<PostModel> postsByAuthor(String authorID) =>
      posts.where((p) => p.authorID == authorID).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  static List<ProjectModel> portfolioFor(String jobSeekerID) =>
      projects.where((p) => p.jobSeekerID == jobSeekerID).toList();

  static List<CareerGuidanceTaskModel> tasksFor(String jobSeekerID) =>
      careerTasks.where((t) => t.jobSeekerID == jobSeekerID).toList();

  static List<ResultModel> resultsFor(String jobSeekerID) =>
      results.where((r) => r.jobSeekerID == jobSeekerID).toList();

  static List<JobPostModel> jobsByCompany(String companyID) =>
      jobs.where((j) => j.companyID == companyID).toList();

  static List<CompanyEmployeeModel> employeesByCompany(String companyID) =>
      employees.where((e) => e.companyID == companyID).toList();

  static List<ReviewModel> reviewsByCompany(String companyID) =>
      reviews.where((r) => r.companyID == companyID).toList();

  static List<ApplicationModel> applicationsByJob(String jobID) =>
      applications.where((a) => a.jobID == jobID).toList();

  static List<ApplicationModel> applicationsBySeeker(String seekerID) =>
      applications.where((a) => a.jobSeekerID == seekerID).toList();

  static BadgeModel? eligibleBadge(double score) {
    // Gold ≥ 90, Silver ≥ 75, Bronze ≥ 60
    for (final b in badges) {
      if (b.checkEligibility(score)) return b;
    }
    return null;
  }

  // ── In-memory update helpers ──────────────────────────────────
  static void updateJobSeeker(String id, Map<String, dynamic> fields) {
    final idx = jobSeekers.indexWhere((s) => s.jobSeekerID == id);
    if (idx == -1) return;
    final old = jobSeekers[idx];
    jobSeekers[idx] = JobSeekerModel(
      jobSeekerID: old.jobSeekerID,
      name: fields['name'] ?? old.name,
      email: fields['email'] ?? old.email,
      password: fields['password'] ?? old.password,
      profilePic: fields['profilePic'] ?? old.profilePic,
      location: fields['location'] ?? old.location,
      about: fields['about'] ?? old.about,
      shortDescription: fields['shortDescription'] ?? old.shortDescription,
      experienceLevel: fields['experienceLevel'] ?? old.experienceLevel,
      skillCount: fields['skillCount'] ?? old.skillCount,
      following: fields['following'] != null
          ? List<String>.from(fields['following'])
          : old.following,
      followers: fields['followers'] != null
          ? List<String>.from(fields['followers'])
          : old.followers,
      followRequests: fields['followRequests'] != null
          ? List<String>.from(fields['followRequests'])
          : old.followRequests,
      followedCompanies: fields['followedCompanies'] != null
          ? List<String>.from(fields['followedCompanies'])
          : old.followedCompanies,
      postList: old.postList,
      portfolio: old.portfolio,
      mySkillTestsResultList: old.mySkillTestsResultList,
      totalTestsTaken: fields['totalTestsTaken'] ?? old.totalTestsTaken,
      appliedJobRequests: old.appliedJobRequests,
      becomeEmployee: old.becomeEmployee,
      careerGuidanceTasks: old.careerGuidanceTasks,
      earnedBadges: fields['earnedBadges'] != null
          ? List<String>.from(fields['earnedBadges'])
          : old.earnedBadges,
      totalBadgesEarned: fields['totalBadgesEarned'] ?? old.totalBadgesEarned,
      education: fields['education'] ?? old.education,
      jobExperience: fields['jobExperience'] ?? old.jobExperience,
    );
  }

  static void updateCompany(String id, Map<String, dynamic> fields) {
    final idx = companies.indexWhere((c) => c.companyID == id);
    if (idx == -1) return;
    final old = companies[idx];
    companies[idx] = old.copyWith(
      companyName: fields['companyName'],
      industry: fields['industry'],
      website: fields['website'],
      logo: fields['logo'],
      description: fields['description'],
      location: fields['location'],
      companySize: fields['companySize'],
    );
  }
}
