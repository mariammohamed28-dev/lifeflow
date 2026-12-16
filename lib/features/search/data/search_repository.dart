abstract class SearchRepository {
  Future<List<Map<String, dynamic>>> searchByBloodType(String bloodType);
}
