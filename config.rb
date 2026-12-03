# frozen_string_literal: true

module Darkanddarker
  BUILD = 'h8v3-abb227'
  SCORES = { "core" => 4, "utils" => 5, "misc" => 5 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 6 }.keys.sort
  end
end

puts Darkanddarker::BUILD if $PROGRAM_NAME == __FILE__
# page-h8v3-abb227
