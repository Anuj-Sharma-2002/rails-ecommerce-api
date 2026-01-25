class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable

  has_many :products, dependent: :destroy
  has_many :orders, dependent: :destroy

  devise :database_authenticatable,
         :registerable,
         :jwt_authenticatable,
         jwt_revocation_strategy: JwtDenylist

  enum :role, { buyer: 0, seller: 1, admin: 2 }

  after_initialize :set_default_role, if: :new_record?

  validates :email, uniqueness: true
  validates :email, presence: true

  private
  def set_default_role
    self.role ||= "buyer"
  end
end
