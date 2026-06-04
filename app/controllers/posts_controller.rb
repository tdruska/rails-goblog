class PostsController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :set_blog_post, except: %i[index new create]

  def index
    collection = user_signed_in? ? Post.sorted : Post.published
    @pagy, @posts = pagy(:countish, collection, limit: 5)
  end

  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    if @post.save
      redirect_to @post
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to root_path
  end

  private

  def set_blog_post
    if user_signed_in?
      @post = Post.find(params[:id])
    else
      @post = Post.published.find(params[:id])
    end
  end

  def post_params
    params.expect(post: [ :title, :content, :cover_image, :published_at ])
  rescue ActiveRecord::RecordNotFound
    redirect_to root_path
  end
end
