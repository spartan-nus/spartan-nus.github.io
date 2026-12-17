# Checks the site's data files before the build, so a bad edit fails with a
# readable message (shown in the GitHub Actions run) instead of a cryptic one.
#
# Run locally with: ruby .github/scripts/check-data.rb
require "yaml"

REQUIRED = {
  "_data/news.yml" => %w[date title description],
  "_data/events.yml" => %w[date title description],
  "_data/publications.yml" => %w[venue title authors where],
  "_data/research.yml" => %w[title description link],
  "_data/highlights.yml" => %w[type title image link],
}
IMAGE_FIELDS = { "_data/highlights.yml" => "image" }
PEOPLE_FILE = "_data/people.yml"
PEOPLE_SECTIONS = %w[pi collaborators team alumni]

$errors = []

def error(file, msg)
  $errors << "#{file}: #{msg}"
  puts "::error file=#{file}::#{msg}"
end

def blank?(v) = v.nil? || v.to_s.strip.empty?

def label(item, i)
  name = item.is_a?(Hash) && (item["title"] || item["name"])
  name ? "entry ##{i + 1} (\"#{name}\")" : "entry ##{i + 1}"
end

def load(file)
  File.readlines(file).each_with_index do |line, i|
    if line.include?("\t")
      error(file, "line #{i + 1} contains a Tab character. Replace it with spaces " \
                  "(the online editor cannot read files with Tabs).")
      return nil
    end
  end
  YAML.safe_load_file(file)
rescue Psych::SyntaxError
  error(file, "has a formatting error #{locate_syntax_error(file)}. " \
              "Check that every line of an entry is indented the same way and that quotes are closed.")
  nil
end

# Psych often reports only where the enclosing list starts, so find the first
# entry whose addition makes the file stop parsing.
def locate_syntax_error(file)
  lines = File.readlines(file)
  cuts = lines.each_index.select { |i| lines[i] =~ /\A(\s*- |\S)/ } + [lines.size]
  prev = 0
  cuts.each do |cut|
    next if cut.zero?
    begin
      YAML.safe_load(lines[0...cut].join)
      prev = cut
    rescue Psych::SyntaxError
      return "between lines #{prev + 1} and #{cut}"
    end
  end
  ""
end

def check_link(file, item, i, key)
  v = item[key]
  return if blank?(v)
  unless v.to_s.start_with?("http://", "https://", "/", "mailto:")
    error(file, "#{label(item, i)}: #{key} \"#{v}\" should start with https:// (or / for a page on this site)")
  end
end

REQUIRED.each do |file, keys|
  data = load(file) or next
  unless data.is_a?(Array)
    error(file, "should be a list of entries")
    next
  end
  data.each_with_index do |item, i|
    unless item.is_a?(Hash)
      error(file, "#{label(item, i)} is not a proper entry")
      next
    end
    keys.each { |k| error(file, "#{label(item, i)} is missing \"#{k}\"") if blank?(item[k]) }
    check_link(file, item, i, "link")
    if (field = IMAGE_FIELDS[file]) && !blank?(item[field]) && !File.exist?(File.join(".", item[field].to_s))
      error(file, "#{label(item, i)}: picture #{item[field]} was not found. Upload it first.")
    end
  end
end

if (people = load(PEOPLE_FILE))
  PEOPLE_SECTIONS.each do |section|
    list = people[section] || []
    list.each_with_index do |person, i|
      unless person.is_a?(Hash)
        error(PEOPLE_FILE, "#{section} #{label(person, i)} is not a proper entry")
        next
      end
      %w[name role].each { |k| error(PEOPLE_FILE, "#{section} #{label(person, i)} is missing \"#{k}\"") if blank?(person[k]) }
      img = person["image"]
      if !blank?(img) && !File.exist?(File.join(".", img.to_s))
        error(PEOPLE_FILE, "#{section} #{label(person, i)}: photo #{img} was not found. Upload it to the people folder.")
      end
      check_link(PEOPLE_FILE, person, i, "homepage")
    end
  end
  (people.keys - PEOPLE_SECTIONS).each do |k|
    error(PEOPLE_FILE, "unknown section \"#{k}\" (expected one of: #{PEOPLE_SECTIONS.join(', ')})")
  end
end

if $errors.empty?
  puts "All data files look good."
else
  puts "\n#{$errors.size} problem(s) found. The website was NOT updated; fix the above and save again."
  exit 1
end
