import 'package:app_vcr/features/courses/domain/entities/course_purchased_entity.dart';
//import 'package:app_vcr/features/courses/presentation/providers/course_purchased_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_purchased_provider.dart';
import 'package:app_vcr/features/ranking/presentation/providers/ranking_provider.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ClasificacionView extends ConsumerStatefulWidget {
  const ClasificacionView({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ClasificacionViewState();
}

class _ClasificacionViewState extends ConsumerState<ClasificacionView> {
  bool isPlayingConfetti = false;
  final controller = ConfettiController(duration: const Duration(seconds: 5));
  String? selectedCourse;
  late List<CoursePurchasedEntity> courses;
  String notFoundImage =
      "https://static.vecteezy.com/system/resources/thumbnails/006/692/205/small_2x/loading-icon-template-black-color-editable-loading-icon-symbol-flat-illustration-for-graphic-and-web-design-free-vector.jpg";

  @override
  void initState() {
    super.initState();

    if (!isPlayingConfetti) {
      controller.play();
      isPlayingConfetti = true;
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ranking = ref.watch(rankingProvider);
    final courseProvider = ref.watch(coursePurchasedProvider);
    courses = courseProvider.coursesPurchased!;

    if (ranking.errorMessage.isNotEmpty) {
      return const Center(
        child: Text("Error al cargar los datos"),
      );
    }

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

// Ajustes para los avatares del podio
    double firstPlaceSize = screenWidth * 0.2;
    double secondAndThirdPlaceSize = screenWidth * 0.15;

// Ajustes para la posición
    double topPositionFirst = screenHeight * 0.09;
    double topPositionSecond = screenHeight * 0.175;
    double topPositionThird = screenHeight * 0.203;

// Ajustes para la altura del contenedor de la lista
    double listContainerHeight = screenHeight * 0.37;

    return Scaffold(
      body: Stack(
        children: [
          Stack(
            children: [
              Positioned(
                child: Column(
                  children: [
                    AspectRatio(
                      aspectRatio: 1.25,
                      child: Image.asset(
                        "assets/images/leaderboard.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                    AspectRatio(
                      aspectRatio: 1.25,
                      child: SizedBox(
                        height: 25,
                        child: Image.asset(
                          "assets/images/line.png",
                          fit: BoxFit.fill,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
                height: listContainerHeight,
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20),
                    topLeft: Radius.circular(20),
                  ),
                ),
                child: ranking.ranking.length > 3
                    ? ListView.builder(
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        itemCount: ranking.ranking.length > 3
                            ? ranking.ranking.length - 3
                            : 0,
                        itemBuilder: (context, index) {
                          final realIndex = index + 3;
                          final items = ranking.ranking[realIndex];

                          return Padding(
                            padding: const EdgeInsets.only(
                                right: 20, left: 20, bottom: 5, top: 10),
                            child: Row(
                              children: [
                                Text(
                                  (realIndex + 1).toString(),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(
                                  width: 15,
                                ),
                                CircleAvatar(
                                  radius: 25,
                                  backgroundImage: NetworkImage(
                                      "https://promolider-storage-user.s3-accelerate.amazonaws.com/${items.photo}"),
                                ),
                                const SizedBox(
                                  width: 15,
                                ),
                                Text(
                                  items.username,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  height: 25,
                                  width: 120,
                                  decoration: BoxDecoration(
                                      color: Colors.black12,
                                      borderRadius: BorderRadius.circular(50)),
                                  child: Row(
                                    children: [
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      const RotatedBox(
                                        quarterTurns: 1,
                                        child: Icon(
                                          Icons.star,
                                          color:
                                              Color.fromARGB(255, 255, 187, 0),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Text(
                                        items.totalPoints.toStringAsFixed(0),
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                            color: Colors.black),
                                      ),
                                      const SizedBox(
                                          width:
                                              10), // Espacio adicional antes del ícono de tiempo
                                      const Icon(
                                        Icons.access_time,
                                        color: Colors
                                            .lightGreen, // Ícono verde claro para el tiempo
                                        size: 16, // Tamaño del ícono de tiempo
                                      ),

                                      Text(
                                        "${items.avgTime.toStringAsFixed(0)} sec", // Asumiendo que avgTime está en minutos
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          );
                        })
                    : ranking.isLoading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : const Center(
                            child: Text(
                              "No hay datos disponibles",
                              style: TextStyle(fontSize: 20),
                            ),
                          )),
          ),

          Positioned(
            top:
                screenHeight * 0.01, // Ajusta esta posición según sea necesario
            left: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.deepPurpleAccent)),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedCourse,
                  icon: const Icon(Icons.arrow_downward,
                      color: Colors.deepPurple),
                  elevation: 16,
                  style: const TextStyle(color: Colors.deepPurple),
                  hint: Text("Selecciona un curso",
                      style: TextStyle(color: Colors.grey[800])),
                  onChanged: (String? newValue) {
                    setState(() {
                      if (newValue == null) return;
                      selectedCourse = newValue;

                      final selectedItemId = courses
                          .firstWhere((element) => element.title == newValue)
                          .id;

                      ref
                          .read(rankingProvider.notifier)
                          .getRanking(selectedItemId.toString());
                    });
                  },
                  items: [
                    const DropdownMenuItem(
                      value: null,
                      child: Text(
                          "Selecciona un curso"), // Valor especial que representa no seleccionado
                    ),
                    ...courses.map<DropdownMenuItem<String>>(
                        (CoursePurchasedEntity value) {
                      return DropdownMenuItem<String>(
                        value: value.title,
                        child: Text(value.title),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
          ),

          // Rank 1st
          Positioned(
            top: topPositionFirst,
            right: 0,
            left: 0,
            child: rank(
                radius: firstPlaceSize / 2,
                height: 15,
                image: ranking.isLoading || ranking.ranking.isEmpty
                    ? notFoundImage
                    : ranking.ranking[0].photo,
                name: ranking.isLoading || ranking.ranking.isEmpty
                    ? "??"
                    : ranking.ranking[0].username,
                point: ranking.isLoading || ranking.ranking.isEmpty
                    ? "0"
                    : ranking.ranking[0].totalPoints.toString(),
                seconds: ranking.isLoading || ranking.ranking.isEmpty
                    ? 0
                    : ranking.ranking[0].avgTime),
          ),

          // for rank 2nd
          Positioned(
            top: topPositionSecond,
            left: screenWidth * 0.12,
            child: rank(
                radius: secondAndThirdPlaceSize / 2,
                height: 10,
                image: ranking.isLoading || ranking.ranking.length < 2
                    ? notFoundImage
                    : ranking.ranking[1].photo,
                name: ranking.isLoading || ranking.ranking.length < 2
                    ? "??"
                    : ranking.ranking[1].username,
                point: ranking.isLoading || ranking.ranking.length < 2
                    ? "0"
                    : ranking.ranking[1].totalPoints.toString(),
                seconds: ranking.isLoading || ranking.ranking.length < 2
                    ? 0
                    : ranking.ranking[1].avgTime),
          ),
          // For 3rd rank
          Positioned(
            top: topPositionThird,
            right: screenWidth * 0.12,
            child: rank(
                radius: secondAndThirdPlaceSize / 2,
                height: 10,
                image: ranking.isLoading || ranking.ranking.length < 3
                    ? notFoundImage
                    : ranking.ranking[2].photo,
                name: ranking.isLoading || ranking.ranking.length < 3
                    ? "??"
                    : ranking.ranking[2].username,
                point: ranking.isLoading || ranking.ranking.length < 3
                    ? "0"
                    : ranking.ranking[2].totalPoints.toString(),
                seconds: ranking.isLoading || ranking.ranking.length < 3
                    ? 0
                    : ranking.ranking[2].avgTime),
          ),

          Positioned(
              top: screenHeight * 0.01,
              left: screenWidth * 0.5,
              child: ConfettiWidget(
                confettiController: controller,
                shouldLoop: false,
                blastDirectionality: BlastDirectionality.explosive,
                numberOfParticles: 15,
                minBlastForce: 5,
                maxBlastForce: 10,
                gravity: 0.5,
                emissionFrequency: 0.01,
              ))
        ],
      ),
    );
  }

  Column rank({
    required double radius,
    required double height,
    required String image,
    required String name,
    required String point,
    required double seconds,
  }) {
    return Column(
      children: [
        CircleAvatar(
          radius: radius,
          backgroundImage: NetworkImage(
              "https://promolider-storage-user.s3-accelerate.amazonaws.com/$image"),
        ),
        SizedBox(
          height: height,
        ),
        Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        SizedBox(
          height: height,
        ),
        Container(
          height: 25,
          width: 82,
          decoration: BoxDecoration(
              color: Colors.black54, borderRadius: BorderRadius.circular(50)),
          child: Row(
            children: [
              const SizedBox(
                width: 1,
              ),
              const Icon(
                Icons.star,
                color: Color.fromARGB(255, 255, 187, 0),
              ),
              const SizedBox(
                width: 5,
              ),
              Text(
                point,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                    color: Colors.white),
              ),
              const SizedBox(
                  width: 5), // Espacio adicional antes del ícono de tiempo
              const Icon(
                Icons.access_time,
                color: Colors.lightGreen, // Ícono verde claro para el tiempo
                size: 16, // Tamaño del ícono de tiempo
              ),
              const SizedBox(width: 1),
              Text(
                seconds.toStringAsFixed(
                    0), // Asumiendo que avgTime está en minutos
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Color.fromARGB(255, 255, 255, 255),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
