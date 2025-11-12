class ItemsController < ApplicationController
    before_action :authenticate_user!, only: [:new, :create]
    before_action :set_item, only: %i[show edit update destroy]

    def index
      @items = Item.all
      search = params[:search]
      @items = @items.joins(:user).where("items.content LIKE ?", "%#{search}%") if search.present?
       
     if params[:tag_ids]
      @items = []
      params[:tag_ids].each do |key, value|
        if value == "1"
          tag_items = Tag.find_by(name: key).items
          @items = @items.empty? ? tag_items : @items & tag_items
        end
      end
    end
  end

    def new
      @item = Item.new
    end

    def create
      item = Item.new(item_params)

      item.user_id = current_user.id

      if item.save
        redirect_to :action => "index"
      else
        redirect_to :action => "new"
      end
    end

    def edit
      @item = Item.find(params[:id])
    end

    def update
      item = Item.find(params[:id])
      if item.update(item_params)
        redirect_to :action => "show", :id => item.id
      else
       redirect_to :action => "new"
    end

  end

  def destroy
    item = Item.find(params[:id])
    item.destroy
    redirect_to action: :index
  end

  def show
    @item = Item.find(params[:id])
    @comments = @item.comments
    @comment = Comment.new
  end

  private

  def set_item
    @item = Item.find(params[:id])
  end
  
  def item_params
    params.require(:item).permit(:item_name, :content, :image, tag_ids: [])
  end

end
