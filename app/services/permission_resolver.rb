class PermissionResolver
  def initialize(user)
    @user = user
    @organization = user.organization
  end

  # Public API
  def allowed?(permission_key)
    permission = Permission.find_by(key: permission_key)
    return false unless permission

    user_override = UserPermission.find_by(
      user: @user,
      permission: permission
    )

    # 1️⃣ User-level override takes priority
    return user_override.allowed if user_override.present?

    # 2️⃣ Fall back to organization default permissions
    @organization.permissions.exists?(id: permission.id)
  end
end
