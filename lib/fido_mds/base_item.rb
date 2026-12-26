# frozen_string_literal: true

module FidoMds
  class BaseItem
    DEFAULT_LOCALE = 'en-US'
    DEFAULT_ICON_MODE = :light

    attr_accessor :aaguid

    def initialize(aaguid)
      @aaguid = aaguid
    end
  end
end
