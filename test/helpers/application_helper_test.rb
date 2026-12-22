require "test_helper"
require "rails_autolink/helpers"

class ApplicationHelperTest < ActionView::TestCase
  test "markdown_to_html converts basic markdown" do
    text = "This is **bold** text"
    html = markdown_to_html(text)

    assert_includes html, "<strong>bold</strong>"
  end

  test "render_user_markdown keeps ordinary formatting" do
    html = render_user_markdown(<<~MARKDOWN)
      # Heading

      Some **bold** and _emphasized_ text with `code`, and [a link](https://example.com "Example").

      - one
      - two

      > quoted
    MARKDOWN

    assert_predicate html, :html_safe?
    assert_includes html, "<h1>Heading</h1>"
    assert_includes html, "<strong>bold</strong>"
    assert_includes html, "<em>emphasized</em>"
    assert_includes html, "<code>code</code>"
    assert_includes html, '<a href="https://example.com" title="Example">a link</a>'
    assert_includes html, "<li>one</li>"
    assert_includes html, "<blockquote>"
  end

  test "render_user_markdown turns bare URLs into links" do
    html = render_user_markdown("See https://example.com/page for more")

    assert_includes html, '<a href="https://example.com/page">https://example.com/page</a>'
  end

  test "render_user_markdown removes scripts" do
    html = render_user_markdown("hello <script>alert(1)</script>")

    assert_not_includes html, "<script"
  end

  test "render_user_markdown removes event handler attributes" do
    html = render_user_markdown('<a href="https://example.com" onclick="alert(1)">click</a>')

    assert_includes html, '<a href="https://example.com">click</a>'
    assert_not_includes html, "onclick"
  end

  test "render_user_markdown removes javascript links" do
    html = render_user_markdown("[click](javascript:alert(1))")

    assert_not_includes html, "javascript:"
  end

  test "render_user_markdown removes images, which could track who views a review" do
    html = render_user_markdown("![pixel](https://tracker.example/pixel.png)")

    assert_not_includes html, "<img"
    assert_not_includes html, "tracker.example"
  end

  test "render_user_markdown removes class and style attributes, which could imitate site buttons" do
    html = render_user_markdown('<a href="https://example.com" class="rounded-button" style="color: red">Sign in</a>')

    assert_includes html, '<a href="https://example.com">Sign in</a>'
  end

  test "render_user_markdown removes forms and frames" do
    html = render_user_markdown(<<~MARKDOWN)
      <form action="https://example.com"><input name="password"></form>

      <iframe src="https://example.com"></iframe>
    MARKDOWN

    assert_not_includes html, "<form"
    assert_not_includes html, "<input"
    assert_not_includes html, "<iframe"
  end
end
