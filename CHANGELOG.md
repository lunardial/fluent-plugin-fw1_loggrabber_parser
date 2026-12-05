# Changelog

All notable changes to this project are documented in this file.

## 1.0.1 - 2026-12-06

Maintenance only. Parsing behaviour is unchanged.

### Changed

- Declare `fluentd >= 0.12, < 2` as a runtime dependency and Ruby >= 2.7.
- Fix the gem metadata: homepage, source code and issue tracker links, and
  the contact address.
- Keep the version in a `VERSION` file. The unused
  `lib/fluent/plugin/parser_fw1_loggrabber/version.rb` is removed.
- Rewrite the README for Fluentd v1 (`<parse>` section, fluent-package).
- Move the specs to the Fluentd v1 test driver.

### Added

- GitHub Actions CI on Ruby 2.7 and 3.1 - 4.0, a release workflow using
  RubyGems Trusted Publishing, and Dependabot for GitHub Actions.
- `LICENSE` file and a Dev Container for development.

## 1.0.0 - 2016-05-20

- Initial release.
