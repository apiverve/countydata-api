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
  num? population;
  num? populationYear;
  num? medianHouseholdIncome;
  CountydataDataDetails? details;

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
    this.population,
    this.populationYear,
    this.medianHouseholdIncome,
    this.details,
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
      population: json['population'],
      populationYear: json['populationYear'],
      medianHouseholdIncome: json['medianHouseholdIncome'],
      details: json['details'] != null ? CountydataDataDetails.fromJson(json['details']) : null,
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

class CountydataDataDetails {
  CountydataDataDetailsPopulationchange? populationChange;
  num? acsYear;
  CountydataDataDetailsIncome? income;
  CountydataDataDetailsHousing? housing;
  CountydataDataDetailsEmployment? employment;
  CountydataDataDetailsRace? race;
  num? households;
  CountydataDataDetailsAge? age;
  CountydataDataDetailsCommute? commute;
  num? broadbandPct;
  num? healthInsuredPct;
  num? povertyRate;
  num? otherLanguagePct;
  num? veteranPct;
  num? giniIndex;
  num? medianYearBuilt;
  num? rentBurdenPct;

  CountydataDataDetails({
    this.populationChange,
    this.acsYear,
    this.income,
    this.housing,
    this.employment,
    this.race,
    this.households,
    this.age,
    this.commute,
    this.broadbandPct,
    this.healthInsuredPct,
    this.povertyRate,
    this.otherLanguagePct,
    this.veteranPct,
    this.giniIndex,
    this.medianYearBuilt,
    this.rentBurdenPct,
  });

  factory CountydataDataDetails.fromJson(Map<String, dynamic> json) => CountydataDataDetails(
      populationChange: json['populationChange'] != null ? CountydataDataDetailsPopulationchange.fromJson(json['populationChange']) : null,
      acsYear: json['acsYear'],
      income: json['income'] != null ? CountydataDataDetailsIncome.fromJson(json['income']) : null,
      housing: json['housing'] != null ? CountydataDataDetailsHousing.fromJson(json['housing']) : null,
      employment: json['employment'] != null ? CountydataDataDetailsEmployment.fromJson(json['employment']) : null,
      race: json['race'] != null ? CountydataDataDetailsRace.fromJson(json['race']) : null,
      households: json['households'],
      age: json['age'] != null ? CountydataDataDetailsAge.fromJson(json['age']) : null,
      commute: json['commute'] != null ? CountydataDataDetailsCommute.fromJson(json['commute']) : null,
      broadbandPct: json['broadbandPct'],
      healthInsuredPct: json['healthInsuredPct'],
      povertyRate: json['povertyRate'],
      otherLanguagePct: json['otherLanguagePct'],
      veteranPct: json['veteranPct'],
      giniIndex: json['giniIndex'],
      medianYearBuilt: json['medianYearBuilt'],
      rentBurdenPct: json['rentBurdenPct'],
    );
}

class CountydataDataDetailsPopulationchange {
  num? count;
  num? percent;
  num? births;
  num? deaths;
  num? netMigration;

  CountydataDataDetailsPopulationchange({
    this.count,
    this.percent,
    this.births,
    this.deaths,
    this.netMigration,
  });

  factory CountydataDataDetailsPopulationchange.fromJson(Map<String, dynamic> json) => CountydataDataDetailsPopulationchange(
      count: json['count'],
      percent: json['percent'],
      births: json['births'],
      deaths: json['deaths'],
      netMigration: json['netMigration'],
    );
}

class CountydataDataDetailsIncome {
  num? medianHousehold;
  num? perCapita;
  bool? medianHouseholdTopCoded;

  CountydataDataDetailsIncome({
    this.medianHousehold,
    this.perCapita,
    this.medianHouseholdTopCoded,
  });

  factory CountydataDataDetailsIncome.fromJson(Map<String, dynamic> json) => CountydataDataDetailsIncome(
      medianHousehold: json['medianHousehold'],
      perCapita: json['perCapita'],
      medianHouseholdTopCoded: json['medianHouseholdTopCoded'],
    );
}

class CountydataDataDetailsHousing {
  num? medianHomeValue;
  num? medianRent;
  num? totalUnits;
  num? occupiedUnits;
  num? vacantUnits;
  num? ownerOccupied;
  num? renterOccupied;
  num? homeOwnershipRate;
  bool? medianHomeValueTopCoded;
  bool? medianRentTopCoded;
  num? averageHouseholdSize;

  CountydataDataDetailsHousing({
    this.medianHomeValue,
    this.medianRent,
    this.totalUnits,
    this.occupiedUnits,
    this.vacantUnits,
    this.ownerOccupied,
    this.renterOccupied,
    this.homeOwnershipRate,
    this.medianHomeValueTopCoded,
    this.medianRentTopCoded,
    this.averageHouseholdSize,
  });

