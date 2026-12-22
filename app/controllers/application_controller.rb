# Base class for all controllers
class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception, using: :header_or_legacy_token

  before_action :redirect_apex_domain
  after_action :verify_authorization_occurred

  NotAuthorized = Class.new(StandardError)
  AuthenticationRequired = Class.new(StandardError)

  rescue_from AuthenticationRequired do
    redirect_to login_path, alert: "Please sign in to continue."
  end

  private

  def require_authentication!
    raise AuthenticationRequired if current_human.blank?
  end

  def sign_in(human)
    reset_session
    session[:human_id] = human.id
    session[:password_salt] = human.password_salt
  end

  def client_ip
    request.headers["CF-Connecting-IP"].presence || request.remote_ip
  end

  def too_many_attempts(path)
    redirect_to path, alert: "Too many attempts. Please wait a few minutes and try again."
  end

  def redirect_apex_domain
    return unless request.host == "seasoning.tv"

    redirect_to("#{request.protocol}www.seasoning.tv#{request.fullpath}", status: :found, allow_other_host: true)
  end

  def authorize!
    raise NotAuthorized unless yield

    @did_authorize = true
  end

  def verify_authorization_occurred
    raise "Did not check authorization" unless @did_authorize
  end

  def current_human
    return @current_human if defined?(@current_human)

    human = Human.find_by(id: session[:human_id])
    @current_human = human&.password_salt == session[:password_salt] ? human : nil
  end

  helper_method :current_human

  def returning_show_notifications
    return [] if current_human.blank?

    @returning_show_notifications ||= current_human.returning_show_notifications.includes(:show)
  end

  helper_method :returning_show_notifications

  def debuting_show_notifications
    return [] if current_human.blank?

    @debuting_show_notifications ||= current_human.debuting_show_notifications.includes(:show)
  end

  helper_method :debuting_show_notifications

  def current_page
    Integer(params[:page]).tap do |val|
      raise ArgumentError unless val >= 1
    end
  rescue TypeError, ArgumentError
    1
  end
  helper_method :current_page

  def proper_review_path(review)
    if review.viewing == 1
      profile_season_review_path(review.author.handle, review.season.show.slug, review.season.slug)
    else
      profile_season_review_viewing_path(
        review.author.handle,
        review.season.show.slug,
        review.season.slug,
        review.viewing
      )
    end
  end
  helper_method :proper_review_path
end
