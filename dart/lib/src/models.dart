/// Response models for the County Data Lookup API.

/// API Response wrapper.
class CountydataResponse {
  final String status;
  final dynamic error;
  final CountydataData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  CountydataResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory CountydataResponse.fromJson(Map<String, dynamic> json) => CountydataResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? CountydataData.fromJson(json['data']) : null,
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

/// Response data for the County Data Lookup API.

class CountydataData {
  String? name;
  String? state;
  Map<String, num>? age;
  num? male;
  num? female;
  CountydataDataHealth? health;
  num? longitude;
  num? latitude;
  CountydataDataEducation? education;
  List<String>? zipcodes;
  num? lifeexpectancy;
  num? avgincome;
  num? povertyrate;
  CountydataDataCostofliving? costofliving;
  num? landareakm2;
  num? areakm2;
  String? countyFips;
  String? stateFips;
  String? timezone;

  CountydataData({
    this.name,
    this.state,
    this.age,
    this.male,
    this.female,
    this.health,
    this.longitude,
    this.latitude,
    this.education,
    this.zipcodes,
    this.lifeexpectancy,
    this.avgincome,
    this.povertyrate,
    this.costofliving,
    this.landareakm2,
    this.areakm2,
    this.countyFips,
    this.stateFips,
    this.timezone,
  });

  factory CountydataData.fromJson(Map<String, dynamic> json) => CountydataData(
      name: json['name'],
      state: json['state'],
      age: json['age'] == null ? null : (json['age'] as Map).map((k0, e0) => MapEntry(k0 as String, e0 as num)),
      male: json['male'],
      female: json['female'],
      health: json['health'] != null ? CountydataDataHealth.fromJson(json['health']) : null,
      longitude: json['longitude'],
      latitude: json['latitude'],
      education: json['education'] != null ? CountydataDataEducation.fromJson(json['education']) : null,
      zipcodes: (json['zipcodes'] as List?)?.cast<String>(),
      lifeexpectancy: json['lifeexpectancy'],
      avgincome: json['avgincome'],
      povertyrate: json['povertyrate'],
      costofliving: json['costofliving'] != null ? CountydataDataCostofliving.fromJson(json['costofliving']) : null,
      landareakm2: json['landareakm2'],
      areakm2: json['areakm2'],
      countyFips: json['countyFips'],
      stateFips: json['stateFips'],
      timezone: json['timezone'],
    );
}

class CountydataDataHealth {
  num? poorhealth;
  num? physicallyunhealthydays;
  num? mentallyunhealthydays;
  num? lowbirthweightpercent;
  num? smokerspercent;
  num? obesitypercent;
  num? foodenvindex;
  num? physicallyinactivepercent;
  num? excessivedrinkingpercent;
  num? alcoholimpaireddrivingdeaths;
  num? teenbirthrate;
  num? uninsured;
  num? withannualmammogram;
  num? vaccinated;
  num? childreninpoverty;
  num? n80thpercentileincome;
  num? n20thpercentileincome;
  num? childreninsingleparenthouseholds;
  num? violentcrimerate;
  num? averagedailypm25;
  num? severehousingproblems;
  num? drivealonetowork;
  num? longcommutedrivesalone;

  CountydataDataHealth({
    this.poorhealth,
    this.physicallyunhealthydays,
    this.mentallyunhealthydays,
    this.lowbirthweightpercent,
    this.smokerspercent,
    this.obesitypercent,
    this.foodenvindex,
    this.physicallyinactivepercent,
    this.excessivedrinkingpercent,
    this.alcoholimpaireddrivingdeaths,
    this.teenbirthrate,
    this.uninsured,
    this.withannualmammogram,
    this.vaccinated,
    this.childreninpoverty,
    this.n80thpercentileincome,
    this.n20thpercentileincome,
    this.childreninsingleparenthouseholds,
    this.violentcrimerate,
    this.averagedailypm25,
    this.severehousingproblems,
    this.drivealonetowork,
    this.longcommutedrivesalone,
  });

  factory CountydataDataHealth.fromJson(Map<String, dynamic> json) => CountydataDataHealth(
      poorhealth: json['poorhealth'],
      physicallyunhealthydays: json['physicallyunhealthydays'],
      mentallyunhealthydays: json['mentallyunhealthydays'],
      lowbirthweightpercent: json['lowbirthweightpercent'],
      smokerspercent: json['smokerspercent'],
      obesitypercent: json['obesitypercent'],
      foodenvindex: json['foodenvindex'],
      physicallyinactivepercent: json['physicallyinactivepercent'],
      excessivedrinkingpercent: json['excessivedrinkingpercent'],
      alcoholimpaireddrivingdeaths: json['alcoholimpaireddrivingdeaths'],
      teenbirthrate: json['teenbirthrate'],
      uninsured: json['uninsured'],
      withannualmammogram: json['withannualmammogram'],
      vaccinated: json['vaccinated'],
      childreninpoverty: json['childreninpoverty'],
      n80thpercentileincome: json['80thpercentileincome'],
      n20thpercentileincome: json['20thpercentileincome'],
      childreninsingleparenthouseholds: json['childreninsingleparenthouseholds'],
      violentcrimerate: json['violentcrimerate'],
      averagedailypm25: json['averagedailypm25'],
      severehousingproblems: json['severehousingproblems'],
      drivealonetowork: json['drivealonetowork'],
      longcommutedrivesalone: json['longcommutedrivesalone'],
    );
}

class CountydataDataEducation {
  num? lessthanhighschool;
  num? highschool;
  num? somecollege;
  num? bachelors;

  CountydataDataEducation({
    this.lessthanhighschool,
    this.highschool,
    this.somecollege,
    this.bachelors,
  });

  factory CountydataDataEducation.fromJson(Map<String, dynamic> json) => CountydataDataEducation(
      lessthanhighschool: json['lessthanhighschool'],
      highschool: json['highschool'],
      somecollege: json['somecollege'],
      bachelors: json['bachelors'],
    );
}

class CountydataDataCostofliving {
  num? livingwage;
  num? foodcosts;
  num? medicalcosts;
  num? housingcosts;
  num? taxcosts;

  CountydataDataCostofliving({
    this.livingwage,
    this.foodcosts,
    this.medicalcosts,
    this.housingcosts,
    this.taxcosts,
  });

  factory CountydataDataCostofliving.fromJson(Map<String, dynamic> json) => CountydataDataCostofliving(
      livingwage: json['livingwage'],
      foodcosts: json['foodcosts'],
      medicalcosts: json['medicalcosts'],
      housingcosts: json['housingcosts'],
      taxcosts: json['taxcosts'],
    );
}

class CountydataRequest {
  String state;
  String county;

  CountydataRequest({
    required this.state,
    required this.county,
  });

  Map<String, dynamic> toJson() => {
      'state': state,
      'county': county,
    };
}
