class Api::V1::ProductsController < Api::BaseController
  before_action :authorize_seller!, only: [:create, :update, :destroy]

  def index
    render json: Product.all
  end

  def create
    product = current_user.products.build(product_params)
    product.save!
    render json: product, status: :created
  end

  def update
    product = current_user.products.find(params[:id])
    product.update!(product_params)
    render json: product
  end

  def destroy
    product = current_user.products.find(params[:id])
    product.destroy
    head :no_content
  end

  private

  def product_params
    params.require(:product).permit(:name, :description, :price, :stock)
  end
end
