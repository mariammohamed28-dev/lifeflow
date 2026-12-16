// ignore_for_file: unused_local_variable, unnecessary_cast

import 'package:lifeflow/features/search/presentation/widgets/search_results.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/features/search/logic/cubit/search_cubit.dart';

class SearchBody extends StatefulWidget {
  const SearchBody({super.key});

  @override
  State<SearchBody> createState() => _SearchBodyState();
}

class _SearchBodyState extends State<SearchBody> {
  late final TextEditingController searchController;
  @override
  void initState() {
    super.initState();

    searchController = TextEditingController();
  }

  @override
  void dispose() {
    searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: searchController,
          textCapitalization: TextCapitalization.characters,

          onChanged: (query) {
            context.read<SearchCubit>().searchBloodType(query);
          },

          decoration: InputDecoration(
            hintText: 'Search by blood type (e.g. A+, O-)',

            prefixIcon: const Icon(Icons.search),

            suffixIcon: IconButton(
              onPressed: () {
                searchController.clear();
                context.read<SearchCubit>().clearSearch();
              },
              icon: const Icon(Icons.clear),
            ),
          ),
        ),
        const SearchResults(),
      ],
    );
  }
}
