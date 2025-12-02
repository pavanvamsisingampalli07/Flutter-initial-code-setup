// ignore_for_file: depend_on_referenced_packages

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_config_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/connectivity_provider.dart';
import 'package:flutter_initial_code_setup/src/translation/locale_keys.g.dart';
import 'package:flutter_initial_code_setup/src/utils/exceptions.dart';
import 'package:flutter_initial_code_setup/src/utils/get_it.dart';
import 'package:flutter_initial_code_setup/src/utils/helpers.dart';
import 'package:flutter_initial_code_setup/src/utils/logger.dart';
import 'package:http/http.dart' as http;
import 'package:retry/retry.dart';

class APIProvider {
  final _configProvider = getSingleton<AppConfigProvider>();
  final _connectivityProvider = getSingleton<ConnectivityProvider>();
  final r = const RetryOptions(maxAttempts: 2);

  dynamic _handleResponse(http.Response response) {
    dynamic decodedMap;
    String? formattedErrorString;

    try {
      decodedMap = json.decode(response.body);
      if (decodedMap.containsKey('error') &&
          decodedMap['error'].containsKey('message')) {
        formattedErrorString = decodedMap['error']['message'];
      }
    } catch (e, _) {
      throw BadRequestException(
        message: LocaleKeys.somethingWentWrong.translate(),
      );
    }
    switch (response.statusCode) {
      case 200:
        logger('RESPONSE: ${decodedMap?.toString().handleOverflow(250) ?? ''}');
        return decodedMap;
      case 400:
        if (formattedErrorString != null && formattedErrorString.isNotEmpty) {
          throw BadRequestException(
            message: formattedErrorString,
          );
        }
        throw BadRequestException(
            message: LocaleKeys.somethingWentWrong.translate());
      case 401:
        if (formattedErrorString != null && formattedErrorString.isNotEmpty) {
          throw AuthenticationException(
            message: formattedErrorString,
          );
        }
        throw AuthenticationException(
            message: LocaleKeys.authenticationError.translate());
      case 500:
        if (formattedErrorString != null && formattedErrorString.isNotEmpty) {
          throw InternalServerError(
            message: formattedErrorString,
          );
        }
        throw InternalServerError(
            message: LocaleKeys.authenticationError.translate());
      default:
        throw HWLException(
          message: LocaleKeys.somethingWentWrong.translate(),
        );
    }
  }

  Future<Map<String, dynamic>?> post(
    String endpoint, {
    required Map<String, dynamic> body,
    Map<String, String>? header,
    skipBaseUrl = false,
    bool includeAuthorization = true,
  }) async {
    try {
      bool connection = await _connectivityProvider.checkConnection();
      if (connection) {
        logger('POST REQUEST');
        logger(
            'ENDPOINT: ${skipBaseUrl ? endpoint : '${_configProvider.apiBaseUrl}/$endpoint'}');
        logger('BODY: ${jsonEncode(body)}');
        final responseFuture = r.retry(
          () => http
              .post(
                Uri.parse(skipBaseUrl
                    ? endpoint
                    : '${_configProvider.apiBaseUrl}/$endpoint'),
                body: json.encode(body),
                //headers: headers,
              )
              //.interceptWithAlice(getSingleton<AliceProvider>().getAlice()!)
              .timeout(const Duration(seconds: 20)),
          retryIf: (e) => e is SocketException || e is TimeoutException,
        );
        http.Response response;
        response = await responseFuture;
        logger('RESPONSE CODE: ${response.statusCode}');
        return _handleResponse(response);
      } else {
        throw NetworkException(
          message: LocaleKeys.noInternetConnection.translate(),
        );
      }
    } on TimeoutException {
      throw HWLException(message: LocaleKeys.poorNetworkConnection.translate());
    } on SocketException {
      throw HWLException(
          message: LocaleKeys.notconnectedtointernet.translate());
    } catch (e, st) {
      logES(e, st);
      throw BadRequestException(message: e.toString());
    }
  }

  Future<Map<String, dynamic>?> formData(
    String endpoint, {
    File? file,
    required Map<String, String> body,
    Map<String, String>? header,
    skipBaseUrl = false,
    bool includeAuthorization = true,
  }) async {
    try {
      bool connection = await _connectivityProvider.checkConnection();
      if (connection) {
        logger('POST REQUEST');
        logger(
            'ENDPOINT: ${skipBaseUrl ? endpoint : '${_configProvider.apiBaseUrl}/$endpoint'}');
        logger('BODY: $body');
        http.MultipartRequest request = http.MultipartRequest(
          "POST",
          Uri.parse(skipBaseUrl
              ? endpoint
              : '${_configProvider.apiBaseUrl}/$endpoint'),
        );
        if ((file?.path ?? "").isNotEmpty) {
          http.MultipartFile multipartFile =
              await http.MultipartFile.fromPath('file', file?.path ?? "");
          request.files.add(multipartFile);
        }
        request.fields['jsonData'] = body['jsonData'].toString();
        var streamedResponse = await request.send();
        var response = await http.Response.fromStream(streamedResponse);

        logger('RESPONSE CODE: ${response.statusCode}');
        return _handleResponse(response);
      } else {
        throw NetworkException(
          message: LocaleKeys.noInternetConnection.translate(),
        );
      }
    } on TimeoutException {
      throw HWLException(message: LocaleKeys.poorNetworkConnection.translate());
    } on SocketException {
      throw HWLException(
          message: LocaleKeys.notconnectedtointernet.translate());
    } catch (e, st) {
      logES(e, st);
      throw BadRequestException(message: e.toString());
    }
  }
}
