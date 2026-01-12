class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    org_name = params[:user][:organization].strip.downcase

    organization = Organization.find_or_create_by!(name: org_name)

    @user = User.new(user_params)
    @user.organization = organization

    if @user.save
      bootstrap_admin_permissions(@user, organization)
      session[:user_id] = @user.id
      redirect_to blogs_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password)
  end

  # 🔑 VERY IMPORTANT
  def bootstrap_admin_permissions(user, organization)
    return if organization.users.count > 1

    Permission.find_each do |permission|
      OrganizationPermission.find_or_create_by!(
        organization: organization,
        permission: permission
      )
    end
  end
end
