class Users::SessionsController < Devise::SessionsController
  respond_to :json

  private

  def respond_with(resource, _opts = {})
    token = request.env['warden-jwt_auth.token']

    if token.present?
      render json: {
        message: "Logged in successfully",
        token: token,
        user: {
          id: resource.id,
          email: resource.email,
          name: resource.name,
          role: resource.role
        }
      }, status: :ok
    else
      render json: {
        message: "Unauthorized"
      }, status: :unauthorized
    end
  end
end
