# Some helper methods for views (if any!)
module ApplicationHelper
  USER_MARKDOWN_TAGS = [
    "a",
    "blockquote",
    "br",
    "code",
    "del",
    "em",
    "h1",
    "h2",
    "h3",
    "h4",
    "h5",
    "h6",
    "hr",
    "li",
    "ol",
    "p",
    "pre",
    "strong",
    "table",
    "tbody",
    "td",
    "th",
    "thead",
    "tr",
    "ul"
  ].freeze
  USER_MARKDOWN_ATTRIBUTES = ["href", "title"].freeze

  def markdown_to_html(text)
    Kramdown::Document.new(text, input: "GFM").to_html
  end

  def render_user_markdown(text)
    markdown_to_html(text)
      .then { |html| auto_link(html) }
      .then { |html| sanitize(html, tags: USER_MARKDOWN_TAGS, attributes: USER_MARKDOWN_ATTRIBUTES) }
  end

  def render_markdown_file(file)
    # rubocop:disable-next Rails/OutputSafety -- we'll only render trusted files
    Rails.root.join(file).read.then { |text| markdown_to_html(text) }.then { |html| auto_link(html) }.html_safe
  end

  def seen_current_season_message(human, season)
    my_season = MySeason.find_by(human:, season:)
    denominator = season.episodes.count

    numerator = if my_season
                  my_season.watched_episode_numbers.count
                else
                  0
                end
    "#{numerator}/#{denominator}"
  end
end
