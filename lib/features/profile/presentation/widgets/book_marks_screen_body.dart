import 'package:divido/core/theme/styles.dart';
import 'package:divido/features/home/presentation/screens/widgets/property_card.dart';
import 'package:divido/features/profile/presentation/cubits/favorites/favorites_cubit.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookMarksScreenBody extends StatefulWidget {
  const BookMarksScreenBody({super.key});

  @override
  State<BookMarksScreenBody> createState() =>
      _BookMarksScreenBodyState();
}

class _BookMarksScreenBodyState extends State<BookMarksScreenBody> {
  late final FavoritesCubit favoritesCubit;

  @override
  void initState() {
    super.initState();
    favoritesCubit = context.read<FavoritesCubit>();
    favoritesCubit.getSavedProperties();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          return state is FavoritesSuccess
              ? state.properties.isEmpty
                    ? Center(
                        child: Text(
                          S().noSavedProperties,
                          style: font16w500,
                        ),
                      )
                    : ListView.builder(
                        itemCount: state.properties.length,
                        itemBuilder: (context, index) {
                          return PropertyCard(
                            issaved: state.properties[index].isSaved,
                            property: state.properties[index],
                          );
                        },
                      )
              : const SizedBox.shrink();
        },
      ),
    );
  }
}
