import 'package:free2play/core/config/global_instances.dart';
import 'package:free2play/data/dio_client.dart';
import 'package:free2play/data/repositories/api_repo.dart';
import 'package:free2play/model/tournament_model.dart';
import 'package:get/get.dart';

class ApiService extends GetxService {
  late final ApiRepository _repository;

  Future<ApiService> init() async {
    _repository = ApiRepositoryImpl(DioClient());
    return this;
  }

  Future<List<Tournaments>> fetchTournamentsAndMatches() async {
    try {
      final result =
          await _repository.fetchTournamentsAndMatches(selectedSPort.value);
      return result;
    } catch (e) {
      print('Error fetching tournaments: $e');
      rethrow;
    }
  }

  // Future<void> fetchContacts() async {
  //   try {
  //     final result = await _repository.getContacts();
  //     contacts.assignAll(result);
  //   } catch (e) {
  //     print('Error fetching contacts: $e');
  //   }
  // }

  // Future<dynamic> fetchUserProfile() async {
  //   try {
  //     return await _repository.getUserProfile();
  //   } catch (e) {
  //     print('Error fetching user profile: $e');
  //     rethrow;
  //   }
  // }

  // Future<dynamic> fetchDailyMatchPicks() async {
  //   try {
  //     return await _repository.getDailyMatchPicks(selectedSPort.value);
  //   } catch (e) {
  //     print('Error fetching daily match picks: $e');
  //     rethrow;
  //   }
  // }
}
