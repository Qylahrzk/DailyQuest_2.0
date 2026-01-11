import '../data/notebook_cloud_service.dart';
import '../data/notebook_dao.dart';

class NotebookRepository {
  static Future<List<Map<String, dynamic>>> getAll() async {
    try {
      return await NotebookCloudService.getAll();
    } catch (e) {
      return await NotebookDao.getAll();
    }
  }

  static Future<void> insert(String title, int color) async {
    try {
      await NotebookCloudService.insert(title, color);
    } catch (e) {
      await NotebookDao.insert(title, color);
    }
  }
}
