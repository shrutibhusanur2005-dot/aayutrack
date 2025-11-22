class ReportModel {
  final String id;
  final DateTime date;
  final int steps;
  final int sleepHours;
  final int waterIntake;
  final int moodScore;
  final String? aiInsight;

  ReportModel({
    required this.id,
    required this.date,
    required this.steps,
    required this.sleepHours,
    required this.waterIntake,
    required this.moodScore,
    this.aiInsight,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'date': date.toIso8601String(),
        'steps': steps,
        'sleepHours': sleepHours,
        'waterIntake': waterIntake,
        'moodScore': moodScore,
        'aiInsight': aiInsight,
      };

  factory ReportModel.fromMap(Map<String, dynamic> map) => ReportModel(
        id: map['id'],
        date: DateTime.parse(map['date']),
        steps: map['steps'],
        sleepHours: map['sleepHours'],
        waterIntake: map['waterIntake'],
        moodScore: map['moodScore'],
        aiInsight: map['aiInsight'],
      );
}
