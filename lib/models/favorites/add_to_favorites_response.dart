class AddToFavoritesResponse {
  late final String status;
  late final String message;

  AddToFavoritesResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }
}
