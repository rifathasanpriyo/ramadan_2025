class DuaModel {
  String araT;
  String araU;
  String banOrth;
  String banT;
  String banU;

  DuaModel({
    required this.araT,
    required this.araU,
    required this.banOrth,
    required this.banT,
    required this.banU,
  });

  factory DuaModel.fromMap(Map<String, dynamic> map) {
    return DuaModel(
      araT: map['Ara_t'] ?? '',
      araU: map['Ara_u'] ?? '',
      banOrth: map['Ban_orth'] ?? '',
      banT: map['Ban_t'] ?? '',
      banU: map['Ban_u'] ?? '',
    );
  }
}