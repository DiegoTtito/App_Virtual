import 'package:app_vcr/features/messages/infrastructure/services/picker_files_service.dart';
import 'package:file_picker/file_picker.dart';

class PickerFilesServiceImpl extends PickerFilesService {
  @override
  Future<PickerFile?> selectFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'xls', 'xlsx'],
    );

    if (result != null) {
      PlatformFile file = result.files.first;
      PickerFile pickerFile =
          PickerFile(fileName: file.name, fileUrl: file.path!);
      return pickerFile;
    } else {
      // User canceled the picker
      return null;
    }
  }
}
