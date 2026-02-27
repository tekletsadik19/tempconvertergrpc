// This is a generated file - do not edit.
//
// Generated from temperature.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use tempRequestDescriptor instead')
const TempRequest$json = {
  '1': 'TempRequest',
  '2': [
    {'1': 'value', '3': 1, '4': 1, '5': 1, '10': 'value'},
  ],
};

/// Descriptor for `TempRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tempRequestDescriptor =
    $convert.base64Decode('CgtUZW1wUmVxdWVzdBIUCgV2YWx1ZRgBIAEoAVIFdmFsdWU=');

@$core.Deprecated('Use tempResponseDescriptor instead')
const TempResponse$json = {
  '1': 'TempResponse',
  '2': [
    {'1': 'input', '3': 1, '4': 1, '5': 1, '10': 'input'},
    {'1': 'output', '3': 2, '4': 1, '5': 1, '10': 'output'},
  ],
};

/// Descriptor for `TempResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tempResponseDescriptor = $convert.base64Decode(
    'CgxUZW1wUmVzcG9uc2USFAoFaW5wdXQYASABKAFSBWlucHV0EhYKBm91dHB1dBgCIAEoAVIGb3'
    'V0cHV0');
