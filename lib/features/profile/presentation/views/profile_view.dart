import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/home/presentation/providers/app_bar_provider.dart';

import 'package:app_vcr/features/profile/presentation/widgets/profile_data/profile_data_widget.dart';
import 'package:app_vcr/features/profile/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProfileView extends ConsumerStatefulWidget {
  const ProfileView({Key? key}) : super(key: key);

  @override
  CourseDetailViewState createState() => CourseDetailViewState();
}

class CourseDetailViewState extends ConsumerState<ProfileView>
    with SingleTickerProviderStateMixin {
  // Controlador de tabs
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
    final size = MediaQuery.of(context).size;

    return PopScope(
      child: Column(
        children: [
          SizedBox(height: size.height * 0.03),
          const ProfileAvatarView(),
          SizedBox(height: size.height * 0.01),
          TabBar(
            labelStyle:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
                  'Cuenta',
                ),
              ),
              Tab(
                child: Text(
                  'Seguridad',
                ),
              ),
            ],
          ),
          Expanded(
            child: Container(
              decoration:
                  const BoxDecoration(color: ColorsCustom.backgroundGrey),
              child: TabBarView(
                controller: _tabController,
                children: [ProfileDataWidget(), const SecurityWidget()],
              ),
            ),
          ),
        ],
      ),
      // onWillPop: () async {
      //   _goBranch();
      //   return true;
      // },
      onPopInvokedWithResult:(didPop, result) {
        _goBranch();
      },
    );
  }

  void _goBranch() {
    ref.read(appBarProvider.notifier).update((state) => "Inicio");
  }
}
