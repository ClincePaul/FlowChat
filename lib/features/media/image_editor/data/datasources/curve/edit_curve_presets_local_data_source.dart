import 'package:flowchat/features/media/image_editor/data/datasources/curve/curve_preset_points.dart';
import 'package:flowchat/features/media/image_editor/data/models/edit_curve_preset_model.dart';

class CurvePresetsLocalDataSource {
  const CurvePresetsLocalDataSource();

  List<CurvePresetModel> getPresets() {
    return const [
      CurvePresetModel(
        id: 'curve_neutral',
        name: 'curve_neutral',
        red: CurvePresetPoints.neutral,
        green: CurvePresetPoints.neutral,
        blue: CurvePresetPoints.neutral,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_soft_contrast',
        name: 'curve_soft_contrast',
        red: CurvePresetPoints.softContrast,
        green: CurvePresetPoints.softContrast,
        blue: CurvePresetPoints.softContrast,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_hard_contrast',
        name: 'curve_hard_contrast',
        red: CurvePresetPoints.hardContrast,
        green: CurvePresetPoints.hardContrast,
        blue: CurvePresetPoints.hardContrast,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_brighten',
        name: 'curve_brighten',
        red: CurvePresetPoints.brighten,
        green: CurvePresetPoints.brighten,
        blue: CurvePresetPoints.brighten,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_darken',
        name: 'curve_darken',
        red: CurvePresetPoints.darken,
        green: CurvePresetPoints.darken,
        blue: CurvePresetPoints.darken,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_faded',
        name: 'curve_faded',
        red: CurvePresetPoints.faded,
        green: CurvePresetPoints.faded,
        blue: CurvePresetPoints.faded,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_p01',
        name: 'curve_p01',
        red: CurvePresetPoints.p01Red,
        green: CurvePresetPoints.p01Green,
        blue: CurvePresetPoints.p01Blue,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_p02',
        name: 'curve_p02',
        red: CurvePresetPoints.p02Red,
        green: CurvePresetPoints.p02Green,
        blue: CurvePresetPoints.p02Blue,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_u01',
        name: 'curve_u01',
        red: CurvePresetPoints.u01Red,
        green: CurvePresetPoints.u01Green,
        blue: CurvePresetPoints.u01Blue,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_u02',
        name: 'curve_u02',
        red: CurvePresetPoints.u02Red,
        green: CurvePresetPoints.u02Green,
        blue: CurvePresetPoints.u02Blue,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_f01',
        name: 'curve_f01',
        red: CurvePresetPoints.f01Red,
        green: CurvePresetPoints.f01Green,
        blue: CurvePresetPoints.f01Blue,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_f02',
        name: 'curve_f02',
        red: CurvePresetPoints.f02Red,
        green: CurvePresetPoints.f02Green,
        blue: CurvePresetPoints.f02Blue,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_n01',
        name: 'curve_n01',
        red: CurvePresetPoints.n01Red,
        green: CurvePresetPoints.n01Green,
        blue: CurvePresetPoints.n01Blue,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_n02',
        name: 'curve_n02',
        red: CurvePresetPoints.n02Red,
        green: CurvePresetPoints.n02Green,
        blue: CurvePresetPoints.n02Blue,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_e01',
        name: 'curve_e01',
        red: CurvePresetPoints.e01Red,
        green: CurvePresetPoints.e01Green,
        blue: CurvePresetPoints.e01Blue,
        alpha: CurvePresetPoints.neutral,
      ),

      CurvePresetModel(
        id: 'curve_e02',
        name: 'curve_e02',
        red: CurvePresetPoints.e02Red,
        green: CurvePresetPoints.e02Green,
        blue: CurvePresetPoints.e02Blue,
        alpha: CurvePresetPoints.neutral,
      ),
    ];
  }
}
