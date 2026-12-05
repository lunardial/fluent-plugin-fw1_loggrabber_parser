# fluent-plugin-fw1_loggrabber_parser

[![Gem Version](https://img.shields.io/gem/v/fluent-plugin-fw1_loggrabber_parser.svg)](https://rubygems.org/gems/fluent-plugin-fw1_loggrabber_parser)
[![Test](https://github.com/lunardial/fluent-plugin-fw1_loggrabber_parser/actions/workflows/test.yml/badge.svg)](https://github.com/lunardial/fluent-plugin-fw1_loggrabber_parser/actions/workflows/test.yml)
[![downloads](https://img.shields.io/gem/dt/fluent-plugin-fw1_loggrabber_parser.svg)](https://rubygems.org/gems/fluent-plugin-fw1_loggrabber_parser)
[![MIT License](https://img.shields.io/badge/license-MIT-blue.svg?style=flat)](LICENSE)

A [Fluentd](https://www.fluentd.org/) parser plugin for Check Point
FireWall-1 **LEA** logs written by
[FW1-LogGrabber](https://github.com/certego/fw1-loggrabber). It splits each
line into `key=value` pairs and turns them into record fields.

## Requirements

| fluent-plugin-fw1_loggrabber_parser | fluentd           | Ruby   |
|-------------------------------------|-------------------|--------|
| >= 1.0.1                            | v0.12.x - v1.x    | >= 2.7 |
| 1.0.0                               | v0.12.x - v1.x    | -      |

The 1.x series is tested against Fluentd v1 on Ruby 2.7 and 3.1 - 4.0.

## Installation

```bash
# fluent-package (formerly td-agent)
sudo fluent-gem install fluent-plugin-fw1_loggrabber_parser

# plain Ruby / Bundler
gem install fluent-plugin-fw1_loggrabber_parser
```

Official Fluentd container images and Helm charts do not include this plugin.
If you see `Unknown parser plugin 'fw1_loggrabber'`, install the gem in your
image, for example:

```dockerfile
FROM fluent/fluentd:v1.17-debian-1
USER root
RUN fluent-gem install fluent-plugin-fw1_loggrabber_parser
USER fluent
```

## Usage

Set `@type fw1_loggrabber` in a `<parse>` section, for example with `in_tail`:

```
<source>
  @type tail
  path /var/log/fw1.log
  pos_file /var/log/fluent/fw1.log.pos
  tag fw1.log
  <parse>
    @type fw1_loggrabber
  </parse>
</source>
```

On Fluentd v0.12, write `format fw1_loggrabber` instead of the `<parse>`
section.

### Example

FW1-LogGrabber must write its output with `|` (0x7c) as the field separator.
A line such as

```
time=2016-04-18 17:11:20|action=drop|orig=192.168.0.155|src=192.168.0.90|dst=224.0.0.252|service=5355|proto=udp
```

is parsed into

```json
{
  "time": "2016-04-18 17:11:20",
  "action": "drop",
  "orig": "192.168.0.155",
  "src": "192.168.0.90",
  "dst": "224.0.0.252",
  "service": "5355",
  "proto": "udp"
}
```

- All values are kept as strings.
- A `|` escaped as `\|` stays part of the value, including the backslash.
- The event time is the time the line is read. The `time` field is kept as a
  record field and is not used as the event time.

## Parameters

This parser has no parameters.

## Development

The easiest way is the included [Dev Container](.devcontainer/devcontainer.json)
(VS Code / GitHub Codespaces), which sets up Ruby and runs `bundle install`:

```bash
bundle exec rake spec

# with a local coverage report (coverage/index.html)
COVERAGE=1 bundle exec rake spec
```

Without the Dev Container, any Docker host works:

```bash
docker run --rm -v "$PWD":/app -w /app ruby:3.4 \
  bash -c "bundle install && bundle exec rake spec"
```

Bug reports and pull requests are welcome on
[GitHub](https://github.com/lunardial/fluent-plugin-fw1_loggrabber_parser).

## License

The gem is available as open source under the terms of the [MIT License](LICENSE).
