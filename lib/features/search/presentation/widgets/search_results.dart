import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/features/search/logic/cubit/search_cubit.dart';
import 'package:lifeflow/features/search/logic/cubit/search_state.dart';
import 'package:material_ui/material_ui.dart';

class SearchResults extends StatelessWidget {
  const SearchResults({super.key});

  String _getValue(
    Map<String, dynamic> data,
    String key, {
    String fallback = 'Not available',
  }) {
    final value = data[key];

    if (value == null || value.toString().trim().isEmpty) {
      return fallback;
    }

    return value.toString();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        if (state is SearchInitial) {
          return const SizedBox.shrink();
        }
        if (state is SearchInvalidQueryState) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Please enter a valid blood type: A+, A-, B+, B-, AB+, AB-, O+, O-.',
              textAlign: TextAlign.center,
            ),
          );
        }
        if (state is SearchLoadingState) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (state is SearchFailureState) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 36),
                const SizedBox(height: 8),
                Text(state.errMessage, textAlign: TextAlign.center),
                TextButton(
                  onPressed: () {
                    // Retry is handled by entering the query again.
                  },
                  child: const Text('Dismiss'),
                ),
              ],
            ),
          );
        }
        if (state is SearchSuccessState) {
          if (state.results.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.search_off, size: 40, color: Colors.grey),
                    SizedBox(height: 8),
                    Text('No matching blood requests found.'),
                  ],
                ),
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Text(
                  '${state.results.length} matching requests found',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: state.results.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final request = state.results[index];

                  final hospitalName = _getValue(request, 'hospitalName');

                  final bloodType = _getValue(request, 'bloodType');

                  final location = _getValue(request, 'location');

                  final date = _getValue(request, 'date');

                  final units = _getValue(request, 'numberOfUnits');

                  final notes = _getValue(request, 'notes', fallback: '');

                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: Text(
                        hospitalName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Blood Type: $bloodType'),
                            Text('Location: $location'),
                            Text('Date: $date'),
                            Text('Units: $units'),

                            if (notes.isNotEmpty) Text('Notes: $notes'),
                          ],
                        ),
                      ),
                      trailing: CircleAvatar(
                        backgroundColor: Colors.red.shade50,
                        child: Text(
                          bloodType,
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
