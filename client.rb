# frozen_string_literal: true

module Darkanddarker
  BUILD = 'h8v3-abb227'
  SCORES = { "core" => 5, "utils" => 7, "misc" => 8 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 3 }.keys.sort
  end
end

puts Darkanddarker::BUILD if $PROGRAM_NAME == __FILE__
# page-h8v3-abb227
