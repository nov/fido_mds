module FidoMds
  class OfficialItem < BaseItem
    attr_accessor :friendly_names, :provider_logo_light, :provider_logo_dark

    def initialize(aaguid, attrs = {})
      super aaguid
      @icon_light = attrs['icon']
      @icon_dark = attrs['iconDark']
      @friendly_names = attrs['friendlyNames']
      @provider_logo_light = attrs['providerLogoLight']
      @provider_logo_dark = attrs['providerLogoDark']
    end

    def name(locale = DEFAULT_LOCALE)
      @friendly_names[locale] || @friendly_names[DEFAULT_LOCALE]
    end

    def provider_logo(mode = DEFAULT_ICON_MODE)
      mode == DEFAULT_ICON_MODE ? @provider_logo_light : @provider_logo_dark
    end
  end
end