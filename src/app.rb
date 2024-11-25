require 'sinatra'
require 'json'
require_relative 'palindrome'

set :bind, '0.0.0.0'
set :port, 5000

get '/' do
  "Hello World"
end
