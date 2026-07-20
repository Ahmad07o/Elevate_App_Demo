// admin_Service.dart – Mock implementation (no Firebase)
// Replaces the secondary Firebase App pattern with direct DummyData mutations.

import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/company_model.dart';
import 'package:elevate_app/Data_Model_Classes/Firebase_Online_Models/job_seeker_model.dart';
import 'package:elevate_app/data/mock/dummy_data.dart';
import 'package:uuid/uuid.dart';

class AdminService {
  static const _uuid = Uuid();

  Future<String> createJobSeeker({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final uid = _uuid.v4();
    final seeker = JobSeekerModel(
      jobSeekerID: uid,
      name: name,
      email: email,
      password: password,
    );
    DummyData.jobSeekers.add(seeker);
    return uid;
  }

  Future<String> createCompany({
    required String companyName,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final uid = _uuid.v4();
    final company = CompanyModel(
      companyID: uid,
      companyName: companyName,
      email: email,
      password: password,
    );
    DummyData.companies.add(company);
    return uid;
  }
}
