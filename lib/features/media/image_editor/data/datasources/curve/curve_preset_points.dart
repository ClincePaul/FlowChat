import 'package:flowchat/features/media/image_editor/domain/entity/edit_curve_preset_entity.dart';

class CurvePresetPoints {
  const CurvePresetPoints._();

  static const List<CurvePointEntity> neutral = [
    CurvePointEntity(x: 0.00, y: 0.00),
    CurvePointEntity(x: 0.25, y: 0.25),
    CurvePointEntity(x: 0.50, y: 0.50),
    CurvePointEntity(x: 0.75, y: 0.75),
    CurvePointEntity(x: 1.00, y: 1.00),
  ];

  static const List<CurvePointEntity> softContrast = [
    CurvePointEntity(x: 0.00, y: 0.04),
    CurvePointEntity(x: 0.25, y: 0.22),
    CurvePointEntity(x: 0.50, y: 0.50),
    CurvePointEntity(x: 0.75, y: 0.78),
    CurvePointEntity(x: 1.00, y: 0.96),
  ];

  static const List<CurvePointEntity> hardContrast = [
    CurvePointEntity(x: 0.00, y: 0.00),
    CurvePointEntity(x: 0.25, y: 0.13),
    CurvePointEntity(x: 0.50, y: 0.50),
    CurvePointEntity(x: 0.75, y: 0.87),
    CurvePointEntity(x: 1.00, y: 1.00),
  ];

  static const List<CurvePointEntity> brighten = [
    CurvePointEntity(x: 0.00, y: 0.07),
    CurvePointEntity(x: 0.25, y: 0.32),
    CurvePointEntity(x: 0.50, y: 0.58),
    CurvePointEntity(x: 0.75, y: 0.83),
    CurvePointEntity(x: 1.00, y: 1.00),
  ];

  static const List<CurvePointEntity> darken = [
    CurvePointEntity(x: 0.00, y: 0.00),
    CurvePointEntity(x: 0.25, y: 0.17),
    CurvePointEntity(x: 0.50, y: 0.42),
    CurvePointEntity(x: 0.75, y: 0.68),
    CurvePointEntity(x: 1.00, y: 0.93),
  ];

  static const List<CurvePointEntity> faded = [
    CurvePointEntity(x: 0.00, y: 0.11),
    CurvePointEntity(x: 0.25, y: 0.31),
    CurvePointEntity(x: 0.50, y: 0.54),
    CurvePointEntity(x: 0.75, y: 0.78),
    CurvePointEntity(x: 1.00, y: 0.94),
  ];

  static const List<CurvePointEntity> p01Red = [
    CurvePointEntity(x: 0.00, y: 0.04),
    CurvePointEntity(x: 0.25, y: 0.28),
    CurvePointEntity(x: 0.50, y: 0.53),
    CurvePointEntity(x: 0.75, y: 0.78),
    CurvePointEntity(x: 1.00, y: 1.00),
  ];

  static const List<CurvePointEntity> p01Green = [
    CurvePointEntity(x: 0.00, y: 0.02),
    CurvePointEntity(x: 0.25, y: 0.26),
    CurvePointEntity(x: 0.50, y: 0.51),
    CurvePointEntity(x: 0.75, y: 0.76),
    CurvePointEntity(x: 1.00, y: 0.98),
  ];

  static const List<CurvePointEntity> p01Blue = [
    CurvePointEntity(x: 0.00, y: 0.00),
    CurvePointEntity(x: 0.25, y: 0.23),
    CurvePointEntity(x: 0.50, y: 0.46),
    CurvePointEntity(x: 0.75, y: 0.70),
    CurvePointEntity(x: 1.00, y: 0.94),
  ];

  static const List<CurvePointEntity> p02Red = [
    CurvePointEntity(x: 0.00, y: 0.07),
    CurvePointEntity(x: 0.25, y: 0.31),
    CurvePointEntity(x: 0.50, y: 0.56),
    CurvePointEntity(x: 0.75, y: 0.81),
    CurvePointEntity(x: 1.00, y: 1.00),
  ];

  static const List<CurvePointEntity> p02Green = [
    CurvePointEntity(x: 0.00, y: 0.02),
    CurvePointEntity(x: 0.25, y: 0.25),
    CurvePointEntity(x: 0.50, y: 0.50),
    CurvePointEntity(x: 0.75, y: 0.75),
    CurvePointEntity(x: 1.00, y: 0.97),
  ];

