require "test_helper"

class SingleUseMagicLinksTest < ActionDispatch::IntegrationTest
  INVALID = "that magic link does not seem to be valid"

  test "a sign-in link stops working once it has been used" do
    Human.create!(handle: "donna", email: "donna@example.com")
    magic_link = MagicLink.create!(email: "donna@example.com")

    get redeem_magic_link_path(magic_link.token)

    assert_redirected_to root_path
    assert_equal 0, MagicLink.count

    reset!
    get redeem_magic_link_path(magic_link.token)

    assert_response :ok
    assert_includes response.body, INVALID

    get shows_path

    assert_redirected_to login_path
  end

  test "a sign-up link stops working once the account has been created" do
    magic_link = MagicLink.create!(email: "gordon@example.com")

    get redeem_magic_link_path(magic_link.token)
    submit_form :post, humans_path, human: { magic_link_token: magic_link.token, handle: "gordon" }

    assert_redirected_to root_path
    assert_equal 0, MagicLink.count

    reset!
    get redeem_magic_link_path(magic_link.token)

    assert_includes response.body, INVALID
  end

  test "a sign-up link keeps working while the sign-up form is being corrected" do
    magic_link = MagicLink.create!(email: "gordon@example.com")

    get redeem_magic_link_path(magic_link.token)
    submit_form :post, humans_path, human: { magic_link_token: magic_link.token, handle: "settings" }

    assert_response :unprocessable_content
    assert_equal 1, MagicLink.count

    submit_form :post, humans_path, human: { magic_link_token: magic_link.token, handle: "gordon" }

    assert_redirected_to root_path
    assert_equal "gordon", Human.sole.handle
  end

  test "using one link leaves a different person's link alone" do
    Human.create!(handle: "donna", email: "donna@example.com")
    donnas_link = MagicLink.create!(email: "donna@example.com")
    gordons_link = MagicLink.create!(email: "gordon@example.com")

    get redeem_magic_link_path(donnas_link.token)

    assert_equal [gordons_link], MagicLink.all.to_a
  end
end
