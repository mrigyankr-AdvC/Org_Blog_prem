class OrganizationPermission < ApplicationRecord
  belongs_to :organization
  belongs_to :permission

  validates :organization_id, uniqueness: { scope: :permission_id }
end
