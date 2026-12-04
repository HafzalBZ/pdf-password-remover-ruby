Gem::Specification.new do |spec|
  spec.name = "pdf-password-remover"
  spec.version = "0.1.1"
  spec.authors = ["HafzalBZ"]
  spec.summary = "Unlock a PDF with a supplied password"
  source_url = "https://github.com/HafzalBZ/pdf-password-remover-ruby"
  spec.homepage = "https://hafzalbz.github.io/pdf-password-remover/"
  spec.license = "MIT"
  spec.metadata = {
    "source_code_uri" => source_url,
    "documentation_uri" => "#{source_url}#readme"
  }
  spec.files = Dir["lib/**/*.rb", "engine/**/*", "LICENSE", "README.md"]
  spec.required_ruby_version = ">= 3.1"
end
