module AuthHelper
  def auth_headers(user)
    token, _payload = Warden::JWTAuth::UserEncoder.new.call(
      user,
      :user,
      nil
    )

    {
      'Authorization' => "Bearer #{token}",
      'Content-Type' => 'application/json'
    }
  end
end
