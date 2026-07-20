// firebase_service.dart – Mock implementation (no Firebase / Firestore)
// Replaces every Firestore call with in-memory operations on DummyData.
// The public method signatures are 100% identical to the original, so no
// screen needs to change how it calls this service.

import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/admin_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/application_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/badge_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/career_guidance_task_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/comment_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/company_employee_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/company_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/follow_request_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/job_post_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/job_seeker_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/post_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/project_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/result_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/review_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/skill_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/test_model.dart';
import 'package:elevate_app/data/mock/dummy_data.dart';
import 'package:uuid/uuid.dart';

const _delay = Duration(milliseconds: 500);
const _shortDelay = Duration(milliseconds: 200);

class FirebaseService {
  static final _uuid = const Uuid();

  // ── Job Seeker ────────────────────────────────────────────────

  Future<void> saveJobSeeker(JobSeekerModel jobSeeker) async {
    await Future.delayed(_delay);
    DummyData.jobSeekers.removeWhere((s) => s.jobSeekerID == jobSeeker.jobSeekerID);
    DummyData.jobSeekers.add(jobSeeker);
  }

  Future<JobSeekerModel?> getJobSeeker(String jobSeekerID) async {
    await Future.delayed(_delay);
    return DummyData.findJobSeeker(jobSeekerID);
  }

  Future<JobSeekerModel?> getJobSeekerByEmail(String email) async {
    await Future.delayed(_delay);
    try {
      return DummyData.jobSeekers.firstWhere((s) => s.email == email);
    } catch (_) {
      return null;
    }
  }

  Future<void> updateJobSeeker(String jobSeekerID, Map<String, dynamic> newData) async {
    await Future.delayed(_delay);
    DummyData.updateJobSeeker(jobSeekerID, newData);
  }

  Future<void> updateJobSeekerPassword(String jobSeekerID, String newPassword) async {
    await Future.delayed(_shortDelay);
    DummyData.updateJobSeeker(jobSeekerID, {'password': newPassword});
  }

  Future<void> updateCompanyPassword(String companyID, String newPassword) async {
    await Future.delayed(_shortDelay);
    DummyData.updateCompany(companyID, {'password': newPassword});
  }

  Future<void> updateAdminPassword(String adminID, String newPassword) async {
    await Future.delayed(_shortDelay);
    // no-op for mock
  }

  Future<void> deleteJobSeeker(String jobSeekerID) async {
    await Future.delayed(_delay);
    DummyData.jobSeekers.removeWhere((s) => s.jobSeekerID == jobSeekerID);
  }

  Future<List<JobSeekerModel>> listAllJobSeekers() async {
    await Future.delayed(_delay);
    return List.from(DummyData.jobSeekers);
  }

  // ── Company ───────────────────────────────────────────────────

  Future<void> saveCompany(CompanyModel company) async {
    await Future.delayed(_delay);
    DummyData.companies.removeWhere((c) => c.companyID == company.companyID);
    DummyData.companies.add(company);
  }

  Future<CompanyModel?> getCompany(String companyID) async {
    await Future.delayed(_delay);
    return DummyData.findCompany(companyID);
  }

  Future<CompanyModel?> getCompanyByEmail(String email) async {
    await Future.delayed(_delay);
    try {
      return DummyData.companies.firstWhere((c) => c.email == email);
    } catch (_) {
      return null;
    }
  }

  Future<void> updateCompany(String companyID, Map<String, dynamic> newData) async {
    await Future.delayed(_delay);
    DummyData.updateCompany(companyID, newData);
  }

  Future<void> deleteCompany(String companyID) async {
    await Future.delayed(_delay);
    DummyData.companies.removeWhere((c) => c.companyID == companyID);
  }

  Future<List<CompanyModel>> listAllCompanies() async {
    await Future.delayed(_delay);
    return List.from(DummyData.companies);
  }

  // ── Admin ─────────────────────────────────────────────────────

  Future<void> saveAdmin(AdminModel admin) async {
    await Future.delayed(_delay);
    DummyData.admins.removeWhere((a) => a.adminID == admin.adminID);
    DummyData.admins.add(admin);
  }

  Future<AdminModel?> getAdmin(String adminID) async {
    await Future.delayed(_delay);
    return DummyData.findAdmin(adminID);
  }

  // ── Delete user completely (used by deleteAccount) ────────────

