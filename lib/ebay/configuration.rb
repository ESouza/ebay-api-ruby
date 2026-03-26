# frozen_string_literal: true

module Ebay
  class Configuration
    attr_accessor :client_id, :client_secret,
                  :base_url, :sandbox, :timeout, :marketplace_id
    attr_reader :app_id

    def app_id=(value)
      warn "[DEPRECATION] app_id is deprecated. The Finding API has been shut down by eBay. " \
           "Use client_id and client_secret with OAuth 2.0 instead (Browse and Marketplace Insights APIs)."
      @app_id = value
    end

    def initialize
      @base_url = "https://api.ebay.com"
      @sandbox = false
      @timeout = 30
      @marketplace_id = "EBAY_US"
    end

    def sandbox!
      @sandbox = true
      @base_url = "https://api.sandbox.ebay.com"
      self
    end

    def valid?
      !client_id.nil? && !client_id.empty? &&
        !client_secret.nil? && !client_secret.empty?
    end

    def finding_url
      warn "[DEPRECATION] finding_url is deprecated. The Finding API has been shut down by eBay."
      sandbox ? "https://svcs.sandbox.ebay.com/services/search/FindingService/v1" : "https://svcs.ebay.com/services/search/FindingService/v1"
    end
  end
end
