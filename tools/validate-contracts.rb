# Every contract file must be UTF-8 and parse as YAML.
#
# WHY THIS EXISTS (13 Nov 2026): one unquoted colon in a text value made a
# strict parser reject epn_deployments' whole components file. The app's
# Operators page then drew two empty bars and nothing else, the Sites links
# with it, and nobody could tell why: the data arrived, the tiles existed, and
# every component was silently missing. Three more files were broken the same
# way (a Latin-1 byte, a double-encoded apostrophe, another colon).
#
# Known-invalid files are listed, with a reason, in
# tools/known-invalid-contracts.txt; anything else that fails stops the push.
require 'yaml'
require 'date'

root = ARGV[0] || 'src/main/contracts'
known = {}
File.readlines(File.join(__dir__, 'known-invalid-contracts.txt'), chomp: true).each do |l|
  next if l.strip.empty? || l.start_with?('#')
  path, reason = l.split(/\s+#\s*/, 2)
  known[path.strip] = reason
end

failed = []
Dir.glob(File.join(root, '**', '*.{yaml,yml}')).sort.each do |f|
  bytes = File.binread(f)
  err =
    if bytes.empty?
      # An empty file broke every installed app's contract refresh (13 Nov).
      'empty: write [] for an empty list'
    elsif !bytes.dup.force_encoding('UTF-8').valid_encoding?
      'not valid UTF-8'
    else
      # A byte-order mark is allowed at the start of a YAML stream; noted only.
      puts "::warning file=#{f}::starts with a byte-order mark" if bytes.start_with?("\xEF\xBB\xBF".b)
      begin
        YAML.safe_load(bytes.force_encoding('UTF-8'), aliases: true, permitted_classes: [Date, Time, Symbol])
        nil
      rescue Psych::Exception => e
        e.message.sub(/^\(.*?\): /, '')
      end
    end
  next unless err
  if known.key?(f)
    puts "known invalid (#{known[f]}): #{f}"
  else
    failed << [f, err]
  end
end

stale = known.keys.reject { |k| File.exist?(k) }
stale.each { |k| puts "::warning::known-invalid entry no longer exists: #{k}" }

# Within one app's folder, a top-level name-code must be unique. A duplicate makes the
# app resolve one of the two entries to the wrong part, with no error (10 Dec 2026:
# EAIC28701 was defined twice in Portfolio's components). Kit codes inside a component
# (EIC1041 and the like) are not top-level, so they are not counted.
by_app = Hash.new { |h, k| h[k] = Hash.new { |g, c| g[c] = [] } }
Dir.glob(File.join(root, '**', '*.{yaml,yml}')).sort.each do |f|
  doc = begin
    YAML.safe_load(File.binread(f).force_encoding('UTF-8'), aliases: true, permitted_classes: [Date, Time, Symbol])
  rescue StandardError
    nil
  end
  next unless doc.is_a?(Array)
  doc.each do |entry|
    next unless entry.is_a?(Hash) && entry['name-code']
    by_app[File.dirname(f)][entry['name-code'].to_s] << File.basename(f)
  end
end
duplicates = []
by_app.each do |app, codes|
  codes.each { |code, files| duplicates << [app, code, files] if files.size > 1 }
end
duplicates.each do |app, code, files|
  puts "::error::duplicate name-code #{code} in #{app}: #{files.join(', ')}"
end

if failed.empty? && duplicates.empty?
  puts 'every contract file is UTF-8 and parses, and no app repeats a name-code'
else
  failed.each { |f, e| puts "::error file=#{f}::#{e}" }
  puts "#{failed.size} contract file(s) would be dropped whole by the app" unless failed.empty?
  puts "#{duplicates.size} name-code(s) repeated within an app" unless duplicates.empty?
  exit 1
end
