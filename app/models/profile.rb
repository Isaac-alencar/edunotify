class Profile < ApplicationRecord
  belongs_to :user

  enum :kind, [ :institution, :student ]
end
