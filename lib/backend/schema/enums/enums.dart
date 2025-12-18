import 'package:ff_commons/flutter_flow/enums.dart';
export 'package:ff_commons/flutter_flow/enums.dart';

enum RewardTierType {
  SUBMISSION,
  HIRE,
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (RewardTierType):
      return RewardTierType.values.deserialize(value) as T?;
    default:
      return null;
  }
}
