class User < ApplicationRecord
  include Profiliable

  devise :database_authenticatable, :registerable,
        :recoverable, :rememberable, :validatable
end
