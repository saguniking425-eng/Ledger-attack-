
local ledger = require("ledger_setup")
local validate = require("transition_hold")

print("Running data type injection test")
local status, err = validate.process_transaction(ledger.accounts, "A", "B", "invalid_number")

assert(status == false, "Security Breach: Invalid data type was accepted!")
print("Injection attack blocked successfully.")

