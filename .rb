class CmsContent

  PAGES_FOR_MIGRATION = ['methodology', 'overview', 'about-analytics', 'faq-payments', 'document-credits-thank-you', 'document-credit-matrix-content', 'basic-to-plus-features', 'basic-to-prime-features', 'basic-to-plus-checkout', 'basic-to-prime-checkout', 'document-credits-purchase', 'monthly-npe-comment', 'search-glossary', '-terms-of-service', 'outreach-mail', 'about-', 'quarterly-commentary', 'campaign', 'npe-profile', 'empower-upgrade-faq']
  CMS_PAGE_TYPES = ['faq-payments', 'document-credit-matrix-content', 'basic-to-plus-features', 'basic-to-prime-features', 'basic-to-plus-checkout', 'basic-to-prime-checkout', 'document-credits-purchase', 'monthly-npe-comment', 'outreach-mail', 'quarterly-commentary', 'campaign', 'npe-profile', 'empower-upgrade-faq']

  def initialize(content_for)
    @content_for = content_for
    @type = type
    @url_path = "#{CMS_CONTENT_PATH}/#{type}"
    @url_path = @url_path.concat("/#{content_for}") if content_for.present?
    @auth = { username: ENV['CMS_USERNAME'], password: ENV['CMS_PASSWORD'] }
  end

  def fetch_content
    fetch_response.select { |k, _v| %w(title content portal_content_subtitle).include?(k) }
  end

  def fetch_page
    fetch_response.select { |k, _v| %w(title sections last_revised portal_content_subtitle content campaign_custom_details _npe_analytics_files modified commentary_type header testimonials by_the_numbers logos our_data view_other_solutions).include?(k) }
  end

  def fetch_outreach_content
    fetch_response.map { |k, _v| %w(title content banner_title features coming_soon coming_soon_title coming_soon_bar_color modified logo email_header_hyperlink sender_email email_type).include?(k) }
  end

  def fetch_recent_pats
    binding.pry
    Oj.load http_response.body
  end

  def fetch_list
    http_response.map { |i| i.slice('ID', 'title', 'email_type') }
  rescue => e
    Honeybadger.notify(e, context: { message: "Not able to get wordpress content for #{ENV['CMS_HOST']}/#{@url_path}" })
    return []
  end

  def fetch_tooltip_content
    fetch_response['sections'].to_a.inject({}) do |tooltips, section|
      tooltips[section['section_name']] = section['section_paragraphs'].first['paragraph_content']
      tooltips
    end
  end

  def migrate_to_insights?
    cms_page = CMS_PAGE_TYPES.include?(@type) ? @type : @content_for
    Feature.enabled?(Feature::INSIGHT_MIGRATION) && PAGES_FOR_MIGRATION.include?(cms_page.try(:downcase))
  end

  def fetch_all_content
    fetch_response
  end

  private

  def fetch_response
    return @content if @content.present?
    response = http_response
    return {} unless response.code.to_s == '200'
    response_data = if migrate_to_insights?
                      ContentMigration.migrate_search_to_insights(ContentMigration.migrate_all_search_to_insights(response.body))
                    else
                      response.body
                    end
    resp_body = Oj.load(response_data)
    @content = resp_body.is_a?(Hash) ? resp_body : {}
  rescue => e
    Honeybadger.notify(e, context: { message: "Not able to get wordpress content for #{ENV['CMS_HOST']}/#{@url_path}" })
    return {}
  end

  def http_response

  end
end
 
