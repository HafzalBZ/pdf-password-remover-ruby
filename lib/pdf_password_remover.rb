require "open3"

module PdfPasswordRemover
  def self.decrypt_pdf(file, password)
    raise ArgumentError, "Invalid password format" if password.match?(/[\r\n\x00]/)
    binary = case RUBY_PLATFORM
             when /aarch64.*linux/ then "qpdf"
             when /x86_64.*linux/ then "qpdf-x86_64"
             when /arm64.*darwin/ then "macos-arm64/bin/qpdf"
             when /x86_64.*darwin/ then "macos-x86_64/bin/qpdf"
             when /(?:x64|x86_64).*(?:mingw|mswin)/ then "windows-x86_64/qpdf.exe"
             else raise IOError, "Unsupported platform for bundled qpdf"
             end
    engine = File.expand_path("../engine/#{binary}", __dir__)

    output, _error, status = Open3.capture3(
      engine, "--warning-exit-0", "--password-file=-", "--decrypt",
      File.expand_path(file), "-", stdin_data: password + "\n", binmode: true
    )
    raise IOError, "Unable to unlock PDF" unless status.success?

    output
  end
end
