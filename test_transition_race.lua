--test_transition_race.lua
local ledger = require("ledger_setup")
local validate = require("transition_hold")

print("Running race condition attack")
local function attempt_transfer()
    return validate.process_transaction(ledger.accounts, "A", "B", 800)
end

local c1 = coroutine.create(attempt_transfer)
local c2 = coroutine.create(attempt_transfer)

coroutine.resume(c1)
coroutine.resume(c2)
