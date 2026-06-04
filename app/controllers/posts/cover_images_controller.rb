class Posts::CoverImagesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_blog_post

  def destroy
    @post.cover_image.purge_later
    redirect_to edit_post_path(@post)
  end

  private

  def set_blog_post
    @post = Post.find(params[:post_id])
  end
end
