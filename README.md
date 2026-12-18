<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Ländle Immo Scraper API by Piloterr – scrape Ländle Immo data as JSON" width="100%"></a>
</p>

# Ländle Immo Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Ländle Immo Scraper API** lets you extract public data from Ländle Immo as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Ländle Immo Property API** — Read one Ländle Immo home from its URL, including price, address, rooms, floor area, and the agency.
- **Ländle Immo Search API** — List Vorarlberg homes on Ländle Immo for a keyword or a search URL, with price, place, rooms, and floor area.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Ländle Immo Property API](#ländle-immo-property-api) | `/v2/laendleimmo/property` | 100 | Read one Ländle Immo home from its URL, including price, address, rooms, floor area, and the agency. |
| [Ländle Immo Search API](#ländle-immo-search-api) | `/v2/laendleimmo/search` | 100 | List Vorarlberg homes on Ländle Immo for a keyword or a search URL, with price, place, rooms, and floor area. |

## Table of contents

- [How it works](#how-it-works)
- [Ländle Immo Property API](#ländle-immo-property-api)
- [Ländle Immo Search API](#ländle-immo-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Ländle Immo Property API

Read one Ländle Immo home from its URL, including price, address, rooms, floor area, and the agency.

`GET | POST https://api.piloterr.com/v2/laendleimmo/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Property URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/laendleimmo/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.laendleimmo.at/immobilien/wohnung/allgemein/vorarlberg/bregenz/BYaq56IEM4X",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type LndleImmoProperty = {
  id?: string;
  url?: string;
  area?: number;
  name?: string;
  image?: string;
  phone?: string;
  price?: number;
  rooms?: number;
  images?: string[];
  street?: string;
  latitude?: number;
  location?: string;
  longitude?: number;
  description?: string;
  seller_name?: string;
  area_display?: string;
  price_display?: string;
  rooms_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.laendleimmo.at/immobilien/wohnung/allgemein/vorarlberg/bregenz/BYaq56IEM4X",
});

const response = await fetch(`https://api.piloterr.com/v2/laendleimmo/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as LndleImmoProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/laendleimmo/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.laendleimmo.at/immobilien/wohnung/allgemein/vorarlberg/bregenz/BYaq56IEM4X"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "BYaq56IEM4X",
  "url": "https://www.laendleimmo.at/immobilien/wohnung/allgemein/vorarlberg/bregenz/BYaq56IEM4X",
  "area": 82.52,
  "name": "In top Lage: 3,5-Zimmer-Wohnung mit 82,5m², großzügiger Terrasse und Tiefgaragenplatz in Höchst",
  "image": "https://static.laendleimmo.at/uploads/ad/57/48/29/fe263cd9-1932-4ff8-8998-7e1e5a9a6cdd-jpg-6a9a788359b92_z.jpg?v=1788508292",
  "phone": "example",
  "price": 298000,
  "rooms": 3.5,
  "images": [
    "https://static.laendleimmo.at/uploads/ad/57/48/29/fe263cd9-1932-4ff8-8998-7e1e5a9a6cdd-jpg-6a9a788359b92_z.jpg?v=1788508292"
  ],
  "street": "Hauptstraße 10",
  "latitude": 47.459671,
  "location": "Höchst, Vorarlberg",
  "longitude": 9.637904,
  "description": "Zum Verkauf steht eine gepflegte 3,5-Zimmer-Terrassenwohnung mit ca. 82,52 m² Wohnfläche in angenehmer Wohnlage von Höchst.",
  "seller_name": "example",
  "area_display": "82,52 m²",
  "price_display": "€ 298.000",
  "rooms_display": "3,5 Zimmer"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `area` | number |  |
| `name` | string |  |
| `image` | string |  |
| `phone` | string |  |
| `price` | integer |  |
| `rooms` | number |  |
| `images` | string[] |  |
| `street` | string |  |
| `latitude` | number |  |
| `location` | string |  |
| `longitude` | number |  |
| `description` | string |  |
| `seller_name` | string |  |
| `area_display` | string |  |
| `price_display` | string |  |
| `rooms_display` | string |  |

## Ländle Immo Search API

List Vorarlberg homes on Ländle Immo for a keyword or a search URL, with price, place, rooms, and floor area.

`GET | POST https://api.piloterr.com/v2/laendleimmo/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Ländle Immo search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/laendleimmo/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Wohnung",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type LndleImmoSearch = {
  results?: {
    id?: string;
    url?: string;
    area?: number;
    name?: string;
    image?: string;
    price?: number;
    rooms?: number;
    seller?: string;
    location?: string;
    area_display?: string;
    price_display?: string;
    rooms_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "Wohnung",
});

const response = await fetch(`https://api.piloterr.com/v2/laendleimmo/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as LndleImmoSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/laendleimmo/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Wohnung"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "BYaq56IEM4X",
      "url": "https://www.laendleimmo.at/immobilien/wohnung/allgemein/vorarlberg/bregenz/BYaq56IEM4X",
      "area": 82.52,
      "name": "In top Lage: 3,5-Zimmer-Wohnung mit 82,5m², großzügiger Terrasse und Tiefgaragenplatz in Höchst",
      "image": "https://static.laendleimmo.at/uploads/ad/57/48/29/fe263cd9-1932-4ff8-8998-7e1e5a9a6cdd-jpg-6a9a788359b92_l.jpg?v=1788508292",
      "price": 298000,
      "rooms": 3.5,
      "seller": "example",
      "location": "Höchst, Bregenz (Bezirk)",
      "area_display": "82,52 m²",
      "price_display": "€ 298.000",
      "rooms_display": "3,5 Zimmer"
    }
  ],
  "pagination": {
    "next": "https://www.laendleimmo.at/wohnung/vorarlberg?page=2",
    "page": 1,
    "per_page": 15,
    "total_pages": 168,
    "total_results": 2520
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].area` | number |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].rooms` | number |  |
| `results[].seller` | string |  |
| `results[].location` | string |  |
| `results[].area_display` | string |  |
| `results[].price_display` | string |  |
| `results[].rooms_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Ländle Immo plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Ländle Immo?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/laendleimmo/property` **100**, `/v2/laendleimmo/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Ländle Immo API return?

Each endpoint returns structured JSON: **Ländle Immo Property** — `id`, `url`, `area`, `name`, `image`, `phone`; **Ländle Immo Search** — `results[]`, `results[].id`, `results[].url`, `results[].area`, `results[].name`, `results[].image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Ländle Immo is a trademark of its respective owner. This repository is not affiliated with or endorsed by Ländle Immo. Examples are released under the MIT license.</sub>
