// ignore_for_file: unused_local_variable

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/core/models/account_access.dart';
import 'package:lifeflow/core/theming/colors.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';
import 'package:lifeflow/features/home/logic/cubit/home_cubit.dart';
import 'package:lifeflow/features/home/logic/cubit/home_state.dart';
import 'package:lifeflow/features/home/presentation/widgets/home_quick_actions.dart';
import 'package:lifeflow/features/home/presentation/widgets/latest_blood_requests.dart';
import 'package:lifeflow/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:lifeflow/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:lifeflow/features/notifications/logic/notifications_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/features/home/presentation/widgets/blood_type.dart';
import 'package:lifeflow/features/home/presentation/widgets/home_top_bar.dart';
import 'package:lifeflow/features/home/presentation/widgets/lifeflow_container.dart';
import 'package:lifeflow/features/home/presentation/widgets/drawer/home_drawer.dart';
import 'package:lifeflow/features/search/presentation/widgets/search_body.dart';

class HomeScreen extends StatelessWidget {
  final AccountAccess access;

  final String userName;

  final VoidCallback? onExploreRequestsTap;
  final VoidCallback? onFindDonorsTap;
  final VoidCallback? onBloodBanksTap;
  final VoidCallback? onHospitalsTap;
  final VoidCallback? onDonationGuideTap;
  final VoidCallback? onSeeAllRequestsTap;

  final VoidCallback? onCreateRequestTap;
  final VoidCallback? onOrganizationsTap;

  final ValueChanged<BloodRequestModel>? onRequestTap;

  const HomeScreen({
    super.key,
    required this.access,
    this.userName = 'LifeFlow User',
    this.onExploreRequestsTap,
    this.onFindDonorsTap,
    this.onBloodBanksTap,
    this.onHospitalsTap,
    this.onDonationGuideTap,
    this.onSeeAllRequestsTap,
    this.onCreateRequestTap,
    this.onOrganizationsTap,
    this.onRequestTap,
  });

  @override
  Widget build(BuildContext context) {
    final canManageRequests = access.canManageRequests;
    final user = FirebaseAuth.instance.currentUser;
    final displayName =
        access.organizationName ?? user?.displayName ?? userName;

    return Scaffold(
      backgroundColor: HomeColors.background(context),

      drawer: const HomeDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocProvider(
                create:
                    (context) => NotificationsCubit(
                      NotificationsRepositoryImpl(
                        NotificationsRemoteDataSource(
                          FirebaseFirestore.instance,
                        ),
                      ),
                    )..watchNotifications(),

                child: HomeTopBar(
                  userName: userName,
                  showVerifiedBadge: access.isVerifiedInstitution,
                ),
              ),
              verticalSpace(16.h),
              const SearchBody(),
              verticalSpace(16.h),
              LifeFlowContainer(
                title:
                    access.canCreateRequest
                        ? 'Connect donors.\nSave lives.'
                        : 'Give blood.\nGive hope.',

                subtitle:
                    access.canCreateRequest
                        ? 'INSTITUTION DASHBOARD'
                        : 'EVERY DROP MATTERS',

                buttonText:
                    access.canCreateRequest
                        ? 'Create Blood Request'
                        : 'Explore Requests',

                icon:
                    access.canCreateRequest
                        ? Icons.local_hospital_outlined
                        : Icons.water_drop_rounded,

                onExploreTap:
                    access.canCreateRequest
                        ? onCreateRequestTap
                        : onExploreRequestsTap,
              ),
              verticalSpace(16.h),
              const BloodTypeCard(),
              verticalSpace(16.h),
              HomeQuickActions(
                canManageRequests: canManageRequests,

                canFindDonors: access.canFindDonors,

                canCreateRequest: access.canCreateRequest,

                onCreateRequestTap: onCreateRequestTap,

                onOrganizationsTap: onOrganizationsTap,

                onFindDonorsTap: onFindDonorsTap,

                onBloodBanksTap: onBloodBanksTap,

                onHospitalsTap: onHospitalsTap,

                onDonationGuideTap: onDonationGuideTap,
              ),
              verticalSpace(16.h),
              BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state is HomeLoading || state is HomeInitial) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is HomeFailure) {
                    return Center(
                      child: TextButton(
                        onPressed: () {
                          if (canManageRequests && user == null) {
                            return;
                          }
                          context.read<HomeCubit>().getBloodRequests(
                            createdBy: canManageRequests ? user?.uid : null,
                          );
                        },

                        child: const Text('Unable to load requests. Try again'),
                      ),
                    );
                  }

                  if (state is HomeSuccess) {
                    return LatestBloodRequests(
                      title:
                          canManageRequests
                              ? 'My Latest Requests'
                              : 'Latest Blood Requests',

                      requests: state.requests,

                      onSeeAllTap:
                          canManageRequests ? null : onSeeAllRequestsTap,

                      onRequestTap: onRequestTap,
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
