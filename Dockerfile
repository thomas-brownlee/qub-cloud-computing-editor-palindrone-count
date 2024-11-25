# Use Rust image as a build stage
FROM ruby:3.2

WORKDIR /app

COPY Gemfile ./

RUN bundle install

COPY ./src/ ./src

EXPOSE 80

ENV RACK_ENV production


CMD [ "ruby", "/app/src/app.rb" ]
