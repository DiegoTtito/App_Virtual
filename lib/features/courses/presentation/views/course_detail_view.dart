import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/comments/presentation/providers/providers.dart';
import 'package:app_vcr/features/comments/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/providers/resources/course_class_resource_provider.dart';
import 'package:app_vcr/features/courses/presentation/widgets/clases/clases_widget.dart';
import 'package:app_vcr/features/courses/presentation/widgets/dynamics/load_dynamics_widget.dart';
import 'package:app_vcr/features/courses/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/video/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:app_vcr/features/courses/domain/entities/temary_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flick_video_player/flick_video_player.dart';

class CourseDetailView extends ConsumerStatefulWidget {
  const CourseDetailView({Key? key, required this.urlVideo, required this.modules}) : super(key: key);
  final String urlVideo;
  final List<Module> modules;

  @override
  CourseDetailViewState createState() => CourseDetailViewState();
}

class CourseDetailViewState extends ConsumerState<CourseDetailView>
    with SingleTickerProviderStateMixin {
  // Controlador de tabs
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _tabController.addListener(_tabChangeListener);
  }

  _tabChangeListener() {
    //final index = _tabController.index;
  }

  void loadDynamic(String classId) {
    ref
        .read(courseDinamicaProvider.notifier)
        .getActiveDynamics("class", classId);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<bool> allProvidersLoaded() async {
    final videoStream = ref.watch(videoStreamProvider);
    final classResource = ref.watch(classResourceProvider);
    final courseExams = ref.watch(courseExamsProvider);
    final commentShow = ref.watch(commentShowProvider);
    final courseDinamica = ref.watch(courseDinamicaProvider);

    bool allLoaded = !videoStream.isLoadingVideoStream &&
        !classResource.isLoading &&
        !courseExams.isLoadingCourseExams &&
        !commentShow.isLoadingComments &&
        !courseDinamica.isLoadingDinamicas &&
        !courseDinamica.isLoadingActiveDynamics;

    if (allLoaded) {
      await Future.delayed(const Duration(seconds: 1));
      return true;
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    final videoStream = ref.watch(videoStreamProvider);
    final currentLesson = ref.watch(courseLessonProvider).currentLesson;
    final lessons = ref.watch(courseLessonProvider).lessons;
    final courseState = ref.watch(courseDetailsProvider);

    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: videoStream.isLoadingVideoStream
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : FlickVideoPlayer(
                      flickManager: FlickManager(
                        videoPlayerController: videoStream.videoController!,
                        autoPlay: false,
                      ),
                      flickVideoWithControls: FlickVideoWithControls(
                        videoFit: BoxFit.fitHeight,
                        controls: FlickPortraitControls(
                          progressBarSettings: FlickProgressBarSettings(
                            playedColor: ColorsCustom.colorPromolider,
                          ),
                        ),
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 16.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  courseState.isLoadingCoursesDetails
                    ? 'Cargando título...'
                    : courseState.course?.title ?? 'Título no disponible',
                  style: secondTitleCourseDetailStyle(),
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 8.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        currentLesson.name,
                        style: titleCourseDetailStyle(),
                        textAlign: TextAlign.left,
                      ),
                    ),
                    Row(
                      children: [
                        FutureBuilder<bool>(
                          future: allProvidersLoaded(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const CustomCircularProgressIndicator();
                            } else if (snapshot.hasError) {
                              return Text('Error: ${snapshot.error}');
                            } else if (snapshot.hasData && snapshot.data!) {
                              return IconButton(
                                icon: Icon(Icons.arrow_back_ios,
                                    color: ref
                                                .watch(courseLessonProvider)
                                                .currentIndex >
                                            0
                                        ? Colors.black87
                                        : const Color.fromARGB(255, 195, 195, 195)),
                                onPressed: ref
                                            .watch(courseLessonProvider)
                                            .currentIndex >
                                        0
                                    ? () {
                                        final prevLessonId = ref
                                            .read(courseLessonProvider.notifier)
                                            .getPreviousLessonId();
                                        final prevLesson = ref
                                            .read(courseLessonProvider.notifier)
                                            .getLessonById(prevLessonId);
                                        ref
                                            .read(courseIdSelectedProvider.notifier)
                                            .update(
                                                (state) => prevLessonId.toString());
                                        ref
                                            .read(commentShowProvider.notifier)
                                            .getShowCommentsClass(prevLessonId);
                                        ref
                                            .read(videoStreamProvider.notifier)
                                            .getStreamVideo(
                                                prevLessonId.toString());
                                        loadDynamic(prevLessonId);
                                        ref
                                            .read(classResourceProvider.notifier)
                                            .getCourseClassResources(
                                                toUriName(prevLesson.name));
                                        ref
                                            .read(courseLessonProvider.notifier)
                                            .previousLesson();
                                      }
                                    : null,
                              );
                            } else {
                              return const CustomCircularProgressIndicator();
                            }
                          },
                        ),
                        FutureBuilder<bool>(
                          future: allProvidersLoaded(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Row(
                                children: [
                                  SizedBox(width: 20.0),
                                  CustomCircularProgressIndicator(),
                                  SizedBox(width: 10.0),
                                ],
                              );
                            } else if (snapshot.hasError) {
                              return Text('Error: ${snapshot.error}');
                            } else if (snapshot.hasData && snapshot.data!) {
                              return IconButton(
                                icon: Icon(Icons.arrow_forward_ios,
                                    color: ref
                                                .watch(courseLessonProvider)
                                                .currentIndex <
                                            lessons.length - 1
                                        ? Colors.black87
                                        : const Color.fromARGB(255, 195, 195, 195)),
                                onPressed: ref
                                            .watch(courseLessonProvider)
                                            .currentIndex <
                                        lessons.length - 1
                                    ? () {
                                        final nextLessonId = ref
                                            .read(courseLessonProvider.notifier)
                                            .getNextLessonId();
                                        final nextLesson = ref
                                            .read(courseLessonProvider.notifier)
                                            .getLessonById(nextLessonId);
                                        ref
                                            .read(courseIdSelectedProvider.notifier)
                                            .update(
                                                (state) => nextLessonId.toString());
                                        ref
                                            .read(commentShowProvider.notifier)
                                            .getShowCommentsClass(
                                                nextLessonId.toString());
                                        ref
                                            .read(videoStreamProvider.notifier)
                                            .getStreamVideo(
                                                nextLessonId.toString());
                                        ref
                                            .read(classResourceProvider.notifier)
                                            .getCourseClassResources(
                                                toUriName(nextLesson.name));
                                        ref
                                            .read(courseLessonProvider.notifier)
                                            .nextLesson();
                                        loadDynamic(nextLessonId);
                                      }
                                    : null,
                              );
                            } else {
                              return const Row(
                                children: [
                                  SizedBox(width: 20.0),
                                  CustomCircularProgressIndicator(),
                                  SizedBox(width: 10.0),
                                ],
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          TabBar(
            labelStyle: const TextStyle(fontSize: 13),
            isScrollable: true,
            dividerHeight: 3,
            labelColor: ColorsCustom.colorPromolider,
            unselectedLabelColor: Colors.grey,
            dividerColor: ColorsCustom.backgroundGrey,
            indicatorColor: ColorsCustom.colorPromolider,
            controller: _tabController,
            tabs: const [
              Tab(
                child: Text(
                  'Clases',
                ),
              ),
              Tab(
                child: Text(
                  'Descripción',
                ),
              ),
              Tab(
                child: Text(
                  'Recursos',
                ),
              ),
              Tab(
                child: Text(
                  'Examenes',
                ),
              ),
              Tab(
                child: Text(
                  'Comentarios',
                ),
              ),
              Tab(
                child: Text(
                  'Dinámicas',
                ),
              )
            ],
          ),
          Container(
            height: MediaQuery.of(context).size.height,
            decoration: const BoxDecoration(color: ColorsCustom.backgroundGrey),
            child: TabBarView(
              controller: _tabController,
              children: [
                ClasesWidget(modules: widget.modules, currenLesson: currentLesson, urlVideo: 'urlVideo'),
                DescripcionWidget(),
                RecursosWidget(),
                CourseDetailExamWitget(),
                ComentariosWidget(),
                LoadDynamicsWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String toUriName(String name) {
    return name.replaceAll(' ', '%20');
  }
}

class CustomCircularProgressIndicator extends StatelessWidget {
  const CustomCircularProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 9),
      width: 30.0,
      height: 30.0,
      child: const CircularProgressIndicator(
        strokeWidth: 2.0,
        valueColor:
            AlwaysStoppedAnimation<Color>(Color.fromARGB(255, 195, 195, 195)),
      ),
    );
  }
}
