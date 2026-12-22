require "application_system_test_case"

# System test for setting and changing passwords
class PasswordManagementTest < ApplicationSystemTestCase
  test "setting password for passwordless account" do
    human = Human.create!(handle: "bosworth", email: "bosworth@example.com")
    magic_link = MagicLink.create!(email: human.email)

    visit redeem_magic_link_path(magic_link.token)

    click_on "Settings"

    assert_content "You currently sign in with magic links only"

    click_on "Set password"

    fill_in "New password", with: "cardiff-electric-1983"
    fill_in "Confirm new password", with: "cardiff-electric-1983"
    click_on "Save password"

    assert_content "Password saved!"
    assert_content "You have a password set"

    human.reload

    assert_predicate human, :uses_password?
  end

  test "changing existing password" do
    human = Human.create!(
      handle: "haley",
      email: "haley@example.com",
      password: "old-password-here-long",
      password_confirmation: "old-password-here-long"
    )
    magic_link = MagicLink.create!(email: human.email)

    visit redeem_magic_link_path(magic_link.token)

    click_on "Settings"

    assert_content "You have a password set"

    click_on "Change password"

    fill_in "Current password", with: "old-password-here-long"
    fill_in "New password", with: "new-password-here-long"
    fill_in "Confirm new password", with: "new-password-here-long"
    click_on "Save password"

    assert_content "Password saved!"

    human.reload

    assert human.authenticate("new-password-here-long")
    assert_not human.authenticate("old-password-here-long")
  end

  test "changing existing password requires the current password" do
    human = Human.create!(
      handle: "haley",
      email: "haley@example.com",
      password: "old-password-here-long",
      password_confirmation: "old-password-here-long"
    )
    magic_link = MagicLink.create!(email: human.email)

    visit redeem_magic_link_path(magic_link.token)

    click_on "Settings"
    click_on "Change password"

    fill_in "Current password", with: "not-the-current-password"
    fill_in "New password", with: "new-password-here-long"
    fill_in "Confirm new password", with: "new-password-here-long"
    click_on "Save password"

    assert_content "Current password is incorrect"

    human.reload

    assert human.authenticate("old-password-here-long")
    assert_not human.authenticate("new-password-here-long")
  end

  test "setting a first password does not ask for a current password" do
    human = Human.create!(handle: "bosworth", email: "bosworth@example.com")
    magic_link = MagicLink.create!(email: human.email)

    visit redeem_magic_link_path(magic_link.token)

    click_on "Settings"
    click_on "Set password"

    assert_content "New password"
    assert_no_content "Current password"
  end

  test "changing the password signs out other browsers but not this one" do
    human = Human.create!(
      handle: "haley",
      email: "haley@example.com",
      password: "old-password-here-long",
      password_confirmation: "old-password-here-long"
    )

    using_session("other browser") do
      visit redeem_magic_link_path(MagicLink.create!(email: human.email).token)

      assert_content "Signed in! Welcome back."
    end

    visit redeem_magic_link_path(MagicLink.create!(email: human.email).token)

    click_on "Settings"
    click_on "Change password"

    fill_in "Current password", with: "old-password-here-long"
    fill_in "New password", with: "new-password-here-long"
    fill_in "Confirm new password", with: "new-password-here-long"
    click_on "Save password"

    assert_content "Password saved!"

    visit shows_path

    assert_content "No shows yet"

    using_session("other browser") do
      visit shows_path

      assert_content "Please sign in to continue."
    end
  end

  test "setting a first password signs out other browsers but not this one" do
    human = Human.create!(handle: "bosworth", email: "bosworth@example.com")

    using_session("other browser") do
      visit redeem_magic_link_path(MagicLink.create!(email: human.email).token)

      assert_content "Signed in! Welcome back."
    end

    visit redeem_magic_link_path(MagicLink.create!(email: human.email).token)

    click_on "Settings"
    click_on "Set password"

    fill_in "New password", with: "cardiff-electric-1983"
    fill_in "Confirm new password", with: "cardiff-electric-1983"
    click_on "Save password"

    assert_content "Password saved!"

    visit shows_path

    assert_content "No shows yet"

    using_session("other browser") do
      visit shows_path

      assert_content "Please sign in to continue."
    end
  end

  test "password edit page has cancel link" do
    human = Human.create!(handle: "donna", email: "donna@example.com")
    magic_link = MagicLink.create!(email: human.email)

    visit redeem_magic_link_path(magic_link.token)

    click_on "Settings"
    click_on "Set password"

    assert_selector "a", text: "Cancel"
  end
end
