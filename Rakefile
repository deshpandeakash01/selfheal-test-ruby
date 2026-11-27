require "rake/testtask"

Rake::TestTask.new(:test) do |t|
  t.libs << "lib" << "test"
  t.pattern = "test/*_test.rb"
  t.warning = false
end

desc "Lint: Ruby's own warnings (e.g. an unused variable) are errors"
task :lint do
  failed = false
  Dir["lib/**/*.rb", "test/**/*.rb"].sort.each do |file|
    output = IO.popen(["ruby", "-wc", file], err: %i[child out], &:read)
    warnings = output.lines.grep(/warning:/)
    next if warnings.empty?

    failed = true
    warnings.each { |w| puts w }
  end
  abort "Lint failed: fix the warnings above." if failed
  puts "Lint passed."
end

task default: %i[lint test]
