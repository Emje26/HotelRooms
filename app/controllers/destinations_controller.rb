class DestinationsController < ApplicationController
  def index
    # Récupérer les 3 villes principales
    @cities = ["Paris", "New York", "Tokyo"]

    @city_destinations = @cities.map do |city|
      {
        name: city,
        count: Hotel.active.where(city: city).count,
        image: "destinations/#{city.downcase.gsub(' ', '-')}.jpg"
      }
    end
  end
end
