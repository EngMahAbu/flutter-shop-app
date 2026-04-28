class RemoveFromFavoritesResponse {
  late final String status;
  late final String message;

  RemoveFromFavoritesResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }
}
