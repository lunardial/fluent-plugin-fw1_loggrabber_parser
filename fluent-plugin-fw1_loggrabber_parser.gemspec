# coding: utf-8
lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)

Gem::Specification.new do |spec|
  spec.name          = "fluent-plugin-fw1_loggrabber_parser"
  spec.version       = File.read("VERSION").strip
  spec.authors       = ["Tomoyuki Sugimura"]
  spec.email         = ["12116691+lunardial@users.noreply.github.com"]

  spec.summary       = %q{Fluentd parser plugin for Check Point FireWall-1 LEA logs from FW1-LogGrabber}
  spec.description   = %q{A Fluentd parser plugin that parses Check Point FireWall-1 LEA logs written by FW1-LogGrabber ('|'-separated key=value pairs) into records.}
  spec.homepage      = "https://github.com/lunardial/fluent-plugin-fw1_loggrabber_parser"
  spec.license       = "MIT"
  spec.metadata      = {
    "source_code_uri" => "https://github.com/lunardial/fluent-plugin-fw1_loggrabber_parser",
    "bug_tracker_uri" => "https://github.com/lunardial/fluent-plugin-fw1_loggrabber_parser/issues",
    "rubygems_mfa_required" => "true",
  }

  spec.files         = `git ls-files`.split($/)
  spec.executables   = spec.files.grep(%r{^bin/}) { |f| File.basename(f) }
  spec.test_files    = spec.files.grep(%r{^(test|spec|features)/})
  spec.require_paths = ["lib"]

  spec.required_ruby_version = ">= 2.7"

  spec.add_runtime_dependency "fluentd", ">= 0.12", "< 2"

  spec.add_development_dependency "bundler"
  spec.add_development_dependency "rake", ">= 13.0"
  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "test-unit", "~> 3.0"
end
