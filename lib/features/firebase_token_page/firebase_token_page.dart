import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/services/firebase_messaging_service.dart';

class FirebaseTokenPage extends StatefulWidget {
  const FirebaseTokenPage({super.key});

  @override
  State<FirebaseTokenPage> createState() => _FirebaseTokenPageState();
}

class _FirebaseTokenPageState extends State<FirebaseTokenPage> {
  String? _token;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _getToken();
  }

  Future<void> _getToken() async {
    try {
      final token = await FirebaseMessagingService.getCurrentToken();
      if (mounted) {
        setState(() {
          _token = token;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _token = 'Error: $e';
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _copyToken() async {
    if (_token != null && _token!.isNotEmpty) {
      await Clipboard.setData(ClipboardData(text: _token!));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text('Token copied to clipboard!'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase Token'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'FCM Token:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else if (_token == null || _token!.isEmpty)
              const Text(
                'No token available. Make sure Firebase is initialized.',
                style: TextStyle(color: Colors.red),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey[100],
                ),
                child: SelectableText(
                  _token!,
                  style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
                ),
              ),
            const SizedBox(height: 16),
            if (_token != null &&
                _token!.isNotEmpty &&
                !_token!.startsWith('Error'))
              Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: _copyToken,
                    icon: const Icon(Icons.copy),
                    label: const Text('Copy Token'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _getToken,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Refresh'),
                  ),
                ],
              ),
            const SizedBox(height: 24),
            const Text(
              'Instructions:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '1. Copy the token above\n'
              '2. Use it in Firebase Console to send test notifications\n'
              '3. The token will change when the app is reinstalled\n'
              '4. For production, send this token to your server',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
