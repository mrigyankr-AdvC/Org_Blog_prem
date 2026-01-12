class Organization < ApplicationRecord
  has_many :users, dependent: :destroy
  has_many :blogs, dependent: :destroy

  has_many :organization_permissions, dependent: :destroy
  has_many :permissions, through: :organization_permissions

  validates :name, presence: true, uniqueness: true
end
