class PropertyModel {
  final String id;
  final String name;
  final String location;
  final double price;
  final int beds;
  final int baths;
  final int area;
  final String imageUrl;
  final DateTime createAt;

  PropertyModel({
    required this.id,
    required this.name,
    required this.location,
    required this.price,
    required this.beds,
    required this.baths,
    required this.area,
    required this.imageUrl,
    required this.createAt,
  });

  factory PropertyModel.fromMap(Map<String,dynamic> map,String docId){
    return PropertyModel(
      id: docId, 
      name: map["name"]??"", 
      location: map["location"]??"", 
      price: (map["price"]as num).toDouble(), 
      beds: map["beds"]??0, 
      baths: map["baths"]??0, 
      area: map["area"]??0, 
      imageUrl: map["imageUrl"]??"", 
      createAt: map["createAt"]!=null
                ?DateTime.parse(map["createAt"])
                :DateTime.now()
    );
  }

  Map<String,dynamic> toMap(){
    return{
      "name":name,
      "location":location,
      "price":price,
      "beds":beds,
      "baths":baths,
      "area":area,
      "imageUrl":imageUrl,
      "createAt":createAt.toIso8601String()
    };
  }
}