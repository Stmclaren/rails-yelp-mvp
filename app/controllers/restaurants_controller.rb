class RestaurantsController < ApplicationController

    def navigate
    end
    
    def index
        @restaurants = Restaurant.all
    end

    def new
        @restaurant = Restaurant.new
    end

    def create
        @restaurant = Restaurant.new(restaurant_params)
    end

    private

    def restaurant_params
        params.expect(restaurant: [ :name, :address, :category, :phone_number])
    end

end
