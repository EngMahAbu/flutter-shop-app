class LoginErrorResponse {
  String statusMsg = '';
  String message = '';

  LoginErrorResponse();

  LoginErrorResponse.fromMap(Map<String, dynamic> jsonMap) {
    statusMsg = jsonMap['statusMsg'];
    message = jsonMap['message'];
  }
}
