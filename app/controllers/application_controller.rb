class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.

  include SessionsHelper

  private

    # ログイン済みかを確認
    def logged_in_user
      return if logged_in?

      store_location
      flash[:danger] = 'Please log in'
      redirect_to login_url, status: :see_other
    end
end
