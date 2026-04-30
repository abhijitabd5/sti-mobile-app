class ApiEndpoints {
  // Authentication
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String profile = '/auth/profile';
  static const String refreshToken = '/auth/refresh';
  
  // Dashboard
  static const String dashboardStats = '/dashboard/stats';
  static const String recentActivities = '/dashboard/activities';
  
  // Courses
  static const String courses = '/courses';
  static const String courseDetails = '/courses/{id}';
  static const String createCourse = '/courses';
  static const String updateCourse = '/courses/{id}';
  static const String deleteCourse = '/courses/{id}';
  
  // Students
  static const String students = '/students';
  static const String studentDetails = '/students/{id}';
  static const String createStudent = '/students';
  static const String updateStudent = '/students/{id}';
  static const String deleteStudent = '/students/{id}';
  static const String enrollStudent = '/students/{id}/enroll';
  
  // Transactions
  static const String transactions = '/transactions';
  static const String transactionDetails = '/transactions/{id}';
  static const String createTransaction = '/transactions';
  static const String updateTransaction = '/transactions/{id}';
  static const String deleteTransaction = '/transactions/{id}';
  
  // Enquiries
  static const String enquiries = '/enquiries';
  static const String enquiryDetails = '/enquiries/{id}';
  static const String createEnquiry = '/enquiries';
  static const String updateEnquiry = '/enquiries/{id}';
  static const String deleteEnquiry = '/enquiries/{id}';
  
  // Certificates
  static const String certificates = '/certificates';
  static const String certificateDetails = '/certificates/{id}';
  static const String issueCertificate = '/certificates';
  static const String downloadCertificate = '/certificates/{id}/download';
  
  // Utility method to replace path parameters
  static String replacePathParams(String endpoint, Map<String, dynamic> params) {
    String result = endpoint;
    params.forEach((key, value) {
      result = result.replaceAll('{$key}', value.toString());
    });
    return result;
  }
}