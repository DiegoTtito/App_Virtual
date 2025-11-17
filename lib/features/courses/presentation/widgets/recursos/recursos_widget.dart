import 'dart:io';

import 'package:app_vcr/config/helper/check_permissions.dart';
import 'package:app_vcr/config/theme/colors_custom.dart';
import 'package:app_vcr/features/courses/presentation/providers/resources/course_class_resource_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/shared/presentation/widgets/custom_filled_button.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Asegúrate de importar el paquete correcto para tu manejador de estado
import 'package:open_file/open_file.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

final hasPermissionProvider = StateProvider<bool>((ref) => false);

class RecursosWidget extends ConsumerStatefulWidget {
  const RecursosWidget({Key? key}) : super(key: key);

  @override
  ConsumerState<RecursosWidget> createState() => _RecursosWidgetState();
}

class _RecursosWidgetState extends ConsumerState<RecursosWidget> {
  var checkAllPermissions = CheckPermission();

  checkPermission() async {
    var permissions = await checkAllPermissions.isStoragePermission();
    if (permissions) {
      setState(() {
        ref.read(hasPermissionProvider.notifier).state = true;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    checkPermission();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(classResourceProvider);
    final givenPermission = ref.watch(hasPermissionProvider);
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (state.hasError) {
      return Center(child: Text('Error: ${state.errorMessage}'));
    }

    return StatefulBuilder(
      builder: (context, setState) {
        return givenPermission
            ? state.resources.isNotEmpty
                ? ListView.builder(
                    itemCount: state.resources.length,
                    itemBuilder: (context, index) {
                      final resource = state.resources[index];
                      return DownloadAndViewFileWidget(
                          resourceUrl:
                              'https://promolider-storage-user.s3-accelerate.amazonaws.com/${resource.resourceFile}',
                          fileName: resource.filename);
                    },
                  )
                : const Center(
                    child: CustomFilledButton(
                      text: 'No hay recursos disponibles',
                      fontSize: 18,
                      radio: 10,
                      buttonColor: ColorsCustom.darkGrey,
                    ),
                  )
            : ButtonBar(
                alignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      checkPermission();
                    },
                    child: const Text('Permitir acceso a almacenamiento'),
                  ),
                ],
              );
      },
    );
  }
}

class DownloadAndViewFileWidget extends StatefulWidget {
  final String resourceUrl;
  final String fileName;

  const DownloadAndViewFileWidget({
    Key? key,
    required this.resourceUrl,
    required this.fileName,
  }) : super(key: key);

  @override
  State<DownloadAndViewFileWidget> createState() =>
      _DownloadAndViewFileWidgetState();
}

class _DownloadAndViewFileWidgetState extends State<DownloadAndViewFileWidget> {
  bool fileExists = false;
  bool isDownloading = false;
  double downloadProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _checkFileExists();
  }

  Future<void> _checkFileExists() async {
    final directory = await getTemporaryDirectory();
    final filePath = path.join(directory.path, widget.fileName);
    final exists = await File(filePath).exists();

    setState(() {
      fileExists = exists;
    });
  }

  Future<void> downloadAndOpenFile() async {
    try {
      setState(() {
        isDownloading = true;
        downloadProgress = 0.0;
      });

      final directory = await getTemporaryDirectory();

      final filePath = path.join(directory.path, widget.fileName);

      await Dio().download(
        widget.resourceUrl,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            setState(() {
              downloadProgress = received / total;
            });
          }
        },
      );
      setState(() {
        isDownloading = false;
        fileExists = true;
      });

      final result = await OpenFile.open(filePath);

      print("Resultado de abrir el archivo: ${result.message}");
    } catch (e) {
      setState(() {
        isDownloading = false;
      });

      print("Error durante la descarga o al abrir el archivo: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: Card(
        child: ListTile(
          title: Text(widget.fileName),
          subtitle:
              Text(fileExists ? 'Toca para abrir' : 'Toca para descargar'),
          trailing: Icon(fileExists ? Icons.open_in_new : Icons.download),
          onTap: () {
            if (fileExists) {
              _openFile();
            } else {
              downloadAndOpenFile();
            }
          },
        ),
      ),
    );
  }

  Future<void> _openFile() async {
    final directory = await getTemporaryDirectory();
    final filePath = path.join(directory.path, widget.fileName);
    final result = await OpenFile.open(filePath);
    print("Resultado de abrir el archivo: ${result.message}");
  }
}
