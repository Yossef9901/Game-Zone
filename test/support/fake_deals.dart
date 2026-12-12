import 'package:dio/dio.dart';
import 'package:game_zone/services/api_service.dart';

const deal = <String, Object>{
  'gameID': '7',
  'dealID': 'abc',
  'title': 'Star Trail',
  'salePrice': '5.50',
  'normalPrice': '10.00',
};

ApiService fakeDeals(Future<Object?> Function(RequestOptions) reply) {
  final dio = Dio();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (request, handler) async {
        try {
          final data = await reply(request);
          handler.resolve(
            Response(requestOptions: request, data: data, statusCode: 200),
          );
        } on DioException catch (error) {
          handler.reject(error);
        }
      },
    ),
  );
  return ApiService(client: dio);
}