  Future<void> deleteUserCompletely(String uid, String type) async {
    await Future.delayed(_delay);
    if (type == 'JobSeeker') {
      DummyData.jobSeekers.removeWhere((s) => s.jobSeekerID == uid);
    } else if (type == 'Company') {
      DummyData.companies.removeWhere((c) => c.companyID == uid);
    } else if (type == 'Admin') {
      DummyData.admins.removeWhere((a) => a.adminID == uid);
    }
  }

  // ── Jobs ──────────────────────────────────────────────────────

  Future<void> postJob(JobPostModel job) async {
    await Future.delayed(_delay);
    DummyData.jobs.add(job);
  }

  Future<List<JobPostModel>> viewAllJobs() async {
    await Future.delayed(_delay);
    return List.from(DummyData.jobs);
  }

  Future<List<JobPostModel>> getJobsByCompany(String companyID) async {
    await Future.delayed(_delay);
    return DummyData.jobsByCompany(companyID);
  }

  Future<JobPostModel?> getJob(String jobID) async {
    await Future.delayed(_delay);
    try {
      return DummyData.jobs.firstWhere((j) => j.jobID == jobID);
    } catch (_) {
      return null;
    }
  }

  Future<void> deleteJob(String jobID) async {
    await Future.delayed(_delay);
    DummyData.jobs.removeWhere((j) => j.jobID == jobID);
  }

  Future<Map<String, double>> getBestPassedScoresBySkill(String jobSeekerID) async {
    await Future.delayed(_delay);
    final passedResults = DummyData.results
        .where((r) => r.jobSeekerID == jobSeekerID && r.isPassed)
        .toList();

    final bestScores = <String, double>{};
    for (final result in passedResults) {
      final test = DummyData.tests.firstWhere(
        (t) => t.testID == result.testID,
        orElse: () => TestModel(testID: '', skillID: '', testName: '', questions: []),
      );
      if (test.skillID.isNotEmpty) {
        final currentBest = bestScores[test.skillID] ?? 0.0;
        if (result.score > currentBest) {
          bestScores[test.skillID] = result.score;
        }
      }
    }
    return bestScores;
  }

  Future<List<JobPostModel>> getRecommendedJobs(String jobSeekerID, {int limit = 10}) async {
    await Future.delayed(_delay);
    final passedScores = await getBestPassedScoresBySkill(jobSeekerID);
    if (passedScores.isEmpty) {
      return [];
    }

    final skillNames = <String>{};
    for (final skillID in passedScores.keys) {
      final skill = DummyData.skills.firstWhere(
        (s) => s.skillID == skillID,
        orElse: () => SkillModel(skillID: '', skillName: ''),
      );
      if (skill.skillName.isNotEmpty) {
        skillNames.add(skill.skillName.toLowerCase());
      }
    }

    final recommended = DummyData.jobs.where((job) {
      if (job.isClosed) return false;
      return job.requiredSkills.any((reqSkill) => skillNames.contains(reqSkill.toLowerCase()));
    }).toList();

    if (limit < recommended.length) {
      return recommended.sublist(0, limit);
    }
    return recommended;
  }

  Future<List<JobPostModel>> getOtherPlatformJobs({List<String>? excludeJobIDs, int limit = 10}) async {
    await Future.delayed(_delay);
    final other = DummyData.jobs.where((job) {
      if (job.isClosed) return false;
      if (excludeJobIDs != null && excludeJobIDs.contains(job.jobID)) return false;
      return true;
    }).toList();
    if (limit < other.length) {
      return other.sublist(0, limit);
    }
    return other;
  }

  Future<List<JobPostModel>> getJobsForSkillTier(String skillID, String tier) async {
    await Future.delayed(_delay);
    final skill = DummyData.skills.firstWhere(
      (s) => s.skillID == skillID,
      orElse: () => SkillModel(skillID: '', skillName: ''),
    );
    if (skill.skillName.isEmpty) return [];

    final skillName = skill.skillName.toLowerCase();
    return DummyData.jobs.where((job) {
      if (job.isClosed) return false;
      return job.requiredSkills.any((reqSkill) => reqSkill.toLowerCase() == skillName);
    }).toList();
  }

  static String tierForScore(double score) {
    if (score >= 90) return 'Gold';
    if (score >= 75) return 'Silver';
    if (score >= 60) return 'Bronze';
    return 'Bronze';
  }

