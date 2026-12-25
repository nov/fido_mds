module FidoMds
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
end