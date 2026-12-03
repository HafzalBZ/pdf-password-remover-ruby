require "open3"

module PdfPasswordRemover
  def self.decrypt_pdf(file, password)
    raise ArgumentError, "Invalid password format" if password.match?(/[\r\n\x00]/)
    unless RUBY_PLATFORM.match?(/aarch64.*linux/)
      raise IOError, "Bundled qpdf requires Linux ARM64"
    end
    engine = File.expand_path("../engine/qpdf", __dir__)

    output, _error, status = Open3.capture3(
      engine, "--warning-exit-0", "--password-file=-", "--decrypt",
      File.expand_path(file), "-", stdin_data: password + "\n", binmode: true
    )
    raise IOError, "Unable to unlock PDF" unless status.success?

    output
  end
end
