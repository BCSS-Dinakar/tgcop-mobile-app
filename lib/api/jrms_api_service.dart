import 'dart:convert';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/intl.dart';
import 'package:flutter/foundation.dart';

class JrmsApiService {
  static String get _baseUrl => (dotenv.env['JRMS_API_BASE_URL'] ?? '').replaceAll('"', '').trim();
  static String get _tokenUrl => '$_baseUrl/ePrisonsAPI/api/Token';
  static String get _dataUrl => '$_baseUrl/eprisonsapi/api/ePrisons/PrisonerAdmissionReleaseDetails';
  static String get _privateKey => (dotenv.env['JRMS_PRIVATE_KEY'] ?? '').replaceAll('"', '').trim();
  
  final _storage = const FlutterSecureStorage();

  // Generates today's key: ePrisonsddMMYYYY
  String _getDynamicKey() {
    final now = DateTime.now();
    final formatter = DateFormat('ddMMyyyy');
    return 'ePrisons${formatter.format(now)}';
  }

  // AES-128-CBC Encryption where IV == Key
  String _encryptPayload(Map<String, dynamic> payloadObj, String keyString) {
    final payloadStr = jsonEncode(payloadObj);
    final key = enc.Key.fromUtf8(keyString);
    final iv = enc.IV.fromUtf8(keyString);

    final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.cbc, padding: 'PKCS7'));
    final encrypted = encrypter.encrypt(payloadStr, iv: iv);
    return encrypted.base64;
  }

  // Hash MD5
  String _md5Hash(String input) {
    var bytes = utf8.encode(input);
    var digest = md5.convert(bytes);
    return digest.toString();
  }

  // 1. Get Token and save to secure storage
  Future<bool> loginAndGetToken(String userId, String rawPassword) async {
    try {
      final tokenPayload = {
        'userid': userId,
        'password': _md5Hash(rawPassword),
      };

      final sharedKey = _getDynamicKey();
      final encryptedTokenData = _encryptPayload(tokenPayload, sharedKey);

      final response = await http.post(
        Uri.parse(_tokenUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'inputdata': encryptedTokenData}),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['status'] == true && jsonResponse['data'] != null) {
          final jwtToken = jsonResponse['data'];
          await _storage.write(key: 'jrms_jwt_token', value: jwtToken);
          return true;
        }
      }
      return false;
    } catch (e) {
      debugPrint('Token request failed: $e');
      return false;
    }
  }

  // 2. Fetch Data
  Future<List<dynamic>> fetchPrisonerDetails(String jailCode, String fromDate, String toDate) async {
    try {
      final jwtToken = await _storage.read(key: 'jrms_jwt_token');
      if (jwtToken == null) throw Exception('No JWT token found');

      final dataPayload = {
        'jailcode': jailCode,
        'releasefromdate': fromDate,
        'releasetodate': toDate,
        'casedetails': 'true',
        'visitordetails': 'true',
      };

      final encryptedRequestData = _encryptPayload(dataPayload, _privateKey);
      final encodedPayload = Uri.encodeComponent(encryptedRequestData);
      final requestUrl = '$_dataUrl?reqstring=$encodedPayload';

      final response = await http.get(
        Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $jwtToken',
        },
      );

      if (response.statusCode == 200) {
        final dataJson = jsonDecode(response.body);
        if (dataJson['data'] != null) {
          var records = dataJson['data'];
          if (records is String) {
            records = jsonDecode(records);
          }
          return records as List<dynamic>;
        }
      }
      return [];
    } catch (e) {
      debugPrint('Data fetch failed: $e');
      return [];
    }
  }
}
