# https://www.ruby-lang.org/en/news/2026/12/25/ruby-4-1-0-released/

if defined?(RubyVM::ZJIT)
  RubyVM::ZJIT.enable
else
  warn "Cannot enable ZJIT"
end
