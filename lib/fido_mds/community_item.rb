module FidoMds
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
end