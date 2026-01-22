class Api::V1::OrdersController < Api::BaseController

  def index
    if current_user.admin?
      orders = Order.includes(:order_items).all
    else
      orders = current_user.orders.includes(:order_items)
    end

    render json: orders, status: :ok
  end
 def create
    Order.transaction do
      order = current_user.orders.create!(status: :pending)
      total_price = process_order_items(order)

      order.update!(total_price: total_price)
      render json: order, status: :created
      end
    rescue StandardError => e
      render json: { error: e.message }, status: :unprocessable_entity
  end


  private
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
