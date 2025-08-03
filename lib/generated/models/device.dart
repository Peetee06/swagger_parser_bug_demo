// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'device.freezed.dart';
part 'device.g.dart';

@Freezed()
abstract class Device with _$Device {
  const factory Device({
    String? id,
    String? name,
    String? type,
  }) = _Device;
  
  factory Device.fromJson(Map<String, Object?> json) => _$DeviceFromJson(json);
}
