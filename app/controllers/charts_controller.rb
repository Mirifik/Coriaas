require 'net/http'
require 'uri'
require 'json'

class ChartsController < ApplicationController
  def index
  end

  def candles
    symbol   = params[:symbol]   || 'BTC_USDT'
    interval = params[:interval] || '1h'
    limit    = (params[:limit]   || 200).to_i

    uri = URI("https://api.crypto.com/exchange/v1/public/get-candlestick")
    uri.query = URI.encode_www_form(instrument_name: symbol, timeframe: interval, count: limit)

    response = Net::HTTP.get_response(uri)
    render json: JSON.parse(response.body)
  rescue => e
    render json: { error: e.message }, status: :bad_gateway
  end
end
