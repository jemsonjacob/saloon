import 'package:flutter/material.dart';
import 'package:saloon/screens/widgets/book_service_form.dart';

class BookScreen extends StatelessWidget {
  const BookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: BookServiceForm());
  }
}
