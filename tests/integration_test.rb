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

  def test_service_ping
    browser = Rack::Test::Session.new(Rack::MockSession.new(app))
    browser.get '/api/count-palindrome/service/ping', { text: 'hello world' }
    assert browser.last_response.ok?

    expected_response = { status: 'active' }.to_json
    assert_equal expected_response, browser.last_response.body
  end

  def test_run_palindrome_ok_string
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

  def test_run_palindrome_text_empty
    browser = Rack::Test::Session.new(Rack::MockSession.new(app))
    browser.get '/api/count-palindrome', { text: '' }
    assert browser.last_response.ok?

    expected_response = {
      error: true,
      string: 'Responce contains empty text',
      answer: 0
    }.to_json
    assert_equal expected_response, browser.last_response.body
  end

  def test_run_palindrome_text_pram_doesnt_exist
    browser = Rack::Test::Session.new(Rack::MockSession.new(app))
    browser.get '/api/count-palindrome'
    assert browser.last_response.ok?

    expected_response = {
      error: true,
      string: 'Responce contains empty text',
      answer: 0
    }.to_json
    assert_equal expected_response, browser.last_response.body
  end

  def test_run_palindrome_text_contains_non_ascii_characters
    browser = Rack::Test::Session.new(Rack::MockSession.new(app))
    browser.get '/api/count-palindrome', { text: '©' }
    assert browser.last_response.ok?

    expected_response = {
      error: true,
      string: 'Responce contains non-ascii text',
      answer: 0
    }.to_json
    assert_equal expected_response, browser.last_response.body
  end

  def test_run_palindrome_text_contains_a_palindrome
    browser = Rack::Test::Session.new(Rack::MockSession.new(app))
    browser.get '/api/count-palindrome', { text: 'racecar' }
    assert browser.last_response.ok?

    expected_response = {
      error: false,
      string: 'Responce contains palindromes',
      answer: 1
    }.to_json
    assert_equal expected_response, browser.last_response.body
  end

  def test_bad_endpoint
    browser = Rack::Test::Session.new(Rack::MockSession.new(app))
    browser.get '/api'

    expected_response = { error: true, string: 'Bad Endpoint', answer: 0 }.to_json
    assert_equal expected_response['error'], browser.last_response.body['error']
  end
end
