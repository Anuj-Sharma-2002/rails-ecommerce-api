class Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  def create
    # binding.break
    build_resource(sign_up_params)

    if resource.save
      render json: {
        message: 'User registered successfully',
        user: resource
      }, status: :created
    else
      render json: {
        message: 'Registration failed',
        errors: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end
end
