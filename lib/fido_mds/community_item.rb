module FidoMds
  class CommunityItem < BaseItem
    attr_accessor :name

    def initialize(aaguid, attrs = {})
      super aaguid
      @icon_light = attrs['icon_light']
      @icon_dark = attrs['icon_dark']
      @name = attrs['name']
    end

    def name(_ = nil)
      @name
    end

    def provider_logo(_ = nil)
      nil
    end
  end
end