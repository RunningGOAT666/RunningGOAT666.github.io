#!/usr/bin/env ruby

require "cgi"
require "date"
require "yaml"

ROOT = File.expand_path("..", __dir__)
TARGET = File.join(ROOT, "work", "preview", "publications", "index.html")

records = Dir[File.join(ROOT, "_publications", "*.md")].map do |path|
  front_matter = File.read(path).split("---", 3)[1]
  YAML.safe_load(front_matter, permitted_classes: [Date])
end

sections = records
  .sort_by { |record| [record["date"].to_s, record["title"]] }
  .reverse
  .group_by { |record| record["date"].to_s[0, 4] }
  .map do |year, publications|
    articles = publications.map do |publication|
      title = CGI.escapeHTML(publication["title"])
      url = CGI.escapeHTML(publication["paperurl"].to_s)
      title_html = url.empty? ? title : %(<a href="#{url}" target="_blank">#{title}</a>)
      citation = CGI.escapeHTML(publication["citation"].to_s.sub(/\s*\d{4}\.\z/, ""))
      venue = CGI.escapeHTML(publication["venue"].to_s)
      <<~HTML.strip
        <article class="pub"><h3>#{title_html}</h3><p class="authors">#{citation}</p><p class="venue">#{venue}</p></article>
      HTML
    end.join("\n      ")
    <<~HTML
      <section class="year"><h2>#{year}</h2><div>
        #{articles}
      </div></section>
    HTML
  end
  .join

html = File.read(TARGET)
html.sub!(
  /    <!-- PUBLICATIONS_START -->.*?    <!-- PUBLICATIONS_END -->/m,
  "    <!-- PUBLICATIONS_START -->\n#{sections}    <!-- PUBLICATIONS_END -->"
)
File.write(TARGET, html)
puts "Generated #{records.size} publications in #{TARGET}"
