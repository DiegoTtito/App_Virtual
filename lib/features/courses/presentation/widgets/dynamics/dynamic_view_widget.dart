import 'package:app_vcr/features/courses/domain/entities/dynamic_game_entity.dart';
import 'package:app_vcr/features/courses/presentation/providers/dinamica/course_dinamica_provider.dart';
import 'package:app_vcr/features/video/presentation/providers/video_stream_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';

import 'package:go_router/go_router.dart';

class DynamicViewWidget extends ConsumerStatefulWidget {
  final String gameId;
  const DynamicViewWidget({Key? key, required this.gameId}) : super(key: key);

  @override
  DynamicViewWidgetState createState() => DynamicViewWidgetState();
}

class MemoryCard {
  String imageUrl;
  bool isRevealed;

  MemoryCard({required this.imageUrl, this.isRevealed = false});
}

class DynamicViewWidgetState extends ConsumerState<DynamicViewWidget> {
  List<MemoryCard> cards = [];
  MemoryCard? firstSelectedCard;
  int? firstSelectedIndex;
  int turnCounter = 0;
  int secondsPassed = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final game = ref.watch(courseDinamicaProvider).dynamicGame;

    if (game != null && game.detail is List) {
      List<GameDetail> details = game.detail as List<GameDetail>;

      List<String> images =
          details.map<String>((GameDetail d) => d.img!).toList();

      // Initialize the cards with pairs of each image
      cards = [
        ...images.map((url) => MemoryCard(imageUrl: url)),
        ...images.map((url) => MemoryCard(imageUrl: url))
      ];

      cards.shuffle();
    } else {
      // Error handling: Inform user about the data error.
      //TODO: Fix AlertDialog cant close
      Future.microtask(() => showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Error'),
              content: const Text(
                  'Error loading game details or game detail is not in expected format.'),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    final videoUrl = ref.watch(videoStreamProvider).urlVideo;

                    context.go('/mi-aprendizaje/course-temary/course-detail',
                        extra: videoUrl ?? '');
                  },
                  child: const Text('Accept'),
                ),
              ],
            ),
          ));
    }
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        secondsPassed++;
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  String getFormattedTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void revealCard(int index) {
    if (!cards[index].isRevealed) {
      setState(() {
        cards[index].isRevealed = true;
        if (firstSelectedCard == null) {
          firstSelectedCard = cards[index];
          firstSelectedIndex = index;
        } else {
          turnCounter++;
          if (firstSelectedCard!.imageUrl == cards[index].imageUrl &&
              firstSelectedIndex != index) {
            firstSelectedCard = null;
            firstSelectedIndex = null;
            if (cards.every((card) => card.isRevealed)) {
              timer?.cancel();

              ref.watch(courseDinamicaProvider.notifier).postDynamicGameScore({
                'achieved_points': 0,
                'course_game_id': widget.gameId,
                'data': true,
                'game_type': 'cartas',
                'productor_id': 1,
                'tiempo': secondsPassed,
              }).then((value) => {
                    showCompletionDialog(value),
                  });
            }
          } else {
            Future.delayed(const Duration(seconds: 1), () {
              setState(() {
                cards[firstSelectedIndex!].isRevealed = false;
                cards[index].isRevealed = false;
                firstSelectedCard = null;
                firstSelectedIndex = null;
              });
            });
          }
        }
      });
    }
  }

  void showCompletionDialog(dynamic points) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
              '¡Felicitaciones!',
              style: TextStyle(color: Colors.green, fontSize: 24),
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Text('Has completado la dinámica.'),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                      3,
                      (index) =>
                          Icon(Icons.star, color: Colors.yellowAccent[700])),
                ),
                const SizedBox(height: 10),
                Text('Tiempo: ${getFormattedTime(secondsPassed)}',
                    style: const TextStyle(fontSize: 16)),
                Text('Intentos: $turnCounter',
                    style: const TextStyle(fontSize: 16)),
                Text('Puntos: $points', style: const TextStyle(fontSize: 16)),
              ],
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();

                  final videoUrl = ref.watch(videoStreamProvider).urlVideo;

                  // context.go('/mi-aprendizaje/course-temary/course-detail',
                  //     extra: videoUrl ?? '');
                  context.push(
                              '/mi-aprendizaje/course-temary/course-detail',
                              extra: {'videoUrl': videoUrl ?? ''});
                },
                child: const Text('Aceptar'),
              )
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 20.0, horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Card(
                  color: Colors.green,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 15.0, horizontal: 20.0),
                    child: Text(
                      'Turnos: $turnCounter',
                      style: const TextStyle(fontSize: 24, color: Colors.white),
                    ),
                  ),
                ),
                Card(
                  color: Colors.green,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 15.0, horizontal: 20.0),
                    child: Text(
                      'Tiempo: ${getFormattedTime(secondsPassed)}',
                      style: const TextStyle(fontSize: 24, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.0,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              padding: const EdgeInsets.all(10),
              itemCount: cards.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => revealCard(index),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.green[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Center(
                      child: cards[index].isRevealed
                          ? Image.network(
                              cards[index].imageUrl,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            )
                          : const Text('?',
                              style: TextStyle(
                                  fontSize: 50, fontWeight: FontWeight.bold)),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
