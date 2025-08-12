class Messages::SearchController < ApplicationController
  def index
    @messages = Message.ordered
    if message_search_params[:query].present?
      @messages = Message.search(message_search_params[:query])
    elsif message_filter_parameters[:category_id].present?
      @messages = Message.filter_by_category(message_filter_parameters[:category_id])
    end

    respond_to do |format|
      format.html { render template: "pages/index" }
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace("messages", partial: "messages/list", locals: { messages: @messages })
      end
    end
  end

  private

  def message_search_params
    params.expect(message: [ :query ])
  end

  def message_filter_parameters
    params.expect(message: [ :category_id ])
  end
end
