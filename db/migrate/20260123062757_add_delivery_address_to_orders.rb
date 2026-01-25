class AddDeliveryAddressToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :delivery_address, :text
    add_column :orders, :city, :string
    add_column :orders, :pincode, :string
  end
end
