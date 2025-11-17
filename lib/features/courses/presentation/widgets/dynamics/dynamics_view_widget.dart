import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/presentation/providers/dinamica/course_dinamica_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'dynamic_flutter_unity_widget.dart';

class DynamicsViewWidget extends ConsumerStatefulWidget {
  const DynamicsViewWidget({Key? key}) : super(key: key);

  @override
  DynamicsViewWidgetState createState() => DynamicsViewWidgetState();
}

class DynamicsViewWidgetState extends ConsumerState<DynamicsViewWidget> {
  void _onStartButtonPressed(int gameId) {
    ref.read(courseDinamicaProvider.notifier).getDynamicGame(gameId.toString());

    if (gameId == 24) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FullScreenUnityWidget()),
      );
    } else {
      context.push('/mi-aprendizaje/course-temary/course-detail/dynamics',
          extra: gameId.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    double columnWidth = MediaQuery.of(context).size.width / 3;
    double height = MediaQuery.of(context).size.height;

    final allDynamics = ref.watch(courseDinamicaProvider).dinamicas;
    final activeDynamics = ref.watch(courseDinamicaProvider).activeDynamics;

    final dynamics = allDynamics!
        .where((element) => ((element.lessonId != null) &&
            activeDynamics!.contains(element.id)))
        .toList();

    if (dynamics.isEmpty) {
      return const Center(child: Text("No hay dinamicas disponibles."));
    }

    return Scaffold(
      body: Container(
        margin: const EdgeInsets.only(top: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: Colors.black,
              height: height * 0.08,
              child: Row(
                children: [
                  SizedBox(
                    width: columnWidth,
                    child: Text(
                      'Título',
                      textAlign: TextAlign.center,
                      style: columnTitleStyle(),
                    ),
                  ),
                  SizedBox(
                    width: columnWidth,
                    child: Text(
                      'Tipo de Juego',
                      textAlign: TextAlign.center,
                      style: columnTitleStyle(),
                    ),
                  ),
                  SizedBox(
                    width: columnWidth,
                    child: Text(
                      'Acción',
                      textAlign: TextAlign.center,
                      style: columnTitleStyle(),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(
              height: 1,
              thickness: 2,
              color: Colors.white,
            ),
            ...dynamics
                .map((dynamic) => Container(
                      height: height * 0.08,
                      color: Colors.black87,
                      child: Row(
                        children: [
                          SizedBox(
                            width: columnWidth,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                dynamic.title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: columnWidth,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(dynamic.type1,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 16)),
                            ),
                          ),
                          Container(
                            width: columnWidth,
                            alignment: Alignment.center,
                            child: SizedBox(
                              // Adjust width to be 90% of the column width
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: ColorsCustom.colorPromolider,
                                ),
                                onPressed: () {
                                  if (dynamic.type1 == "Pares de cartas" ||
                                      dynamic.type1 == "Word Wheel") {
                                    _onStartButtonPressed(dynamic.id);
                                  } else {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          title: const Text(
                                              'Dinámica no disponible'),
                                          content: const Text(
                                              'Esta dinámica solo está disponible en la Web'),
                                          actions: <Widget>[
                                            TextButton(
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                              },
                                              child: const Text('Cerrar'),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  }
                                },
                                child: const Text(
                                  'Empezar',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ))
                .toList(),
          ],
        ),
      ),
    );
  }
}
