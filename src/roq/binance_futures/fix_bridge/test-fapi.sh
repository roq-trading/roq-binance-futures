#!/usr/bin/env bash

if [ "$1" == "debug" ]; then
  PREFIX="gdb --args"
else
  PREFIX=
fi

NAME="binance-futures"

CONFIG="${CONFIG:-$NAME}-testnet"

CONFIG_FILE="$ROQ_CONFIG_PATH/roq-binance-futures/$CONFIG.toml"

API="fapi"

FLAGFILE="../../../../share/flags/test/flags-$API.cfg"

$PREFIX ./roq-binance-futures-fix-bridge \
  --name="$NAME" \
  --config_file="$CONFIG_FILE" \
  --flagfile="$FLAGFILE" \
  --cache_dir="$HOME/var/lib/roq/cache" \
  --event_log_dir="$HOME/var/lib/roq/data" \
  --client_listen_address="$HOME/run/$NAME.sock" \
  --service_listen_address="$HOME/run/metrics/${NAME}.sock" \
  --api="$API" \
  --fix_bridge_comp_id "$NAME" \
  $@
