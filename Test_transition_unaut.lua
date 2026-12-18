local ledger = require("ledger_setup")
local validate = require("transition_hold")

print("Running unauthorized access test")
local status, err = validate.process_transaction(ledger.accounts, "NON_EXISTENT", "B", 100)

assert(status == false, "Security Breach: Unauthorized account allowed!")
print("Unauthorized access blocked.")
