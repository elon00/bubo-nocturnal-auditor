import LeanVerify.Invariants
namespace LeanVerify
theorem bubo_nocturnal_auditor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bubo_nocturnal_auditorMint st amt val = none := by
  simp [bubo_nocturnal_auditorMint, hLock]

theorem bubo_nocturnal_auditor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bubo_nocturnal_auditorUnitCostWei) : bubo_nocturnal_auditorMint st amt val = none := by
  unfold bubo_nocturnal_auditorMint
  simp [Nat.not_le_of_lt hUnder]

theorem bubo_nocturnal_auditor_zero_owner_rejected (st : ContractState) :
    bubo_nocturnal_auditorAcceptOwner st 0 = none := by
  simp [bubo_nocturnal_auditorAcceptOwner]
end LeanVerify