  static const List<CurvePointEntity> p02Blue = [
    CurvePointEntity(x: 0.00, y: 0.00),
    CurvePointEntity(x: 0.25, y: 0.19),
    CurvePointEntity(x: 0.50, y: 0.41),
    CurvePointEntity(x: 0.75, y: 0.65),
    CurvePointEntity(x: 1.00, y: 0.90),
  ];

  static const List<CurvePointEntity> u01Red = [
    CurvePointEntity(x: 0.00, y: 0.02),
    CurvePointEntity(x: 0.25, y: 0.21),
    CurvePointEntity(x: 0.50, y: 0.47),
    CurvePointEntity(x: 0.75, y: 0.79),
    CurvePointEntity(x: 1.00, y: 0.98),
  ];

  static const List<CurvePointEntity> u01Green = [
    CurvePointEntity(x: 0.00, y: 0.02),
    CurvePointEntity(x: 0.25, y: 0.22),
    CurvePointEntity(x: 0.50, y: 0.48),
    CurvePointEntity(x: 0.75, y: 0.78),
    CurvePointEntity(x: 1.00, y: 0.98),
  ];

  static const List<CurvePointEntity> u01Blue = [
    CurvePointEntity(x: 0.00, y: 0.04),
    CurvePointEntity(x: 0.25, y: 0.24),
    CurvePointEntity(x: 0.50, y: 0.49),
    CurvePointEntity(x: 0.75, y: 0.80),
    CurvePointEntity(x: 1.00, y: 1.00),
  ];

  static const List<CurvePointEntity> u02Red = [
    CurvePointEntity(x: 0.00, y: 0.00),
    CurvePointEntity(x: 0.25, y: 0.16),
    CurvePointEntity(x: 0.50, y: 0.43),
    CurvePointEntity(x: 0.75, y: 0.84),
    CurvePointEntity(x: 1.00, y: 1.00),
  ];

  static const List<CurvePointEntity> u02Green = [
    CurvePointEntity(x: 0.00, y: 0.00),
    CurvePointEntity(x: 0.25, y: 0.17),
    CurvePointEntity(x: 0.50, y: 0.44),
    CurvePointEntity(x: 0.75, y: 0.83),
    CurvePointEntity(x: 1.00, y: 1.00),
  ];

  static const List<CurvePointEntity> u02Blue = [
    CurvePointEntity(x: 0.00, y: 0.02),
    CurvePointEntity(x: 0.25, y: 0.19),
    CurvePointEntity(x: 0.50, y: 0.46),
    CurvePointEntity(x: 0.75, y: 0.85),
    CurvePointEntity(x: 1.00, y: 1.00),
  ];

  static const List<CurvePointEntity> f01Red = [
    CurvePointEntity(x: 0.00, y: 0.09),
    CurvePointEntity(x: 0.25, y: 0.30),
    CurvePointEntity(x: 0.50, y: 0.53),
    CurvePointEntity(x: 0.75, y: 0.77),
    CurvePointEntity(x: 1.00, y: 0.96),
  ];

  static const List<CurvePointEntity> f01Green = [
    CurvePointEntity(x: 0.00, y: 0.08),
    CurvePointEntity(x: 0.25, y: 0.29),
    CurvePointEntity(x: 0.50, y: 0.52),
    CurvePointEntity(x: 0.75, y: 0.76),
    CurvePointEntity(x: 1.00, y: 0.95),
  ];

  static const List<CurvePointEntity> f01Blue = [
    CurvePointEntity(x: 0.00, y: 0.13),
    CurvePointEntity(x: 0.25, y: 0.34),
    CurvePointEntity(x: 0.50, y: 0.57),
    CurvePointEntity(x: 0.75, y: 0.81),
    CurvePointEntity(x: 1.00, y: 0.98),
  ];

  static const List<CurvePointEntity> f02Red = [
    CurvePointEntity(x: 0.00, y: 0.13),
    CurvePointEntity(x: 0.25, y: 0.33),
    CurvePointEntity(x: 0.50, y: 0.55),
    CurvePointEntity(x: 0.75, y: 0.77),
    CurvePointEntity(x: 1.00, y: 0.92),
  ];

  static const List<CurvePointEntity> f02Green = [
    CurvePointEntity(x: 0.00, y: 0.11),
    CurvePointEntity(x: 0.25, y: 0.31),
    CurvePointEntity(x: 0.50, y: 0.53),
    CurvePointEntity(x: 0.75, y: 0.75),
    CurvePointEntity(x: 1.00, y: 0.91),
  ];

  static const List<CurvePointEntity> f02Blue = [
    CurvePointEntity(x: 0.00, y: 0.16),
    CurvePointEntity(x: 0.25, y: 0.37),
    CurvePointEntity(x: 0.50, y: 0.59),
    CurvePointEntity(x: 0.75, y: 0.81),
    CurvePointEntity(x: 1.00, y: 0.96),
  ];

