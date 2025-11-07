class ChotoSuraModel {
  String ban_t;
  String ara_t;
  String ara;
  String ban;
  int num; // Corrected 'Int' to 'int'

  ChotoSuraModel({
    required this.ban_t,
    required this.ara_t,
    required this.ara,
    required this.ban,
    required this.num,
  });

  factory ChotoSuraModel.fromMap(Map<String, dynamic> map) {
    return ChotoSuraModel(
      ban_t: map['ban_t'] ?? '',
      ara_t: map['ara_t'] ?? '',
      ara: map['ara'] ?? '',
      ban: map['ban'] ?? '',
      num: map['num'] ?? 0, // Default value for int
    );
  }
}
