import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_typography.dart';
import '../../core/responsive.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../api/jrms_api_service.dart';
import 'jail_screen.dart';

class JrmsLoginScreen extends StatefulWidget {
  const JrmsLoginScreen({super.key});

  @override
  State<JrmsLoginScreen> createState() => _JrmsLoginScreenState();
}

class _JrmsLoginScreenState extends State<JrmsLoginScreen> {
  final TextEditingController _userIdController = TextEditingController(text: (dotenv.env['JRMS_TEST_USER_ID'] ?? '').replaceAll('"', '').trim());
  final TextEditingController _passwordController = TextEditingController(text: (dotenv.env['JRMS_TEST_PASSWORD'] ?? '').replaceAll('"', '').trim());
  final TextEditingController _jailCodeController = TextEditingController(text: 'J3600001');

  final JrmsApiService _apiService = JrmsApiService();

  bool _isLoading = false;
  String _errorMsg = '';

  Future<void> _loginAndFetch() async {
    setState(() {
      _isLoading = true;
      _errorMsg = '';
    });

    final success = await _apiService.loginAndGetToken(
      _userIdController.text.trim(),
      _passwordController.text.trim(),
    );

    if (success) {
      // Navigate to JailScreen with the jailCode. The screen will handle fetching.
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => JailScreen(
            jailCode: _jailCodeController.text.trim(),
          ),
        ),
      );
    } else {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMsg = 'Authentication Failed. Please check credentials.';
      });
    }
  }

  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: AppColors.panel,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: AppColors.line),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CREDENTIALS INFO',
                  style: TextStyle(
                    fontFamily: AppTypography.fontCondensed,
                    fontSize: Responsive.fontSize(18),
                    fontWeight: FontWeight.bold,
                    color: AppColors.gold,
                  ),
                ),
                const SizedBox(height: 16),
                _buildInfoRow('USER ID & PASSWORD', 'Provided by the ePrisons administration for API access. This authenticates the application and generates a secure session token.'),
                const SizedBox(height: 12),
                _buildInfoRow('JAIL CODE', 'A unique identifier (e.g., J3600XXXX) for the specific prison facility. It is required by the Data API to fetch the correct prisoner registry.'),
                const SizedBox(height: 24),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'CLOSE',
                      style: TextStyle(fontFamily: AppTypography.fontMono, color: AppColors.mist, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(String title, String desc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontFamily: AppTypography.fontMono, fontSize: Responsive.fontSize(10), color: AppColors.cyan, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          desc,
          style: TextStyle(fontFamily: AppTypography.fontMono, fontSize: Responsive.fontSize(11), color: AppColors.white, height: 1.4),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.panel,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.mist, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'JRMS AUTHENTICATION',
          style: TextStyle(
            fontFamily: AppTypography.fontMono,
            fontSize: Responsive.fontSize(12),
            letterSpacing: 2.0,
            color: AppColors.mist,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: AppColors.gold, size: 22),
            onPressed: _showInfoDialog,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: AppColors.line, height: 1.0),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SYSTEM LOGIN',
                style: TextStyle(
                  fontFamily: AppTypography.fontCondensed,
                  fontSize: Responsive.fontSize(24),
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Authenticate to access ePrisons database',
                style: TextStyle(
                  fontFamily: AppTypography.fontMono,
                  fontSize: Responsive.fontSize(11),
                  color: AppColors.mist,
                ),
              ),
              const SizedBox(height: 32),
              _buildTextField('USER ID', _userIdController),
              const SizedBox(height: 16),
              _buildTextField('PASSWORD', _passwordController, isObscure: true),
              const SizedBox(height: 16),
              _buildTextField('JAIL CODE', _jailCodeController),
              
              if (_errorMsg.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  _errorMsg,
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(10),
                    color: AppColors.redSoft,
                  ),
                ),
              ],
              
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _loginAndFetch,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    foregroundColor: AppColors.bg,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: _isLoading 
                      ? const SizedBox(
                          height: 16, width: 16,
                          child: CircularProgressIndicator(color: AppColors.bg, strokeWidth: 2),
                        )
                      : Text(
                          'AUTHENTICATE & ENTER',
                          style: TextStyle(
                            fontFamily: AppTypography.fontMono,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.0,
                            fontSize: Responsive.fontSize(12),
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {bool isObscure = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: AppTypography.fontMono,
            fontSize: Responsive.fontSize(10),
            color: AppColors.mist,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: isObscure,
          style: TextStyle(
            fontFamily: AppTypography.fontMono,
            fontSize: Responsive.fontSize(12),
            color: AppColors.white,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.panel,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(color: AppColors.line),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(color: AppColors.gold),
            ),
          ),
        ),
      ],
    );
  }
}
