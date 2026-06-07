# frozen_string_literal: true

require "json"

class Weather
  attr_reader :city

  def initialize(city)
    @city = city
    @cache = {}
  end

  def fetch
    url = "https://api.weather/#{@city}"
    response = HTTP.get(url)
    JSON.parse(response.body)
  rescue HTTP::Error => e
    warn "request failed: #{e.message}"
  end
end
