import 'package:flutter/material.dart';

class ResultHouseCard extends StatelessWidget {
  final String imageUrl;
  final String address;
  final String description;
  final int monthlyRent;
  final int deposit;

  const ResultHouseCard({
    super.key,
    required this.imageUrl,
    required this.address,
    required this.description,
    required this.monthlyRent,
    required this.deposit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 이미지
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(color: Colors.grey[300], height: 180),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 주소
                Text(
                  address,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                // 집 설명
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                // 월세 & 보증금
                Row(
                  children: [
                    Chip(
                      label: Text("월세: $monthlyRent 만원"),
                      backgroundColor: Colors.blue[50],
                    ),
                    const SizedBox(width: 8),
                    Chip(
                      label: Text("보증금: $deposit 만원"),
                      backgroundColor: Colors.green[50],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}