Gem::Specification.new do |spec|
  spec.name = "pdf-password-remover"
  spec.version = "0.1.0"
  spec.authors = ["HafzalBZ"]
  spec.summary = "Unlock a PDF with a supplied password"
  spec.homepage = "https://github.com/HafzalBZ/pdf-password-remover-ruby"
  spec.license = "MIT"
  spec.metadata = {
    "source_code_uri" => spec.homepage,
    "documentation_uri" => "#{spec.homepage}#readme"
  }
  spec.files = Dir["lib/**/*.rb", "engine/**/*", "LICENSE", "README.md"]
  spec.required_ruby_version = ">= 3.1"
end
