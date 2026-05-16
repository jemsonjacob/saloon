import 'package:saloon/models/all_service_model.dart';

List<AllServiceModel> getAllSrvices() {
  return [
    AllServiceModel(img: '👩‍🦳', title: "Hair Cut & Style", price: 45),
    AllServiceModel(img: '🎨', title: "Hair Colouring", price: 75),
    AllServiceModel(img: '🚀', title: "Manicure & Pedicure", price: 35),
    AllServiceModel(img: '👸', title: "Facial Treatment", price: 55),
    AllServiceModel(img: '🌊', title: "Hair Spa", price: 65),
    AllServiceModel(img: '🌟', title: "Highlights", price: 95),
  ];
}
