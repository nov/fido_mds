# frozen_string_literal: true

module FidoMds
  class CommunityItem < BaseItem
    attr_accessor :name, :icon_light, :icon_dark

    def initialize(aaguid, attrs = {})
      super aaguid
      @name = attrs['name']
      @icon_light = attrs['icon_light']
      @icon_dark = attrs['icon_dark']
    end

    def name(_ = nil)
      @name
    end

    def icon(mode = DEFAULT_ICON_MODE)
      mode == DEFAULT_ICON_MODE ? @icon_light : @icon_dark
    end

    def provider_logo(_ = nil)
      nil
    end
  end
end
