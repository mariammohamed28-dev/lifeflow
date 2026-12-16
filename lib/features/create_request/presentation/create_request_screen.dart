import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/extensions.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/create_request/presentation/widgets/create_request_form.dart';

class CreateRequestScreen extends StatelessWidget {
  const CreateRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (context.canPop()) {
                          GoRouter.of(context).pop();
                        } else {
                          customReplacementNavigate(context, "/homeScreen");
                        }
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Create Blood Request',

                        style: TextStyles.font22RedBold,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    horizontalSpace(48),
                  ],
                ),

                verticalSpace(40.h),
                const CreateRequestForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
