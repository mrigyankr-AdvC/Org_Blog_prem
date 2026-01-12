class CreateOrganizationPermissions < ActiveRecord::Migration[7.1]
  def change
    create_table :organization_permissions do |t|
      t.references :organization, null: false, foreign_key: true
      t.references :permission, null: false, foreign_key: true

      t.timestamps
    end

    add_index :organization_permissions,
              [:organization_id, :permission_id],
              unique: true,
              name: "index_org_permissions_unique"
  end
end
