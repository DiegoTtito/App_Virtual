import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/presentation/providers/auth_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_openpay_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/user/presentation/providers/user_data_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:carbon_icons/carbon_icons.dart';

final selectedBilleteraProvider = StateProvider<bool>((ref) => false);

class MarketplaceCourseDetailView extends ConsumerStatefulWidget {
  const MarketplaceCourseDetailView({Key? key, required this.course})
    : super(key: key);
  final dynamic course;

  @override
  MarketplaceCourseDetailViewState createState() =>
      MarketplaceCourseDetailViewState();
}

class MarketplaceCourseDetailViewState
    extends ConsumerState<MarketplaceCourseDetailView>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    final courseId = widget.course!.id.toString();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(courseDetailsProvider.notifier).getDetailsCourses(courseId);
      ref.read(courseTemaryProvider.notifier).getTemary(courseId);
    });
  }

  @override
  void dispose() {
    ref.read(courseDetailsProvider.notifier).cleanState();
    ref.read(courseTemaryProvider.notifier).cleanStateTemary();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final coursedetails = ref.watch(courseDetailsProvider);
    final user = ref.watch(authProvider).user;
    final temary = ref.watch(courseTemaryProvider);

    if (coursedetails.isLoadingCoursesDetails) {
      return const Center(child: CircularProgressIndicator());
    }
    if (coursedetails.course == null) {
      return const Center(child: Text('No se encontró el curso'));
    }
    if (temary.isLoadingTemary) {
      return const Center(child: CircularProgressIndicator());
    }

    final coursePrice = coursedetails.course!.priceWithDiscount;
    final isFreeCourse = coursePrice == 0.0;
    final courseId = coursedetails.course!.id;
    final userId = user?.id;

    return SingleChildScrollView(
      child: Column(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4.0),
                      child: Image.network(
                        coursedetails.course!.urlPortada,
                        height: size.height * 0.19,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          }

                          return const SizedBox(
                            height: 60,
                            child: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.black,
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: Container(
                              height: size.height * 0.15,
                              decoration: const BoxDecoration(
                                color: ColorsCustom.backgroundGrey,
                              ),
                              child: const Icon(
                                Icons.image_not_supported_rounded,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          Padding(
            padding: const EdgeInsets.only(left: 13.0),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                coursedetails.course?.title ?? '',
                style: titleCourseDetailStyle(),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.015),
          Padding(
            padding: const EdgeInsets.only(left: 13.0),
            child: Row(
              children: [
                const Icon(CarbonIcons.skill_level),
                const Text(' Nivel: ', style: TextStyle(color: Colors.grey)),
                Text(coursedetails.course?.courseLevelId.toString() ?? 'bajo'),
              ],
            ),
          ),
          SizedBox(height: size.height * 0.015),
          Padding(
            padding: const EdgeInsets.only(left: 13.0),
            child: Row(
              children: [
                const Icon(CarbonIcons.category),
                const Text(
                  ' Categoría: ',
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  coursedetails.course?.idCategories.toString() ?? 'Desarrallo',
                ),
              ],
            ),
          ),
          SizedBox(height: size.height * 0.015),
          Padding(
            padding: const EdgeInsets.only(left: 13.0),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                'Información general',
                style: titleCourseDetailStyle(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: size.height * 0.02),
                  SizedBox(height: size.height * 0.02),
                  CustomExpandableCardWidget(
                    title: 'Descripción',
                    body: Text(
                      coursedetails.course?.description ?? 'Proximamente...',
                    ),
                    backgroundCard: ColorsCustom.backgroundGrey,
                  ),
                  SizedBox(height: size.height * 0.01),
                  CustomExpandableCardWidget(
                    title: 'Acerca del curso',
                    body: Text(
                      coursedetails.course?.courseAbout ?? 'Proximamente...',
                    ),
                    backgroundCard: ColorsCustom.backgroundGrey,
                  ),
                  SizedBox(height: size.height * 0.01),
                  CustomExpandableCardWidget(
                    backgroundCard: ColorsCustom.backgroundGrey,
                    title: 'Lo que aprenderás',
                    body: Text(
                      coursedetails.course?.willLearn ?? 'Proximamente...',
                    ),
                  ),
                  SizedBox(height: size.height * 0.01),
                  CustomExpandableCardWidget(
                    backgroundCard: ColorsCustom.backgroundGrey,
                    title: 'Conocimientos previos',
                    body: Text(
                      coursedetails.course?.prevKnowledge ?? 'Proximamente...',
                    ),
                  ),
                  SizedBox(height: size.height * 0.01),
                  CustomExpandableCardWidget(
                    backgroundCard: ColorsCustom.backgroundGrey,
                    title: '¿A quién está dirigido?',
                    body: Text(
                      coursedetails.course?.courseFor ?? 'Proximamente...',
                    ),
                  ),
                  SizedBox(height: size.height * 0.02),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Temario del curso',
                      style: titleCourseDetailStyle(),
                    ),
                  ),
                  SizedBox(height: size.height * 0.02),
                  if (temary.temary != null &&
                      temary.temary!.modules.isNotEmpty)
                    SizedBox(
                      height:
                          temary.temary!.modules.isEmpty
                              ? size.height * 0.1
                              : temary.temary!.modules.length * 100.0,
                      child:
                          temary.isLoadingTemary
                              ? const Center(child: CircularProgressIndicator())
                              : TemaryBoxWidget(
                                colorExpandable: ColorsCustom.backgroundGrey,
                                temary: temary.temary!,
                              ),
                    )
                  else
                    const Center(child: Text('Temario no disponible')),
                ],
              ),
            ),
          ),
          SizedBox(height: size.height * 0.01),
          SizedBox(
            width: size.width * 0.5,
            child: CustomFilledButton(
              radio: 10,
              text: isFreeCourse ? 'Inscribirme gratis' : 'Comprar Ahora',
              buttonColor:
                  isFreeCourse
                      ? ColorsCustom.colorPromolider
                      : ColorsCustom.colorPromolider,
              onPressed: () {
                final currentCourseDetails = ref.read(courseDetailsProvider);
                final currentUser = ref.read(authProvider).user;

                if (currentCourseDetails.course == null ||
                    currentUser == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Error: No se puede obtener la información del usuario o del curso.',
                      ),
                    ),
                  );
                  return;
                }

                // 2. DEFINIR IDS NO NULOS DENTRO DEL CLOSURE
                final finalCourseId = currentCourseDetails.course!.id;
                final finalUserId = currentUser.id;

                if (isFreeCourse) {
                  ref
                      .read(courseOpenPayProvider.notifier)
                      .enrollFreeCourse(
                        courseId: finalCourseId.toString(),
                        userId: finalUserId.toString(),
                      );

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('¡Inscripción gratuita exitosa!'),
                    ),
                  );
                } else {
                  ref.read(selectedBilleteraProvider.notifier).state = false;
                  ref
                      .read(userDataProvider.notifier)
                      .getUserWallet(finalUserId.toString());
                  showModalBottomSheet<void>(
                    context: context,
                    builder: (context) {
                      return PaySheet(
                        courseId: finalCourseId,
                        coursePrice: coursePrice,
                        userId: finalUserId,
                      );
                    },
                  );
                }
              },
            ),
          ),
          SizedBox(height: size.height * 0.01),
        ],
      ),
    );
  }
}

