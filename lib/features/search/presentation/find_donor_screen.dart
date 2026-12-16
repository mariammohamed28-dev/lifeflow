import 'package:lifeflow/features/search/presentation/widgets/search_body.dart';
import 'package:material_ui/material_ui.dart';

class FindDonorScreen extends StatelessWidget {
  const FindDonorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Text('Search Requests'), centerTitle: true),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: SearchBody(),
        ),
      ),
    );
  }
}
