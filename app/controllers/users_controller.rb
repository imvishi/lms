class UsersController < ApplicationController
  include Paginatable

  sortable :firstname, :lastname, :created_at, :updated_at

  before_action :set_user, only: [:show, :update, :destroy, :stats]

  def index
    @q = User.ransack(params[:q])
    @users = paginated_and_sorted(@q.result)
    render json: {
      users: UserSerializer.new(@users).serializable_hash,
      pagination: {
        current_page: @users.current_page,
        next_page: @users.next_page,
        prev_page: @users.prev_page,
        total_pages: @users.total_pages,
        total_count: @users.total_count
      }
    }, status: :ok
  end

  def show
    if @user
      render json: UserSerializer.new(@user).serializable_hash, status: :ok
    else
      render json: { error: 'user not found' }, status: :not_found
    end
  end

  def create
    @user = User.new(user_params)
    if @user.save
      render json: UserSerializer.new(@user).serializable_hash, status: :created
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @user.update(user_params)
      render json: UserSerializer.new(@user).serializable_hash, status: :ok
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    if @user.destroy
      render json: { success: 'Deleted Successfully'}, status: :ok
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def stats
    stats = UserStatsQuery.call(@user.id)
    render json: stats, status: :ok
  rescue StandardError => e
    render json: { error: 'Failed to retrieve course progress stats.' }, status: :internal_server_error
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:firstname, :lastname, :email)
  end
end