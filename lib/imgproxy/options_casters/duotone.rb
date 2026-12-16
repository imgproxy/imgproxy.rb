# frozen_string_literal: true

require "imgproxy/options_casters/group"
require "imgproxy/options_casters/float"
require "imgproxy/options_casters/string"

module Imgproxy
  module OptionsCasters
    # Casts `duotone` processing option
    module Duotone
      CASTER = Imgproxy::OptionsCasters::Group.new(
        intensity: Imgproxy::OptionsCasters::Float,
        color1: Imgproxy::OptionsCasters::String,
        color2: Imgproxy::OptionsCasters::String,
      ).freeze

      def self.cast(raw)
        # Allow duotone to be just a numeric
        return Imgproxy::OptionsCasters::Float.cast(raw) if raw.is_a?(Numeric)

        return raw unless raw.is_a?(Hash)
        return if raw[:intensity].nil?

        CASTER.cast(raw)
      end
    end
  end
end
