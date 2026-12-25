module FidoMds
  class OfficialItem
    DEFAULT_LOCALE = 'en-US'

    attr_accessor :aaguid, :friendly_names, :icon

    def initialize(aaguid, attrs = {})
      @aaguid = aaguid
      @friendly_names = attrs['friendlyNames']
      @icon = attrs['icon']
    end

    def icon(_ = nil)
      @icon
    end

    def name(locale = DEFAULT_LOCALE)
      @friendly_names[locale] || @friendly_names[DEFAULT_LOCALE]
    end
  end
end