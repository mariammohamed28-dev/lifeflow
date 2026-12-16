import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:go_router/go_router.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/features/blood_request/presentation/logic/cubit/blood_request_cubit.dart';
import 'package:lifeflow/features/blood_request/presentation/logic/cubit/blood_request_state.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';
import 'package:material_ui/material_ui.dart';
import 'dart:ui' as ui;

class BloodRequestBody extends StatelessWidget {
  const BloodRequestBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BloodRequestCubit, BloodRequestState>(
      builder: (context, state) {
        if (state is BloodRequestLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: context.primaryColor,
              strokeWidth: 3,
            ),
          );
        }

        if (state is BloodRequestFailure) {
          return _buildErrorState(context, state.errMessage);
        }

        if (state is BloodRequestSuccess) {
          if (state.requests.isEmpty) {
            return _buildEmptyState(context);
          }

          return RefreshIndicator(
            color: context.primaryColor,
            backgroundColor: context.cardColor,

            onRefresh: () {
              return context.read<BloodRequestCubit>().getBloodRequests();
            },

            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),

              padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),

              itemCount: state.requests.length,

              separatorBuilder: (context, index) {
                return verticalSpace(16.h);
              },

              itemBuilder: (context, index) {
                final request = state.requests[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(22.r),

                  onTap: () {
                    context.push(
                      '/bloodRequestDetailsScreen',
                      extra: request.id,
                    );
                  },

                  child: BloodRequestCard(request: request),
                );
              },
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  // ================= Error State =================

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 90.w,
              height: 90.w,

              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.primaryColor.withValues(
                  alpha: context.isDark ? 0.15 : 0.08,
                ),
              ),

              child: Icon(
                Icons.error_outline_rounded,
                color: context.primaryColor,
                size: 44.sp,
              ),
            ),

            verticalSpace(20.h),

            Text(
              'Unable to load requests',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19.sp,
                fontWeight: FontWeight.w700,
                color: context.textColor,
              ),
            ),

            verticalSpace(8.h),

            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                height: 1.5,
                color: context.secondaryTextColor,
              ),
            ),

            verticalSpace(24.h),

            ElevatedButton.icon(
              onPressed: () {
                context.read<BloodRequestCubit>().getBloodRequests();
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: context.primaryColor,
                foregroundColor: context.onPrimaryColor,
                elevation: 0,

                padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 13.h),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),

              icon: Icon(Icons.refresh_rounded, size: 20.sp),

              label: Text(
                'Try Again',
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= Empty State =================

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100.w,
              height: 100.w,

              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.primaryColor.withValues(
                  alpha: context.isDark ? 0.15 : 0.08,
                ),
              ),

              child: Icon(
                Icons.bloodtype_outlined,
                size: 50.sp,
                color: context.primaryColor,
              ),
            ),

            verticalSpace(22.h),

            Text(
              'No Blood Requests',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: context.textColor,
              ),
            ),

            verticalSpace(10.h),

            Text(
              'No blood requests are available at the moment.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                height: 1.5,
                color: context.secondaryTextColor,
              ),
            ),

            verticalSpace(24.h),

            OutlinedButton.icon(
              onPressed: () {
                context.read<BloodRequestCubit>().getBloodRequests();
              },

              style: OutlinedButton.styleFrom(
                foregroundColor: context.primaryColor,

                side: BorderSide(color: context.primaryColor),

                padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 13.h),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),

              icon: Icon(Icons.refresh_rounded, size: 20.sp),

              label: Text(
                'Refresh',
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= Blood Request Card =================

class BloodRequestCard extends StatelessWidget {
  final BloodRequestModel request;

  const BloodRequestCard({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    final urgencyLevel = _getUrgencyLevel();

    return Container(
      width: double.infinity,

      padding: EdgeInsets.all(16.w),

      decoration: BoxDecoration(
        color: context.cardColor,

        borderRadius: BorderRadius.circular(22.r),

        border: Border.all(
          color: context.isDark ? context.borderColor : const Color(0xFFF0F0F0),
          width: 0.8,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: context.isDark ? 0.18 : 0.055,
            ),
            blurRadius: 22,
            spreadRadius: 0,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Blood Type + Hospital Name + Units + Urgency

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildBloodType(context),

              horizontalSpace(14.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.hospitalName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: context.textColor,
                        height: 1.25,
                        letterSpacing: -0.3,
                      ),
                    ),

                    verticalSpace(10.h),

                    SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,

                        spacing: 8.w,
                        runSpacing: 8.h,

                        children: [
                          _buildNumberOfUnits(context),

                          if (urgencyLevel.isNotEmpty)
                            _buildUrgencyLevel(context, urgencyLevel),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          verticalSpace(18.h),

          // Location
          _buildInfoRow(
            context: context,
            icon: Icons.location_on_outlined,
            value: request.location,
          ),

          verticalSpace(10.h),

          // Date & Time
          _buildInfoRow(
            context: context,
            icon: Icons.calendar_month_outlined,
            value: _formatDateTime(request.date),
          ),

          // Notes
          if (request.notes.trim().isNotEmpty) ...[
            verticalSpace(16.h),

            Divider(
              height: 1,
              thickness: 0.8,
              color: context.borderColor.withValues(alpha: 0.65),
            ),

            verticalSpace(14.h),

            _buildNotes(context),
          ],
        ],
      ),
    );
  }

  // ================= Format Date & Time =================

  String _formatDateTime(String date) {
    final value = date.trim();

    if (value.isEmpty) {
      return 'Date unavailable';
    }

    DateTime? parsedDate = DateTime.tryParse(value);

    if (parsedDate == null) {
      final formats = [
        'yyyy-MM-dd HH:mm',
        'yyyy-MM-dd hh:mm a',
        'dd/MM/yyyy HH:mm',
        'dd/MM/yyyy hh:mm a',
        'dd-MM-yyyy HH:mm',
        'dd-MM-yyyy hh:mm a',
        'dd MMM yyyy hh:mm a',
      ];

      for (final format in formats) {
        try {
          parsedDate = DateFormat(format, 'en_US').parseStrict(value);

          break;
        } on FormatException {
          continue;
        }
      }
    }

    if (parsedDate == null) {
      return value;
    }

    final localDate = parsedDate.toLocal();

    final formattedDate = DateFormat('dd MMM yyyy', 'en_US').format(localDate);

    final formattedTime = DateFormat('h:mm a', 'en_US').format(localDate);

    return '$formattedDate  •  $formattedTime';
  }

  // ================= Get Urgency Level =================

  String _getUrgencyLevel() {
    final data = request.toMap();

    final value = data['urgencyLevel'] ?? data['urgency'];

    if (value == null) {
      return '';
    }

    if (value is Enum) {
      return value.name;
    }

    if (value is String) {
      return value.trim();
    }

    return '';
  }

  // ================= Blood Type =================

  Widget _buildBloodType(BuildContext context) {
    return Container(
      width: 78.w,
      height: 78.w,

      clipBehavior: Clip.antiAlias,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19.r),

        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,

          colors:
              context.isDark
                  ? const [Color(0xFF482429), Color(0xFF321B1F)]
                  : const [Color(0xFFFFE1E6), Color(0xFFFFF0F2)],
        ),
      ),

      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _BloodWavePainter(color: context.primaryColor),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 7.w),

            child: FittedBox(
              fit: BoxFit.scaleDown,

              child: Text(
                request.bloodType,

                textDirection: ui.TextDirection.ltr,
                style: TextStyle(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w800,
                  color: context.primaryColor,
                  letterSpacing: -1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= Number Of Units =================

  Widget _buildNumberOfUnits(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.bloodtype_outlined,
          size: 21.sp,
          color: context.secondaryTextColor,
        ),

        horizontalSpace(5.w),

        Text(
          '${request.numberOfUnits} '
          '${request.numberOfUnits == 1 ? 'unit' : 'units'}',

          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: context.secondaryTextColor,
          ),
        ),
      ],
    );
  }

  // ================= Urgency Level =================

  Widget _buildUrgencyLevel(BuildContext context, String urgencyLevel) {
    final level = urgencyLevel.trim().toLowerCase();

    final Color textColor;
    final Color backgroundColor;

    switch (level) {
      case 'critical':
      case 'emergency':
        textColor =
            context.isDark ? const Color(0xFFFF8585) : const Color(0xFFB91C1C);

        backgroundColor =
            context.isDark ? const Color(0xFF492329) : const Color(0xFFFFE1E5);

        break;

      case 'urgent':
        textColor =
            context.isDark ? const Color(0xFFFF8585) : const Color(0xFFD20C0C);

        backgroundColor =
            context.isDark ? const Color(0xFF442326) : const Color(0xFFFFE5E9);

        break;

      case 'normal':
        textColor =
            context.isDark ? const Color(0xFF5EEAD4) : const Color(0xFF007F75);

        backgroundColor =
            context.isDark ? const Color(0xFF163B37) : const Color(0xFFE0F7F5);

        break;

      case 'high':
        textColor =
            context.isDark ? const Color(0xFFFFBA68) : const Color(0xFFB45309);

        backgroundColor =
            context.isDark ? const Color(0xFF432D18) : const Color(0xFFFFF0DE);

        break;

      default:
        textColor = context.secondaryTextColor;
        backgroundColor = context.inputColor;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 6.h),

      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(30.r),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7.w,
            height: 7.w,

            decoration: BoxDecoration(color: textColor, shape: BoxShape.circle),
          ),

          horizontalSpace(6.w),

          Flexible(
            child: Text(
              level[0].toUpperCase() + level.substring(1),

              style: TextStyle(
                color: textColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= Location & Date =================

  Widget _buildInfoRow({
    required BuildContext context,
    required IconData icon,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20.sp, color: context.primaryColor),

        horizontalSpace(10.w),

        Expanded(
          child: Text(
            value,

            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: context.textColor,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  // ================= Notes =================

  Widget _buildNotes(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.notes_rounded, size: 20.sp, color: context.primaryColor),

        horizontalSpace(10.w),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Notes',

                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: context.textColor,
                ),
              ),

              verticalSpace(4.h),

              Text(
                request.notes,

                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  color: context.secondaryTextColor,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ================= Blood Wave Painter =================

class _BloodWavePainter extends CustomPainter {
  final Color color;

  const _BloodWavePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final firstPaint =
        Paint()
          ..color = color.withValues(alpha: 0.07)
          ..style = PaintingStyle.fill;

    final secondPaint =
        Paint()
          ..color = color.withValues(alpha: 0.10)
          ..style = PaintingStyle.fill;

    final firstWave =
        Path()
          ..moveTo(0, size.height * 0.72)
          ..cubicTo(
            size.width * 0.30,
            size.height * 0.58,
            size.width * 0.65,
            size.height * 0.97,
            size.width,
            size.height * 0.76,
          )
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();

    canvas.drawPath(firstWave, firstPaint);

    final secondWave =
        Path()
          ..moveTo(0, size.height * 0.82)
          ..cubicTo(
            size.width * 0.35,
            size.height * 1.02,
            size.width * 0.65,
            size.height * 0.65,
            size.width,
            size.height * 0.86,
          )
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();

    canvas.drawPath(secondWave, secondPaint);
  }

  @override
  bool shouldRepaint(covariant _BloodWavePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
