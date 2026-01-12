class User < ApplicationRecord
  belongs_to :organization
  has_many :blogs, dependent: :destroy

  has_many :user_permissions, dependent: :destroy
  has_many :permissions, through: :user_permissions

  has_secure_password

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true

  # PUBLIC permission check
  def has_permission?(key)
    PermissionResolver.new(self).allowed?(key)
  end
end