class PaySheet extends ConsumerStatefulWidget {
  final dynamic coursePrice;
  final int courseId;
  final int userId;

  const PaySheet({
    super.key,
    required this.coursePrice,
    required this.courseId,
    required this.userId,
  });
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PaySheetState();
}

class _PaySheetState extends ConsumerState<PaySheet> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final selectedBilletera = ref.watch(selectedBilleteraProvider);
    final userWallet = ref.watch(userDataProvider);
    //final purchaseCourse = ref.watch(coursePurchasedProvider);

    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          height: selectedBilletera ? size.height * 0.45 : size.height * 0.35,
          color: Colors.white,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'MÉTODOS DE PAGO',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: size.height * 0.02),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          fillColor: const Color(0xFFEFEFF0),
                          filled: true,
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 15.0,
                          ),
                        ),
                        value: 'Tarjeta de crédito/débito',
                        items:
                            [
                              'Tarjeta de crédito/débito',
                              'Billetera',
                            ].map<DropdownMenuItem<String>>((String currency) {
                              return DropdownMenuItem<String>(
                                value: currency,
                                child: Text(currency),
                              );
                            }).toList(),
                        onChanged: (value) {
                          if (value == 'Billetera') {
                            ref.read(selectedBilleteraProvider.notifier).state =
                                true;
                          } else {
                            ref.read(selectedBilleteraProvider.notifier).state =
                                false;
                          }
                        },
                      ),
                    ),
                    SizedBox(height: size.height * 0.02),
                  ],
                ),
                selectedBilletera
                    ? Container(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Saldo en la Billetera: ',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 19,
                                  color: Colors.black,
                                ),
                              ),
                              userWallet.isLoadingUserWallet
                                  ? const CircularProgressIndicator()
                                  : Text(
                                    '\$ ${userWallet.wallet.toString()}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 19,
                                      color: Colors.black,
                                    ),
                                  ),
                            ],
                          ),
                          SizedBox(height: size.height * 0.02),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Precio del Curso: ',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                ' \$ ${widget.coursePrice}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                    : Container(),
                SizedBox(height: size.height * 0.02),
                SizedBox(
                  width: size.width * 0.5,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        child: const Text('Salir'),
                        onPressed: () => Navigator.pop(context),
                      ),
                      // purchaseCourse.isLoadingPurchasedCourse
                      //     ? const CircularProgressIndicator()
                      //     :
                      MyPaymentButtonWidget(
                        courseId: widget.courseId.toString(),
                        coursePrice: widget.coursePrice,
                        userId: widget.userId.toString(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class MyPaymentButtonWidget extends ConsumerStatefulWidget {
  final String courseId;
  final double coursePrice;
  final String userId;

  const MyPaymentButtonWidget({
    Key? key,
    required this.courseId,
    required this.coursePrice,
    required this.userId,
  }) : super(key: key);

  // @override
  // _MyPaymentButtonWidgetState createState() => _MyPaymentButtonWidgetState();

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _MyPaymentButtonWidgetState();
}

class _MyPaymentButtonWidgetState extends ConsumerState<MyPaymentButtonWidget> {
  // @override
  // void didUpdateWidget(covariant MyPaymentButtonWidget oldWidget) {
  //   // TODO: implement didUpdateWidget
  //   super.didUpdateWidget(oldWidget);
  //   print("fdsfads");
  // }

  @override
  Widget build(BuildContext context) {
    final courseOpenPay = ref.watch(courseOpenPayProvider);
    final selectedBilletera = ref.watch(selectedBilleteraProvider);
    final userWallet = ref.watch(userDataProvider);
    final purchaseCourse = ref.watch(coursePurchasedProvider);

    return ElevatedButton(
      onPressed:
          courseOpenPay.isLoadingUrl
              ? null
              : () async {
                if (selectedBilletera) {
                  if (userWallet.wallet! >= widget.coursePrice) {
                    print("PUNTO 1");

                    ref
                        .read(coursePurchasedProvider.notifier)
                        .purchaseCourse(widget.courseId, widget.userId)
                        .then((value) {
                          print("PUNTO 2");
                          print(
                            ref.watch(coursePurchasedProvider).purchasedCourse,
                          );
                          ref.watch(coursePurchasedProvider).purchasedCourse
                              ? context.push("/mi-aprendizaje")
                              : showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: const Text(
                                      'Error al comprar',
                                      style: TextStyle(
                                        color: Color.fromARGB(255, 162, 18, 18),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    content: const Text(
                                      'Ocurrió un error al realizar la compra, por favor intenta de nuevo',
                                    ),
                                    actions: <Widget>[
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: const Text(
                                          'Aceptar',
                                          style: TextStyle(
                                            color: Color.fromARGB(
                                              255,
                                              162,
                                              18,
                                              18,
                                            ),
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                        });
                  } else {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text(
                            'Saldo insuficiente',
                            style: TextStyle(
                              color: Color.fromARGB(255, 35, 162, 18),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          content: const Text(
                            'No cuentas con saldo suficiente en tu billetera para realizar la compra',
                          ),
                          actions: <Widget>[
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                'Aceptar',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 35, 162, 18),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  }
                } else {
                  ref
                      .read(courseOpenPayProvider.notifier)
                      .payCourse(widget.courseId.toString(), context);
                }
              },
      child:
          courseOpenPay.isLoadingUrl || purchaseCourse.isLoadingPurchasedCourse
              ? const CircularProgressIndicator()
              : const Text('Comprar'),
    );
  }
}
