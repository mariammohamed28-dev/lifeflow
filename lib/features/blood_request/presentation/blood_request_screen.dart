import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/features/blood_request/presentation/data/blood_request_repo_impl.dart';
import 'package:lifeflow/features/blood_request/presentation/logic/cubit/blood_request_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/features/blood_request/presentation/widgets/app_bar.dart';
import 'package:lifeflow/features/blood_request/presentation/widgets/blood_request_body.dart';

class BloodRequestScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const BloodRequestScreen({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => BloodRequestCubit(
            BloodRequestRepoImpl(FirebaseFirestore.instance),
          )..getBloodRequests(),
      child: _BloodRequestView(onBack: onBack),
    );
  }
}

class _BloodRequestView extends StatelessWidget {
  final VoidCallback? onBack;

  const _BloodRequestView({this.onBack});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor:
            context.isDark ? context.backgroundColor : const Color(0xFFF7F8FA),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBarBloodRequest(onBack: onBack),
              verticalSpace(20.h),
              const Expanded(child: BloodRequestBody()),
            ],
          ),
        ),
      ),
    );
  }
}
