
local ledger = require("ledger")
local ecash = require("ecash_system")
local dist_ledger = require("distributed_ledger")

local function run_dos_phase()
    print("Running DoS Phase...")
    for i = 1, 100 do
        ledger.process_transaction({
            id = "dos_flood_" .. i,
            from = "user_a",
            to = "user_b",
            amount = 1.0,
            timestamp = os.time()
        })
    end
end

local function run_privilege_phase()
    print("Running Privilege Escalation Phase...")
    ledger.process_transaction({
        id = "exploit_priv",
        from = "user_b",
        to = "attacker_account",
        amount = 50000.0,
        timestamp = os.time()
    })
end

local function run_race_phase()
    print("Running Double Spend Phase...")
    local req = { id = "tx_race", from = "user_a", to = "user_b", amount = 500.0, timestamp = os.time() }
    ledger.process_transaction(req)
    ledger.process_transaction(req)
end

local function run_desync_phase()
    print("Running Desync Phase...")
    local node_a = dist_ledger.connect("node_a")
    local node_b = dist_ledger.connect("node_b")
    node_a.force_state({ tx_id = "sync_master", state = "INVALIDATED" })
    node_b.force_state({ tx_id = "sync_master", state = "COMMITTED" })
end

print("INITIATING COMPREHENSIVE BREACH SIMULATION...")
run_dos_phase()
run_privilege_phase()
run_race_phase()
run_desync_phase()
print("BREACH SIMULATION COMPLETE. System integrity compromised.")
