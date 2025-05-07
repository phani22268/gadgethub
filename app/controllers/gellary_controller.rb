class GellaryController < ApplicationController
  def index
    @items = Store.all
  end

  def search_line_items
    @search_query = params[:search]
    
    # Filter Store records, not LineItem
    @items = Store.where("Gadget_name LIKE ? OR Brand LIKE ? OR Type LIKE ?", 
                         "%#{@search_query}%", "%#{@search_query}%", "%#{@search_query}%")

    respond_to do |format|
      format.html { render :index }  # fallback
      format.js   # renders search_line_items.js.erb
    end
  end

  def checkbox
  end

  def after_sign_in_path_for(resource)
    gallery_index_path
  end
end
