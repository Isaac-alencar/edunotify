class PagesController < ApplicationController
  def index
    @messages = Message.ordered
  end
end
