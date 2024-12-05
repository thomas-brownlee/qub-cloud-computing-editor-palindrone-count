# frozen_string_literal: true

ENV['APP_ENV'] = 'test'

require_relative '../src/app'
require 'test/unit'
require 'rack/test'

# Class to run integration tests on the Sinatra application
class HelloWorldTest < Test::Unit::TestCase
  include Rack::Test::Methods

  def app
    Sinatra::Application
  end

  def test_it_says_hello_world
    browser = Rack::Test::Session.new(Rack::MockSession.new(app))
    browser.get '/api/count-palindrome', { text: 'hello world' }
    assert browser.last_response.ok?

    expected_response = {
      error: false,
      string: 'Responce doesnt contain a palindrome',
      answer: 0
    }.to_json
    assert_equal expected_response, browser.last_response.body
  end
end
