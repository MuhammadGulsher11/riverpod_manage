
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_manage/favourite_app/favourite_states.dart';
import 'package:riverpod_manage/favourite_app/item1.dart';

final favouriteProvider = StateNotifierProvider<FavouriteNotifier,FavouriteStates>((ref){
  return FavouriteNotifier();
});

class FavouriteNotifier extends StateNotifier<FavouriteStates>{
  FavouriteNotifier():super(FavouriteStates(allItems: [], filteredItems: [], search: ''));

  void addItems(){
    List<Item1> item = [
      Item1(name: 'Mercedes', id: '1', favourite: true),
      Item1(name: 'Google', id: '2', favourite: false),
      Item1(name: 'Iphone 13', id: '3', favourite: true),
      Item1(name:' Macbook m4 Air', id: '4', favourite: true),
      Item1(name: 'Ipad', id: '5', favourite: false),
      Item1(name: 'NASA', id: '6', favourite: false),
    ];
    state = state.copyWith(allItems: item.toList(),filteredItems: item.toList());
  }

  void searchList(String search){

    state = state.copyWith(filteredItems: _filterItems(state.allItems, search));
  }
  void favourite(String search){

    state = state.copyWith(filteredItems: _favouriteItem(state.allItems, search));
  }

  List<Item1> _favouriteItem(List<Item1> items, String option){
    if(option == 'All'){
      return items;
    }
    return items.where((item)=>item.favourite == true).toList();
  }


  List<Item1> _filterItems(List<Item1> items, String search){
    if(search.isEmpty){
      return items;
    }
    return items.where((item)=>item.name.toLowerCase().contains(search.toLowerCase())).toList();
  }


}
