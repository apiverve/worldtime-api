/// Response models for the World Time API.

/// API Response wrapper.
class WorldtimeResponse {
  final String status;
  final dynamic error;
  final WorldtimeData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WorldtimeResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WorldtimeResponse.fromJson(Map<String, dynamic> json) => WorldtimeResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WorldtimeData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the World Time API.

class WorldtimeData {
  String? search;
  List<WorldtimeDataFoundcitiesItem>? foundCities;

  WorldtimeData({
    this.search,
    this.foundCities,
  });

  factory WorldtimeData.fromJson(Map<String, dynamic> json) => WorldtimeData(
      search: json['search'],
      foundCities: (json['foundCities'] as List?)?.map((e) => WorldtimeDataFoundcitiesItem.fromJson(e)).toList(),
    );
}

class WorldtimeDataFoundcitiesItem {
  String? city;
  String? cityAscii;
  String? country;
  String? iso2;
  String? iso3;
  String? province;
  String? stateAnsi;
  String? timezone;
  bool? exactCity;
  bool? exactProvince;
  String? time;
  String? time24;
  String? time12;
  String? date;
  String? day;
  String? month;
  String? year;
  String? unix;
  bool? dst;
  String? dstStart;
  String? dstEnd;
  String? dstName;
  String? utcOffset;
  String? datetime;
  String? utcDatetime;
  num? dayOfYear;
  num? weekNumber;

  WorldtimeDataFoundcitiesItem({
    this.city,
    this.cityAscii,
    this.country,
    this.iso2,
    this.iso3,
    this.province,
    this.stateAnsi,
    this.timezone,
    this.exactCity,
    this.exactProvince,
    this.time,
    this.time24,
    this.time12,
    this.date,
    this.day,
    this.month,
    this.year,
    this.unix,
    this.dst,
    this.dstStart,
    this.dstEnd,
    this.dstName,
    this.utcOffset,
    this.datetime,
    this.utcDatetime,
    this.dayOfYear,
    this.weekNumber,
  });

  factory WorldtimeDataFoundcitiesItem.fromJson(Map<String, dynamic> json) => WorldtimeDataFoundcitiesItem(
      city: json['city'],
      cityAscii: json['city_ascii'],
      country: json['country'],
      iso2: json['iso2'],
      iso3: json['iso3'],
      province: json['province'],
      stateAnsi: json['state_ansi'],
      timezone: json['timezone'],
      exactCity: json['exactCity'],
      exactProvince: json['exactProvince'],
      time: json['time'],
      time24: json['time24'],
      time12: json['time12'],
      date: json['date'],
      day: json['day'],
      month: json['month'],
      year: json['year'],
      unix: json['unix'],
      dst: json['dst'],
      dstStart: json['dst_start'],
      dstEnd: json['dst_end'],
      dstName: json['dst_name'],
      utcOffset: json['utc_offset'],
      datetime: json['datetime'],
      utcDatetime: json['utc_datetime'],
      dayOfYear: json['day_of_year'],
      weekNumber: json['week_number'],
    );
}

class WorldtimeRequest {
  String city;

  WorldtimeRequest({
    required this.city,
  });

  Map<String, dynamic> toJson() => {
      'city': city,
    };
}
