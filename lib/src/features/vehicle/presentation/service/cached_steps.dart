import '../../../../core/domain/local_data_source/hive_service.dart';

class StepsCache {

  static const String _isStepsLockedKey = 'isStepsLocked';
  static const String _lastStepKey = 'lastStep';


  // ============== isStepsLocked ==============

  static void saveIsStepsLocked (bool value) async{
    await HiveService.stepsBox.put(_isStepsLockedKey, value);
  }

  static bool getIsStepsLocked() {
    return HiveService.stepsBox.get(_isStepsLockedKey, defaultValue: false);
  }

  static void clearIsStepsLocked() {
    HiveService.stepsBox.delete(_isStepsLockedKey);
  }

  // ================= lastStep =================

  static void saveLastStep(int step) async {
    await HiveService.stepsBox.put(_lastStepKey, step);
  }

  static int getLastStep() {
    return HiveService.stepsBox.get(_lastStepKey, defaultValue: 0);
  }

  static void clearLastStep() {
    HiveService.stepsBox.delete(_lastStepKey);
  }

  // ================= clear all =================

  static void clearAll() async{
    await HiveService.stepsBox.deleteAll([
      _isStepsLockedKey,
      _lastStepKey,
    ]);
  }
}