  Future<void> closeJob(String jobID) async {
    await Future.delayed(_shortDelay);
    final idx = DummyData.jobs.indexWhere((j) => j.jobID == jobID);
    if (idx != -1) {
      final old = DummyData.jobs[idx];
      DummyData.jobs[idx] = JobPostModel(
        jobID: old.jobID,
        companyID: old.companyID,
        title: old.title,
        description: old.description,
        requiredSkills: old.requiredSkills,
        salary: old.salary,
        jobType: old.jobType,
        location: old.location,
        experienceLevel: old.experienceLevel,
        applicants: old.applicants,
        isExternal: old.isExternal,
        isClosed: true,
      );
    }
  }

  // ── Applications ──────────────────────────────────────────────

  Future<void> applyToJob(ApplicationModel application) async {
    await Future.delayed(_delay);
    DummyData.applications.add(application);
  }

  Future<List<ApplicationModel>> getApplicationsByJob(String jobID) async {
    await Future.delayed(_delay);
    return DummyData.applicationsByJob(jobID);
  }

  Future<List<ApplicationModel>> getApplicationsBySeeker(String jobSeekerID) async {
    await Future.delayed(_delay);
    return DummyData.applicationsBySeeker(jobSeekerID);
  }

  Future<void> updateApplicationStatus(String applicationID, String status) async {
    await Future.delayed(_shortDelay);
    final idx = DummyData.applications.indexWhere((a) => a.applicationID == applicationID);
    if (idx != -1) {
      final old = DummyData.applications[idx];
      DummyData.applications[idx] = ApplicationModel(
        applicationID: old.applicationID,
        jobID: old.jobID,
        jobSeekerID: old.jobSeekerID,
        companyID: old.companyID,
        status: status,
        coldEmail: old.coldEmail,
      );
    }
  }

  // ── Skills ────────────────────────────────────────────────────

  Future<void> saveSkill(SkillModel skill) async {
    await Future.delayed(_delay);
    DummyData.skills.removeWhere((s) => s.skillID == skill.skillID);
    DummyData.skills.add(skill);
  }

  Future<void> createNewSkill(SkillModel skill) async {
    await saveSkill(skill);
  }

  Future<List<SkillModel>> listAllSkills() async {
    await Future.delayed(_delay);
    return List.from(DummyData.skills);
  }

  Future<SkillModel?> getSkill(String skillID) async {
    await Future.delayed(_shortDelay);
    try {
      return DummyData.skills.firstWhere((s) => s.skillID == skillID);
    } catch (_) {
      return null;
    }
  }

  Future<void> updateSkill(String skillID, Map<String, dynamic> newData) async {
    await Future.delayed(_delay);
    final idx = DummyData.skills.indexWhere((s) => s.skillID == skillID);
    if (idx == -1) return;
    final old = DummyData.skills[idx];
    DummyData.skills[idx] = SkillModel(
      skillID: old.skillID,
      skillName: newData['skillName'] ?? old.skillName,
      skillDescription: newData['skillDescription'] ?? old.skillDescription,
      skillImage: newData['skillImage'] ?? old.skillImage,
      category: newData['category'] ?? old.category,
    );
  }

  Future<void> deleteSkill(String skillID) async {
    await Future.delayed(_delay);
    DummyData.skills.removeWhere((s) => s.skillID == skillID);
  }

  // ── Badges ────────────────────────────────────────────────────

  Future<List<BadgeModel>> listAllBadges() async {
    await Future.delayed(_delay);
    return List.from(DummyData.badges);
  }

  Future<BadgeModel?> getBadge(String badgeID) async {
    await Future.delayed(_shortDelay);
    try {
      return DummyData.badges.firstWhere((b) => b.badgeID == badgeID);
    } catch (_) {
      return null;
    }
  }

  Future<void> updateBadge(String badgeID, Map<String, dynamic> newData) async {
    await Future.delayed(_delay);
    final idx = DummyData.badges.indexWhere((b) => b.badgeID == badgeID);
    if (idx == -1) return;
    final old = DummyData.badges[idx];
    DummyData.badges[idx] = BadgeModel(
      badgeID: old.badgeID,
      badgeName: newData['badgeName'] ?? old.badgeName,
      badgeLevel: newData['badgeLevel'] ?? old.badgeLevel,
      badgeImage: newData['badgeImage'] ?? old.badgeImage,
      minScore: (newData['minScore'] ?? old.minScore).toDouble(),
      maxScore: (newData['maxScore'] ?? old.maxScore).toDouble(),
    );
  }

  Future<void> createNewBadge(BadgeModel badge) async {
    await Future.delayed(_delay);
    DummyData.badges.removeWhere((b) => b.badgeID == badge.badgeID);
    DummyData.badges.add(badge);
  }

