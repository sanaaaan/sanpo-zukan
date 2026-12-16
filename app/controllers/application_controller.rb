class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Deviseのコントローラーが動くときだけ、nameパラメータを許可する
  before_action :configure_permitted_parameters, if: :devise_controller?

  # 新規登録後の移動先
  def after_sign_up_path_for(_resource)
    gacha_path
  end

  # ログイン後の移動先
  def after_sign_in_path_for(_resource)
    gacha_path
  end

  protected

  def configure_permitted_parameters
    # 新規登録（sign_up）のときに :name を保存できるように許可する
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name ])
  end
end
