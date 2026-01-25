require 'rails_helper'

RSpec.describe 'Users::Registrations', type: :request do
  describe 'POST /users' do
    context 'when params are valid' do
      let(:valid_params) do
        {
          user: {
            email: Faker::Internet.unique.email,
            password: 'Password@123',
            password_confirmation: 'Password@123'
          }
        }
      end

      it 'registers a new user successfully' do
        expect {
          post '/signup',params: valid_params
        }.to change(User, :count).by(1)

        response_body = JSON.parse(response.body)

        expect(response).to have_http_status(:created)
        expect(response_body['message']).to eq('User registered successfully')
        expect(response_body['user']['email']).to eq(valid_params[:user][:email])
      end
    end

    context 'when params are invalid' do
      let(:invalid_params) do
        {
          user: {
            email: '',
            password: '123',
            password_confirmation: '456'
          }
        }
      end

      it 'returns validation errors' do
        post '/signup',params: invalid_params

        response_body = JSON.parse(response.body)

        expect(response).to have_http_status(:unprocessable_content)
        expect(response_body['message']).to eq('Registration failed')
        expect(response_body['errors']).to be_present
      end
    end
  end
end
