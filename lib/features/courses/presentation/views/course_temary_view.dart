import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_details_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_temary_provider.dart';
import 'package:app_vcr/features/courses/presentation/widgets/descripcion/about_course_widget.dart';
import 'package:app_vcr/features/courses/presentation/widgets/descripcion/temary_course_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CourseTemaryView extends ConsumerStatefulWidget {
  const CourseTemaryView({Key? key}) : super(key: key);

  @override
  CourseTemaryViewState createState() => CourseTemaryViewState();
}

class CourseTemaryViewState extends ConsumerState<CourseTemaryView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_tabChangeListener);
  }

  _tabChangeListener() {
    //final index = _tabController.index;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final courseTemary = ref.watch(courseTemaryProvider);
    final screenSize = MediaQuery.of(context).size;
    final screenHeight = screenSize.height;
    final screenWidth = screenSize.width;
    final courseState = ref.watch(courseDetailsProvider);

    if (courseTemary.isLoadingTemary || courseState.isLoadingCoursesDetails) {
      return const Center(
        child: CircularProgressIndicator(
          strokeWidth: 2,
        ),
      );
    } else if (courseTemary.errorMessage.isNotEmpty ||
        courseState.errorMessage.isNotEmpty) {
      return const Center(
        child: Text('Error no controlado :c.'),
      );
    } else if (courseTemary.temary == null) {
      return const Center(
        child: Text('No hay cursos disponibles.'),
      );
    }

    return Container(
      padding: EdgeInsets.only(top: screenHeight * 0.03),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
                left: screenWidth * 0.05, right: screenWidth * 0.03),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                courseState.isLoadingCoursesDetails
                    ? const CircularProgressIndicator(
                        strokeWidth: 2,
                      )
                    : CircleAvatar(
                        radius: screenWidth *
                            0.08, // Adjust the inner circle radius
                        backgroundImage:
                            NetworkImage(courseState.course!.urlPortada),
                      ),
                SizedBox(
                  width: screenWidth * 0.05,
                ),
                Expanded(
                  child: Text(
                    courseState.isLoadingCoursesDetails
                        ? 'Title...'
                        : courseState.course!.title,
                    style: titleCourseTemaryStyle(),
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: screenHeight * 0.03,
          ),
          TabBar(
            labelStyle: const TextStyle(fontSize: 13),
            indicatorColor: Colors.black, // Set the indicator color to black
            controller: _tabController,
            tabs: const [
              Tab(
                text: '   Temario   ',
              ),
              Tab(
                text: 'Sobre el Curso',
              ),
            ],
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
              child: TabBarView(
                controller: _tabController,
                children: const [TemaryCourseWidget(), AboutCourseWidget()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
