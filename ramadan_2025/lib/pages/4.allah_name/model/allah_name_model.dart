class AllahName {
  final String name;
  final String transliteration;
  final int number;
  final String meaning;

  AllahName({
    required this.name,
    required this.transliteration,
    required this.number,
    required this.meaning,
  });

  // Factory method to create an AllahName instance from JSON
  factory AllahName.fromJson(Map<String, dynamic> json) {
    return AllahName(
      name: json['name'],
      transliteration: json['transliteration'],
      number: json['number'],
      meaning: json['en']['meaning'],
    );
  }
}

class AllahNameResponse {
  final int code;
  final String status;
  final List<AllahName> data;

  AllahNameResponse({
    required this.code,
    required this.status,
    required this.data,
  });

  // Factory method to create an AllahNameResponse instance from JSON
  factory AllahNameResponse.fromJson(Map<String, dynamic> json) {
    return AllahNameResponse(
      code: json['code'],
      status: json['status'],
      data: List<AllahName>.from(
        json['data'].map((item) => AllahName.fromJson(item)),
      ),
    );
  }
}
