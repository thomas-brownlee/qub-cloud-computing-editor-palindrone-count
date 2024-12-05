# frozen_string_literal: true

require 'sinatra'
require 'sinatra/cross_origin'
require 'json'
require_relative 'palindrome'

configure do
  enable :cross_origin
  set :protection, except: :http_host
  set :bind, '0.0.0.0'
  set :port, 80
end

before do
  headers 'Access-Control-Allow-Origin' => '*'
end

options '*' do
  headers 'Access-Control-Allow-Methods' => 'GET',
          'Access-Control-Allow-Headers' => 'Content-Type, Authorization, X-Requested-With'
  status 200
end

# An entry point with information for the user to connect to the correct location
get '/api/count-palindrome/service/ping' do
  responce = { "status": 'active' }
  responce.to_json
end

# This endpoint is to return the value from the function count_palindrome
get '/api/count-palindrome' do
  text = params[:text]

  text = '' if text.nil? || text.empty?
  content_type :json
  count_palindrome(text).to_json
end

# This endpoint is to return a message string for it being a bad endpoint
not_found do
  content_type :json
  { error: true, string: 'Bad Endpoint', answer: 0 }.to_json
end
