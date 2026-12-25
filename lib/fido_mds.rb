# frozen_string_literal: true

require 'json'
require_relative 'fido_mds/version'

module FidoMds
  class Error < StandardError; end

  class CommunityItem
    attr_accessor :aaguid, :name, :icon_light, :icon_dark

    def initialize(aaguid, attrs = {})
      @aaguid = aaguid
      @name = attrs['name']
      @icon_light = attrs['icon_light']
      @icon_dark = attrs['icon_dark']
    end

    def icon(mode = :light)
      mode == :light ? @icon_light : @icon_dark
    end
  end

  class OfficialItem
    attr_accessor :aaguid, :friendly_names, :icon

    def initialize(aaguid, attrs = {})
      @aaguid = aaguid
      @friendly_names = attrs['friendlyNames']
      @icon = attrs['icon']
    end

    def name(locale = 'en-US')
      @friendly_names[locale]
    end
  end

  class << self
    def find(aaguid)
      official_list[aaguid] || community_list[aaguid]
    end

    def community_list
      @community_list ||= begin
        source_list = JSON.parse File.read(__dir__ + '/../data/combined_aaguid.json')
        source_list.each_with_object({}) do |(aaguid, attributes), list|
          list[aaguid] = CommunityItem.new(aaguid, attributes)
        end
      end
    end

    def official_list
      @official_list ||= begin
        source_list = JSON.parse File.read(__dir__ + '/../data/convenience-metadata.json')
        source_list.select do |aaguid, attributes|
          attributes.is_a?(Hash)
        end.each_with_object({}) do |(aaguid, attributes), list|
          list[aaguid] = OfficialItem.new(aaguid, attributes)
        end
      end
    end
  end
end
