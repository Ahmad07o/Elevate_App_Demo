// auth_provider.dart – Mock implementation (no Firebase)
// Same public API as the original. Uses MockSession + DummyData in-memory store.

import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/admin_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/company_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/education_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/job_experience_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/job_seeker_model.dart';
import 'package:elevate_app/Database/Online_Database/admin_Service.dart';
import 'package:elevate_app/Database/Online_Database/auth_service.dart';
import 'package:elevate_app/Database/Online_Database/firebase_service.dart';
import 'package:elevate_app/data/mock/dummy_data.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ── Mock stream provider (replaces Firebase authStateChanges) ──
final authStateProvider = StreamProvider<MockUser?>((ref) {
  return AuthService().authStateChanges;
});

final authProvider = ChangeNotifierProvider<AuthNotifier>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends ChangeNotifier {
  final AuthService authService = AuthService();
  final FirebaseService firebaseService = FirebaseService();
  final AdminService adminService = AdminService();

  bool isLoading = false;
  String? errorMessage;
  String? successMessage;
  String? userType; // "JobSeeker" | "Company" | "Admin"
  JobSeekerModel? jobSeeker;
  CompanyModel? company;
  AdminModel? admin;

  // ── Sign Up ───────────────────────────────────────────────────
  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
    required String userType,
  }) async {
    isLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    try {
      final user = await authService.signUp(email, password);
      if (user == null) {
        errorMessage = 'Signup failed. Try again.';
        isLoading = false;
        notifyListeners();
        return false;
      }

      if (userType == 'JobSeeker') {
        jobSeeker = JobSeekerModel(
          jobSeekerID: user.uid,
          name: name,
          email: email,
          password: password,
        );
        await firebaseService.saveJobSeeker(jobSeeker!);
        MockSession.currentUserID = user.uid;
        MockSession.currentUserType = 'JobSeeker';
      } else if (userType == 'Company') {
        company = CompanyModel(
          companyID: user.uid,
          companyName: name,
          email: email,
          password: password,
        );
        await firebaseService.saveCompany(company!);
        MockSession.currentUserID = user.uid;
        MockSession.currentUserType = 'Company';
      } else if (userType == 'Admin') {
        admin = AdminModel(
          adminID: user.uid,
          name: name,
          email: email,
          password: password,
        );
        await firebaseService.saveAdmin(admin!);
        MockSession.currentUserID = user.uid;
        MockSession.currentUserType = 'Admin';
      }

      this.userType = userType;
      successMessage = 'Account created! Welcome to Elevate.';
      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = 'Something went wrong. Please try again.';
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // ── Login ─────────────────────────────────────────────────────
  // In the mock, login resolves based on which dummy credentials match.
  // The UI passes email+password; we look them up in DummyData.
  // Fallback: if no exact match, we log in as the default job seeker.
  Future<bool> login(String email, String password, {String? selectedRole}) async {
    isLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));

    // Map selectedRole to database role string
    String? targetRole;
    if (selectedRole == 'Job Seeker') {
      targetRole = 'JobSeeker';
    } else if (selectedRole == 'Company') {
      targetRole = 'Company';
    } else if (selectedRole == 'Admin') {
      targetRole = 'Admin';
    }

    // 1. If targetRole is Admin or empty/not specified, check admin credentials
    if (targetRole == null || targetRole == 'Admin') {
      final matchAdmin = DummyData.admins.where(
        (a) => a.email == email && a.password == password,
      );
      if (matchAdmin.isNotEmpty) {
        admin = matchAdmin.first;
        userType = 'Admin';
        MockSession.currentUserID = admin!.adminID;
        MockSession.currentUserType = 'Admin';
        successMessage = 'Welcome back, Admin!';
        isLoading = false;
        notifyListeners();
        return true;
      }
    }

    // 2. If targetRole is Company or empty/not specified, check company credentials
    if (targetRole == null || targetRole == 'Company') {
      final matchCompany = DummyData.companies.where(
        (c) => c.email == email && c.password == password,
      );
      if (matchCompany.isNotEmpty) {
        company = matchCompany.first;
        userType = 'Company';
        MockSession.currentUserID = company!.companyID;
        MockSession.currentUserType = 'Company';
        successMessage = 'Welcome back!';
        isLoading = false;
        notifyListeners();
        return true;
      }
    }

    // 3. If targetRole is JobSeeker or empty/not specified, check job seeker credentials
    if (targetRole == null || targetRole == 'JobSeeker') {
      final matchSeeker = DummyData.jobSeekers.where(
        (s) => s.email == email && s.password == password,
      );
      if (matchSeeker.isNotEmpty) {
        jobSeeker = matchSeeker.first;
        userType = 'JobSeeker';
        MockSession.currentUserID = jobSeeker!.jobSeekerID;
        MockSession.currentUserType = 'JobSeeker';
        successMessage = 'Welcome back!';
        isLoading = false;
        notifyListeners();
        return true;
      }
    }

    // 4. Fallback – accept any credentials and log in as default user of selected role
    if (targetRole == 'Admin') {
      admin = DummyData.admins.first;
      userType = 'Admin';
      MockSession.currentUserID = admin!.adminID;
      MockSession.currentUserType = 'Admin';
    } else if (targetRole == 'Company') {
      company = DummyData.companies.first;
      userType = 'Company';
      MockSession.currentUserID = company!.companyID;
      MockSession.currentUserType = 'Company';
    } else {
      jobSeeker = DummyData.jobSeekers.first;
      userType = 'JobSeeker';
      MockSession.currentUserID = jobSeeker!.jobSeekerID;
      MockSession.currentUserType = 'JobSeeker';
    }

    successMessage = 'Welcome back!';
    isLoading = false;
    notifyListeners();
    return true;
  }

  // ── Logout ────────────────────────────────────────────────────
  Future<void> logout() async {
    await authService.logout();
    isLoading = false;
    errorMessage = null;
    successMessage = null;
    userType = null;
    jobSeeker = null;
    company = null;
    admin = null;
    notifyListeners();
  }

  // ── Forgot Password ───────────────────────────────────────────
  Future<bool> forgotPassword(String email) async {
    isLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));
    successMessage = 'Password reset email sent. Check your inbox.';
    isLoading = false;
    notifyListeners();
    return true;
  }

  // ── Change Password ───────────────────────────────────────────
  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    isLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));
    successMessage = 'Password updated successfully.';
    isLoading = false;
    notifyListeners();
    return true;
  }

  // ── Delete Account ────────────────────────────────────────────
  Future<bool> deleteAccount(String currentPassword) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 600));
    final uid = MockSession.currentUserID;
    final type = MockSession.currentUserType;
    await firebaseService.deleteUserCompletely(uid, type);

    userType = null;
    jobSeeker = null;
    company = null;
    admin = null;
    isLoading = false;
    notifyListeners();
    return true;
  }

  // ── Update Full Profile ───────────────────────────────────────
  Future<bool> updateFullProfile({
    required String name,
    required String location,
    required String about,
    required String experienceLevel,
    required List<EducationModel> educations,
    required List<JobExperienceModel> experiences,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 600));
    final uid = MockSession.currentUserID;
    DummyData.updateJobSeeker(uid, {
      'name': name,
      'location': location,
      'about': about,
      'experienceLevel': experienceLevel,
      'education': educations,
      'jobExperience': experiences,
    });
    jobSeeker = DummyData.findJobSeeker(uid);
    isLoading = false;
    notifyListeners();
    return true;
  }

  // ── Resend Verification Email (no-op in mock) ─────────────────
  Future<bool> resendVerificationEmail(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));
    successMessage = 'Verification email sent.';
    notifyListeners();
    return true;
  }

  // ── Update Email ──────────────────────────────────────────────
  Future<bool> updateEmail({
    required String currentPassword,
    required String newEmail,
  }) async {
    isLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 400));
    successMessage = 'Verification sent to $newEmail. Click the link to confirm.';
    isLoading = false;
    notifyListeners();
    return true;
  }

  // ── Load Current User ─────────────────────────────────────────
  // Called by profile screens on initState to refresh data.
  Future<void> loadCurrentUser() async {
    final uid = MockSession.currentUserID;
    final type = MockSession.currentUserType;

    if (type == 'JobSeeker') {
      jobSeeker = DummyData.findJobSeeker(uid);
      userType = 'JobSeeker';
    } else if (type == 'Company') {
      company = DummyData.findCompany(uid);
      userType = 'Company';
    } else if (type == 'Admin') {
      admin = DummyData.findAdmin(uid);
      userType = 'Admin';
    }
    notifyListeners();
  }

  // ── Add JobSeeker by Admin ────────────────────────────────────
  Future<bool> addJobSeekerByAdmin({
    required String name,
    required String email,
    required String password,
  }) async {
    isLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    try {
      await adminService.createJobSeeker(
        name: name,
        email: email,
        password: password,
      );
      successMessage = 'Account created successfully.';
      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = e.toString();
      isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
