# frozen_string_literal: true

module Cops
  class NoEnv < RuboCop::Cop::Base
    extend RuboCop::Cop::AutoCorrector

    MSG = 'Do not use ENV. Use Figaro.env instead.'

    RESTRICT_ON_SEND = %i[\[\] fetch].freeze

    def_node_matcher :env?, <<-PATTERN
      (send (const nil? :ENV) {:[] :fetch} ...)
    PATTERN

    def on_send(node)
      expression = env?(node)
      return unless expression

      add_offense(node, message: MSG) do |corrector|
        if node.method_name == :fetch && node.arguments.count == 2
          corrector.replace(node, "Figaro.env.#{node.arguments.first.value}? ? Figaro.env.#{node.arguments.first.value} : #{node.arguments.last.source}")
        else
          corrector.replace(node, "Figaro.env.#{node.arguments.first.value}!")
        end
      end
    end
  end
end
