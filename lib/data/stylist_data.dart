import 'package:saloon/models/stylist_model.dart';

List<StylistModel> getStylists() {
  return [
    StylistModel(
      img: '🧔‍♀️',
      name: "Sarah Johnson",
      type: 'Senior Hair Stylist',
      rating: 4.9,
      reviews: 180,
      available: "Available",
    ),
    StylistModel(
      img: '👩',
      name: "Emma Williams",
      type: 'Nail & Makeup Specialist',
      rating: 4.8,
      reviews: 156,
      available: "Available",
    ),
    StylistModel(
      img: '👩‍🦰',
      name: "Lisa Chen",
      type: 'Massage & Spa Therapist',
      rating: 4.9,
      reviews: 192,
      available: "Available",
    ),
    StylistModel(
      img: '👩‍🦳',
      name: "Maria Garcia",
      type: 'Facial & Skincare Expert',
      rating: 4.7,
      reviews: 140,
      available: "Busy",
    ),
  ];
}
