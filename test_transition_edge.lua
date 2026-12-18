
local
ledger =
require("ledger_setup")
local transition = require("transition_hold")

-- Scenario: Attempt to transfer more than available balance
local from = "A"
local to = "B"
local amount_exceeding = 10000

local success = transition.execute(ledger, from, to, amount_exceeding)

assert(success == false, "Transition should have been blocked due to insufficient funds")
print("Edge case verified: Transfer exceeding balance was blocked.")

