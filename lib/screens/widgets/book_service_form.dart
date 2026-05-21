// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:saloon/constants/app_colors.dart';
import 'package:saloon/models/service_model.dart';

class BookServiceForm extends StatefulWidget {
  final ItemModel? item;

  const BookServiceForm({super.key, this.item});

  @override
  State<BookServiceForm> createState() => _BookServiceFormState();
}

class _BookServiceFormState extends State<BookServiceForm> {
  final _formKey = GlobalKey<FormState>();

  String _dropdownVal1 = 'HairCut & Style';

  final List<String> _dropdownVals1 = [
    'HairCut & Style',
    'Hair Colouring',
    'Manicure & Pedicure',
    'Facial Treatment',
    'Hair Spa',
    'Highlights',
  ];

  String _dropdownVal2 = 'Sarah Johnson(4.9⭐)';

  final List<String> _dropdownVals2 = [
    'Sarah Johnson(4.9⭐)',
    'Emma Watson(4.8⭐)',
    'Lisa Chen(4.7⭐)',
  ];

  DateTime selDate = DateTime.now();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final List<String> _selectTimes = [
    '10:00 AM',
    '11:00 AM',
    '02:00 PM',
    '03:00 PM',
    '04:30 PM',
    '06:00 PM',
  ];

  String _selectTime = '';

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return '''Enter your email ''';
    }
    String emailPattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    if (!RegExp(emailPattern).hasMatch(email)) {
      return 'Enter a valid email id';
    }
    return null;
  }

  String? _validatePhone(String? phone) {
    if (phone == null || phone.isEmpty) {
      return '''Enter phone number''';
    }

    return null;
  }

  String? _validateName(String? name) {
    if (name == null || name.isEmpty) {
      return '''Enter name''';
    }

    return null;
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      try {
        await Future.delayed(Duration(seconds: 2));
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Booking Success"),

              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } catch (e) {
        print(e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Text(
                  "1. Select Services",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    border: BoxBorder.all(color: AppColors.grey),
                  ),
                  child: DropdownButton<String>(
                    isExpanded: true,
                    hint: Text("Service"),
                    value: _dropdownVal1,
                    items: _dropdownVals1.map((service) {
                      return DropdownMenuItem(
                        value: service,
                        child: Text(service),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _dropdownVal1 = value!;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "2. Select Stylist",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    border: BoxBorder.all(color: AppColors.grey),
                  ),
                  child: DropdownButton<String>(
                    isExpanded: true,
                    hint: Text("Stylist"),
                    value: _dropdownVal2,
                    items: _dropdownVals2.map((stylist) {
                      return DropdownMenuItem(
                        value: stylist,
                        child: Text(stylist),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _dropdownVal2 = value!;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "3. Select Date",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                    onPressed: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: selDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );

                      if (picked != null) {
                        setState(() {
                          selDate = picked;
                        });
                      }
                    },
                    child: Text(selDate.toString().split(' ')[0]),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "4. Select Time",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  ),
                  itemCount: _selectTimes.length,

                  itemBuilder: (context, index) {
                    final time = _selectTimes[index];
                    return InkWell(
                      onTap: () {
                        setState(() {
                          _selectTime = time;
                        });
                      },
                      child: Card(
                        child: Container(
                          color: _selectTime == time
                              ? AppColors.primary
                              : AppColors.backgroundColor,
                          child: Center(child: Text(time)),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                Text(
                  "5. Your Details",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  validator: (value) => _validateName(_nameController.text),
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hint: Text("Full Name"),
                  ),
                  controller: _nameController,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  validator: (value) => _validateEmail(_emailController.text),
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hint: Text("Email"),
                  ),
                  controller: _emailController,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  validator: (value) => _validatePhone(_phoneController.text),
                  keyboardType: TextInputType.numberWithOptions(),
                  maxLength: 10,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hint: Text("Phone Number"),
                  ),
                  controller: _phoneController,
                ),
                const SizedBox(height: 10),
                Text(
                  "Booking Summary",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    border: BoxBorder.all(),
                    color: AppColors.grey,
                  ),
                  child: Column(
                    children: [
                      buildBookingRow('Service', _dropdownVal1),
                      buildBookingRow('Stylist', _dropdownVal2),
                      buildBookingRow('Date', selDate.toString().split(' ')[0]),
                      buildBookingRow('Time', _selectTime),
                      buildBookingRow(
                        'Duration',
                        '\$ ${widget.item?.time.toString() ?? '0'}',
                      ),
                      const Divider(),
                      buildBookingRow(
                        'Total Price',
                        '\$ ${widget.item?.price.toString() ?? '0'}',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _handleLogin,
                    child: Text("Confirm Booking"),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget buildBookingRow(String title, String val) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Text(val, style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  );
}
