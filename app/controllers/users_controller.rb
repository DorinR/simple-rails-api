class UsersController < ApplicationController
    FAKE_USERS = [
      { id: 1, name: "Alice", email: "alice@example.com" },
      { id: 2, name: "Bob", email: "bob@example.com" }
    ].freeze

    def index
        users = FAKE_USERS
        render json: users
    end

    def show
      user = FAKE_USERS.find { |u| u[:id] == params[:id].to_i }

      if user.nil?
        render json: { error: "user not found" }
        return
      end

      render json: user
    end
end
