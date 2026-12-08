import 'package:material_ui/material_ui.dart';

class OfflineBanner extends StatelessWidget{
  const OfflineBanner({required this.lastUpdated, super.key});

  final DateTime? lastUpdated;
  
  String _formatLastUpdated() {
    if (lastUpdated == null) {
      return 'Last updated time unavailable';
    }

    final difference = DateTime.now().difference(lastUpdated!);

    if (difference.inMinutes < 1) {
      return 'Updated just now';
    } else if (difference.inMinutes < 60) {
      return 'Updated ${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return 'Updated ${difference.inHours} hours ago';
    } else {
      return 'Updated ${difference.inDays} days ago';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      color: Colors.orange.shade100,
      child: Row(
        children: [
          const Icon(
            Icons.wifi_off,
            color: Colors.deepOrange,
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'You are Offline',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              const Text(
                'Showing cached recipes',
                style: TextStyle(fontSize: 12),
              ),
              Text(
                _formatLastUpdated(),
                style: const TextStyle(fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}