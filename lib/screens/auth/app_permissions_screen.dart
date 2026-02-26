import 'package:flutter/material.dart';
import 'package:smart_notification_analyzer/models/models.dart';
import 'package:smart_notification_analyzer/models/database_service.dart';

class AppPermissionsScreen extends StatefulWidget {
  final User user;

  const AppPermissionsScreen({super.key, required this.user});

  @override
  State<AppPermissionsScreen> createState() => _AppPermissionsScreenState();
}

class _AppPermissionsScreenState extends State<AppPermissionsScreen> {
  late List<InstalledApp> apps;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    apps = MockAppProvider.getInstalledApps();
  }

  Future<void> _proceedToSecurity() async {
    setState(() => _isLoading = true);

    try {
      await Future.delayed(const Duration(seconds: 1));

      final updatedUser = User(
        fullName: widget.user.fullName,
        mobileNumber: widget.user.mobileNumber,
        emailId: widget.user.emailId,
        password: widget.user.password,
        enabledApps: apps.where((app) => app.isEnabled).toList(),
        createdAt: widget.user.createdAt,
      );

      if (mounted) {
        Navigator.of(
          context,
        ).pushReplacementNamed('/security-check', arguments: updatedUser);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.indigo[700],
        title: const Text(
          'App Permissions',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(24),
            color: Colors.indigo[700],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Select which apps to monitor',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
                const SizedBox(height: 8),
                Text(
                  '${apps.where((a) => a.isEnabled).length} of ${apps.length} apps selected',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          // Apps List
          Expanded(
            child: ListView.builder(
              itemCount: apps.length,
              padding: const EdgeInsets.all(12),
              itemBuilder: (context, index) {
                final app = apps[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.indigo[100],
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        app.icon,
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                    title: Text(
                      app.appName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: Text(
                      app.packageName,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    trailing: Transform.scale(
                      scale: 1.3,
                      child: Switch(
                        value: app.isEnabled,
                        onChanged: (value) {
                          setState(() {
                            app.isEnabled = value;
                          });
                        },
                        activeColor: Colors.indigo[700],
                        inactiveThumbColor: Colors.grey[400],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Continue Button
          Container(
            padding: const EdgeInsets.all(24),
            child: ElevatedButton(
              onPressed: _isLoading ? null : _proceedToSecurity,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo[700],
                disabledBackgroundColor: Colors.grey[400],
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
