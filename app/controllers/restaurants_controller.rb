class RestaurantsController < ApplicationController
  before_action :set_restaurant, only: %i[ show edit update destroy]


    def index
        @restaurants = Restaurant.all
    end

    def show
        @restaurant = Restaurant.find(params[:id])
        
    end

   

    def new
        @restaurant = Restaurant.new
    end

    def create
        @restaurant = Restaurant.new(restaurant_params)
        if @restaurant.save
          redirect_to @restaurant, notice: "Restaurant was added to the list"
        else
          render :new, status: :unprocessable_content
        end
    end

    def edit

    end

    def update
      if @restaurant.update(restaurant_params)
      redirect_to @restaurant, notice: "Restaurant was successfully updated.", status: :see_other
      else
      render :edit, status: :unprocessable_content
      end
    end

    def destroy
    end

    private

     def set_restaurant
      @restaurant = Restaurant.find(params[:id])
    end

    def restaurant_params
        params.expect(restaurant: [ :name, :address, :category, :phone_number])
    end

end
