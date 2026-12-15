# [County Data Lookup API](https://apiverve.com/marketplace/countydata?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

County Data Lookup is a county lookup API that retrieves the population estimate, median household income, poverty rate and life expectancy for any US county by state and county name, with its FIPS code and time zone. Paid plans add age, education, health indicators, ZIP codes and cost of living, and details&#x3D;true adds population change and the full Census profile: housing, employment, race, commute, broadband and insurance.

The County Data Lookup API provides a simple, reliable way to integrate county data lookup functionality into your applications. Built for developers who need production-ready county data lookup capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/countydata?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/countydata?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/countydata)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.CountyDataLookup)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-countydata/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_countydata)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/countydata)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_countydata)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callCountyDataLookupAPI() {
    try {
        const params = new URLSearchParams({
            state: 'MO',
            county: 'Jackson'
        });

        const response = await fetch(`https://api.apiverve.com/v1/countydata?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callCountyDataLookupAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/countydata?state=MO&county=Jackson" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/countydata
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/countydata) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.CountyDataLookup
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.CountyDataLookup) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-countydata
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-countydata/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_countydata
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_countydata) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/countydata
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/countydata) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_countydata
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_countydata) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:countydata-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/countydata-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [County Data Lookup API](https://apiverve.com/marketplace/countydata?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/countydata](https://docs.apiverve.com/ref/countydata)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The County Data Lookup API is commonly used for:

- **Web Applications** - Add county data lookup features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with county data lookup capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the County Data Lookup API:

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "name": "jackson county",
    "state": "MO",
    "age": {
      "0-4": 0.061513,
      "5-9": 0.065281,
      "10-14": 0.065834,
      "15-19": 0.062806,
      "20-24": 0.061526,
      "25-29": 0.076358,
      "30-34": 0.076989,
      "35-39": 0.070393,
      "40-44": 0.063969,
      "45-49": 0.056167,
      "50-54": 0.057816,
      "55-59": 0.058388,
      "60-64": 0.064199,
      "65-69": 0.051127,
      "70-74": 0.043986,
      "75-79": 0.026584,
      "80-84": 0.017759,
      "85+": 0.019305
    },
    "male": 349551,
    "female": 370425,
    "health": {
      "poorhealth": 17.6,
      "physicallyunhealthydays": 4.4241,
      "mentallyunhealthydays": 5.9627,
      "lowbirthweightpercent": 9.7311,
      "smokerspercent": 15.8,
      "obesitypercent": 38.8,
      "foodenvindex": 7.6,
      "physicallyinactivepercent": 21.7,
      "excessivedrinkingpercent": 21.1384,
      "alcoholimpaireddrivingdeaths": 182,
      "teenbirthrate": 23.2931,
      "uninsured": 11.0795,
      "withannualmammogram": 48,
      "vaccinated": 51,
      "childreninpoverty": 14.7,
      "80thpercentileincome": 132924,
      "20thpercentileincome": 28878,
      "childreninsingleparenthouseholds": 30.9033,
      "violentcrimerate": 941.43198334,
      "averagedailypm25": 10.1,
      "severehousingproblems": 14.9956,
      "drivealonetowork": 74.8102,
      "longcommutedrivesalone": 31.8
    },
    "longitude": -94.343211,
    "latitude": 39.005364,
    "education": {
      "lessthanhighschool": 8.3,
      "highschool": 27.9,
      "somecollege": 29.8,
      "bachelors": 34
    },
    "zipcodes": [
      "64002",
      "64013",
      "64014",
      "64015",
      "64016",
      "64029",
      "64030",
      "64034",
      "64050",
      "64051",
      "64052",
      "64053",
      "64054",
      "64055",
      "64056",
      "64057",
      "64058",
      "64061",
      "64063",
      "64064",
      "64065",
      "64066",
      "64070",
      "64075",
      "64080",
      "64081",
      "64082",
      "64086",
      "64088",
      "64101",
      "64102",
      "64105",
      "64106",
      "64108",
      "64109",
      "64110",
      "64111",
      "64112",
      "64113",
      "64114",
      "64120",
      "64121",
      "64123",
      "64124",
      "64125",
      "64126",
      "64127",
      "64128",
      "64129",
      "64130",
      "64131",
      "64132",
      "64133",
      "64134",
      "64136",
      "64137",
      "64138",
      "64139",
      "64141",
      "64145",
      "64146",
      "64147",
      "64148",
      "64149",
      "64170",
      "64171",
      "64179",
      "64180",
      "64184",
      "64187",
      "64188",
      "64191",
      "64196",
      "64197",
      "64198",
      "64199",
      "64999"
    ],
    "lifeexpectancy": 74.76,
    "avgincome": 63720,
    "povertyrate": 14.1,
    "costofliving": {
      "livingwage": 14.55,
      "foodcosts": 3246,
      "medicalcosts": 2681,
      "housingcosts": 8136,
      "taxcosts": 6263
    },
    "landareakm2": 1565.698758,
    "areakm2": 1596.319773,
    "countyFips": "29095",
    "stateFips": "29",
    "timezone": "America/Chicago",
    "population": 732994,
    "populationYear": 2025,
    "medianHouseholdIncome": 68577,
    "details": {
      "populationChange": {
        "count": 3871,
        "percent": 0.53,
        "births": 9110,
        "deaths": 7156,
        "netMigration": 1862
      },
      "acsYear": 2024,
      "income": {
        "medianHousehold": 68577,
        "perCapita": 39559,
        "medianHouseholdTopCoded": false
      },
      "housing": {
        "medianHomeValue": 230500,
        "medianRent": 1197,
        "totalUnits": 336288,
        "occupiedUnits": 306798,
        "vacantUnits": 29490,
        "ownerOccupied": 181443,
        "renterOccupied": 125355,
        "homeOwnershipRate": 59.1,
        "medianHomeValueTopCoded": false,
        "medianRentTopCoded": false,
        "averageHouseholdSize": 2.31
      },
      "employment": {
        "laborForce": 382317,
        "unemployed": 17758,
        "unemploymentRate": 4.6
      },
      "race": {
        "white": {
          "count": 442912,
          "percent": 61.5
        },
        "black": {
          "count": 159603,
          "percent": 22.2
        },
        "asian": {
          "count": 13214,
          "percent": 1.8
        },
        "hispanic": {
          "count": 82126,
          "percent": 11.4
        }
      },
      "households": 306798,
      "age": {
        "under18Pct": 23.3,
        "over65Pct": 15.9
      },
      "commute": {
        "meanMinutes": 23.4,
        "driveAlonePct": 72.7,
        "publicTransitPct": 1.4,
        "walkedPct": 1.4,
        "workFromHomePct": 15.8
      },
      "broadbandPct": 91,
      "healthInsuredPct": 89.3,
      "povertyRate": 14.1,
      "otherLanguagePct": 10.5,
      "veteranPct": 6.3,
      "giniIndex": 0.4615,
      "medianYearBuilt": 1970,
      "rentBurdenPct": 30.3
    }
  }
}
```

---

## Support & Community

- 🏠 **API Home**: [County Data Lookup API](https://apiverve.com/marketplace/countydata?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
