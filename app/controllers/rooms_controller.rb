class RoomsController < ApplicationController
  before_action :authenticate_user!
  
  def index
    @current_user = current_user
    @single_room = Room.find(params[:id]) if params[:id].present?
    @rooms = Room.public_rooms
    @users = User.all_except(@current_user)
    @room = Room.new
    @messages = @single_room.messages if @single_room.present?
  end

  def create
    @room = Room.create(room_params)
    redirect_to rooms_path
  end

  def show
    @current_user = current_user
    @single_room = Room.find(params[:id])
    @rooms = Room.public_rooms
    @users = User.all_except(@current_user)
    @room = Room.new
    @message = Message.new
    @messages = @single_room.messages
    render "index"
  end

  def edit
    @room = Room.find(params[:id])
  end

  def update
    @room = Room.find(params[:id])
    if @room.update(room_params)
      redirect_to @room, notice: 'Room name updated successfully'
    else
      render :edit
    end
  end

  def destroy
    @room = Room.find(params[:id])
    @room.destroy
    redirect_to rooms_path, notice: 'Conversation deleted successfully'
  end

  private

  def room_params
    params.require(:room).permit(:name, :is_private)
  end
end
