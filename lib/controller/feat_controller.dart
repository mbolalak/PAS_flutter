import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_flutter/models/team_model.dart';

class FeatController extends GetxController {
  var isLoading = false.obs;
  var listProduk = <Team>[].obs;

  @override
  void onInit() {
    super.onInit();
    getTeams();
  }

  // Method hit API 
  void getTeams() async {
    try {
      isLoading.value = true;
      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
       //parsing bawaan quicktype
        final model = premierLeagueModelFromJson(response.body);
        listProduk.value = model.teams;
      } else {
        Get.snackbar("error", "Gagal menghubungi server");
      }
    } catch (e) {
      Get.snackbar("gagal", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}