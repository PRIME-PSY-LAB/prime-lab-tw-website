require 'time'
require 'date'
require 'cgi'

module Jekyll
  module PrimeSeoFilters
    def prime_authors(authors)
      Array(authors).map do |author|
        text = CGI.escapeHTML(author.to_s)
        author.to_s.match?(/\A(?:Yen[- ]Ju Chen|Chen,\s*Y\.?\s*[- ]?J\.?)\z/i) ? "<strong>#{text}</strong>" : text
      end.join(', ')
    end

    def publication_date(value, precision = 'day')
      return '' if value.to_s.empty?
      format = { 'year' => '%Y', 'month' => '%Y-%m' }.fetch(precision, '%Y-%m-%d')
      Date.parse(value.to_s).strftime(format)
    end

    # One source of truth for HTML, Open Graph and JSON-LD metadata.
    def prime_seo(page)
      site = @context.registers[:site]
      data = site.data.fetch('seo')
      lang = page['lang'] || 'en'
      locale = data['languages'].fetch(lang, data['languages']['en'])
      # Jekyll serve may override site.url; canonical identity stays on the live domain.
      origin = (site.config['canonical_url'] || site.config.fetch('url')).sub(%r{/+$}, '').sub(/^http:/, 'https:')
      absolute = ->(path) { path.to_s.match?(%r{^https?://}) ? path : "#{origin}/#{path.to_s.sub(%r{^/+}, '')}" }
      canonical = absolute.call(page['url'])
      docs = site.pages + site.collections.values.flat_map(&:docs)
      translations = docs.select do |doc|
        page['translation_key'] && doc.data['translation_key'] == page['translation_key'] &&
          doc.data['published'] != false && doc.data['sitemap'] != false
      end
      alternates = translations.filter_map do |doc|
        language = data['languages'][doc.data['lang'] || 'en']
        { 'lang' => language['code'], 'url' => absolute.call(doc.url) } if language
      end.uniq { |entry| entry['lang'] }
      english = alternates.find { |entry| entry['lang'] == 'en' }
      alternates << { 'lang' => 'x-default', 'url' => english['url'] } if english
      name = (page['seo_title'] || (page['layout'] == 'member' ? page['name'] : page['title']) || locale['name']).to_s
      title = name.include?('PRIME Lab') ? name : "#{name} | PRIME Lab"
      description = (page['seo_description'] || page['summary'] || locale['description']).to_s.gsub(/\s+/, ' ').strip
      image = absolute.call(page['image'].to_s.empty? ? '/images/share.jpg' : page['image'])
      org_id = "#{origin}/#organization"
      website_id = "#{origin}/#website"
      organization = {
        '@type' => 'ResearchOrganization', '@id' => org_id,
        'name' => data['name'], 'alternateName' => data['alternate_names'],
        'url' => "#{origin}/", 'email' => data['email'],
        'logo' => absolute.call('/images/icon-192.png'), 'address' => data['address'],
        'parentOrganization' => { '@type' => 'CollegeOrUniversity', 'name' => 'Soochow University', 'url' => 'https://www.scu.edu.tw/' }
      }
      website = {
        '@type' => 'WebSite', '@id' => website_id, 'name' => data['name'],
        'alternateName' => 'PRIME Lab', 'url' => "#{origin}/", 'publisher' => { '@id' => org_id },
        'inLanguage' => data['languages'].values.map { |entry| entry['code'] }
      }
      graph = [organization, website]
      web_page = {
        '@type' => 'WebPage', '@id' => "#{canonical}#webpage", 'url' => canonical,
        'name' => name, 'description' => description, 'inLanguage' => locale['code'],
        'isPartOf' => { '@id' => website_id }, 'publisher' => { '@id' => org_id }
      }
      if page['collection'] == 'members' || page['layout'] == 'member'
        original = translations.find { |doc| (doc.data['lang'] || 'en') == 'en' }
        person_id = "#{absolute.call(original ? original.url : page['url'])}#person"
        person = { '@type' => 'Person', '@id' => person_id, 'name' => page['name'], 'url' => canonical, 'image' => image }
        if page['translation_key'] == 'yen-ju-chen'
          person['alternateName'] = ['Yen-Ju Chen', '陳彥儒']
          person['jobTitle'] = { 'zh' => '專案助理教授', 'ja' => 'プロジェクト助教', 'en' => 'Project Assistant Professor' }.fetch(lang)
          person['worksFor'] = { '@type' => 'CollegeOrUniversity', 'name' => 'Soochow University', 'url' => 'https://www.scu.edu.tw/' }
          person['sameAs'] = [data['faculty_url'], 'https://orcid.org/0000-0002-2038-1440', 'https://scholar.google.com/citations?user=9RKoQacAAAAJ']
        end
        web_page['@type'] = 'ProfilePage'
        web_page['mainEntity'] = { '@id' => person_id }
        graph << person
      elsif page['collection'] == 'posts' || page['layout'] == 'post'
        author_name = page['author']
        author = if ['Yen-Ju Chen', '陳彥儒'].include?(author_name)
                   { '@type' => 'Person', '@id' => "#{origin}/members/Yen-Ju-CHEN.html#person", 'name' => author_name, 'url' => "#{origin}/members/Yen-Ju-CHEN.html" }
                 elsif author_name.to_s.empty? || author_name == 'PRIME Lab'
                   { '@id' => org_id }
                 else
                   { '@type' => 'Person', 'name' => author_name }
                 end
        article = {
          '@type' => 'BlogPosting', '@id' => "#{canonical}#article", 'url' => canonical,
          'headline' => name, 'description' => description, 'image' => image,
          'author' => author, 'publisher' => { '@id' => org_id }, 'inLanguage' => locale['code'],
          'mainEntityOfPage' => { '@id' => web_page['@id'] }
        }
        article['datePublished'] = page['date'].to_time.iso8601 if page['date'].respond_to?(:to_time)
        graph << article
        web_page['mainEntity'] = { '@id' => article['@id'] }
      end
      graph << web_page
      { 'title' => title, 'name' => name, 'description' => description, 'canonical' => canonical,
        'image' => image, 'lang' => locale['code'], 'locale' => locale['locale'], 'alternates' => alternates,
        'schema' => { '@context' => 'https://schema.org', '@graph' => graph } }
    end
  end
end

Liquid::Template.register_filter(Jekyll::PrimeSeoFilters)
