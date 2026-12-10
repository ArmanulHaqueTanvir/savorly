import 'package:flutter/material.dart';

import '../app_config.dart';

Future<void> showAboutDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('About ${AppConfig.appName}'),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 42,
            backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
            backgroundImage: const AssetImage(AppConfig.studentPhoto),
          ),
          const SizedBox(height: 18),
          Text(
            'Student Name',
            style: Theme.of(context).textTheme.labelMedium,
          ),
          const SizedBox(height: 2),
          Text(
            AppConfig.studentName,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Student ID',
            style: Theme.of(context).textTheme.labelMedium,
          ),
          const SizedBox(height: 2),
          SelectableText(
            AppConfig.studentId,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          const Text(
            'A little inspiration for your next meal.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: Navigator.of(context).pop,
          child: const Text('Close'),
        ),
      ],
    ),
  );
}
