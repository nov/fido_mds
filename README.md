# FidoMds

FIDO Metadata Service w/ Community List Fallback

Since [the community list](https://github.com/passkeydeveloper/passkey-authenticator-aaguids) is deprecated, this gem follows its [migration guidance](https://github.com/passkeydeveloper/passkey-authenticator-aaguids/wiki/RP-Fallback) and handle official FIDO Metadata Convenience Service ([c-mds.fidoalliance.org](https://c-mds.fidoalliance.org)) as primary source and deprecated community list as fallback.

ref.)
- [FIDO Alliance Metadata Service](https://fidoalliance.org/metadata/)
- [FIDO Metadata Convenience Service](https://c-mds.fidoalliance.org)
- [deprecated community list](https://github.com/passkeydeveloper/passkey-authenticator-aaguids)

## Installation

Install the gem and add to the application's Gemfile by executing:

```bash
bundle add fido_mds
```

If bundler is not being used to manage dependencies, install the gem by executing:

```bash
gem install fido_mds
```

## Usage

```ruby
# (optional) preload all data (approx. 7.5MB for community list, 4.8MB for official list)
FidoMds.preload


aaguid = 'fbfc3007-154e-4ecc-8c0b-6e020557d7bd'

item = FidoMds.find(aaguid)
# => `FidoMds::OfficialItem` when registered in FIDO MDS
# => `FidoMds::CommunityItem` when registered in community list as fallback
# => `nil` when nothing registered in both registries.

item.name # => Apple Passwords
item.name('en-US') # => Apple Passwords
item.name('ja-JP') # => Apple Passwords (when no name for the given locale, en-US name would be returned)

item.icon # => data:image/svg+xml;...
item.icon(:dark) # => data:image/svg+xml;... (can be `nil`)
item.icon(:light) # => data:image/svg+xml;...

item.provider_icon # => data:image/svg+xml;... (`nil` on community list items)
item.provider_icon(:dark) # => data:image/svg+xml;... (`nil` on community list items)
item.provider_icon(:light) # => data:image/svg+xml;... (`nil` on community list items)
```

## Update Source Metadata

Download metadata from https://c-mds.fidoalliance.org and update `data/convenience-metadata.json`.

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/nov/fido_mds. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/nov/fido_mds/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the FidoMds project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/nov/fido_mds/blob/main/CODE_OF_CONDUCT.md).