  factory CountydataDataDetailsHousing.fromJson(Map<String, dynamic> json) => CountydataDataDetailsHousing(
      medianHomeValue: json['medianHomeValue'],
      medianRent: json['medianRent'],
      totalUnits: json['totalUnits'],
      occupiedUnits: json['occupiedUnits'],
      vacantUnits: json['vacantUnits'],
      ownerOccupied: json['ownerOccupied'],
      renterOccupied: json['renterOccupied'],
      homeOwnershipRate: json['homeOwnershipRate'],
      medianHomeValueTopCoded: json['medianHomeValueTopCoded'],
      medianRentTopCoded: json['medianRentTopCoded'],
      averageHouseholdSize: json['averageHouseholdSize'],
    );
}

class CountydataDataDetailsEmployment {
  num? laborForce;
  num? unemployed;
  num? unemploymentRate;

  CountydataDataDetailsEmployment({
    this.laborForce,
    this.unemployed,
    this.unemploymentRate,
  });

  factory CountydataDataDetailsEmployment.fromJson(Map<String, dynamic> json) => CountydataDataDetailsEmployment(
      laborForce: json['laborForce'],
      unemployed: json['unemployed'],
      unemploymentRate: json['unemploymentRate'],
    );
}

class CountydataDataDetailsRace {
  CountydataDataDetailsRaceWhite? white;
  CountydataDataDetailsRaceBlack? black;
  CountydataDataDetailsRaceAsian? asian;
  CountydataDataDetailsRaceHispanic? hispanic;

  CountydataDataDetailsRace({
    this.white,
    this.black,
    this.asian,
    this.hispanic,
  });

  factory CountydataDataDetailsRace.fromJson(Map<String, dynamic> json) => CountydataDataDetailsRace(
      white: json['white'] != null ? CountydataDataDetailsRaceWhite.fromJson(json['white']) : null,
      black: json['black'] != null ? CountydataDataDetailsRaceBlack.fromJson(json['black']) : null,
      asian: json['asian'] != null ? CountydataDataDetailsRaceAsian.fromJson(json['asian']) : null,
      hispanic: json['hispanic'] != null ? CountydataDataDetailsRaceHispanic.fromJson(json['hispanic']) : null,
    );
}

class CountydataDataDetailsRaceWhite {
  num? count;
  num? percent;

  CountydataDataDetailsRaceWhite({
    this.count,
    this.percent,
  });

  factory CountydataDataDetailsRaceWhite.fromJson(Map<String, dynamic> json) => CountydataDataDetailsRaceWhite(
      count: json['count'],
      percent: json['percent'],
    );
}

class CountydataDataDetailsRaceBlack {
  num? count;
  num? percent;

  CountydataDataDetailsRaceBlack({
    this.count,
    this.percent,
  });

  factory CountydataDataDetailsRaceBlack.fromJson(Map<String, dynamic> json) => CountydataDataDetailsRaceBlack(
      count: json['count'],
      percent: json['percent'],
    );
}

class CountydataDataDetailsRaceAsian {
  num? count;
  num? percent;

  CountydataDataDetailsRaceAsian({
    this.count,
    this.percent,
  });

  factory CountydataDataDetailsRaceAsian.fromJson(Map<String, dynamic> json) => CountydataDataDetailsRaceAsian(
      count: json['count'],
      percent: json['percent'],
    );
}

class CountydataDataDetailsRaceHispanic {
  num? count;
  num? percent;

  CountydataDataDetailsRaceHispanic({
    this.count,
    this.percent,
  });

  factory CountydataDataDetailsRaceHispanic.fromJson(Map<String, dynamic> json) => CountydataDataDetailsRaceHispanic(
      count: json['count'],
      percent: json['percent'],
    );
}

class CountydataDataDetailsAge {
  num? under18Pct;
  num? over65Pct;

  CountydataDataDetailsAge({
    this.under18Pct,
    this.over65Pct,
  });

  factory CountydataDataDetailsAge.fromJson(Map<String, dynamic> json) => CountydataDataDetailsAge(
      under18Pct: json['under18Pct'],
      over65Pct: json['over65Pct'],
    );
}

class CountydataDataDetailsCommute {
  num? meanMinutes;
  num? driveAlonePct;
  num? publicTransitPct;
  num? walkedPct;
  num? workFromHomePct;

  CountydataDataDetailsCommute({
    this.meanMinutes,
    this.driveAlonePct,
    this.publicTransitPct,
    this.walkedPct,
    this.workFromHomePct,
  });

  factory CountydataDataDetailsCommute.fromJson(Map<String, dynamic> json) => CountydataDataDetailsCommute(
      meanMinutes: json['meanMinutes'],
      driveAlonePct: json['driveAlonePct'],
      publicTransitPct: json['publicTransitPct'],
      walkedPct: json['walkedPct'],
      workFromHomePct: json['workFromHomePct'],
    );
}

class CountydataRequest {
  String state;
  String county;
  bool? details;

  CountydataRequest({
    required this.state,
    required this.county,
    this.details,
  });

  Map<String, dynamic> toJson() => {
      'state': state,
      'county': county,
      if (details != null) 'details': details,
    };
}
