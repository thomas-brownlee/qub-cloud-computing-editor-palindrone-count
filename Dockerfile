# Use Rust image as a build stage
FROM ruby:3.2

ENV RACK_ENV=production

WORKDIR /app

COPY Gemfile ./

RUN bundle install

COPY ./src/ ./src

EXPOSE 80

CMD [ "ruby", "/app/src/app.rb" ]
