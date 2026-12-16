import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lifeflow/core/theming/styles.dart';
import 'package:lifeflow/core/theming/theme_extension.dart';
import 'package:lifeflow/features/create_request/data/create_request_model.dart';
import 'package:material_ui/material_ui.dart';

import 'blood_request_details_screen.dart';
import 'widgets/blood_request_top_bar.dart';

class BloodRequestDetailsLoader extends StatefulWidget {
  final String requestId;

  const BloodRequestDetailsLoader({super.key, required this.requestId});

  @override
  State<BloodRequestDetailsLoader> createState() =>
      _BloodRequestDetailsLoaderState();
}

class _BloodRequestDetailsLoaderState extends State<BloodRequestDetailsLoader> {
  late Future<BloodRequestModel?> _requestFuture;

  @override
  void initState() {
    super.initState();
    _requestFuture = _getBloodRequest();
  }

  @override
  void didUpdateWidget(covariant BloodRequestDetailsLoader oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.requestId != widget.requestId) {
      _requestFuture = _getBloodRequest();
    }
  }

  Future<BloodRequestModel?> _getBloodRequest() async {
    final document =
        await FirebaseFirestore.instance
            .collection('requests')
            .doc(widget.requestId)
            .get();

    final data = document.data();

    if (!document.exists || data == null) {
      return null;
    }

    return BloodRequestModel.fromJson(data, document.id);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<BloodRequestModel?>(
      future: _requestFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: context.backgroundColor,
            appBar: const BloodRequestTopBar(),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return _buildMessageScreen(
            'Unable to load blood request.',
            showRetry: true,
          );
        }

        final request = snapshot.data;

        if (request == null) {
          return _buildMessageScreen('Blood request is unavailable.');
        }

        return BloodRequestDetailsScreen(request: request);
      },
    );
  }

  Widget _buildMessageScreen(String message, {bool showRetry = false}) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: context.backgroundColor,
      appBar: const BloodRequestTopBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyles.font12GreyRegular.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),

              if (showRetry) ...[
                const SizedBox(height: 12),

                TextButton(
                  onPressed: () {
                    setState(() {
                      _requestFuture = _getBloodRequest();
                    });
                  },
                  child: Text('Try again', style: TextStyles.font18DarkRedBold),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
