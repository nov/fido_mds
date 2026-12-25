module FidoMds
  class BaseItem
    DEFAULT_LOCALE = 'en-US'
    DEFAULT_ICON_MODE = :light

    attr_accessor :aaguid, :icon_light, :icon_dark

    def initialize(aaguid)
      @aaguid = aaguid
    end

    def icon(mode = DEFAULT_ICON_MODE)
      mode == DEFAULT_ICON_MODE ? @icon_light : @icon_dark
    end
  end
end