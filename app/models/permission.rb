class Permission < ApplicationRecord
  has_many :organization_permissions, dependent: :destroy
  has_many :organizations, through: :organization_permissions

  has_many :user_permissions, dependent: :destroy
  has_many :users, through: :user_permissions

  validates :key, presence: true, uniqueness: true
end
