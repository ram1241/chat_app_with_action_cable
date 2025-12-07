class MessagesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_message, only: [:edit, :update, :destroy]

  def create
    @room = Room.find(params[:room_id])
    @message = current_user.messages.create(content: message_params[:content], room_id: @room.id)
    ActionCable.server.broadcast("room_#{@room.id}", ApplicationController.renderer.render(partial: 'messages/message', locals: { message: @message }))
    redirect_to @room
  end

  def edit
    @room = @message.room
  end

  def update
    @room = @message.room
    if @message.user == current_user && @message.update(message_params)
      redirect_to @room, notice: 'Message updated'
    else
      render :edit
    end
  end

  def destroy
    @room = @message.room
    @message.destroy if @message.user == current_user
    redirect_to @room, notice: 'Message deleted'
  end

  private

  def set_message
    @message = Message.find(params[:id])
  end

  def message_params
    params.require(:message).permit(:content)
  end
end
