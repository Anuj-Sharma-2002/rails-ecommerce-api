class Api::V2::OrdersController < Api::BaseController
  def create
    Order.transaction do
      order = current_user.orders.create!(
        status: :pending,
        delivery_address: order_params[:delivery_address],
        city: order_params[:city],
        pincode: order_params[:pincode]
      )

      order.require_delivery_address = true
      order.save!

      total_price = process_order_items(order)
      order.update!(total_price: total_price)

      render json: order, status: :created
    end
  rescue StandardError => e
    render json: { error: e.message }, status: :unprocessable_entity
  end

  private

  def order_params
    params.require(:order).permit(:delivery_address, :city, :pincode)
  end

    def process_order_items(order)
    total_price = 0

    params[:items].each do |item|
      product  = Product.lock.find(item[:product_id])
      quantity = item[:quantity].to_i

      if product.stock < quantity
        raise StandardError, "Insufficient stock for #{product.name}"
      end

      order.order_items.create!(
        product: product,
        quantity: quantity,
        price: product.price
      )

      product.update!(stock: product.stock - quantity)
      total_price += product.price * quantity
    end
    total_price
  end
end