 static const List<CurvePointEntity> n01Red = [
  CurvePointEntity(x: 0.00, y: 0.03),
  CurvePointEntity(x: 0.25, y: 0.24),
  CurvePointEntity(x: 0.50, y: 0.52),
  CurvePointEntity(x: 0.75, y: 0.80),
  CurvePointEntity(x: 1.00, y: 1.00),
];

static const List<CurvePointEntity> n01Green = [
  CurvePointEntity(x: 0.00, y: 0.08),
  CurvePointEntity(x: 0.25, y: 0.29),
  CurvePointEntity(x: 0.50, y: 0.48),
  CurvePointEntity(x: 0.75, y: 0.72),
  CurvePointEntity(x: 1.00, y: 0.94),
];

static const List<CurvePointEntity> n01Blue = [
  CurvePointEntity(x: 0.00, y: 0.12),
  CurvePointEntity(x: 0.25, y: 0.34),
  CurvePointEntity(x: 0.50, y: 0.56),
  CurvePointEntity(x: 0.75, y: 0.77),
  CurvePointEntity(x: 1.00, y: 0.96),
];

static const List<CurvePointEntity> n02Red = [
  CurvePointEntity(x: 0.00, y: 0.08),
  CurvePointEntity(x: 0.25, y: 0.28),
  CurvePointEntity(x: 0.50, y: 0.55),
  CurvePointEntity(x: 0.75, y: 0.83),
  CurvePointEntity(x: 1.00, y: 1.00),
];

static const List<CurvePointEntity> n02Green = [
  CurvePointEntity(x: 0.00, y: 0.03),
  CurvePointEntity(x: 0.25, y: 0.20),
  CurvePointEntity(x: 0.50, y: 0.46),
  CurvePointEntity(x: 0.75, y: 0.74),
  CurvePointEntity(x: 1.00, y: 0.96),
];

static const List<CurvePointEntity> n02Blue = [
  CurvePointEntity(x: 0.00, y: 0.14),
  CurvePointEntity(x: 0.25, y: 0.37),
  CurvePointEntity(x: 0.50, y: 0.59),
  CurvePointEntity(x: 0.75, y: 0.82),
  CurvePointEntity(x: 1.00, y: 0.98),
];

static const List<CurvePointEntity> e01Red = [
  CurvePointEntity(x: 0.00, y: 0.02),
  CurvePointEntity(x: 0.25, y: 0.30),
  CurvePointEntity(x: 0.50, y: 0.57),
  CurvePointEntity(x: 0.75, y: 0.84),
  CurvePointEntity(x: 1.00, y: 1.00),
];

static const List<CurvePointEntity> e01Green = [
  CurvePointEntity(x: 0.00, y: 0.09),
  CurvePointEntity(x: 0.25, y: 0.25),
  CurvePointEntity(x: 0.50, y: 0.50),
  CurvePointEntity(x: 0.75, y: 0.76),
  CurvePointEntity(x: 1.00, y: 0.93),
];

static const List<CurvePointEntity> e01Blue = [
  CurvePointEntity(x: 0.00, y: 0.16),
  CurvePointEntity(x: 0.25, y: 0.39),
  CurvePointEntity(x: 0.50, y: 0.63),
  CurvePointEntity(x: 0.75, y: 0.86),
  CurvePointEntity(x: 1.00, y: 0.99),
];

static const List<CurvePointEntity> e02Red = [
  CurvePointEntity(x: 0.00, y: 0.10),
  CurvePointEntity(x: 0.25, y: 0.22),
  CurvePointEntity(x: 0.50, y: 0.50),
  CurvePointEntity(x: 0.75, y: 0.86),
  CurvePointEntity(x: 1.00, y: 1.00),
];

static const List<CurvePointEntity> e02Green = [
  CurvePointEntity(x: 0.00, y: 0.04),
  CurvePointEntity(x: 0.25, y: 0.18),
  CurvePointEntity(x: 0.50, y: 0.43),
  CurvePointEntity(x: 0.75, y: 0.78),
  CurvePointEntity(x: 1.00, y: 0.96),
];

static const List<CurvePointEntity> e02Blue = [
  CurvePointEntity(x: 0.00, y: 0.18),
  CurvePointEntity(x: 0.25, y: 0.35),
  CurvePointEntity(x: 0.50, y: 0.62),
  CurvePointEntity(x: 0.75, y: 0.88),
  CurvePointEntity(x: 1.00, y: 1.00),
];
}