# frozen_string_literal: true

require 'sinatra'
require 'sinatra/cross_origin'
require 'json'
require_relative 'palindrome'

configure do
  enable :cross_origin
  set :protection, except: :http_host
end

before do
  response.headers['Access-Control-Allow-Origin'] = '*'
end

options '*' do
  response.headers['Access-Control-Allow-Methods'] = 'GET, POST, PUT, DELETE, OPTIONS'
  response.headers['Access-Control-Allow-Headers'] = 'Content-Type, Authorization, X-Requested-With'
  200
end

set :bind, '0.0.0.0'
set :port, 5000

# An entry point with information for the user to connect to the correct location
get '/' do
  'Palindrome counter api endpoint. Access the endpoint by entering the URL /api/v1/count-palindrome/:text'
end

# This endpoint is to return the value from the function count_palindrome
get '/api/v1/count-palindrome/*' do
  text = params[:splat].first.to_s
  content_type :json
  count_palindrome(text).to_json
end

# This endpoint is to return a message string for it being a bad endpoint
not_found do
  content_type :json
  { error: true, string: 'Bad Endpoint', answer: 0 }.to_json
end
