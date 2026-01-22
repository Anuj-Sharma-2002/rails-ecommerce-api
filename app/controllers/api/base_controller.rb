module Api
  class BaseController < ApplicationController
    before_action :authenticate_user!

    private

    def authorize_admin!
      render json: { error: 'Forbidden' }, status: :forbidden unless current_user.admin?
    end

    def authorize_seller!
      render json: { error: 'Forbidden' }, status: :forbidden unless current_user.seller? || current_user.admin?
    end

    def authorize_buyer!
      render json: { error: 'Forbidden' }, status: :forbidden unless current_user.buyer? || current_user.admin?
    end
  end
end
