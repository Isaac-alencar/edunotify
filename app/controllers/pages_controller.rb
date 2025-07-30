class PagesController < ApplicationController
  before_action :set_messages

  def index; end

  private

  def set_messages
    if Current.institution?
      @messages = Message.ordered
    else
      subscribed_category = current_user&.subscribed_category
      @messages = Message.subscribed(subscribed_category).merge(Message.ordered)
    end
  end
end
