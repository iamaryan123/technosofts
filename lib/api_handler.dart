import 'dart:convert';
import 'dart:io';

class ApiResponse<T> {
  HttpClientResponse response;
  String? data;
  Map<String, dynamic>? json;
  T? model;

  ApiResponse({required this.response, this.data, this.json, this.model});
}

class APIHandler {
  static APIHandler instance = APIHandler();

  final _client = HttpClient();

  Future<ApiResponse> _getResponse<T>(HttpClientRequest request, bool decodeJson, T? model) async {
    final response = await request.close();
    ApiResponse res = ApiResponse(response: response);
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = await utf8.decodeStream(response);
      res.data = data;
      if (decodeJson) {
        final json = jsonDecode(data);
        res.json = json;
        // if (model != null) {
        //   model.fromJson(model);
        // }
      }
    }
    return res;
  }

  Future<ApiResponse> get<T>(String url, {Map<String, dynamic> headers = const {}, bool decodeJson = false, T? model}) async {
    final request = await _client.getUrl(Uri.parse(url));
    headers.forEach((key, value) => request.headers.set(key, value));
    return _getResponse<T>(request, decodeJson, model);
  }

  Future<ApiResponse> post<T>(String url, {Map<String, dynamic> headers = const {}, Map<String, dynamic> body = const {}, bool decodeJson = false, T? model}) async {
    final request = await _client.postUrl(Uri.parse(url));
    headers.forEach((key, value) => request.headers.set(key, value));
    request.write(body);
    return _getResponse<T>(request, decodeJson, model);
  }
}
