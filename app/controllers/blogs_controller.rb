class BlogsController < ApplicationController
  before_action :require_login
  before_action :set_blog, only: [:edit, :update, :destroy, :pin, :unpin]

  def index
    @blogs = current_user.organization.blogs
                  .order(pinned: :desc, created_at: :desc)
  end

  def new
    require_permission!("blog.create")
    @blog = Blog.new
  end

  def create
    require_permission!("blog.create")

    @blog = current_user.blogs.build(blog_params)
    @blog.organization = current_user.organization

    if @blog.save
      redirect_to blogs_path
    else
      render :new
    end
  end

  def edit
    require_permission!("blog.edit")
    authorize_org!
  end

  def update
    require_permission!("blog.edit")
    authorize_org!

    @blog.update!(blog_params)
    redirect_to blogs_path
  end

  def destroy
    require_permission!("blog.delete")
    authorize_org!

    @blog.destroy
    redirect_to blogs_path
  end

  def pin
    require_permission!("blog.pin_org")
    authorize_org!

    @blog.update!(pinned: true)
    redirect_to blogs_path
  end

  def unpin
    require_permission!("blog.pin_org")
    authorize_org!

    @blog.update!(pinned: false)
    redirect_to blogs_path
  end

  private

  def set_blog
    @blog = Blog.find(params[:id])
  end

  def authorize_org!
    if @blog.organization_id != current_user.organization_id
      render plain: "Forbidden", status: :forbidden
    end
  end

  def blog_params
    params.require(:blog).permit(:title, :content)
  end  
end
