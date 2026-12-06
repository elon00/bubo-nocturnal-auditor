-- Grounded in bubo-nocturnal-auditor (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bubo_nocturnal_auditorUnitCostWei : Nat := 100000
def bubo_nocturnal_auditorMaxCap : Nat := 10000
def bubo_nocturnal_auditorDecimals : Nat := 18
inductive BuboNocturnalAuditorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
