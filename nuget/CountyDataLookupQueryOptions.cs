using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.CountyDataLookup
{
    /// <summary>
    /// Query options for the County Data Lookup API
    /// </summary>
    public class CountyDataLookupQueryOptions
    {
        /// <summary>
        /// The US state the county is in: a two-letter code (MO) or the full name (Missouri)
        /// </summary>
        [JsonProperty("state")]
        public string State { get; set; }

        /// <summary>
        /// The name of the US county to get data about (e.g. Jackson). Accents, punctuation, spacing and St/Saint are ignored, so Prince Georges, De Kalb and Saint Louis City match
        /// </summary>
        [JsonProperty("county")]
        public string County { get; set; }

        /// <summary>
        /// Include population change (births, deaths, migration) and the ACS profile: income, housing, employment, race, commute, broadband, health insurance, poverty, language, veterans and housing age
        /// </summary>
        [JsonProperty("details")]
        public bool? Details { get; set; }
    }
}
