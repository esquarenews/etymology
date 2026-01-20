# frozen_string_literal: true

module Api
  class EtymologiesController < ApplicationController
    def show
      word = params[:word].to_s.strip
      if word.empty?
        render json: { error: "word is required" }, status: :bad_request
        return
      end

      payload = EtymologyBuilder.new.build(word)
      render json: payload
    end
  end
end
