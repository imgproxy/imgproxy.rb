# frozen_string_literal: true

require "imgproxy/options_casters/group"
require "imgproxy/options_casters/float"
require "imgproxy/options_casters/string"

module Imgproxy
  module OptionsCasters
    # Casts `monochrome` processing option
    module Monochrome
      CASTER = Imgproxy::OptionsCasters::Group.new(
        intensity: Imgproxy::OptionsCasters::Float,
        color: Imgproxy::OptionsCasters::String,
      ).freeze

      def self.cast(raw)
        # Allow monochrome to be just a numeric
        return Imgproxy::OptionsCasters::Float.cast(raw) if raw.is_a?(Numeric)

        return raw unless raw.is_a?(Hash)
        return if raw[:intensity].nil?

        CASTER.cast(raw)
      end
    end
  end
end
