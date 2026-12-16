import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lifeflow/core/helpers/spacing.dart';
import 'package:lifeflow/core/models/account_access.dart';
import 'package:lifeflow/core/services/account_access_service.dart';
import 'package:material_ui/material_ui.dart';

class AccountAccessGate extends StatefulWidget {
  final String uid;

  final Widget Function(BuildContext context, AccountAccess access) builder;

  const AccountAccessGate({
    super.key,
    required this.uid,
    required this.builder,
  });

  @override
  State<AccountAccessGate> createState() => _AccountAccessGateState();
}

class _AccountAccessGateState extends State<AccountAccessGate> {
  late Stream<AccountAccess?> _accessStream;

  @override
  void initState() {
    super.initState();
    _loadAccess();
  }

  void _loadAccess() {
    _accessStream = AccountAccessService(
      firestore: FirebaseFirestore.instance,
    ).watchAccess(widget.uid);
  }

  @override
  void didUpdateWidget(AccountAccessGate oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.uid != widget.uid) {
      _loadAccess();
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AccountAccess?>(
      key: ValueKey(widget.uid),
      stream: _accessStream,

      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Unable to load account access'),

                  verticalSpace(12.h),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _loadAccess();
                      });
                    },
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting ||
            !snapshot.hasData) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  verticalSpace(12.h),

                  Text('Checking account access...'),
                ],
              ),
            ),
          );
        }

        return widget.builder(context, snapshot.data!);
      },
    );
  }
}
