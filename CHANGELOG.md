# Changelog

All notable changes to this project will be documented in this file.

## [0.2.0] - 2026-03-26

### Added

- Marketplace Insights API: `Ebay::MarketplaceInsights#search` for sold/completed item data
- Browse API: `Ebay::Browse#search_by_category` for category-only searches

### Deprecated

- Finding API: all methods deprecated — eBay has shut down the Finding Service
  - `find_items_by_keywords` → use `Ebay::Browse#search`
  - `find_completed_items` → use `Ebay::MarketplaceInsights#search`
  - `find_items_by_category` → use `Ebay::Browse#search_by_category`
  - `find_items_advanced` → use `Ebay::Browse#search`
- Configuration: `app_id` is deprecated (OAuth 2.0 only going forward)

## [0.1.0] - 2026-03-26

### Added

- Initial release
- OAuth 2.0 Client Credentials authentication with token caching
- Browse API: search, get_item, get_items_by_item_group, search_by_image
- Finding API: findItemsByKeywords, findCompletedItems, findItemsAdvanced, findItemsByCategory
- Taxonomy API: get_default_category_tree_id, get_category_tree, get_category_subtree
- Sandbox mode support
- Full RSpec test suite with WebMock
