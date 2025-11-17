abstract class PickerFilesService {
  Future<PickerFile?> selectFile();
}

class PickerFile {
  String fileName;
  String fileUrl;
  PickerFile({required this.fileName, required this.fileUrl});
}
