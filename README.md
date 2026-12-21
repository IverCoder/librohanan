# Librohanan

A small Flutter app for Philippine notarial registers. It does two things:

- **Pangitag Page**: type a Doc number and see which Page it belongs on.
- **Pangitag Doc**: type a Page number and see the range of Doc numbers that belong on it.

The app's text is in Bisaya.

## The rules

Every Book of a notarial register holds Docs 1 to 525, five to a Page, on Pages 2 to 106. Page 1 holds no Docs. Doc numbers count within one Book, so every Book starts again at Doc 1 on Page 2.

```
expected Page = ceil(doc / 5) + 1
first Doc     = (page - 2) * 5 + 1
last Doc      = first Doc + 4
```

The rules are in [`lib/src/register_rules.dart`](lib/src/register_rules.dart) and tested in [`test/register_rules_test.dart`](test/register_rules_test.dart).

## Building

Requires Flutter 3.50 or later.

```sh
flutter pub get
flutter test
flutter run
```

## License

Copyright © 2026 Iverson Briones

Librohanan is free software: you can redistribute it and/or modify it under the terms of the [GNU Affero General Public License](LICENSE), version 3 or (at your option) any later version.
