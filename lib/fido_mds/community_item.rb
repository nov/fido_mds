module FidoMds
  class CommunityItem
    DEFAULT_ICON_MODE = :light

    attr_accessor :aaguid, :name, :icon_light, :icon_dark

    def initialize(aaguid, attrs = {})
      @aaguid = aaguid
      @name = attrs['name']
      @icon_light = attrs['icon_light']
      @icon_dark = attrs['icon_dark']
    end

    def icon(mode = DEFAULT_ICON_MODE)
      mode == :light ? @icon_light : @icon_dark
    end

    def name(_ = nil)
      @name
    end
  end
end