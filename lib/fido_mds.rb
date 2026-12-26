# frozen_string_literal: true

require 'json'
require_relative 'fido_mds/version'
require_relative 'fido_mds/base_item'
require_relative 'fido_mds/community_item'
require_relative 'fido_mds/official_item'

module FidoMds
  class << self
    def preload
      official_list && community_list
    end

    def find(aaguid)
      official_list[aaguid] || community_list[aaguid]
    end

    # NOTE: from 'https://github.com/passkeydeveloper/passkey-authenticator-aaguids'
    def community_list
      @community_list ||= begin
        source_list = JSON.parse File.read("#{__dir__}/../data/combined_aaguid.json")
        source_list.each_with_object({}) do |(aaguid, attributes), list|
          list[aaguid] = CommunityItem.new(aaguid, attributes)
        end
      end
    end

    # NOTE: from 'https://c-mds.fidoalliance.org'
    def official_list
      @official_list ||= begin
        source_list = JSON.parse File.read("#{__dir__}/../data/convenience-metadata.json")
        source_list.select do |_aaguid, attributes|
          attributes.is_a?(Hash)
        end.each_with_object({}) do |(aaguid, attributes), list|
          list[aaguid] = OfficialItem.new(aaguid, attributes)
        end
      end
    end
  end
end
