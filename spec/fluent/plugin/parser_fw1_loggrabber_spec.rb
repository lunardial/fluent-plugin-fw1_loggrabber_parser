# -*- coding: utf-8 -*-

require 'fluent/test'
require 'fluent/test/driver/parser'
require 'fluent/plugin/parser_fw1_loggrabber'

# fluent/test loads test-unit, whose autorunner would otherwise try to parse
# RSpec's command line arguments and make `rake spec` exit with status 1.
Test::Unit::AutoRunner.need_auto_run = false if defined?(Test::Unit::AutoRunner)

RSpec.describe Fluent::TextParser::Fw1LoggrabberParser do
  LOG = 'time=2016-04-18 17:11:20|action=drop|orig=192.168.0.155|i/f_dir=inbound|i/f_name=eth1|has_accounting=0|uuid=<00000000,00000000,00000000,00000000>|product=VPN-1 & FireWall-1|rule=4|rule_uid={6F779801F-9827-4084-A513-8C6094CCDF29}|src=192.168.0.90|s_port=54438|dst=224.0.0.252|service=5355|proto=udp|__policy_id_tag=product=VPN-1 & FireWall-1[db_tag={EFBF0C12-72BB-5542-909E-6976080402E5};mgmt=mgmt_4400;date=1460945227;policy_name=Standard]|origin_sic_name=cn=cp_mgmt,o=4400..wewbq8'
  LOG_WITH_ESCAPED_SEPARATOR = 'time=2016-04-18 17:11:20|action=drop|orig=192.168.0.155|i/f_dir=inbound|i/f_name=eth1|has_accounting=0|uuid=<00000000,00000000,00000000,00000000>|product=VPN-1 & FireWall-1|rule=4|rule_uid={6F779801F-9827-4084-A513-8C6094CCDF29}|src=192.168.0.90|s_port=54438|dst=224.0.0.252|service=5355|proto=udp|__policy_id_tag=product=VPN-1 & FireWall-1[db_tag={EFBF0C12-72BB-5542-909E-6976080402E5};mgmt=mgmt_4400;date=1460945227;policy_name=Standard\|Irregular]|origin_sic_name=cn=cp_mgmt,o=4400..wewbq8'

  EXPECTED = {
    '__policy_id_tag' => 'product=VPN-1 & FireWall-1[db_tag={EFBF0C12-72BB-5542-909E-6976080402E5};mgmt=mgmt_4400;date=1460945227;policy_name=Standard]',
    'action'          => 'drop',
    'dst'             => '224.0.0.252',
    'has_accounting'  => '0',
    'i/f_dir'         => 'inbound',
    'i/f_name'        => 'eth1',
    'orig'            => '192.168.0.155',
    'origin_sic_name' => 'cn=cp_mgmt,o=4400..wewbq8',
    'product'         => 'VPN-1 & FireWall-1',
    'proto'           => 'udp',
    'rule'            => '4',
    'rule_uid'        => '{6F779801F-9827-4084-A513-8C6094CCDF29}',
    's_port'          => '54438',
    'service'         => '5355',
    'src'             => '192.168.0.90',
    'time'            => '2016-04-18 17:11:20',
    'uuid'            => '<00000000,00000000,00000000,00000000>',
  }.freeze

  before :all do
    Fluent::Test.setup
  end

  let(:driver) { Fluent::Test::Driver::Parser.new(described_class).configure('') }

  def parse(text)
    result = nil
    driver.instance.parse(text) { |time, record| result = [time, record] }
    result
  end

  it "is registered as the fw1_loggrabber parser" do
    expect(Fluent::Plugin.new_parser('fw1_loggrabber')).to be_a(described_class)
  end

  describe "#parse" do
    it "returns a record for a LEA log line" do
      time, record = parse(LOG)
      expect(record).to eq(EXPECTED)
      expect(time).to be_a(Fluent::EventTime)
    end

    it "keeps an escaped separator inside a value" do
      _, record = parse(LOG_WITH_ESCAPED_SEPARATOR)
      expect(record).to eq(EXPECTED.merge(
        '__policy_id_tag' => 'product=VPN-1 & FireWall-1[db_tag={EFBF0C12-72BB-5542-909E-6976080402E5};mgmt=mgmt_4400;date=1460945227;policy_name=Standard\|Irregular]'
      ))
    end

    it "returns an empty record for empty text" do
      _, record = parse("")
      expect(record).to eq({})
    end

    it "returns an empty record for nil" do
      _, record = parse(nil)
      expect(record).to eq({})
    end

    it "uses the current time as the event time" do
      before = Fluent::EventTime.now.to_i
      time, _ = parse(LOG)
      expect(time.to_i).to be_between(before, Fluent::EventTime.now.to_i)
    end
  end
end
