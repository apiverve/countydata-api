declare module '@apiverve/countydata' {
  export interface countydataOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface countydataResponse {
    status: string;
    error: string | null;
    data: CountyDataLookupData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface CountyDataLookupData {
      name:                  null | string;
      state:                 null | string;
      age:                   { [key: string]: number | null };
      male:                  number | null;
      female:                number | null;
      health:                { [key: string]: number | null };
      longitude:             number | null;
      latitude:              number | null;
      education:             Education;
      zipcodes:              (null | string)[];
      lifeexpectancy:        number | null;
      avgincome:             number | null;
      povertyrate:           number | null;
      costofliving:          Costofliving;
      landareakm2:           number | null;
      areakm2:               number | null;
      countyFIPS:            null | string;
      stateFIPS:             null | string;
      timezone:              null | string;
      population:            number | null;
      populationYear:        number | null;
      medianHouseholdIncome: number | null;
      details:               Details;
  }
  
  interface Costofliving {
      livingwage:   number | null;
      foodcosts:    number | null;
      medicalcosts: number | null;
      housingcosts: number | null;
      taxcosts:     number | null;
  }
  
  interface Details {
      populationChange: PopulationChange;
      acsYear:          number | null;
      income:           Income;
      housing:          Housing;
      employment:       Employment;
      race:             Race;
      households:       number | null;
      age:              Age;
      commute:          Commute;
      broadbandPct:     number | null;
      healthInsuredPct: number | null;
      povertyRate:      number | null;
      otherLanguagePct: number | null;
      veteranPct:       number | null;
      giniIndex:        number | null;
      medianYearBuilt:  number | null;
      rentBurdenPct:    number | null;
  }
  
  interface Age {
      under18Pct: number | null;
      over65Pct:  number | null;
  }
  
  interface Commute {
      meanMinutes:      number | null;
      driveAlonePct:    number | null;
      publicTransitPct: number | null;
      walkedPct:        number | null;
      workFromHomePct:  number | null;
  }
  
  interface Employment {
      laborForce:       number | null;
      unemployed:       number | null;
      unemploymentRate: number | null;
  }
  
  interface Housing {
      medianHomeValue:         number | null;
      medianRent:              number | null;
      totalUnits:              number | null;
      occupiedUnits:           number | null;
      vacantUnits:             number | null;
      ownerOccupied:           number | null;
      renterOccupied:          number | null;
      homeOwnershipRate:       number | null;
      medianHomeValueTopCoded: boolean | null;
      medianRentTopCoded:      boolean | null;
      averageHouseholdSize:    number | null;
  }
  
  interface Income {
      medianHousehold:         number | null;
      perCapita:               number | null;
      medianHouseholdTopCoded: boolean | null;
  }
  
  interface PopulationChange {
      count:        number | null;
      percent:      number | null;
      births:       number | null;
      deaths:       number | null;
      netMigration: number | null;
  }
  
  interface Race {
      white:    Asian;
      black:    Asian;
      asian:    Asian;
      hispanic: Asian;
  }
  
  interface Asian {
      count:   number | null;
      percent: number | null;
  }
  
  interface Education {
      lessthanhighschool: number | null;
      highschool:         number | null;
      somecollege:        number | null;
      bachelors:          number | null;
  }

  export default class countydataWrapper {
    constructor(options: countydataOptions);

    execute(callback: (error: any, data: countydataResponse | null) => void): Promise<countydataResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: countydataResponse | null) => void): Promise<countydataResponse>;
    execute(query?: Record<string, any>): Promise<countydataResponse>;
  }
}
