import 'package:riverpod_manage/favourite_app/item1.dart';

class FavouriteStates{
  final List<Item1> allItems;
  final List<Item1> filteredItems;
  String search;

  FavouriteStates({required this.allItems,required this.filteredItems,required this.search});

  FavouriteStates copyWith({
    String? search,
    List<Item1>? allItems,
    List<Item1>? filteredItems,
}){
    return FavouriteStates(
        allItems: allItems ?? this.allItems,
        filteredItems: filteredItems ?? this.filteredItems,
      search: search ??this.search,
    );
  }


}