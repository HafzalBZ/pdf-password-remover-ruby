require "open3"

module PdfPasswordRemover
  def self.decrypt_pdf(file, password)
    raise ArgumentError, "Invalid password format" if password.match?(/[\r\n\x00]/)

    output, _error, status = Open3.capture3(
      "qpdf", "--warning-exit-0", "--password-file=-", "--decrypt",
      File.expand_path(file), "-", stdin_data: password + "\n", binmode: true
    )
    raise IOError, "Unable to unlock PDF" unless status.success?

    output
  end
end
