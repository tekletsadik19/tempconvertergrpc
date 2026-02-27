// This is a generated file - do not edit.
//
// Generated from temperature.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'temperature.pb.dart' as $0;

export 'temperature.pb.dart';

/// The temperature conversion service
@$pb.GrpcServiceName('temperature.TemperatureService')
class TemperatureServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  TemperatureServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.TempResponse> celsiusToFahrenheit(
    $0.TempRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$celsiusToFahrenheit, request, options: options);
  }

  $grpc.ResponseFuture<$0.TempResponse> fahrenheitToCelsius(
    $0.TempRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$fahrenheitToCelsius, request, options: options);
  }

  // method descriptors

  static final _$celsiusToFahrenheit =
      $grpc.ClientMethod<$0.TempRequest, $0.TempResponse>(
          '/temperature.TemperatureService/CelsiusToFahrenheit',
          ($0.TempRequest value) => value.writeToBuffer(),
          $0.TempResponse.fromBuffer);
  static final _$fahrenheitToCelsius =
      $grpc.ClientMethod<$0.TempRequest, $0.TempResponse>(
          '/temperature.TemperatureService/FahrenheitToCelsius',
          ($0.TempRequest value) => value.writeToBuffer(),
          $0.TempResponse.fromBuffer);
}

@$pb.GrpcServiceName('temperature.TemperatureService')
abstract class TemperatureServiceBase extends $grpc.Service {
  $core.String get $name => 'temperature.TemperatureService';

  TemperatureServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.TempRequest, $0.TempResponse>(
        'CelsiusToFahrenheit',
        celsiusToFahrenheit_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.TempRequest.fromBuffer(value),
        ($0.TempResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TempRequest, $0.TempResponse>(
        'FahrenheitToCelsius',
        fahrenheitToCelsius_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.TempRequest.fromBuffer(value),
        ($0.TempResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.TempResponse> celsiusToFahrenheit_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.TempRequest> $request) async {
    return celsiusToFahrenheit($call, await $request);
  }

  $async.Future<$0.TempResponse> celsiusToFahrenheit(
      $grpc.ServiceCall call, $0.TempRequest request);

  $async.Future<$0.TempResponse> fahrenheitToCelsius_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.TempRequest> $request) async {
    return fahrenheitToCelsius($call, await $request);
  }

  $async.Future<$0.TempResponse> fahrenheitToCelsius(
      $grpc.ServiceCall call, $0.TempRequest request);
}
