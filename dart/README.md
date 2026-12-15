# World Time API - Dart/Flutter Client

World Time looks up the current local time, date, and timezone for any city, or for any latitude and longitude. Search by city name to get matching locations with country codes, IANA timezone identifiers, UTC offsets, and formatted times in 12-hour, 24-hour, and ISO 8601 formats.

[![pub package](https://img.shields.io/pub/v/apiverve_worldtime.svg)](https://pub.dev/packages/apiverve_worldtime)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [World Time API](https://apiverve.com/marketplace/worldtime?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_worldtime: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_worldtime/apiverve_worldtime.dart';

void main() async {
  final client = WorldtimeClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'city': 'San Francisco'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "search": "San Francisco",
    "foundCities": [
      {
        "city": "San Francisco",
        "city_ascii": "San Francisco",
        "country": "United States of America",
        "iso2": "US",
        "iso3": "USA",
        "province": "California",
        "state_ansi": "CA",
        "timezone": "America/Los_Angeles",
        "exactCity": true,
        "exactProvince": false,
        "time": "12:50",
        "time24": "12:50:14",
        "time12": "12:50:14 PM",
        "date": "2026-12-09",
        "day": "Wednesday",
        "month": "December",
        "year": "2026",
        "unix": "1796849414",
        "dst": false,
        "dst_start": "2027-03-14 03:00:00",
        "dst_end": "2027-11-07 01:00:00",
        "dst_name": "PST",
        "utc_offset": "-08:00",
        "datetime": "2026-12-09T12:50:14-08:00",
        "utc_datetime": "2026-12-09T20:50:14Z",
        "day_of_year": 343,
        "week_number": 50
      },
      {
        "city": "San Francisco",
        "city_ascii": "San Francisco",
        "country": "Argentina",
        "iso2": "AR",
        "iso3": "ARG",
        "province": "Córdoba",
        "timezone": "America/Argentina/Cordoba",
        "exactCity": true,
        "exactProvince": false,
        "time": "17:50",
        "time24": "17:50:14",
        "time12": "05:50:14 PM",
        "date": "2026-12-09",
        "day": "Wednesday",
        "month": "December",
        "year": "2026",
        "unix": "1796849414",
        "dst": false,
        "dst_start": null,
        "dst_end": null,
        "dst_name": "-03",
        "utc_offset": "-03:00",
        "datetime": "2026-12-09T17:50:14-03:00",
        "utc_datetime": "2026-12-09T20:50:14Z",
        "day_of_year": 343,
        "week_number": 50
      }
    ]
  }
}
```

## API Reference

- **API Home:** [World Time API](https://apiverve.com/marketplace/worldtime?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/worldtime](https://docs.apiverve.com/ref/worldtime?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
