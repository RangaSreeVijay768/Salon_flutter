import 'dart:async';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../logger/log.dart';

class AlignoraInterceptors extends InterceptorsWrapper {
  static const _cookieKey = 'odoo_session_cookie';

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final prefs = await SharedPreferences.getInstance();
    final cookie = prefs.getString(_cookieKey);

    if (cookie != null) {
      options.headers['Cookie'] = cookie;
      // logger.d(options.headers);
    }

    handler.next(options);
  }

  @override
  Future<void> onResponse(Response response, ResponseInterceptorHandler handler) async {
    final setCookie = response.headers['set-cookie'];
    if (setCookie != null && setCookie.isNotEmpty) {
      final sessionCookie = _extractSessionCookie(setCookie.first);
      if (sessionCookie != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_cookieKey, sessionCookie);
      }
    }

    handler.next(response);
  }

  String? _extractSessionCookie(String rawCookie) {
    final parts = rawCookie.split(';');
    final session = parts.firstWhere(
          (part) => part.trim().startsWith('session_id='),
      orElse: () => '',
    );
    return session.isNotEmpty ? session.trim() : null;
  }
}
