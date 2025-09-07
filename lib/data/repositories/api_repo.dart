import 'package:free2play/data/api_constants.dart';
import 'package:free2play/data/dio_client.dart';
import 'package:free2play/model/tournament_model.dart';
import 'package:dio/dio.dart';

abstract class ApiRepository {
  Future<List<Tournaments>> fetchTournamentsAndMatches(String sport);
}

class ApiRepositoryImpl implements ApiRepository {
  final DioClient _client;

  ApiRepositoryImpl(this._client);

  @override
  Future<List<Tournaments>> fetchTournamentsAndMatches(String sport) async {
    try {
      final response = await _client.get(
        '/tournaments/daily',
        ApiConstants.baseURL,
        queryParameters: {'sportCode': sport},
        sport: sport,
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Tournaments.fromJson(json)).toList();
      } else {
        throw Exception(
            'Failed to fetch tournaments: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(
            'Failed to fetch tournaments: ${e.response?.statusCode} ${e.response?.statusMessage}');
      } else {
        throw Exception('Failed to fetch tournaments: ${e.message}');
      }
    } catch (e) {
      throw Exception('Failed to fetch tournaments: $e');
    }
  }
}
