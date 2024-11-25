require 'sinatra'
require 'json'
require_relative 'palindrome'

set :bind, '0.0.0.0'
set :port, 5000

get '/' do
  "Hello World"
end

get '/api/v1/count-palindrome/*' do
  text = prams[:splat].first.to_s
  content_type :json
  count_palindrone(text)
end
