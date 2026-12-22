require "application_system_test_case"

class SingleUseMagicLinksTest < ApplicationSystemTestCase
  INVALID = "Hmm, that magic link does not seem to be valid."

  test "a sign-in link stops working once it has been used" do
    Human.create!(handle: "donna", email: "donna@example.com")
    magic_link = MagicLink.create!(email: "donna@example.com")

    visit redeem_magic_link_path(magic_link.token)

    assert_content "No shows yet"

    Capybara.using_session("someone who found the link later") do
      visit redeem_magic_link_path(magic_link.token)

      assert_content INVALID

      visit shows_path

      assert_content "Please sign in to continue."
    end
  end

  test "a sign-up link stops working once the account has been created" do
    magic_link = MagicLink.create!(email: "gordon@example.com")

    visit redeem_magic_link_path(magic_link.token)
    fill_in "Your handle", with: "gordon"
    click_on "Go"

    assert_content "No shows yet"

    Capybara.using_session("someone who found the link later") do
      visit redeem_magic_link_path(magic_link.token)

      assert_content INVALID
    end
  end

  test "a sign-up link keeps working while the sign-up form is being corrected" do
    magic_link = MagicLink.create!(email: "gordon@example.com")

    visit redeem_magic_link_path(magic_link.token)
    fill_in "Your handle", with: "settings"
    click_on "Go"

    assert_content "settings is reserved"

    fill_in "Your handle", with: "gordon"
    click_on "Go"

    assert_content "No shows yet"
    assert_equal "gordon", Human.sole.handle
  end

  test "using one link leaves a different person's link alone" do
    Human.create!(handle: "donna", email: "donna@example.com")
    donnas_link = MagicLink.create!(email: "donna@example.com")
    gordons_link = MagicLink.create!(email: "gordon@example.com")

    visit redeem_magic_link_path(donnas_link.token)

    assert_content "No shows yet"

    Capybara.using_session("gordon") do
      visit redeem_magic_link_path(gordons_link.token)

      assert_content "Complete your sign up"
    end
  end
end
