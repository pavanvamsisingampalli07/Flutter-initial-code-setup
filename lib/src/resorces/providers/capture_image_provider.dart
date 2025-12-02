

import 'package:file_picker/file_picker.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_config_provider.dart';
import 'package:flutter_initial_code_setup/src/utils/get_it.dart';
import 'package:image_picker/image_picker.dart';

final AppConfigProvider _configProvider = getSingleton<AppConfigProvider>();

enum ImageSourceProv {
  FILE,
  CAMERA,
  GALLERY,
}

extension ImageSourceExtension on ImageSourceProv {
  ImageSource get() {
    return this == ImageSourceProv.CAMERA
        ? ImageSource.camera
        : ImageSource.gallery;
  }
}

class CaptureImageProvider {
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> pickImage(
      {required ImageSourceProv source, double? height}) async {
    if (source == ImageSourceProv.FILE) {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: [
          'pdf',
          'doc',
          'docx',
          'xls',
          'xlsx',
          'jpeg',
          'png',
          'jpg',
          'gif'
        ],
      );
      PlatformFile? file = result?.files.first;
      if (file != null) {
        return XFile(file.path ?? '', bytes: file.bytes);
      }
      return null;
    }
    XFile? pickedFile = await _picker.pickImage(
      preferredCameraDevice: _configProvider.platform == 'android'
          ? CameraDevice.values[1]
          : CameraDevice.rear,
      source: source.get(),
      maxHeight: height ?? 300,
      imageQuality: 60,
    );
    return pickedFile;
  }

  Future<LostDataResponse> retrieveLostData() {
    return _picker.retrieveLostData();
  }
}
