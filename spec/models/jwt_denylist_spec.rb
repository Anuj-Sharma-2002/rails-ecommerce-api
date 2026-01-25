require 'rails_helper'

RSpec.describe JwtDenylist, type: :model do
  describe 'configuration' do
    it 'uses jwt_denylists table' do
      expect(JwtDenylist.table_name).to eq('jwt_denylists')
    end

    it 'includes Devise JWT denylist strategy' do
      expect(
        JwtDenylist.included_modules
      ).to include(Devise::JWT::RevocationStrategies::Denylist)
    end
  end
end
