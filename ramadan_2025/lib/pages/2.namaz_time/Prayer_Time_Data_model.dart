class PrayerTimeData {
  final Timings timings;
  final DateInfo date;
  final Meta meta;

  PrayerTimeData({
    required this.timings,
    required this.date,
    required this.meta,
  });

  factory PrayerTimeData.fromJson(Map<String, dynamic> json) {
    return PrayerTimeData(
      timings: Timings.fromJson(json['timings']),
      date: DateInfo.fromJson(json['date']),
      meta: Meta.fromJson(json['meta']),
    );
  }
}

class Timings {
  final String fajr;
  final String sunrise;
  final String dhuhr;
  final String asr;
  final String sunset;
  final String maghrib;
  final String isha;
  final String imsak;
  final String midnight;
  final String firstThird;
  final String lastThird;

  Timings({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.sunset,
    required this.maghrib,
    required this.isha,
    required this.imsak,
    required this.midnight,
    required this.firstThird,
    required this.lastThird,
  });

  factory Timings.fromJson(Map<String, dynamic> json) {
    return Timings(
      fajr: json['Fajr'] ?? '',
      sunrise: json['Sunrise'] ?? '',
      dhuhr: json['Dhuhr'] ?? '',
      asr: json['Asr'] ?? '',
      sunset: json['Sunset'] ?? '',
      maghrib: json['Maghrib'] ?? '',
      isha: json['Isha'] ?? '',
      imsak: json['Imsak'] ?? '',
      midnight: json['Midnight'] ?? '',
      firstThird: json['Firstthird'] ?? '',
      lastThird: json['Lastthird'] ?? '',
    );
  }
}

class DateInfo {
  final Gregorian gregorian;
  final Hijri hijri;

  DateInfo({
    required this.gregorian,
    required this.hijri,
  });

  factory DateInfo.fromJson(Map<String, dynamic> json) {
    return DateInfo(
      gregorian: Gregorian.fromJson(json['gregorian']),
      hijri: Hijri.fromJson(json['hijri']),
    );
  }
}

class Gregorian {
  final String date;
  final String day;
  final Weekday weekday;
  final Month month;
  final String year;

  Gregorian({
    required this.date,
    required this.day,
    required this.weekday,
    required this.month,
    required this.year,
  });

  factory Gregorian.fromJson(Map<String, dynamic> json) {
    return Gregorian(
      date: json['date'] ?? '',
      day: json['day'] ?? '',
      weekday: Weekday.fromJson(json['weekday']),
      month: Month.fromJson(json['month']),
      year: json['year'] ?? '',
    );
  }
}

class Hijri {
  final String date;
  final String day;
  final Weekday weekday;
  final Month month;
  final String year;
  final List<String> holidays;

  Hijri({
    required this.date,
    required this.day,
    required this.weekday,
    required this.month,
    required this.year,
    required this.holidays,
  });

  factory Hijri.fromJson(Map<String, dynamic> json) {
    return Hijri(
      date: json['date'] ?? '',
      day: json['day'] ?? '',
      weekday: Weekday.fromJson(json['weekday']),
      month: Month.fromJson(json['month']),
      year: json['year'] ?? '',
      holidays: List<String>.from(json['holidays'] ?? []),
    );
  }
}

class Weekday {
  final String en;

  Weekday({required this.en});

  factory Weekday.fromJson(Map<String, dynamic> json) {
    return Weekday(
      en: json['en'] ?? '',
    );
  }
}

class Month {
  final int number;
  final String en;

  Month({
    required this.number,
    required this.en,
  });

  factory Month.fromJson(Map<String, dynamic> json) {
    return Month(
      number: json['number'] ?? 0,
      en: json['en'] ?? '',
    );
  }
}

class Meta {
  final double latitude;
  final double longitude;
  final String timezone;
  final Method method;

  Meta({
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.method,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      latitude: json['latitude'] ?? 0.0,
      longitude: json['longitude'] ?? 0.0,
      timezone: json['timezone'] ?? '',
      method: Method.fromJson(json['method']),
    );
  }
}

class Method {
  final String name;

  Method({required this.name});

  factory Method.fromJson(Map<String, dynamic> json) {
    return Method(
      name: json['name'] ?? '',
    );
  }
}
