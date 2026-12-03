require "pdf_password_remover"
STDOUT.binmode
STDOUT.write(PdfPasswordRemover.decrypt_pdf(*ARGV))
