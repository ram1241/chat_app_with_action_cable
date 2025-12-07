class Users::SessionsController < Devise::SessionsController
  def destroy
    super do
      return redirect_to new_user_session_path
    end
  end
end
