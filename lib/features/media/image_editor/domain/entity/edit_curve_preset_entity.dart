class CurvePointEntity {
  final double x;
  final double y;

  const CurvePointEntity({
    required this.x,
    required this.y,
  });
}

class CurvePresetEntity {
  final String id;
  final String name;

  final List<CurvePointEntity> red;
  final List<CurvePointEntity> green;
  final List<CurvePointEntity> blue;
  final List<CurvePointEntity> alpha;

  const CurvePresetEntity({
    required this.id,
    required this.name,
    required this.red,
    required this.green,
    required this.blue,
    required this.alpha,
  });
}