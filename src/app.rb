# frozen_string_literal: true

require 'sinatra'
require 'sinatra/cross_origin'
require 'json'
require_relative 'palindrome'

configure do
  enable :cross_origin
  set :protection, except: :http_host
  set :bind, '127.0.0.1'
  set :port, 80
end

before do
  headers 'Access-Control-Allow-Origin' => '*'
end

options '*' do
  headers 'Access-Control-Allow-Methods' => 'GET, POST, PUT, DELETE, OPTIONS',
          'Access-Control-Allow-Headers' => 'Content-Type, Authorization, X-Requested-With'
  status 200
end

# An entry point with information for the user to connect to the correct location
get '/' do
  'Palindrome counter endpoint. </br> Access the endpoint /api/latest/ to get the latest function calls'
end

get '/api' do
  'Palindrome counter api endpoint. </br> Access the endpoint /api/latest/ to get the latest function calls'
end

get '/api/v1' do
  'Palindrome counter api endpoint. V1 endpoint'
end

get '/api/service' do
  'Is an api endpoint for service calls.'
end

get '/api/service/health-check/' do
  content_type :json
  responce = { "responce": 'empty' }
  responce.to_json
end

get '/api/latest/' do
  content_type :json
  responce = {
    "latest_function": '/api/v1/count-palindrome/',
    "latest_text_input": '',
    "latest_health_endpoint": '/api/health-check/'
  }
  responce.to_json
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
