import 'package:flutter/material.dart';
import 'package:push_notification_practice/src/presentation/providers/notification_provider.dart';
import 'package:provider/provider.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NotificationProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (provider.token != null) ...[
                const Text(
                  'FCM Token:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    provider.token!,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              Text(
                'Messages Received: ${provider.messageCount}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(provider.message),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final appContext = provider.context;
                  if (appContext != null) {
                    provider.requestPermission(appContext);
                  }
                },
                child: const Text('Request Permission'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  final appContext = provider.context;
                  if (appContext != null) {
                    provider.refreshToken(appContext);
                  }
                },
                child: const Text('Refresh Token'),
              ),
            ],
          ),
        );
      },
    );
  }
}
