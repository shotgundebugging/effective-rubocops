# frozen_string_literal: true

require 'rubocop'
require 'cops/no_env'
require 'rubocop/rspec/support'

RSpec.describe Cops::NoEnv do
  include RuboCop::RSpec::ExpectOffense

  subject(:cop) { described_class.new(config) }

  let(:config) { RuboCop::Config.new }

  it 'registers an offense for ENV usage with []' do
    expect_offense(<<~RUBY)
      ENV['key']
      ^^^^^^^^^^ Do not use ENV. Use Figaro.env instead.
    RUBY

    expect_correction(<<~RUBY)
      Figaro.env.key!
    RUBY
  end

  it 'registers an offense for ENV usage with fetch' do
    expect_offense(<<~RUBY)
      ENV.fetch('key')
      ^^^^^^^^^^^^^^^^ Do not use ENV. Use Figaro.env instead.
    RUBY

    expect_correction(<<~RUBY)
      Figaro.env.key!
    RUBY
  end

  it 'registers an offense for ENV usage with fetch and default value' do
    expect_offense(<<~RUBY)
      ENV.fetch('key', 'default')
      ^^^^^^^^^^^^^^^^^^^^^^^^^^^ Do not use ENV. Use Figaro.env instead.
    RUBY

    expect_correction(<<~RUBY)
      Figaro.env.key? ? Figaro.env.key : 'default'
    RUBY
  end
end
