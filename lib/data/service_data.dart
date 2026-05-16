import 'package:saloon/models/service_model.dart';

List<ItemModel> getItems() {
  return [
    ItemModel(
      img: '💇',
      title: "Hair Cut & Style",
      subtitele: "Professional haircut with styling",
      time: 60,
      price: 45,
    ),
    ItemModel(
      img: '🎨',
      title: "Hair Coluring",
      subtitele: "Professional hair colouring service",
      time: 90,
      price: 45,
    ),

    ItemModel(
      img: '💅',
      title: "Manicure & Pedicure",
      subtitele: "Complete nail care and polish",
      time: 40,
      price: 35,
    ),
  ];
}
