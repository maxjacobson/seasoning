# Set or change password
class PasswordsController < ApplicationController
  def edit
    require_authentication!
    authorize! { true }
  end

  def update
    require_authentication!
    authorize! { true }

    password_params = params.expect(human: [:password, :password_confirmation])

    if !current_password_confirmed?
      current_human.errors.add(:base, "Current password is incorrect")
      render :edit, status: :unprocessable_content
    elsif current_human.update(password_params)
      sign_in(current_human)
      redirect_to settings_path, notice: "Password saved!"
    else
      render :edit, status: :unprocessable_content
    end
  end

  private

  def current_password_confirmed?
    return true unless current_human.uses_password?

    current_human.authenticate(params.dig(:human, :current_password).to_s).present?
  end
end
