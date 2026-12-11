require 'cgi'

# Keep intrinsic dimensions and loading policy consistent for Markdown and includes.
Jekyll::Hooks.register [:pages, :documents], :post_render do |document|
  next unless document.output&.include?('<!DOCTYPE html>')
  dimensions = document.site.data['image_dimensions'] || {}
  baseurl = document.site.baseurl.to_s
  document.output = document.output.gsub(/<img\b[^>]*>/i) do |tag|
    source = tag[/\bsrc=["']([^"']+)["']/i, 1]
    next tag unless source
    path = CGI.unescapeHTML(source).split(/[?#]/).first
    path = CGI.unescape(path).sub(/^#{Regexp.escape(baseurl)}/, '') unless baseurl.empty?
    size = dimensions[path]
    attributes = ''
    if size && tag !~ /\b(?:width|height)=/i
      attributes += " width=\"#{size['width']}\" height=\"#{size['height']}\""
    end
    attributes += ' loading="lazy"' unless tag.match?(/\b(?:loading|fetchpriority)=/i)
    attributes += ' decoding="async"' unless tag.match?(/\bdecoding=/i)
    tag.sub(/\s*\/?>(\z)/, "#{attributes}>")
  end
end
