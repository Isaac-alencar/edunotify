class MessagesController < ApplicationController
  def new
    @message = Message.new
  end

  def create
    @message = Message.create(message_params)
    redirect_to root_path, notice: "Message published successfully"
  rescue ActiveRecord::RecordInvalid
    redirect_to root_path, error: "Could not publish this message"
  end

  private

  def message_params
    params.expect(message: [ :title, :content, :links, :category_id ])
  end
end
