County Data Lookup API
============

County Data Lookup is a county lookup API that retrieves the population estimate, median household income, poverty rate and life expectancy for any US county by state and county name, with its FIPS code and time zone. Paid plans add age, education, health indicators, ZIP codes and cost of living, and details=true adds population change and the full Census profile: housing, employment, race, commute, broadband and insurance.


[![PyPI version](https://img.shields.io/pypi/v/apiverve-countydatalookup.svg)](https://pypi.org/project/apiverve-countydatalookup/)

This is a Python wrapper for the [County Data Lookup API](https://apiverve.com/marketplace/countydata?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Installation

Using `pip`:

```bash
pip install apiverve-countydatalookup
```

Using `pip3`:

```bash
pip3 install apiverve-countydatalookup
```

---

## Configuration

Before using the County Data Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```python
from apiverve_countydatalookup.apiClient import CountydataAPIClient

# Initialize the client with your APIVerve API key
api = CountydataAPIClient("[YOUR_API_KEY]")

query = {
    "state": "MO",
    "county": "Jackson",
    "details": true
}

try:
    # Make the API call
    result = api.execute(query)

    # Print the result
    print(result)
except Exception as e:
    print(f"Error: {e}")
```

---

## Usage

The County Data Lookup API documentation is found here: [https://docs.apiverve.com/ref/countydata](https://docs.apiverve.com/ref/countydata?utm_source=pypi&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```python
# Import the client module
from apiverve_countydatalookup.apiClient import CountydataAPIClient

# Initialize the client with your APIVerve API key
api = CountydataAPIClient("[YOUR_API_KEY]")
```

---

## Perform Request

Using the API client, you can perform requests to the API.

###### Define Query

```python
query = {
    "state": "MO",
    "county": "Jackson",
    "details": true
}
```

###### Simple Request

```python
# Make a request to the API
result = api.execute(query)

# Print the result
print(result)
```

###### Example Response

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

## Error Handling

The API client provides comprehensive error handling through the `CountydataAPIClientError` exception. Here are some examples:

### Basic Error Handling

```python
from apiverve_countydatalookup.apiClient import CountydataAPIClient, CountydataAPIClientError

api = CountydataAPIClient("[YOUR_API_KEY]")

query = {
    "state": "MO",
    "county": "Jackson",
    "details": true
}

try:
    result = api.execute(query)
    print("Success!")
    print(result)
except CountydataAPIClientError as e:
    print(f"API Error: {e.message}")
    if e.status_code:
        print(f"Status Code: {e.status_code}")
    if e.response:
        print(f"Response: {e.response}")
```

### Handling Specific Error Types

```python
from apiverve_countydatalookup.apiClient import CountydataAPIClient, CountydataAPIClientError

api = CountydataAPIClient("[YOUR_API_KEY]")

query = {
    "state": "MO",
    "county": "Jackson",
    "details": true
}

try:
    result = api.execute(query)

    # Check for successful response
    if result.get('status') == 'success':
        print("Request successful!")
        print(result.get('data'))
    else:
        print(f"API returned an error: {result.get('error')}")

except CountydataAPIClientError as e:
    # Handle API client errors
    if e.status_code == 401:
        print("Unauthorized: Invalid API key")
    elif e.status_code == 429:
        print("Rate limit exceeded")
    elif e.status_code >= 500:
        print("Server error - please try again later")
    else:
        print(f"API error: {e.message}")
except Exception as e:
    # Handle unexpected errors
    print(f"Unexpected error: {str(e)}")
```

### Using Context Manager (Recommended)

The client supports the context manager protocol for automatic resource cleanup:

```python
from apiverve_countydatalookup.apiClient import CountydataAPIClient, CountydataAPIClientError

query = {
    "state": "MO",
    "county": "Jackson",
    "details": true
}

# Using context manager ensures proper cleanup
with CountydataAPIClient("[YOUR_API_KEY]") as api:
    try:
        result = api.execute(query)
        print(result)
    except CountydataAPIClientError as e:
        print(f"Error: {e.message}")
# Session is automatically closed here
```

---

## Advanced Features

### Debug Mode

Enable debug logging to see detailed request and response information:

```python
from apiverve_countydatalookup.apiClient import CountydataAPIClient

# Enable debug mode
api = CountydataAPIClient("[YOUR_API_KEY]", debug=True)

query = {
    "state": "MO",
    "county": "Jackson",
    "details": true
}

# Debug information will be printed to console
result = api.execute(query)
```

### Manual Session Management

If you need to manually manage the session lifecycle:

```python
from apiverve_countydatalookup.apiClient import CountydataAPIClient

api = CountydataAPIClient("[YOUR_API_KEY]")

query = {
    "state": "MO",
    "county": "Jackson",
    "details": true
}

try:
    result = api.execute(query)
    print(result)
finally:
    # Manually close the session when done
    api.close()
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=pypi&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=pypi&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
