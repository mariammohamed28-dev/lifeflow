// ignore_for_file: public_member_api_docs, sort_constructors_first, unused_field
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/features/faq/data/faq_data_model.dart';

class FaqBody extends StatelessWidget {
  final String searchQuery;
  const FaqBody({super.key, required this.searchQuery});

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = searchQuery.trim().toLowerCase();
    final filteredFaqs =
        faqData.where((faq) {
          final question = faq.question.toLowerCase();
          final answer = faq.answer.toLowerCase();
          final category = faq.category.toLowerCase();

          return question.contains(normalizedQuery) ||
              answer.contains(normalizedQuery) ||
              category.contains(normalizedQuery);
        }).toList();
    if (filteredFaqs.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.separated(
      padding: EdgeInsets.only(bottom: 20.h),
      itemCount: filteredFaqs.length,
      separatorBuilder: (context, index) {
        return const Divider(height: 1, thickness: 1, color: Colors.grey);
      },
      itemBuilder: (context, index) {
        final faq = filteredFaqs[index];
        return ExpansionTile(
          key: PageStorageKey('${faq.category}_${faq.question}'),
          tilePadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          childrenPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 8.h,
          ),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          title: Text(faq.question, style: TextStyles.font14BlackBold),
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                faq.answer,
                style: TextStyles.font12BlackRegular,
                textAlign: TextAlign.start,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 55.sp, color: Colors.grey),

            SizedBox(height: 16.h),

            Text(
              'No questions found',
              style: TextStyles.font18BlackBold,
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 8.h),

            Text(
              'Try searching with a different keyword.',
              style: TextStyles.font12BlackRegular,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
