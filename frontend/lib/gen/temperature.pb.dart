// This is a generated file - do not edit.
//
// Generated from temperature.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

/// Request: a single temperature value
class TempRequest extends $pb.GeneratedMessage {
  factory TempRequest({
    $core.double? value,
  }) {
    final result = create();
    if (value != null) result.value = value;
    return result;
  }

  TempRequest._();

  factory TempRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TempRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TempRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'temperature'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'value')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TempRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TempRequest copyWith(void Function(TempRequest) updates) =>
      super.copyWith((message) => updates(message as TempRequest))
          as TempRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TempRequest create() => TempRequest._();
  @$core.override
  TempRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TempRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TempRequest>(create);
  static TempRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get value => $_getN(0);
  @$pb.TagNumber(1)
  set value($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasValue() => $_has(0);
  @$pb.TagNumber(1)
  void clearValue() => $_clearField(1);
}

/// Response: input echoed back + converted output
class TempResponse extends $pb.GeneratedMessage {
  factory TempResponse({
    $core.double? input,
    $core.double? output,
  }) {
    final result = create();
    if (input != null) result.input = input;
    if (output != null) result.output = output;
    return result;
  }

  TempResponse._();

  factory TempResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TempResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TempResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'temperature'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'input')
    ..aD(2, _omitFieldNames ? '' : 'output')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TempResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TempResponse copyWith(void Function(TempResponse) updates) =>
      super.copyWith((message) => updates(message as TempResponse))
          as TempResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TempResponse create() => TempResponse._();
  @$core.override
  TempResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TempResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TempResponse>(create);
  static TempResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get input => $_getN(0);
  @$pb.TagNumber(1)
  set input($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInput() => $_has(0);
  @$pb.TagNumber(1)
  void clearInput() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get output => $_getN(1);
  @$pb.TagNumber(2)
  set output($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOutput() => $_has(1);
  @$pb.TagNumber(2)
  void clearOutput() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
