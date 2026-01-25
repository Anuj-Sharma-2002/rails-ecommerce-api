require 'rails_helper'

RSpec.describe 'Api::V1::Dashboard', type: :request do
  let(:user) { create(:user) }

  let!(:in_stock_product)  { create(:product, stock: 5) }
  let!(:out_stock_product) { create(:product, stock: 0) }

  describe 'GET /api/v1/dashboard' do
    context 'when user is authenticated' do
      it 'returns welcome message and products in stock' do
        get '/api/v1/dashboard', headers: auth_headers(user)

        response_body = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(response_body['message']).to eq("Welcome #{user.email}")

        product_ids = response_body['products'].map { |p| p['id'] }

        expect(product_ids).to include(in_stock_product.id)
        expect(product_ids).not_to include(out_stock_product.id)
      end
    end

    context 'when user is not authenticated' do
      it 'returns unauthorized' do
        get '/api/v1/dashboard'

        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
