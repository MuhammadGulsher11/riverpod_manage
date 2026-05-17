
// Item1 item1 = Item1(name: 'Gulsher', id: '1', favourite: false);
// final name = item1.copyWith(name: 'Khan');

class Item1 {
  String name;
  String id;
  final bool favourite;

  Item1({required this.name, required this.id,required this.favourite});

  Item1 copyWith({
    String? name,
    String? id,
    bool? favourite,
}){
    return Item1(name: name ?? this.name,
        id: id ?? this.id,
        favourite: favourite ?? this.favourite);
  }



}