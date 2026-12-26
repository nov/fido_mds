# frozen_string_literal: true

module FidoMds
  class OfficialItem < BaseItem
    attr_accessor :friendly_names, :icon, :icon_dark, :provider_logo_light, :provider_logo_dark

    def initialize(aaguid, attrs = {})
      super aaguid
      @friendly_names = attrs['friendlyNames']
      @icon = attrs['icon']
      @icon_dark = attrs['iconDark']
      @provider_logo_light = attrs['providerLogoLight']
      @provider_logo_dark = attrs['providerLogoDark']
    end

    def name(locale = DEFAULT_LOCALE)
      @friendly_names[locale] || @friendly_names[DEFAULT_LOCALE]
    end

    def icon(mode = DEFAULT_ICON_MODE)
      mode == DEFAULT_ICON_MODE ? @icon : @icon_dark
    end

    def provider_logo(mode = DEFAULT_ICON_MODE)
      mode == DEFAULT_ICON_MODE ? @provider_logo_light : @provider_logo_dark
    end
  end
end
