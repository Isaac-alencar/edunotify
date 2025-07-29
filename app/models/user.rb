class User < ApplicationRecord
  include Subscribable, Profileable

  devise :database_authenticatable, :registerable,
        :recoverable, :rememberable, :validatable
end
