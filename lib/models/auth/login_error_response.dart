class AuthErrorResponse {
  String statusMsg = '';
  String message = '';

  AuthErrorResponse();

  AuthErrorResponse.fromMap(Map<String, dynamic> jsonMap) {
    statusMsg = jsonMap['statusMsg'] ?? '';
    message = jsonMap['message'];
  }
}
