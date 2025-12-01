import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';

class PlaceSection extends StatelessWidget {
  final String address;

  const PlaceSection({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.coolgray5,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.coolgray10),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: AppColor.coolgray40, size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              address,
              style: TextStyle(fontSize: 16, color: AppColor.primaryText),
            ),
          ),
          Icon(Icons.close, color: AppColor.coolgray40, size: 20),
        ],
      ),
    );
  }
}
