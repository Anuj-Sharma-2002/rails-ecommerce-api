class Api::V1::DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    products = Product.where("stock > 0")

    render json: {
      message: "Welcome #{current_user.email}",
      products: products
    }
  end
end

