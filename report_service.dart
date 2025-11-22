import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/report_model.dart';

class ReportService {
  static const String boxName = "reportsBox";
  static final uuid = Uuid();

  Future<void> init() async {
    await Hive.openBox(boxName);
  }

  Future<void> addReport({
    required int steps,
    required int sleepHours,
    required int waterIntake,
    required int moodScore,
    String? aiInsight,
  }) async {
    final box = Hive.box(boxName);
    final report = ReportModel(
      id: uuid.v4(),
      date: DateTime.now(),
      steps: steps,
      sleepHours: sleepHours,
      waterIntake: waterIntake,
      moodScore: moodScore,
      aiInsight: aiInsight,
    );
    box.put(report.id, report.toMap());
  }

  List<ReportModel> getReports() {
    final box = Hive.box(boxName);
    return box.values
        .map((data) => ReportModel.fromMap(Map<String, dynamic>.from(data)))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }
}
