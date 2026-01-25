require 'rails_helper'

RSpec.describe 'Users::Sessions', type: :request do
  let!(:user) do
    create(
      :user,
      password: 'Password@123',
      password_confirmation: 'Password@123'
    )
  end

  describe 'POST /login' do
    context 'with valid credentials' do
      let(:params) do
        {
          user: {
            email: user.email,
            password: 'Password@123'
          }
        }
      end

      it 'logs in successfully' do
        post '/login', params: params

        response_body = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(response_body['message']).to eq('Logged in successfully')
        expect(response_body['user']['email']).to eq(user.email)

          auth_header = response.headers['Authorization']
          expect(auth_header).to be_present
          expect(auth_header).to start_with('Bearer ')
      end
    end

    context 'with invalid credentials' do
      let(:params) do
        {
          user: {
            email: user.email,
            password: 'wrong-password'
          }
        }
      end

      it 'returns unauthorized' do
        post '/login', params: params

        expect(response).to have_http_status(:unauthorized)
      end
    end
  end

  describe 'DELETE /logout' do
    context 'when user is logged in' do
      it 'logs out successfully' do
        headers = auth_headers(user)

        delete '/logout', headers: headers

        response_body = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(response_body['message']).to eq('Logged out successfully')
      end
    end

    context 'when user is not logged in' do
      it 'returns unauthorized' do
        delete '/logout'

        response_body = JSON.parse(response.body)

        expect(response).to have_http_status(:unauthorized)
        expect(response_body['message']).to eq('User not found')
      end
    end
  end
end
