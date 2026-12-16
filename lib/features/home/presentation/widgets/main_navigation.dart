import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lifeflow/core/enums/navigation_tab.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/models/account_access.dart';
import 'package:lifeflow/core/services/firebase_messaging_service.dart';
import 'package:lifeflow/core/services/service_locator.dart';
import 'package:lifeflow/features/profile/presentation/profile_screen.dart';
import 'package:lifeflow/features/search/logic/cubit/search_cubit.dart';
import 'package:lifeflow/features/search/presentation/find_donor_screen.dart';
import 'package:lifeflow/features/search/presentation/widgets/search_body.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/features/blood_request/presentation/blood_request_screen.dart';
import 'package:lifeflow/features/home/logic/cubit/home_cubit.dart';
import 'package:lifeflow/features/home/presentation/home_screen.dart';
import 'package:lifeflow/core/services/notification_handler.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';

class MainNavigationScreen extends StatefulWidget {
  final AccountAccess access;

  const MainNavigationScreen({super.key, required this.access});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  final PersistentTabController _controller = PersistentTabController(
    initialIndex: 0,
  );

  static const double _navBarHeight = 54.0;
  static const double _iconSize = 22.0;
  static const double _fontSize = 10.0;

  List<NavigationTab> get _tabs => [
    NavigationTab.home,

    NavigationTab.findDonors,

    if (widget.access.canManageRequests)
      NavigationTab.bloodRequests
    else
      NavigationTab.profile,
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      initializeNotifications();
    });
  }

  Future<void> initializeNotifications() async {
    const useEmulators =
        kDebugMode &&
        bool.fromEnvironment('USE_FIREBASE_EMULATORS', defaultValue: false);

    if (useEmulators) {
      return;
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      NotificationHandler.instance.clearSession();

      return;
    }

    if (!widget.access.isUser) {
      NotificationHandler.instance.clearSession();
    }

    try {
      final userDocument = await FirebaseFirestore.instance
          .collection('account_access')
          .doc(user.uid)
          .get(const GetOptions(source: Source.server));

      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) {
        return;
      }

      final data = userDocument.data();

      final confirmedAccess =
          data == null ? const AccountAccess() : AccountAccess.fromJson(data);

      if (widget.access.isUser && confirmedAccess.isUser) {
        NotificationHandler.instance.markSessionReady(role: 'user');

        await FirebaseMessagingService.instance.subscribeUser();

        debugPrint('Notification subscription checked.');
      } else {
        NotificationHandler.instance.clearSession();

        await FirebaseMessagingService.instance.unsubscribeUser();

        debugPrint('User is not subscribed to notifications.');
      }
    } catch (error) {
      if (mounted && FirebaseAuth.instance.currentUser?.uid == user.uid) {
        NotificationHandler.instance.clearSession();
      }

      debugPrint('Initialize Notifications Error: $error');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView.custom(
      context,
      key: ValueKey(widget.access.canManageRequests),
      screens: _buildScreens(),
      itemCount: _tabs.length,
      controller: _controller,
      navBarHeight: _navBarHeight,
      backgroundColor: context.cardColor,
      stateManagement: true,
      customWidget: _buildNavigationBar(),
    );
  }

  List<CustomNavBarScreen> _buildScreens() {
    return [
      CustomNavBarScreen(screen: _buildHomeScreen()),

      CustomNavBarScreen(screen: _buildSearchScreen()),

      if (widget.access.canManageRequests)
        CustomNavBarScreen(
          screen: BloodRequestScreen(
            onBack: () {
              _controller.index = 0;
            },
          ),
        )
      else
        const CustomNavBarScreen(screen: ProfileScreen()),
    ];
  }

  void _selectTab(NavigationTab tab) {
    final index = _tabs.indexOf(tab);

    if (index == -1 && tab == NavigationTab.bloodRequests) {
      context.push('/bloodRequestScreen');
      return;
    }

    if (index != -1 && _controller.index != index) {
      _controller.index = index;
    }
  }

  Widget _buildHomeScreen() {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>(
          create:
              (context) =>
                  getIt<HomeCubit>()..getBloodRequests(
                    createdBy:
                        widget.access.canManageRequests
                            ? FirebaseAuth.instance.currentUser?.uid
                            : null,
                  ),
        ),

        BlocProvider<SearchCubit>(create: (context) => getIt<SearchCubit>()),
      ],
      child: Builder(
        builder:
            (homeContext) => HomeScreen(
              access: widget.access,

              onFindDonorsTap:
                  widget.access.canFindDonors
                      ? () {
                        _selectTab(NavigationTab.findDonors);
                      }
                      : null,

              onExploreRequestsTap: () {
                _selectTab(NavigationTab.bloodRequests);
              },

              onSeeAllRequestsTap: () {
                _selectTab(NavigationTab.bloodRequests);
              },

              onCreateRequestTap:
                  widget.access.canCreateRequest
                      ? () async {
                        await context.push('/createRequestScreen');

                        if (!homeContext.mounted) return;

                        final uid = FirebaseAuth.instance.currentUser?.uid;

                        if (uid == null) return;

                        await homeContext.read<HomeCubit>().getBloodRequests(
                          createdBy: uid,
                        );
                      }
                      : null,

              onBloodBanksTap: () {
                context.push('/bloodDonateOrganizationScreen');
              },

              onDonationGuideTap: () {
                context.push('/compatibilityScreen');
              },

              onOrganizationsTap: () {
                context.push('/ambulanceScreen');
              },

              onRequestTap: (request) {
                context.push('/bloodRequestDetailsScreen', extra: request.id);
              },
            ),
      ),
    );
  }

  Widget _buildSearchScreen() {
    return BlocProvider<SearchCubit>(
      create: (context) => getIt<SearchCubit>(),
      child:
          widget.access.canFindDonors
              ? const FindDonorScreen()
              : Scaffold(
                appBar: AppBar(title: const Text('Search'), centerTitle: true),
                body: const SafeArea(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16),
                    child: SearchBody(),
                  ),
                ),
              ),
    );
  }

  Widget _buildNavigationBar() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Material(
          color: context.isDark ? context.cardColor : ColorsManager.offWhite,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          clipBehavior: Clip.antiAlias,
          child: Container(
            width: double.infinity,
            height: _navBarHeight,
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: context.borderColor, width: 0.8),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Home
                _buildNavItem(
                  context: context,
                  index: _tabs.indexOf(NavigationTab.home),
                  title: 'Home',
                  activeIcon: 'assets/svgs/Home-active.svg',
                  inactiveIcon: 'assets/svgs/Home.svg',
                ),

                // Search
                _buildNavItem(
                  context: context,
                  index: _tabs.indexOf(NavigationTab.findDonors),
                  title: 'Search',
                  activeIcon: 'assets/svgs/search-active.svg',
                  inactiveIcon: 'assets/svgs/search.svg',
                ),

                // Hospital & Blood Bank
                if (_tabs.contains(NavigationTab.bloodRequests))
                  _buildNavItem(
                    context: context,
                    index: _tabs.indexOf(NavigationTab.bloodRequests),
                    title: 'Blood Requests',
                    materialIcon: Icons.assignment_outlined,
                  )
                // User
                else
                  _buildNavItem(
                    context: context,
                    index: _tabs.indexOf(NavigationTab.profile),
                    title: 'Profile',
                    activeIcon: 'assets/svgs/Profile-active.svg',
                    inactiveIcon: 'assets/svgs/Profile.svg',
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required int index,
    required String title,
    String? activeIcon,
    String? inactiveIcon,
    IconData? materialIcon,
  }) {
    final bool isSelected = _controller.index == index;

    final Color itemColor =
        isSelected ? context.primaryColor : context.secondaryTextColor;

    return Expanded(
      child: Semantics(
        button: true,
        selected: isSelected,
        child: InkWell(
          onTap: () {
            if (_controller.index != index) {
              _controller.index = index;
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: _iconSize,
                  height: _iconSize,
                  child:
                      materialIcon != null
                          ? Icon(
                            materialIcon,
                            size: _iconSize,
                            color: itemColor,
                          )
                          : SvgPicture.asset(
                            isSelected ? activeIcon! : inactiveIcon!,
                            width: _iconSize,
                            height: _iconSize,
                            fit: BoxFit.contain,
                            colorFilter: ColorFilter.mode(
                              itemColor,
                              BlendMode.srcIn,
                            ),
                          ),
                ),

                verticalSpace(3.h),

                Flexible(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: _fontSize,
                      color: itemColor,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