  // ── Posts ─────────────────────────────────────────────────────

  Future<void> createPost(PostModel post) async {
    await Future.delayed(_delay);
    DummyData.posts.add(post);
  }

  Future<void> deletePost(String postID) async {
    await Future.delayed(_delay);
    DummyData.posts.removeWhere((p) => p.postID == postID);
    DummyData.comments.removeWhere((c) => c.postID == postID);
  }

  Future<List<PostModel>> getPostsByAuthor(String authorID) async {
    await Future.delayed(_delay);
    return DummyData.postsByAuthor(authorID);
  }

  Future<List<PostModel>> getCommunityFeed(String myUserID) async {
    await Future.delayed(_delay);
    // Return all posts sorted by newest first
    final sorted = List<PostModel>.from(DummyData.posts)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  Future<void> likePost(String postID, String userID) async {
    await Future.delayed(_shortDelay);
    final post = DummyData.findPost(postID);
    if (post == null) return;
    if (post.likedByUserIDs.contains(userID)) {
      post.likedByUserIDs.remove(userID);
      post.likes = post.likes - 1;
    } else {
      post.likedByUserIDs.add(userID);
      post.likes = post.likes + 1;
    }
  }

  Future<List<PostModel>> getAllPosts() async {
    await Future.delayed(_delay);
    return List.from(DummyData.posts)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  // ── Comments ──────────────────────────────────────────────────

  Future<List<CommentModel>> getComments(String postID) async {
    await Future.delayed(_delay);
    return DummyData.commentsForPost(postID);
  }

  Future<void> addComment(CommentModel comment) async {
    await Future.delayed(_delay);
    DummyData.comments.add(comment);
    // Bump totalCommentCount on the parent post
    final post = DummyData.findPost(comment.postID);
    if (post != null) {
      final idx = DummyData.posts.indexOf(post);
      if (idx != -1) {
        DummyData.posts[idx] = PostModel(
          postID: post.postID,
          authorID: post.authorID,
          authorName: post.authorName,
          authorProfilePic: post.authorProfilePic,
          authorType: post.authorType,
          title: post.title,
          content: post.content,
          likes: post.likes,
          likedByUserIDs: post.likedByUserIDs,
          totalCommentCount: post.totalCommentCount + 1,
          createdAt: post.createdAt,
        );
      }
    }
  }

  Future<void> deleteComment(String commentID, String postID) async {
    await Future.delayed(_delay);
    DummyData.comments.removeWhere((c) => c.commentID == commentID);
    final post = DummyData.findPost(postID);
    if (post != null) {
      final idx = DummyData.posts.indexOf(post);
      if (idx != -1 && post.totalCommentCount > 0) {
        DummyData.posts[idx] = PostModel(
          postID: post.postID,
          authorID: post.authorID,
          authorName: post.authorName,
          authorProfilePic: post.authorProfilePic,
          authorType: post.authorType,
          title: post.title,
          content: post.content,
          likes: post.likes,
          likedByUserIDs: post.likedByUserIDs,
          totalCommentCount: post.totalCommentCount - 1,
          createdAt: post.createdAt,
        );
      }
    }
  }

  // ── Follow / Community ────────────────────────────────────────

  Future<void> followUser(String followerID, String targetID, {String? toCollection}) async {
    await Future.delayed(_shortDelay);
    final seeker = DummyData.findJobSeeker(followerID);
    if (seeker != null && !seeker.following.contains(targetID)) {
      seeker.following.add(targetID);
    }
    final targetSeeker = DummyData.findJobSeeker(targetID);
    if (targetSeeker != null && !targetSeeker.followers.contains(followerID)) {
      targetSeeker.followers.add(followerID);
    }
  }

  Future<void> unfollowUser(String followerID, String targetID, {String? toCollection}) async {
    await Future.delayed(_shortDelay);
    final seeker = DummyData.findJobSeeker(followerID);
    seeker?.following.remove(targetID);
    final targetSeeker = DummyData.findJobSeeker(targetID);
    targetSeeker?.followers.remove(followerID);
  }

  Future<String> getFollowStatus(String myID, String targetID, {String? toCollection}) async {
    await Future.delayed(_shortDelay);
    final me = DummyData.findJobSeeker(myID);
    if (me == null) return 'none';
    if (me.following.contains(targetID)) return 'following';
    // check if a pending request exists
    final hasRequest = DummyData.followRequests.any(
      (r) => r.fromID == myID && r.toID == targetID && r.status == 'Pending',
    );
    return hasRequest ? 'requested' : 'none';
  }

  Future<List<Map<String, String>>> getMyCommunity(String myID) async {
    await Future.delayed(_delay);
    return List.from(DummyData.communityMembers);
  }

  // ── Follow Requests ───────────────────────────────────────────

  Future<void> sendFollowRequest(String fromID, String toID) async {
    await Future.delayed(_shortDelay);
    final newReq = FollowRequestModel(
      requestID: _uuid.v4(),
      fromID: fromID,
      toID: toID,
    );
    DummyData.followRequests.add(newReq);
  }

  Future<List<Map<String, String>>> getFollowRequestsForJobSeeker(String jobSeekerID) async {
    await Future.delayed(_delay);
    final list = DummyData.followRequests
        .where((r) => r.toID == jobSeekerID && r.status == 'Pending')
        .toList();
    final List<Map<String, String>> results = [];
    for (final r in list) {
      final sender = DummyData.findJobSeeker(r.fromID);
      results.add({
        'requestID': r.requestID,
        'fromID': r.fromID,
        'toID': r.toID,
        'name': sender?.name ?? 'Unknown',
        'shortDescription': sender?.shortDescription ?? 'Job Seeker',
        'imageURL': sender?.profilePic ?? '',
      });
    }
    return results;
  }

  Future<void> acceptFollowRequestForJobSeeker(String requestID) async {
    await Future.delayed(_shortDelay);
    final idx = DummyData.followRequests.indexWhere((r) => r.requestID == requestID);
    if (idx != -1) {
      final req = DummyData.followRequests[idx];
      DummyData.followRequests[idx] = FollowRequestModel(
        requestID: req.requestID,
        fromID: req.fromID,
        toID: req.toID,
        status: 'Accepted',
      );
      // Also update following/followers lists
      await followUser(req.fromID, req.toID);
    }
  }

  Future<void> rejectFollowRequestForJobSeeker(String requestID) async {
    await Future.delayed(_shortDelay);
    final idx = DummyData.followRequests.indexWhere((r) => r.requestID == requestID);
    if (idx != -1) {
      final req = DummyData.followRequests[idx];
      DummyData.followRequests[idx] = FollowRequestModel(
        requestID: req.requestID,
        fromID: req.fromID,
        toID: req.toID,
        status: 'Rejected',
      );
    }
  }

  // ── Tests ─────────────────────────────────────────────────────

  Future<List<TestModel>> listAllTests() async {
    await Future.delayed(_delay);
    return List.from(DummyData.tests);
  }

  Future<TestModel?> getTest(String testID) async {
    await Future.delayed(_delay);
    try {
      return DummyData.tests.firstWhere((t) => t.testID == testID);
    } catch (_) {
      return null;
    }
  }

  Future<TestModel?> getTestBySkillID(String skillID) async {
    await Future.delayed(_delay);
    try {
      return DummyData.tests.firstWhere((t) => t.skillID == skillID);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveTest(TestModel test) async {
    await Future.delayed(_delay);
    DummyData.tests.removeWhere((t) => t.testID == test.testID);
    DummyData.tests.add(test);
  }

  // ── Results ───────────────────────────────────────────────────

  Future<void> saveResult(ResultModel result) async {
    await Future.delayed(_delay);
    DummyData.results.add(result);
  }

  Future<List<ResultModel>> getResultsByJobSeeker(String jobSeekerID) async {
    await Future.delayed(_delay);
    return DummyData.resultsFor(jobSeekerID);
  }

  Future<ResultModel?> getLatestResultForTest(String jobSeekerID, String testID) async {
    await Future.delayed(_shortDelay);
    final matching = DummyData.results
        .where((r) => r.jobSeekerID == jobSeekerID && r.testID == testID)
        .toList();
    if (matching.isEmpty) return null;
    matching.sort((a, b) => b.completedAt.compareTo(a.completedAt));
    return matching.first;
  }

  // ── Projects / Portfolio ──────────────────────────────────────

  Future<void> saveProject(ProjectModel project) async {
    await Future.delayed(_delay);
    DummyData.projects.removeWhere((p) => p.projectID == project.projectID);
    DummyData.projects.add(project);
  }

  Future<List<ProjectModel>> getProjectsByJobSeeker(String jobSeekerID) async {
    await Future.delayed(_delay);
    return DummyData.portfolioFor(jobSeekerID);
  }

  Future<void> deleteProject(String projectID) async {
    await Future.delayed(_delay);
    DummyData.projects.removeWhere((p) => p.projectID == projectID);
  }

  Future<void> updateProject(String projectID, Map<String, dynamic> newData) async {
    await Future.delayed(_delay);
    final idx = DummyData.projects.indexWhere((p) => p.projectID == projectID);
    if (idx == -1) return;
    final old = DummyData.projects[idx];
    DummyData.projects[idx] = old.copyWith(
      projectTitle: newData['projectTitle'],
      projectDescription: newData['projectDescription'],
      projectURL: newData['projectURL'],
      techStack: newData['techStack'] != null
          ? List<String>.from(newData['techStack'])
          : null,
    );
  }

  Future<List<ProjectModel>> getAllProjects() async {
    await Future.delayed(_delay);
    return List.from(DummyData.projects);
  }

  // ── Employees ─────────────────────────────────────────────────

  Future<List<CompanyEmployeeModel>> getEmployeesByCompany(String companyID) async {
    await Future.delayed(_delay);
    return DummyData.employeesByCompany(companyID);
  }

  Future<void> addEmployee(CompanyEmployeeModel employee) async {
    await Future.delayed(_delay);
    DummyData.employees.add(employee);
  }

  Future<void> updateEmployeeStatus(String employeeID, String status) async {
    await Future.delayed(_shortDelay);
    final idx = DummyData.employees.indexWhere((e) => e.employeeID == employeeID);
    if (idx != -1) {
      final old = DummyData.employees[idx];
      DummyData.employees[idx] = CompanyEmployeeModel(
        employeeID: old.employeeID,
        jobSeekerID: old.jobSeekerID,
        companyID: old.companyID,
        position: old.position,
        employeeStatus: status,
      );
    }
  }

  Future<void> removeEmployee(String employeeID) async {
    await Future.delayed(_delay);
    DummyData.employees.removeWhere((e) => e.employeeID == employeeID);
  }

  // ── Reviews ───────────────────────────────────────────────────

  Future<List<ReviewModel>> getReviewsByCompany(String companyID) async {
    await Future.delayed(_delay);
    return DummyData.reviewsByCompany(companyID);
  }

  Future<void> saveReview(ReviewModel review) async {
    await Future.delayed(_delay);
    DummyData.reviews.add(review);
  }

  Future<void> deleteReview(String reviewID) async {
    await Future.delayed(_delay);
    DummyData.reviews.removeWhere((r) => r.reviewID == reviewID);
  }

  // ── Career Guidance ───────────────────────────────────────────

  Future<List<CareerGuidanceTaskModel>> getCareerTasksByJobSeeker(String jobSeekerID) async {
    await Future.delayed(_delay);
    return DummyData.tasksFor(jobSeekerID);
  }

  Future<void> saveCareerTask(CareerGuidanceTaskModel task) async {
    await Future.delayed(_delay);
    DummyData.careerTasks.removeWhere((t) => t.taskID == task.taskID);
    DummyData.careerTasks.add(task);
  }

  Future<void> deleteCareerTask(String taskID) async {
    await Future.delayed(_delay);
    DummyData.careerTasks.removeWhere((t) => t.taskID == taskID);
  }

  // ── Search utilities ──────────────────────────────────────────

  Future<List<JobSeekerModel>> searchJobSeekers(String query) async {
    await Future.delayed(_delay);
    final q = query.toLowerCase();
    return DummyData.jobSeekers
        .where((s) =>
            s.name.toLowerCase().contains(q) ||
            s.email.toLowerCase().contains(q) ||
            s.shortDescription.toLowerCase().contains(q))
        .toList();
  }

  Future<List<CompanyModel>> searchCompanies(String query) async {
    await Future.delayed(_delay);
    final q = query.toLowerCase();
    return DummyData.companies
        .where((c) =>
            c.companyName.toLowerCase().contains(q) ||
            c.industry.toLowerCase().contains(q))
        .toList();
  }

  Future<List<JobPostModel>> searchJobs(String query) async {
    await Future.delayed(_delay);
    final q = query.toLowerCase();
    return DummyData.jobs
        .where((j) =>
            j.title.toLowerCase().contains(q) ||
            j.description.toLowerCase().contains(q))
        .toList();
  }

  // ── ID generation helper (replaces db.collection().doc().id) ─
  String generateID() => _uuid.v4();
}
