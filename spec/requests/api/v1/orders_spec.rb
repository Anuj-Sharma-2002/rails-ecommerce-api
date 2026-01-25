require 'rails_helper'

RSpec.describe 'Api::V1::Orders', type: :request do
  let(:buyer) { create(:user, role: :buyer) }
  let(:admin) { create(:user, role: :admin) }

  let!(:product1) { create(:product, price: 100, stock: 10) }
  let!(:product2) { create(:product, price: 50, stock: 5) }

  describe 'GET /api/v1/orders' do
    let!(:buyer_order) { create(:order, user: buyer) }
    let!(:admin_order) { create(:order, user: admin) }

    context 'as buyer' do
      it 'returns only buyer orders' do
        get '/api/v1/orders', headers: auth_headers(buyer)

        response_body = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(response_body.size).to eq(1)
        expect(response_body.first['id']).to eq(buyer_order.id)
      end
    end

    context 'as admin' do
      it 'returns all orders' do
        get '/api/v1/orders', headers: auth_headers(admin)

        response_body = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(response_body.size).to eq(2)
      end
    end
  end

  describe 'POST /api/v1/orders' do
    context 'with valid items' do
      let(:params) do
        {
          items: [
            { product_id: product1.id, quantity: 2 },
            { product_id: product2.id, quantity: 1 }
          ]
        }
      end

      it 'creates order, order_items and updates stock' do
        expect {
          post '/api/v1/orders',
               params: params.to_json,
               headers: auth_headers(buyer)
        }.to change(Order, :count).by(1)
         .and change(OrderItem, :count).by(2)

        order = Order.last

        expect(response).to have_http_status(:created)
        expect(order.total_price).to eq((2 * 100) + (1 * 50))

        expect(product1.reload.stock).to eq(8)
        expect(product2.reload.stock).to eq(4)
      end
    end

    context 'with insufficient stock' do
      let(:params) do
        {
          items: [
            { product_id: product1.id, quantity: 100 }
          ]
        }
      end

      it 'does not create order and returns error' do
        expect {
          post '/api/v1/orders',
               params: params.to_json,
               headers: auth_headers(buyer)
        }.not_to change(Order, :count)

        response_body = JSON.parse(response.body)

        expect(response).to have_http_status(:unprocessable_entity)
        expect(response_body['error']).to match(/Insufficient stock/)
      end
    end
  end
end
