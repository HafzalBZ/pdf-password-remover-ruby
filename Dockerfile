FROM ruby:3.3-bookworm
USER root
RUN apt-get update && apt-get install -y --no-install-recommends qpdf && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY . .
RUN gem build pdf-password-remover.gemspec && gem install --local *.gem
CMD ["sh", "test.sh"]
