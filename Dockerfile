FROM ruby:3.3-bookworm
USER root
RUN ! command -v qpdf
WORKDIR /app
COPY . .
RUN gem build pdf-password-remover.gemspec && gem install --local *.gem
CMD ["sh", "test.sh"]
