import LeanVerify.Correctness
namespace LeanVerify
def bubo_nocturnal_auditorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bubo_nocturnal_auditorMint bubo_nocturnal_auditorInit 2 (2 * bubo_nocturnal_auditorUnitCostWei)).isSome = true := by decide
example : bubo_nocturnal_auditorMint { bubo_nocturnal_auditorInit with locked := 2 } 1 bubo_nocturnal_auditorUnitCostWei = none := by decide
example : bubo_nocturnal_auditorAcceptOwner bubo_nocturnal_auditorInit 0 = none := by decide
end LeanVerify
