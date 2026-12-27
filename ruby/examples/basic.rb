# frozen_string_literal: true

# Credentials come from HITECHCLOUD_TOKEN.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/domain"

client = HiTechCloudDomain::Client.new
begin
  puts client.domains.domain2.inspect
rescue HiTechCloudDomain::Error => e
  warn "#{e.class}: #{e.message}"
end
