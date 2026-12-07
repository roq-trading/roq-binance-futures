# Change Log

All notable changes will be documented in this file.

## Head

## 1.2.1 &ndash; 2026-12-10

### Changed

* Refactored the handling of listen-key expired

### Fixed

* Forced listen-key refresh didn't clear the listen-key variable (#663)

## 1.2.0 &ndash; 2026-11-14

### Changed

* Drop `--ws_api` (#658)

### Fixed

* `TradeSummary` was duplicated when multiple market data connections was opened (#652)

## 1.1.9 &ndash; 2026-10-18

### Added

* EXPERIMENT: new `--test_cancel_bug_timeout` flag
* EXPERIMENT: new `--test_force_client_order_id` flag
* Subscribe forced liquidations (#648)

### Fixed

* Handle `ListenKeyExpired` event (#647)

### Changed

* Re-instate subscription to @trade (the --ws_subscribe_trade_details flag) (#641)

### Added

* Support RPI orders (#638)

## 1.1.8 &ndash; 2026-09-04

## 1.1.7 &ndash; 2026-08-08

## 1.1.6 &ndash; 2026-07-08

### Added

* Subscribe asset-indices (fapi, only) (#616)
* Merge FIX-Bridge into gateways (#612)

### Removed

* BREAKING CHANGE: Remove default URIs (#611)

### Changed

* BREAKING CHANGE: ClOrdID now using 3 bits for API and 3 bits for instance number (#607)
* Option to disable fast OrderAck (#604)

### Fixed

* Exchange order ids are only unique by symbol (#608)
* Incorrect error/text from rejected modify requests (#605)
* Incorrect OrderAck from modify response when order was canceled (#603)

## 1.1.5 &ndash; 2026-06-06

### Changed

* Support :code:`<symbol>@markPrice@<freq>` subscription (#598)

### Removed

* Drop subscription to `@trade` (the `--ws_subscribe_trade_details` flag) (#591)

### Fixed

* WSAPI / user-stream traded-quantity race-condition (#597)
* WSAPI modify request appeared successful but was rejected (#586)
* New URLs for market data streams (#584)
* New URLs for user-stream (#583)

## 1.1.4 &ndash; 2026-04-20

### Added

* Add `--self_trade_prevention_mode` flag (#574)

## 1.1.3 &ndash; 2026-03-12

### Fixed

* WSAPI did not use the reduceOnly flag when placing orders (#572)
* WSAPI Listen Key ping would terminate the application (#561)

### Added

* Add flag to use the `TRADE_LITE` message for fills (#559)

## 1.1.2 &ndash; 2026-02-08

### Changed

* WSAPI is now the default (#547)

### Fixed

* Missing mapping from execution instruction `PARTICIPATE_DO_NOT_INITIATE` to GTX (#545)

## 1.1.1 &ndash; 2025-12-14

### Changed

* Adding `--rest_drop_order_update` to suppress `OrderUpdate` from REST (#534)

## 1.1.0 &ndash; 2025-11-22

## 1.0.9 &ndash; 2025-09-26

### Fixed

* `TradeSummary` had incorrect `side` (#527)
* HTTP response with status code 503 (service unavailable) should map to `RequestStatus::REJECTED` (#522)
* New event-type `liabilityChange` (#519)
* Event-type `ExecutionReport` not handled (#518)

## 1.0.8 &ndash; 2025-08-16

## 1.0.7 &ndash; 2025-07-02

## 1.0.6 &ndash; 2025-05-16

## 1.0.5 &ndash; 2025-03-26

### Modified

* Prefer orderId to origClientOrderId (#493)

### Fixed

* `ClOrdID` can now use 2 bits to encode the API of an exchange (#489)
* `ExchangeInfo.contractStatus` was not being processed for COIN-M products (#485)

### Changed

* Support PAPI modify order (#487)

## 1.0.4 &ndash; 2024-12-30

## 1.0.3 &ndash; 2024-11-26

## 1.0.2 &ndash; 2024-07-14

### Added

*  WSAPI support (experimental) (#456)

## 1.0.1 &ndash; 2024-04-14

### Fixed

* Initial PositionUpdate incorrectly used notional (#455)

## 1.0.0 &ndash; 2024-03-16

## 0.9.9 &ndash; 2024-01-28

### Fixed

* `OrderUpdate.client_order_id` was not populated during download (#435)

### Changed

* Support `ModifyOrder` (#423)

## 0.9.8 &ndash; 2023-11-20

## 0.9.7 &ndash; 2023-09-18

## 0.9.6 &ndash; 2023-07-22

## 0.9.5 &ndash; 2023-06-12

## 0.9.4 &ndash; 2023-05-04

### Changed

* `ReferenceData.security_type` now populated (#342)

## 0.9.3 &ndash; 2023-03-20

### Added

* Download trade history (#321)
* Capture external trades (#320)

### Fixed

* Unknown event-types `GRID_UPDATE` and `STRATEGY_UPDATE` (#319)

## 0.9.2 &ndash; 2023-02-22

### Added

* Support primary / secondary market data streams (#316)

## 0.9.1 &ndash; 2023-01-12

## 0.9.0 &ndash; 2022-12-22

## 0.8.9 &ndash; 2022-11-14

## 0.8.8 &ndash; 2022-10-04

## 0.8.7 &ndash; 2022-08-22

### Added

* New flag `--mbp_max_depth` (#265)

## 0.8.6 &ndash; 2022-07-18

## 0.8.5 &ndash; 2022-06-06

### Changed

* Market data support for `--net_disconnect_on_idle_timeout`.

## 0.8.4 &ndash; 2022-05-14

### Changed

* Missing `TopOfBook.exchange_time_utc` (#205)

## 0.8.3 &ndash; 2022-03-22

### Changed

* Download orders (#39)

### Fixed

* Invalid client order id's when using `routing_id` (#183)

## 0.8.2 &ndash; 2022-02-18

## 0.8.1 &ndash; 2022-01-16

## 0.8.0 &ndash; 2022-01-12

### Added

* Support COIN-M API (#147)

## 0.7.9 &ndash; 2021-12-08

## 0.7.8 &ndash; 2021-11-02

### Added

* Add exchange sequence number to `MarketByPrice` and `MarketByOrder` (#101)
* Add `max_trade_vol` and `trade_vol_step_size` to ReferenceData (#100)

### Changed

* Move cache utilities to API (#111)
* Interface to support binary data from web::socket
* ReferenceData currencies should follow FX conventions (#99)
* Replace `snapshot` (bool) with `update_type` (UpdateType) (#97)
* Moved signature handling to tools library (chore)

### Removed

* Remove custom literals (#110)
* Remove external rate-limiter mirroring from the REST connection (#83)

## 0.7.7 &ndash; 2021-09-20

### Changed

* Added HTTP `request_id` (#55)
* Use `string_buffer` + `std::back_inserter` instead of `string_builder` (#53)
* Added new symbols fields: liquidationFee and marketTakeBound (#54)

## 0.7.6 &ndash; 2021-09-02

### Changed

* New order management interface (#25)

## 0.7.5 &ndash; 2021-08-08

## 0.7.4 &ndash; 2021-07-20

## 0.7.3 &ndash; 2021-07-06

## 0.7.2 &ndash; 2021-06-20

## 0.7.1 &ndash; 2021-05-30
