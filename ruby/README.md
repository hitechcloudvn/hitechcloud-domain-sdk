# hitechcloud-domain (Ruby)

Official Ruby SDK for HiTechCloud Domains & DNS. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-domain", git: "https://github.com/hitechcloudvn/hitechcloud-domain-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/domain"

client = HiTechCloudDomain::Client.new # reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
```

Errors inherit from `HiTechCloudDomain::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
