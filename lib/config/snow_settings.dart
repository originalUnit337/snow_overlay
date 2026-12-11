class SnowSettings {
  // SnowFlake
  double x;
  double y;
  double phase;
  double depth;

  // dt
  double dtMultiplier;

  // count of flakes
  int count;
  
  new({
    required this.x,
    required this.y,
    required this.phase,
    required this.depth,
    this.dtMultiplier = 1,
    required this.count,
  });

  SnowSettings copyWith({
    double? x,
    double? y,
    double? phase,
    double? depth,
    double? dtMultiplier,
    int? count,
  }) {
    return SnowSettings(
      x: x ?? this.x,
      y: y ?? this.y,
      phase: phase ?? this.phase,
      depth: depth ?? this.depth,
      dtMultiplier: dtMultiplier ?? this.dtMultiplier,
      count: count ?? this.count,
    );
  }
}
