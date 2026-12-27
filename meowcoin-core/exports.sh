# What other apps on the Umbrel use to reach this node
export APP_MEOWCOIN_NODE_HOST="meowcoin-core_node_1"
export APP_MEOWCOIN_DATA_DIR="${EXPORTS_APP_DATA_DIR}/meowcoin"
export APP_MEOWCOIN_NETWORK="main"

# Not Meowcoin's own P2P port 8788: the Enclosed app's page takes it on umbrelOS. Peers
# learn the port from the node itself, so forward 8790 for inbound connections. RPC stays on
# the Umbrel network.
export APP_MEOWCOIN_P2P_PORT="8790"
export APP_MEOWCOIN_RPC_PORT="9766"

export APP_MEOWCOIN_RPC_USER="umbrel"
# From this app's own id, not ${app_entropy_identifier}: umbreld sources this file for each app
# that depends on this one, and there app_entropy_identifier names that app.
export APP_MEOWCOIN_RPC_PASS="$(derive_entropy "app-${EXPORTS_APP_ID}-seed-rpc-password")"
