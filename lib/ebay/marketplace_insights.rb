# frozen_string_literal: true

module Ebay
  class MarketplaceInsights < Base
    def search(q:, **params)
      client.get("/buy/marketplace_insights/v1_beta/item_sales/search", { q: q }.merge(params))
    end
  end
end
