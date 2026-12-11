class CommentsController < ApplicationController
  http_basic_authenticate_with name: "admin", password: "secret", only: :destroy

  before_action :set_article

  def create
    @comment = @article.comments.new(comment_params)

    if @comment.save
      redirect_to @article, notice: "Коментар додано."
    else
      redirect_to @article, alert: "Заповніть ім'я та текст коментаря."
    end
  end

  def destroy
    @article.comments.find(params[:id]).destroy
    redirect_to @article, notice: "Коментар видалено.", status: :see_other
  end

  private

  def set_article
    @article = Article.find(params[:article_id])
  end

  def comment_params
    params.require(:comment).permit(:commenter, :body)
  end
end
