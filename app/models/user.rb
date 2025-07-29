class User < ApplicationRecord
  include Profileable

  devise :database_authenticatable, :registerable,
        :recoverable, :rememberable, :validatable
end
