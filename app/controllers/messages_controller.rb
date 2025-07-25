class MessagesController < ApplicationController
  def new
    @message = Message.new
  end

  def create
    @message = Message.create(message_params)
    flash.now[:notice] = "Message published with success"
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path, notice: "Message published with success." }
    end
  rescue ActiveRecord::RecordInvalid
    redirect_to root_path, error: "Could not publish this message"
  end

  private

  def message_params
    params.expect(message: [ :title, :content, :links, :category_id ])
  end
end
