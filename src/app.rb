require 'sinatra'
require 'json'
require_relative 'palindrome'

set :bind, '0.0.0.0'
set :port, 5000

# Endpoint to tell user what is the endpoint for the function
get '/' do
  "Hello World"
end
