# frozen_string_literal: true

RSpec.describe Ebay::MarketplaceInsights do
  let(:client) { Ebay.client }
  let(:insights) { described_class.new(client) }

  before { stub_oauth_token }

  describe "#search" do
    it "searches sold items by keyword" do
      stub_request(:get, "https://api.ebay.com/buy/marketplace_insights/v1_beta/item_sales/search")
        .with(query: hash_including(q: "vintage rolex"))
        .to_return(status: 200, body: '{"itemSales": []}', headers: { 'Content-Type' => 'application/json' })

      result = insights.search(q: "vintage rolex")
      expect(result).to eq("itemSales" => [])
    end

    it "passes additional params" do
      stub_request(:get, "https://api.ebay.com/buy/marketplace_insights/v1_beta/item_sales/search")
        .with(query: hash_including(q: "iphone", limit: "10", category_ids: "9355"))
        .to_return(status: 200, body: '{"itemSales": []}', headers: { 'Content-Type' => 'application/json' })

      insights.search(q: "iphone", limit: "10", category_ids: "9355")
      expect(WebMock).to have_requested(:get, "https://api.ebay.com/buy/marketplace_insights/v1_beta/item_sales/search")
        .with(query: hash_including(q: "iphone", limit: "10", category_ids: "9355"))
    end

    it "raises APIError on failure" do
      stub_request(:get, "https://api.ebay.com/buy/marketplace_insights/v1_beta/item_sales/search")
        .with(query: hash_including(q: "test"))
        .to_return(status: 500, body: '{"errors": []}', headers: { 'Content-Type' => 'application/json' })

      expect { insights.search(q: "test") }.to raise_error(Ebay::APIError)
    end
  end
end
