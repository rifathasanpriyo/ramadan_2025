class RamadanTimeModel {
  String num;   // Expected String
  String date;  // Expected String
  String bar;   // Expected String
  String sh;    // Expected String
  String iftar; // Expected String
  int siral;    // Expected int

  RamadanTimeModel({
    required this.sh,
    required this.num,
    required this.date,
    required this.iftar,
    required this.bar,
    required this.siral,
  });

factory RamadanTimeModel.fromMap(Map<String, dynamic> map) {
  return RamadanTimeModel(
    num: map['num'].toString(),      // Convert to String
    date: map['date'].toString(),    // Convert to String
    bar: map['bar'].toString(),      // Convert to String
    sh: map['sh'].toString(),        // Convert to String
    iftar: map['if'].toString(),     // Convert to String
    siral: map['siral'] ?? 0,        // siral stays int
  );
}
}
