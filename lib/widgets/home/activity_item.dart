import 'package:accendia/utils/app_color.dart';
import 'package:flutter/material.dart';

class ActivityItem extends StatelessWidget {
  final String title;
  final String time;
  final String date;
  final String status;
  const ActivityItem({
    super.key,
    required this.title,
    required this.time,
    required this.date,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.access_time, color: AppColor.barHome),
          title: Text(title),
          subtitle: Text(date),
          trailing: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(time, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                status,
                style: TextStyle(
                  fontFamily: "Montserrat",
                  fontSize: 12,
                  color: AppColor.textAuth2,
                ),
              ),
            ],
          ),
        ),
        Divider(height: 1),
      ],
    );
  }
}
