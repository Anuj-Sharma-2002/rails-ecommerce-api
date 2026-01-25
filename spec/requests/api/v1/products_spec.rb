require 'rails_helper'

RSpec.describe 'Api::V1::Products', type: :request do
  let(:seller) { create(:user, role: :seller) }
  let(:buyer)  { create(:user, role: :buyer) }
  let(:admin)  { create(:user, role: :admin) }

  let!(:product) { create(:product, user: seller) }

  describe 'GET /api/v1/products' do
    it 'returns products for authenticated user' do
      get '/api/v1/products', headers: auth_headers(buyer)

      expect(response).to have_http_status(:ok)
    end

    it 'blocks unauthenticated user' do
      get '/api/v1/products'

      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe 'POST /api/v1/products' do
    let(:params) do
      {
        product: {
          name: 'Phone',
          description: 'Smart phone',
          price: 500,
          stock: 20
        }
      }
    end

    it 'allows seller to create product' do
      expect {
        post '/api/v1/products',
             params: params.to_json,
             headers: auth_headers(seller)
      }.to change(Product, :count).by(1)

      expect(response).to have_http_status(:created)
    end

    it 'allows admin to create product' do
      post '/api/v1/products',
           params: params.to_json,
           headers: auth_headers(admin)

      expect(response).to have_http_status(:created)
    end

    it 'blocks buyer' do
      post '/api/v1/products',
           params: params.to_json,
           headers: auth_headers(buyer)

      expect(response).to have_http_status(:forbidden)
    end
  end

  describe 'PUT /api/v1/products/:id' do
    let(:params) do
      {
        product: {
          name: 'Updated Laptop'
        }
      }
    end

    it 'allows seller to update own product' do
      put "/api/v1/products/#{product.id}",
          params: params.to_json,
          headers: auth_headers(seller)

      expect(response).to have_http_status(:ok)
    end

    it 'blocks buyer' do
      put "/api/v1/products/#{product.id}",
          params: params.to_json,
          headers: auth_headers(buyer)

      expect(response).to have_http_status(:forbidden)
    end
  end

  describe 'DELETE /api/v1/products/:id' do
    it 'allows seller to delete own product' do
      expect {
        delete "/api/v1/products/#{product.id}",
               headers: auth_headers(seller)
      }.to change(Product, :count).by(-1)

      expect(response).to have_http_status(:no_content)
    end

    it 'blocks buyer' do
      delete "/api/v1/products/#{product.id}",
             headers: auth_headers(buyer)

      expect(response).to have_http_status(:forbidden)
    end
  end
end
